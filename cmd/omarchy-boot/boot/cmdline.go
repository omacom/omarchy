package boot

import (
	"errors"
	"fmt"
	"maps"
	"os"
	"path/filepath"
	"regexp"
	"slices"
	"strings"
)

// AssembleCmdline builds the single-line kernel command line for root from
// /etc/kernel/cmdline, Omarchy's defaults (unless overridden by
// /etc/cmdline.d/omarchy-defaults.conf), and /etc/cmdline.d/*.conf in name order.
// Non-ENOENT read errors are returned so callers never publish a UKI missing
// required boot settings.
func AssembleCmdline(root, defaultsPath string) (string, error) {
	if root == "" {
		root = "/"
	}
	defaultsOverride := filepath.Join(root, "etc/cmdline.d/omarchy-defaults.conf")
	if info, err := os.Stat(defaultsOverride); err == nil {
		if info.Mode().IsRegular() {
			defaultsPath = ""
		}
	} else if !errors.Is(err, os.ErrNotExist) {
		return "", err
	}

	readRegularIfPresent := func(path string) (string, bool, error) {
		info, err := os.Stat(path)
		if err != nil {
			if errors.Is(err, os.ErrNotExist) {
				return "", false, nil
			}
			return "", false, err
		}
		if !info.Mode().IsRegular() {
			return "", false, nil
		}
		raw, err := os.ReadFile(path)
		if err != nil {
			return "", false, err
		}
		return string(raw), true, nil
	}

	var parts []string
	if text, ok, err := readRegularIfPresent(filepath.Join(root, "etc/kernel/cmdline")); err != nil {
		return "", err
	} else if ok {
		parts = append(parts, text)
	}
	if defaultsPath != "" {
		if text, ok, err := readRegularIfPresent(defaultsPath); err != nil {
			return "", err
		} else if ok {
			parts = append(parts, stripCommentLines(text))
		}
	}
	cmdlineDir := filepath.Join(root, "etc/cmdline.d")
	entries, err := os.ReadDir(cmdlineDir)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return "", err
	}
	for _, e := range entries {
		name := e.Name()
		if strings.HasPrefix(name, ".") || !strings.HasSuffix(name, ".conf") {
			continue
		}
		text, ok, err := readRegularIfPresent(filepath.Join(cmdlineDir, name))
		if err != nil {
			return "", err
		}
		if ok {
			parts = append(parts, stripCommentLines(text))
		}
	}
	return normalizeSpaces(strings.Join(parts, "\n")), nil
}

func stripCommentLines(s string) string {
	var b strings.Builder
	for line := range strings.Lines(s) {
		trimmed := strings.TrimLeft(line, " \t\r\n\v\f")
		if strings.HasPrefix(trimmed, "#") {
			continue
		}
		b.WriteString(line)
	}
	return b.String()
}

func normalizeSpaces(s string) string {
	return strings.Join(strings.Fields(s), " ")
}

// CmdlineWithSubvol rewrites rootflags=...subvol=... to target subvol, keeping all
// other options. Refuses subvolid= or command lines lacking rootflags=subvol=.
func CmdlineWithSubvol(cmdline, subvol string) (string, error) {
	tokens := strings.Fields(cmdline)
	out := make([]string, 0, len(tokens))
	found := false
	for _, tok := range tokens {
		if !strings.HasPrefix(tok, "rootflags=") {
			out = append(out, tok)
			continue
		}
		optsStr := strings.TrimPrefix(tok, "rootflags=")
		opts := strings.Split(optsStr, ",")
		for _, opt := range opts {
			if strings.HasPrefix(opt, "subvolid=") {
				return "", errors.New("the command line selects the root by subvolid=, which a snapshot entry cannot override")
			}
		}
		replaced := false
		for i, opt := range opts {
			if !replaced && strings.HasPrefix(opt, "subvol=") {
				opts[i] = "subvol=" + subvol
				replaced = true
				found = true
			}
		}
		if replaced {
			out = append(out, "rootflags="+strings.Join(opts, ","))
		} else {
			out = append(out, tok)
		}
	}
	if !found {
		return "", errors.New("the command line has no rootflags=subvol= to point at a snapshot")
	}
	return strings.Join(out, " "), nil
}

// CmdlineWithout drops any token equal to key or starting with key=.
func CmdlineWithout(cmdline, key string) string {
	prefix := key + "="
	var out []string
	for _, tok := range strings.Fields(cmdline) {
		if tok == key || strings.HasPrefix(tok, prefix) {
			continue
		}
		out = append(out, tok)
	}
	return strings.Join(out, " ")
}

// SecureBootSwitches returns the kernel hardening switches for the given EFI architecture.
func SecureBootSwitches(efiArch string) []string {
	if efiArch == "aa64" {
		return []string{
			"lockdown=integrity",
			"iommu.passthrough=0",
			"sysctl.kernel.kexec_load_disabled=1",
		}
	}
	return []string{
		"lockdown=integrity",
		"iommu.passthrough=0",
		"intel_iommu=on",
		"sysctl.kernel.kexec_load_disabled=1",
	}
}

func isSecureBootManagedToken(tok string) bool {
	for _, k := range []string{"lockdown", "iommu.passthrough", "intel_iommu", "sysctl.kernel.kexec_load_disabled"} {
		if tok == k || strings.HasPrefix(tok, k+"=") {
			return true
		}
	}
	return false
}

// CmdlineWithSecureBoot strips any user-supplied Secure Boot hardening switches
// from the kernel half (before "--") and inserts switches before "--", preserving
// init arguments after "--" and all special/glob characters verbatim.
func CmdlineWithSecureBoot(cmdline string, switches []string) string {
	var kernel, initArgs []string
	for _, tok := range strings.Fields(cmdline) {
		if len(initArgs) > 0 || tok == "--" {
			initArgs = append(initArgs, tok)
			continue
		}
		if !isSecureBootManagedToken(tok) {
			kernel = append(kernel, tok)
		}
	}
	out := make([]string, 0, len(kernel)+len(switches)+len(initArgs))
	out = append(out, kernel...)
	out = append(out, switches...)
	out = append(out, initArgs...)
	return strings.Join(out, " ")
}

// --- Limine cmdline parsing & equivalence (for omarchy-boot-switch) -----------

var limineCmdlineLineRe = regexp.MustCompile(`^[ \t]*KERNEL_CMDLINE\[default\]\+=\"([^\"]*)\"[ \t]*$`)

// CmdlineValues reads KERNEL_CMDLINE lines from a Limine config file.
// Supported lines return their unquoted value; unsupported non-comment KERNEL_CMDLINE
// lines return "UNSUPPORTED: <raw line>". Missing files return (nil, nil); read
// errors are returned so callers never treat an unreadable config as empty.
func CmdlineValues(file string) ([]string, error) {
	raw, err := os.ReadFile(file)
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return nil, nil
		}
		return nil, err
	}
	var out []string
	for line := range strings.Lines(string(raw)) {
		line = strings.TrimRight(line, "\r\n")
		if !strings.Contains(line, "KERNEL_CMDLINE") {
			continue
		}
		if strings.HasPrefix(strings.TrimLeft(line, " \t"), "#") {
			continue
		}
		if m := limineCmdlineLineRe.FindStringSubmatch(line); m != nil {
			out = append(out, m[1])
		} else {
			out = append(out, "UNSUPPORTED: "+line)
		}
	}
	return out, nil
}

func splitCmdlineAtDashDash(tokens []string) (kernel, initArgs []string, hasSep bool) {
	if i := slices.Index(tokens, "--"); i >= 0 {
		return tokens[:i], tokens[i+1:], true
	}
	return tokens, nil, false
}

func cmdlineKeyMap(tokens []string) map[string][]string {
	m := make(map[string][]string, len(tokens))
	for _, t := range tokens {
		k := t
		if t == "ro" || t == "rw" {
			k = "ro/rw"
		} else if key, _, ok := strings.Cut(t, "="); ok {
			k = key
		}
		m[k] = append(m[k], t)
	}
	return m
}

func cmdlineSideEquivalent(a, b []string) bool {
	if len(a) != len(b) {
		return false
	}
	return maps.EqualFunc(cmdlineKeyMap(a), cmdlineKeyMap(b), slices.Equal)
}

// CmdlineEquivalent reports whether two kernel command lines have the exact same
// parameter multiset and preserve relative order for every repeated parameter key
// (treating ro and rw as one key), comparing kernel parameters (before "--") and
// init arguments (after "--") independently.
func CmdlineEquivalent(aStr, bStr string) bool {
	aKernel, aInit, aHasSep := splitCmdlineAtDashDash(strings.Fields(aStr))
	bKernel, bInit, bHasSep := splitCmdlineAtDashDash(strings.Fields(bStr))
	if aHasSep != bHasSep {
		return false
	}
	return cmdlineSideEquivalent(aKernel, bKernel) && cmdlineSideEquivalent(aInit, bInit)
}

var singleValueManagedCmdlineKeys = map[string]bool{
	"quiet":                    true,
	"splash":                   true,
	"loglevel":                 true,
	"systemd.show_status":      true,
	"rd.udev.log_level":        true,
	"vt.global_cursor_default": true,
	"initramfs_async":          true,
	"systemd.tty.term.console": true,
	"resume":                   true,
	"resume_offset":            true,
	"rtc_cmos.use_acpi_alarm":  true,
}

func normalizedCmdlineKey(token string) string {
	k, _, _ := strings.Cut(token, "=")
	return strings.ReplaceAll(k, "-", "_")
}

// CmdlineBaseWithoutManagedDuplicates keeps one source for known single-value
// options already supplied with the same value by defaults or a drop-in.
// Conflicting values, quoted values, "--" separators, and other options are left alone.
func CmdlineBaseWithoutManagedDuplicates(baseLine, assembledLine string) string {
	base := strings.Fields(baseLine)
	assembled := strings.Fields(assembledLine)
	if slices.Contains(assembled, "--") ||
		strings.ContainsAny(assembledLine, `"'`) ||
		len(assembled) < len(base) ||
		!slices.Equal(assembled[:len(base)], base) {
		return baseLine
	}
	values := make(map[string]map[string]bool, len(assembled))
	for _, tok := range assembled {
		k := normalizedCmdlineKey(tok)
		if values[k] == nil {
			values[k] = map[string]bool{}
		}
		values[k][tok] = true
	}
	managed := make(map[string]bool, len(assembled)-len(base))
	for _, tok := range assembled[len(base):] {
		managed[tok] = true
	}
	kept := make([]string, 0, len(base))
	for _, tok := range base {
		k := normalizedCmdlineKey(tok)
		if managed[tok] && singleValueManagedCmdlineKeys[k] && len(values[k]) == 1 {
			continue
		}
		kept = append(kept, tok)
	}
	if slices.Equal(kept, base) {
		return baseLine
	}
	return strings.Join(kept, " ")
}

// DedupeWords keeps only the first occurrence of each whitespace-separated word.
func DedupeWords(s string) string {
	seen := make(map[string]bool)
	var out []string
	for _, w := range strings.Fields(s) {
		if !seen[w] {
			seen[w] = true
			out = append(out, w)
		}
	}
	return strings.Join(out, " ")
}

// StoreFstabEntry derives the /var/lib/omarchy/boot fstab line from the root
// btrfs fstab line, replacing mountpoint, swapping subvol=@ to subvol=/@omarchy-boot,
// stripping any subvolid=, and setting passno to 0.
func StoreFstabEntry(rootLine string) string {
	fields := strings.Fields(rootLine)
	if len(fields) < 4 {
		return ""
	}
	fields[1] = "/var/lib/omarchy/boot"
	var opts []string
	for _, opt := range strings.Split(fields[3], ",") {
		if opt == "" || strings.HasPrefix(opt, "subvolid=") {
			continue
		}
		if opt == "subvol=@" || opt == "subvol=/@" {
			opts = append(opts, "subvol=/@omarchy-boot")
			continue
		}
		opts = append(opts, opt)
	}
	fields[3] = strings.Join(opts, ",")
	for len(fields) < 6 {
		fields = append(fields, "0")
	}
	fields[5] = "0"
	return strings.Join(fields, "\t")
}

// --- Windows loader.conf editing ----------------------------------------------

const (
	TimeoutMark    = "# omarchy-boot-sync: the hidden menu shows while Windows is on this ESP"
	WindowsTimeout = 5
)

var BitlockerMarks = []string{
	"# omarchy-boot-sync: BitLocker's Windows starts through the firmware",
	"# omarchy-boot-sync set for Windows: reboot-for-bitlocker",
}

// EditMarked transforms lines where mark immediately precedes directive:
// mode=="keep" keeps both; mode=="undo" replaces the pair with replacement (or drops if "").
// An orphaned mark not followed by directive is dropped in both modes.
func EditMarked(lines []string, mark, directive, mode, replacement string) []string {
	out := make([]string, 0, len(lines))
	held := false
	for _, line := range lines {
		if held {
			held = false
			if line == directive {
				if mode == "keep" {
					out = append(out, mark, line)
				} else if replacement != "" {
					out = append(out, replacement)
				}
				continue
			}
		}
		if line == mark {
			held = true
			continue
		}
		out = append(out, line)
	}
	return out
}

func isMarked(lines []string, mark, directive string) bool {
	for i := 1; i < len(lines); i++ {
		if lines[i-1] == mark && lines[i] == directive {
			return true
		}
	}
	return false
}

var timeoutDirectiveRe = regexp.MustCompile(`^[ \t]*timeout([ \t]|$)`)

// EditLoaderConfForWindows applies Omarchy's Windows timeout & legacy BitLocker
// cleanup rules to loader.conf contents, returning the updated text.
func EditLoaderConfForWindows(content string, hasWindows bool) string {
	if content == "" {
		return ""
	}
	if !strings.HasSuffix(content, "\n") {
		content += "\n"
	}
	rawLines := strings.Split(strings.TrimSuffix(content, "\n"), "\n")
	timeoutDirective := fmt.Sprintf("timeout %d", WindowsTimeout)

	if hasWindows {
		rawLines = EditMarked(rawLines, TimeoutMark, timeoutDirective, "keep", "")
		if !isMarked(rawLines, TimeoutMark, timeoutDirective) {
			timeoutCount := 0
			hasZero := false
			for _, l := range rawLines {
				if timeoutDirectiveRe.MatchString(l) {
					timeoutCount++
				}
				if l == "timeout 0" {
					hasZero = true
				}
			}
			if timeoutCount == 1 && hasZero {
				next := make([]string, 0, len(rawLines)+1)
				for _, l := range rawLines {
					if l == "timeout 0" {
						next = append(next, TimeoutMark, timeoutDirective)
					} else {
						next = append(next, l)
					}
				}
				rawLines = next
			}
		}
	} else {
		rawLines = EditMarked(rawLines, TimeoutMark, timeoutDirective, "undo", "timeout 0")
	}

	for _, mark := range BitlockerMarks {
		rawLines = EditMarked(rawLines, mark, "reboot-for-bitlocker yes", "undo", "")
	}

	if len(rawLines) == 0 {
		return ""
	}
	return strings.Join(rawLines, "\n") + "\n"
}
