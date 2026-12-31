package boot

import (
	"bytes"
	"cmp"
	"crypto/sha256"
	"encoding/hex"
	"errors"
	"fmt"
	"io/fs"
	"os"
	"path/filepath"
	"regexp"
	"slices"
	"strings"
)

// Profile represents one boot profile inside a UKI or one Type 1 entry.
type Profile struct {
	ID      string
	Pretty  string
	Title   string
	Order   int
	Cmdline string
}

func formatProfileLine(p Profile) string {
	return fmt.Sprintf("%s\x1f%s\x1f%s\x1f%d\x1f%s", p.ID, p.Pretty, p.Title, p.Order, p.Cmdline)
}

// SortProfilesDesc sorts profiles by Order descending, breaking ties by ascending
// whole-line comparison to match GNU `sort -t$'\x1f' -k4,4nr`.
func SortProfilesDesc(profiles []Profile) []Profile {
	out := slices.Clone(profiles)
	slices.SortFunc(out, func(a, b Profile) int {
		if a.Order != b.Order {
			return cmp.Compare(b.Order, a.Order)
		}
		return strings.Compare(formatProfileLine(a), formatProfileLine(b))
	})
	return out
}

// FormatProfilesKey formats sorted profiles in the exact \x1f-delimited layout
// used for UKI cache key computation.
func FormatProfilesKey(profiles []Profile) string {
	var b strings.Builder
	for i, p := range profiles {
		if i > 0 {
			b.WriteByte('\n')
		}
		b.WriteString(formatProfileLine(p))
	}
	return b.String()
}

var (
	ukiAssignRe = regexp.MustCompile(`^[^#=]*=(.*)$`)
	absPathRe   = regexp.MustCompile(`/[^ \t\r\n\v\f]*`)
)

// UKIInputs collects the deterministic fingerprint inputs read by ukify beyond
// the image manifest and profiles: hardware IDs for the architecture, uki.conf,
// and every absolute file or directory referenced in uki.conf.
func UKIInputs(ukiConfig, hwidsRoot, efiArch string) ([]byte, error) {
	var buf bytes.Buffer
	hwidsDir := filepath.Join(hwidsRoot, efiArch)
	if IsDir(hwidsDir) {
		lines, err := hashDirFollowSymlinks(hwidsDir)
		if err != nil {
			return nil, err
		}
		for _, l := range lines {
			buf.WriteString(l)
			buf.WriteByte('\n')
		}
	}

	raw, err := os.ReadFile(ukiConfig)
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return buf.Bytes(), nil
		}
		return nil, err
	}
	buf.Write(raw)

	for line := range strings.Lines(string(raw)) {
		line = strings.TrimRight(line, "\r\n")
		m := ukiAssignRe.FindStringSubmatch(line)
		if m == nil {
			continue
		}
		for _, p := range absPathRe.FindAllString(m[1], -1) {
			info, err := os.Stat(p)
			if err != nil {
				continue
			}
			if info.Mode().IsRegular() {
				sum, err := SHA256File(p)
				if err != nil {
					return nil, err
				}
				fmt.Fprintf(&buf, "%s  %s\n", sum, p)
			} else if info.IsDir() {
				lines, err := hashDirFollowSymlinks(p)
				if err != nil {
					return nil, err
				}
				for _, l := range lines {
					buf.WriteString(l)
					buf.WriteByte('\n')
				}
			}
		}
	}
	return buf.Bytes(), nil
}

// hashDirFollowSymlinks hashes all regular files reachable under root following
// symlinks (matching `find -L root -type f -exec sha256sum {} + | sort`).
func hashDirFollowSymlinks(root string) ([]string, error) {
	var lines []string
	var walk func(dir string, seen map[string]bool) error
	walk = func(dir string, seen map[string]bool) error {
		realDir, err := filepath.EvalSymlinks(dir)
		if err != nil {
			return nil
		}
		if seen[realDir] {
			return nil
		}
		nextSeen := make(map[string]bool, len(seen)+1)
		for k, v := range seen {
			nextSeen[k] = v
		}
		nextSeen[realDir] = true

		entries, err := os.ReadDir(dir)
		if err != nil {
			if errors.Is(err, fs.ErrPermission) || errors.Is(err, fs.ErrNotExist) {
				return nil
			}
			return err
		}
		for _, e := range entries {
			p := filepath.Join(dir, e.Name())
			info, err := os.Stat(p)
			if err != nil {
				continue
			}
			if info.IsDir() {
				if err := walk(p, nextSeen); err != nil {
					return err
				}
			} else if info.Mode().IsRegular() {
				sum, err := SHA256File(p)
				if err != nil {
					return err
				}
				lines = append(lines, fmt.Sprintf("%s  %s", sum, p))
			}
		}
		return nil
	}
	if err := walk(root, nil); err != nil {
		return nil, err
	}
	slices.Sort(lines)
	return lines, nil
}

// UKICacheKey computes the 64-char hex SHA-256 key identifying a published UKI.
func UKICacheKey(signing string, manifestBytes []byte, sortedProfiles []Profile, ukiInputs []byte) string {
	h := sha256.New()
	fmt.Fprintf(h, "format=%d signing=%s\n", UKIFormat, signing)
	h.Write(manifestBytes)
	h.Write([]byte(FormatProfilesKey(sortedProfiles)))
	h.Write([]byte{'\n'})
	h.Write(ukiInputs)
	return hex.EncodeToString(h.Sum(nil))
}

func formatOSRel(pretty string, order int) string {
	return fmt.Sprintf("NAME=\"Omarchy\"\nID=omarchy\nIMAGE_ID=omarchy\nPRETTY_NAME=\"%s\"\nIMAGE_VERSION=%d\n", pretty, order)
}

func (s *Syncer) buildWorkDir(imgDir string) (string, error) {
	vInfo, err := os.Stat(filepath.Join(imgDir, "vmlinuz"))
	if err != nil {
		return "", err
	}
	iInfo, err := os.Stat(filepath.Join(imgDir, "initramfs.img"))
	if err != nil {
		return "", err
	}
	need := (vInfo.Size()+iInfo.Size())*2 + 64*1024*1024
	if free, err := AvailBytes(s.Runner, "/tmp"); err == nil && free > need {
		if work, err := os.MkdirTemp("/tmp", "omarchy-boot-build.*"); err == nil {
			return work, nil
		}
	}
	tmpBase := filepath.Join(s.Store, "tmp")
	if err := os.MkdirAll(tmpBase, 0o755); err != nil {
		return "", err
	}
	return os.MkdirTemp(tmpBase, "build.*")
}

// reclaimUKISpace removes stale .efi.new and superseded non-default UKIs on $BOOT
// when space is tight. Removes nothing unless reclaiming frees enough space for need.
func (s *Syncer) reclaimUKISpace(need int64, ns string, wanted map[string]bool, curDefaultFile string) error {
	free, err := AvailBytes(s.Runner, s.Boot)
	if err != nil {
		return fmt.Errorf("could not check free space on %s: %w", s.Boot, err)
	}
	if free > need {
		return nil
	}
	linuxDir := filepath.Join(s.Boot, "EFI/Linux")
	newMatches, _ := filepath.Glob(filepath.Join(linuxDir, fmt.Sprintf("omarchy-%s-*.efi.new", ns)))
	efiMatches, _ := filepath.Glob(filepath.Join(linuxDir, fmt.Sprintf("omarchy-%s-*.efi", ns)))

	var stale []string
	var reclaimable int64
	for _, candidate := range append(newMatches, efiMatches...) {
		info, err := os.Stat(candidate)
		if err != nil {
			continue
		}
		base := filepath.Base(candidate)
		isNew := strings.HasSuffix(candidate, ".new")
		if !isNew {
			if s.DeferDefault || wanted[base] || base == curDefaultFile {
				continue
			}
		}
		stale = append(stale, candidate)
		reclaimable += info.Size()
	}
	if free+reclaimable <= need {
		return nil
	}
	for _, candidate := range stale {
		base := filepath.Base(candidate)
		if err := os.Remove(candidate); err != nil {
			if errors.Is(err, os.ErrNotExist) {
				continue
			}
			return fmt.Errorf("could not remove %s: %w", candidate, err)
		}
		if !strings.HasSuffix(candidate, ".new") {
			keyPath := filepath.Join(s.Store, "published", base+".key")
			if err := os.Remove(keyPath); err != nil && !errors.Is(err, os.ErrNotExist) {
				return fmt.Errorf("could not remove %s: %w", keyPath, err)
			}
		}
		s.log("removed %s", base)
		if err := syncPath(linuxDir); err != nil {
			return fmt.Errorf("could not sync %s: %w", linuxDir, err)
		}
		free, err = AvailBytes(s.Runner, s.Boot)
		if err != nil {
			return fmt.Errorf("could not check free space on %s: %w", s.Boot, err)
		}
		if free > need {
			return nil
		}
	}
	return nil
}

func (s *Syncer) buildUKI(image string, sortedProfiles []Profile, out string, ns string, wanted map[string]bool, curDefaultFile string) error {
	dir := s.imageDir(image)
	kver, err := s.imageGet(image, "KVER")
	if err != nil {
		return err
	}
	work, err := s.buildWorkDir(dir)
	if err != nil {
		return err
	}
	defer os.RemoveAll(work)

	emptyConf := filepath.Join(work, "empty.conf")
	if err := os.WriteFile(emptyConf, nil, 0o644); err != nil {
		return err
	}

	args := []string{
		"build",
		"--linux=" + filepath.Join(dir, "vmlinuz"),
		"--initrd=" + filepath.Join(dir, "initramfs.img"),
		"--uname=" + kver,
	}
	if f, err := os.Open(s.UKIConfig); err == nil {
		f.Close()
		args = append(args, "--config="+s.UKIConfig)
	} else if errors.Is(err, os.ErrNotExist) {
		args = append(args, "--config="+emptyConf)
	} else {
		return fmt.Errorf("could not read %s: %w", s.UKIConfig, err)
	}

	n := 0
	for _, p := range sortedProfiles {
		if p.ID == "" {
			continue
		}
		n++
		var profBuf strings.Builder
		fmt.Fprintf(&profBuf, "ID=%s\n", p.ID)
		if p.Title != "" {
			fmt.Fprintf(&profBuf, "TITLE=%s\n", p.Title)
		}
		profFile := filepath.Join(work, fmt.Sprintf("profile-%d", n))
		osrelFile := filepath.Join(work, fmt.Sprintf("osrel-%d", n))
		cmdFile := filepath.Join(work, fmt.Sprintf("cmdline-%d", n))
		if err := os.WriteFile(profFile, []byte(profBuf.String()), 0o644); err != nil {
			return err
		}
		if err := os.WriteFile(osrelFile, []byte(formatOSRel(p.Pretty, p.Order)), 0o644); err != nil {
			return err
		}
		if err := os.WriteFile(cmdFile, []byte(p.Cmdline), 0o644); err != nil {
			return err
		}

		if n == 1 {
			args = append(args, "--profile=@"+profFile, "--os-release=@"+osrelFile, "--cmdline=@"+cmdFile)
		} else {
			profEFI := filepath.Join(work, fmt.Sprintf("profile-%d.efi", n))
			res := s.Runner.Run("ukify", "build", "--config="+emptyConf,
				"--profile=@"+profFile, "--os-release=@"+osrelFile, "--cmdline=@"+cmdFile, "--output="+profEFI)
			if res.Err != nil {
				return fmt.Errorf("ukify could not build profile %s for %s: %s", p.ID, image, strings.TrimSpace(res.Stderr))
			}
			args = append(args, "--join-profile="+profEFI)
		}
	}

	signing, err := s.stateGet("signing")
	if err != nil {
		return err
	}
	if signing == "required" {
		key := filepath.Join(s.Store, "keys/db.key")
		cert := filepath.Join(s.Store, "keys/db.crt")
		if !IsRegularFile(key) || !IsRegularFile(cert) {
			return fmt.Errorf("signing is required but %s/keys has no key; keeping the published images", s.Store)
		}
		args = append(args,
			"--signtool=systemd-sbsign",
			"--no-sign-kernel",
			"--secureboot-private-key="+key,
			"--secureboot-certificate="+cert,
		)
	}

	ukiOut := filepath.Join(work, "uki.efi")
	args = append(args, "--output="+ukiOut)
	if res := s.Runner.Run("ukify", args...); res.Err != nil {
		if detail := strings.TrimSpace(res.Stderr); detail != "" {
			return fmt.Errorf("ukify could not build %s: %s", image, detail)
		}
		return fmt.Errorf("ukify could not build %s", image)
	}
	ukiInfo, err := os.Stat(ukiOut)
	if err != nil || ukiInfo.Size() == 0 {
		return fmt.Errorf("ukify wrote no image for %s", image)
	}

	staged := out + ".new"
	if err := os.Remove(staged); err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	free, err := AvailBytes(s.Runner, s.Boot)
	if err != nil {
		return fmt.Errorf("could not check free space on %s: %w", s.Boot, err)
	}
	need := ukiInfo.Size() + 8*1024*1024
	if free <= need {
		if err := s.reclaimUKISpace(need, ns, wanted, curDefaultFile); err != nil {
			return err
		}
		free, err = AvailBytes(s.Runner, s.Boot)
		if err != nil {
			return fmt.Errorf("could not check free space on %s: %w", s.Boot, err)
		}
	}
	if free <= need {
		return fmt.Errorf("%s has %d MB free, %d MB needed; keeping the published images",
			s.Boot, free/(1024*1024), need/(1024*1024))
	}

	if err := CopyFile(ukiOut, out, 0o644); err != nil {
		return err
	}
	return nil
}

// --- Secure Boot Type 1 publishing --------------------------------------------

func (s *Syncer) verifyCACert() bool {
	if s.caVerified {
		return true
	}
	if VerifyCACertPEM(s.CAPEM, s.CASHA256) {
		s.caVerified = true
		return true
	}
	return false
}

func (s *Syncer) verifySignedEFI(file string) (bool, error) {
	if !CmdPresent(s.Runner, "sbverify") {
		return false, errors.New("sbsigntools is required to verify Secure Boot binaries (sbverify not found)")
	}
	if !FileNonEmpty(file) {
		return false, nil
	}
	if !s.verifyCACert() {
		return false, nil
	}
	if certRes := s.Runner.Run("sbverify", "--cert", s.CAPEM, file); certRes.Err != nil || certRes.ExitCode != 0 {
		return false, nil
	}
	list := s.Runner.Run("sbverify", "--list", file)
	if list.Err != nil || list.ExitCode != 0 {
		return false, nil
	}
	for line := range strings.Lines(list.Stdout) {
		if strings.TrimRight(line, "\r\n") == "signature 2" {
			return false, nil
		}
	}
	return true, nil
}

func (s *Syncer) installESPFile(src, dst string) error {
	dir := filepath.Dir(dst)
	if err := os.MkdirAll(dir, 0o755); err != nil {
		return err
	}
	if FilesEqual(src, dst) {
		return nil
	}
	info, err := os.Stat(src)
	if err != nil {
		return err
	}
	free, err := AvailBytes(s.Runner, dir)
	if err != nil {
		return err
	}
	need := info.Size() + 8*1024*1024
	if free <= need {
		return fmt.Errorf("%s has %d MB free, %d MB needed; keeping the published images",
			dir, free/(1024*1024), need/(1024*1024))
	}
	return CopyFile(src, dst, 0o644)
}

var fallbackOursRe = regexp.MustCompile(`systemd-boot|[Ll]imine`)

func (s *Syncer) fallbackOurs(path string) bool {
	if s.Boot != s.ESP || FileExists(filepath.Join(s.ESP, "EFI/Microsoft")) {
		return false
	}
	if !IsRegularFile(path) {
		return true
	}
	return FileContainsPattern(path, fallbackOursRe)
}

func (s *Syncer) signedLoaderNeededBytes() int64 {
	info, err := os.Stat(s.SignedLoader)
	if err != nil {
		return 0
	}
	var need int64
	if !FilesEqual(s.SignedLoader, filepath.Join(s.ESP, "EFI/systemd", s.LoaderName)) {
		need += info.Size()
	}
	fb := filepath.Join(s.ESP, "EFI/BOOT", s.FallbackName)
	if s.fallbackOurs(fb) && !FilesEqual(s.SignedLoader, fb) {
		need += info.Size()
	}
	return need
}

func (s *Syncer) syncSignedLoader() error {
	ok, err := s.verifySignedEFI(s.SignedLoader)
	if err != nil {
		return err
	}
	if !ok {
		return fmt.Errorf("signed systemd-boot loader is missing or not trusted by %s (%s)", s.CAPEM, s.SignedLoader)
	}
	if err := s.installESPFile(s.SignedLoader, filepath.Join(s.ESP, "EFI/systemd", s.LoaderName)); err != nil {
		return err
	}
	fb := filepath.Join(s.ESP, "EFI/BOOT", s.FallbackName)
	if s.fallbackOurs(fb) {
		if err := s.installESPFile(s.SignedLoader, fb); err != nil {
			return err
		}
	}
	return nil
}

func (s *Syncer) setLoaderDirective(key, directive string) error {
	conf := filepath.Join(s.ESP, "loader/loader.conf")
	var buf bytes.Buffer
	raw, err := os.ReadFile(conf)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	if err == nil {
		for line := range strings.Lines(loaderLineEndings.Replace(string(raw))) {
			fields := splitLoaderFields(line)
			if len(fields) > 0 && !strings.HasPrefix(fields[0], "#") && fields[0] == key {
				continue
			}
			buf.WriteString(strings.TrimSuffix(line, "\n"))
			buf.WriteByte('\n')
		}
	}
	buf.WriteString(directive)
	buf.WriteByte('\n')
	_, err = WriteFileAtomicIfChanged(conf, buf.Bytes(), 0o644)
	return err
}

func (s *Syncer) setLoaderEditorNo() error {
	if s.DeferDefault {
		return nil
	}
	return s.setLoaderDirective("editor", "editor no")
}

// isManagedType1Conf reports whether base is a Type 1 boot entry config managed
// by omarchy for ns, or a staging temp file created by WriteFileAtomic
// (.conf.new.<random>) or legacy Bash (.conf.new). Administrator-saved files
// like .conf.bak, .conf.disabled, or timestamped backups (.conf.20261230120000)
// return false.
func isManagedType1Conf(ns, base string) bool {
	rest, ok := strings.CutPrefix(base, "omarchy-"+ns+"-")
	if !ok {
		return false
	}
	if strings.HasSuffix(rest, ".conf") {
		return len(rest) > len(".conf")
	}
	if strings.HasSuffix(rest, ".conf.new") {
		return len(rest) > len(".conf.new")
	}
	idx := strings.LastIndex(rest, ".conf.new.")
	return idx > 0 && digitsRe.MatchString(rest[idx+len(".conf.new."):])
}

// cleanupType1Artifacts removes Type 1 entry configs (and staging temp files)
// and image directories for ns that are not present in wantedConf / wantedImg.
func (s *Syncer) cleanupType1Artifacts(ns string, wantedConf, wantedImg map[string]bool, logDirRemoval, removeEmptyRoot bool) {
	entriesDir := filepath.Join(s.Boot, "loader/entries")
	if entries, err := os.ReadDir(entriesDir); err == nil {
		for _, e := range entries {
			base := e.Name()
			if !wantedConf[base] && isManagedType1Conf(ns, base) {
				if err := os.Remove(filepath.Join(entriesDir, base)); err == nil {
					s.log("removed %s", base)
				}
			}
		}
	}
	imgRoot := filepath.Join(s.Boot, "omarchy-"+ns)
	if dirEntries, err := os.ReadDir(imgRoot); err == nil {
		for _, e := range dirEntries {
			if !wantedImg[e.Name()] {
				_ = os.RemoveAll(filepath.Join(imgRoot, e.Name()))
				if logDirRemoval {
					s.log("removed Type 1 directory %s", e.Name())
				}
			}
		}
		if removeEmptyRoot {
			_ = os.Remove(imgRoot)
		}
	}
}

func type1ConfName(ns, image, pid string) string {
	if pid == "omarchy" {
		return fmt.Sprintf("omarchy-%s-%s.conf", ns, image)
	}
	return fmt.Sprintf("omarchy-%s-%s-%s.conf", ns, image, pid)
}

func type1ConfImageDir(ns, confPath string) string {
	raw, err := os.ReadFile(confPath)
	if err != nil {
		return ""
	}
	re := regexp.MustCompile(`^linux[ \t]+/omarchy-` + regexp.QuoteMeta(ns) + `/([^/]+)/vmlinuz$`)
	for line := range strings.Lines(string(raw)) {
		line = strings.TrimRight(line, "\r\n")
		if m := re.FindStringSubmatch(line); m != nil {
			return m[1]
		}
	}
	return ""
}

func dirSize(root string) int64 {
	var total int64
	_ = filepath.WalkDir(root, func(_ string, d fs.DirEntry, err error) error {
		if err != nil || d.IsDir() {
			return nil
		}
		if info, err := d.Info(); err == nil && info.Mode().IsRegular() {
			total += info.Size()
		}
		return nil
	})
	return total
}

func (s *Syncer) type1ProtectedDir(ns, conf string) string {
	if !strings.HasPrefix(conf, "omarchy-"+ns+"-") || !strings.HasSuffix(conf, ".conf") {
		return ""
	}
	return type1ConfImageDir(ns, filepath.Join(s.Boot, "loader/entries", conf))
}

func (s *Syncer) removeType1ConfsForDir(ns, dirName string) error {
	entriesDir := filepath.Join(s.Boot, "loader/entries")
	entries, err := os.ReadDir(entriesDir)
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return nil
		}
		return fmt.Errorf("could not read %s: %w", entriesDir, err)
	}
	removed := false
	for _, e := range entries {
		base := e.Name()
		if !isManagedType1Conf(ns, base) {
			continue
		}
		confPath := filepath.Join(entriesDir, base)
		if type1ConfImageDir(ns, confPath) != dirName {
			continue
		}
		if err := os.Remove(confPath); err != nil {
			if errors.Is(err, os.ErrNotExist) {
				continue
			}
			return fmt.Errorf("could not remove %s: %w", confPath, err)
		}
		s.log("removed %s", base)
		removed = true
	}
	if removed {
		if err := syncPath(entriesDir); err != nil {
			return fmt.Errorf("could not sync %s: %w", entriesDir, err)
		}
	}
	return nil
}

// reclaimType1Space removes stale staging files and superseded non-default
// Type 1 directories (after removing referencing entries) on $BOOT when space
// is tight. Removes nothing unless reclaiming frees enough space for need.
func (s *Syncer) reclaimType1Space(need int64, ns string, wantedImg map[string]bool, curDefaultDir string) error {
	free, err := AvailBytes(s.Runner, s.Boot)
	if err != nil {
		return fmt.Errorf("could not check free space on %s: %w", s.Boot, err)
	}
	if free > need {
		return nil
	}
	imgRoot := filepath.Join(s.Boot, "omarchy-"+ns)
	dirEntries, err := os.ReadDir(imgRoot)
	if err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return nil
		}
		return fmt.Errorf("could not read %s: %w", imgRoot, err)
	}

	allowDirReclaim := !s.DeferDefault && s.ModeOverride == ""
	var staleNew []string
	var staleDirs []string
	var reclaimable int64
	for _, e := range dirEntries {
		name := e.Name()
		target := filepath.Join(imgRoot, name)
		if allowDirReclaim && !wantedImg[name] && name != curDefaultDir {
			staleDirs = append(staleDirs, name)
			reclaimable += dirSize(target)
			continue
		}
		if !e.IsDir() {
			continue
		}
		matches, _ := filepath.Glob(filepath.Join(target, "*.new"))
		for _, f := range matches {
			if info, err := os.Stat(f); err == nil && info.Mode().IsRegular() {
				staleNew = append(staleNew, f)
				reclaimable += info.Size()
			}
		}
	}
	if free+reclaimable <= need {
		return nil
	}

	for _, f := range staleNew {
		if err := os.Remove(f); err != nil {
			if errors.Is(err, os.ErrNotExist) {
				continue
			}
			return fmt.Errorf("could not remove %s: %w", f, err)
		}
		s.log("removed %s", filepath.Base(f))
		if err := syncPath(filepath.Dir(f)); err != nil {
			return fmt.Errorf("could not sync %s: %w", filepath.Dir(f), err)
		}
		free, err = AvailBytes(s.Runner, s.Boot)
		if err != nil {
			return fmt.Errorf("could not check free space on %s: %w", s.Boot, err)
		}
		if free > need {
			return nil
		}
	}

	for _, dirName := range staleDirs {
		if err := s.removeType1ConfsForDir(ns, dirName); err != nil {
			return err
		}
		target := filepath.Join(imgRoot, dirName)
		if err := os.RemoveAll(target); err != nil {
			return fmt.Errorf("could not remove %s: %w", target, err)
		}
		s.log("removed Type 1 directory %s", dirName)
		if err := syncPath(imgRoot); err != nil {
			return fmt.Errorf("could not sync %s: %w", imgRoot, err)
		}
		free, err = AvailBytes(s.Runner, s.Boot)
		if err != nil {
			return fmt.Errorf("could not check free space on %s: %w", s.Boot, err)
		}
		if free > need {
			return nil
		}
	}
	return nil
}

func (s *Syncer) publishType1Image(ns, image string, keepImgs map[string]bool, curDefaultDir string) error {
	srcDir := s.imageDir(image)
	dstDir := filepath.Join(s.Boot, "omarchy-"+ns, image)
	srcVmlinuz := s.imageSignedVmlinuz(image)
	dstVmlinuz := filepath.Join(dstDir, "vmlinuz")
	srcInitrd := filepath.Join(srcDir, "initramfs.img")
	dstInitrd := filepath.Join(dstDir, "initramfs.img")

	copyVmlinuz := !FilesEqual(srcVmlinuz, dstVmlinuz)
	copyInitrd := !FilesEqual(srcInitrd, dstInitrd)
	if !copyVmlinuz && !copyInitrd {
		return nil
	}

	var totalBytes int64
	if copyVmlinuz {
		info, err := os.Stat(srcVmlinuz)
		if err != nil {
			return err
		}
		totalBytes += info.Size()
	}
	if copyInitrd {
		info, err := os.Stat(srcInitrd)
		if err != nil {
			return err
		}
		totalBytes += info.Size()
	}

	need := totalBytes + 8*1024*1024
	free, err := AvailBytes(s.Runner, s.Boot)
	if err != nil {
		return fmt.Errorf("could not check free space on %s: %w", s.Boot, err)
	}
	if free <= need {
		if err := s.reclaimType1Space(need, ns, keepImgs, curDefaultDir); err != nil {
			return err
		}
		free, err = AvailBytes(s.Runner, s.Boot)
		if err != nil {
			return fmt.Errorf("could not check free space on %s: %w", s.Boot, err)
		}
	}
	if free <= need {
		return fmt.Errorf("%s has %d MB free, %d MB needed; keeping the published images",
			s.Boot, free/(1024*1024), need/(1024*1024))
	}

	dirExisted := FileExists(dstDir)
	vmlinuzExisted := FileExists(dstVmlinuz)
	wroteVmlinuz := false
	cleanup := func() {
		if !dirExisted {
			_ = os.RemoveAll(dstDir)
		} else if wroteVmlinuz && !vmlinuzExisted {
			_ = os.Remove(dstVmlinuz)
		}
	}

	if copyVmlinuz {
		if err := s.installESPFile(srcVmlinuz, dstVmlinuz); err != nil {
			cleanup()
			return err
		}
		wroteVmlinuz = true
	}
	if copyInitrd {
		if err := s.installESPFile(srcInitrd, dstInitrd); err != nil {
			cleanup()
			return err
		}
	}
	return nil
}

func (s *Syncer) publishType1Conf(ns, image, pid, title, kver, cmdline string) error {
	name := type1ConfName(ns, image, pid)
	conf := filepath.Join(s.Boot, "loader/entries", name)
	content := fmt.Sprintf("title   %s\nversion %s\nlinux   /omarchy-%s/%s/vmlinuz\ninitrd  /omarchy-%s/%s/initramfs.img\noptions %s\n",
		title, kver, ns, image, ns, image, cmdline)
	changed, err := WriteFileAtomicIfChanged(conf, []byte(content), 0o644)
	if err != nil {
		return err
	}
	if changed {
		s.log("wrote Type 1 entry %s", name)
	}
	return nil
}

func dirHasKernelModule(dir string) bool {
	entries, err := os.ReadDir(dir)
	if err != nil {
		return false
	}
	for _, e := range entries {
		if e.IsDir() {
			if dirHasKernelModule(filepath.Join(dir, e.Name())) {
				return true
			}
			continue
		}
		name := e.Name()
		if e.Type().IsRegular() && (strings.HasSuffix(name, ".ko") || strings.Contains(name, ".ko.")) {
			if info, err := e.Info(); err == nil && info.Size() > 0 {
				return true
			}
		}
	}
	return false
}

func hasCompleteKernelModules(dir string) bool {
	return IsRegularFile(filepath.Join(dir, "modules.builtin")) &&
		FileNonEmpty(filepath.Join(dir, "modules.dep")) &&
		FileNonEmpty(filepath.Join(dir, "modules.dep.bin")) &&
		dirHasKernelModule(filepath.Join(dir, "kernel"))
}

func (s *Syncer) retainKernelModules(kver string) (bool, error) {
	if !filepath.IsLocal(kver) || kver == "." || filepath.Base(kver) != kver {
		return false, nil
	}
	modules := filepath.Join(s.LiveRoot(), "usr/lib/modules")
	stash := filepath.Join(modules, ".omarchy-previous", kver)
	if hasCompleteKernelModules(filepath.Join(modules, kver)) || hasCompleteKernelModules(stash) {
		return true, nil
	}

	// tmpfiles can empty .old before the next boot runs linux-modules-cleanup.
	old := filepath.Join(modules, ".old", kver)
	if IsSymlink(old) || !hasCompleteKernelModules(old) {
		return false, nil
	}
	if err := os.MkdirAll(filepath.Dir(stash), 0o755); err != nil {
		return false, fmt.Errorf("could not retain previous kernel modules for %s: %w", kver, err)
	}
	if err := os.RemoveAll(stash); err != nil {
		return false, fmt.Errorf("could not retain previous kernel modules for %s: %w", kver, err)
	}
	if err := os.Rename(old, stash); err != nil {
		return false, fmt.Errorf("could not retain previous kernel modules for %s: %w", kver, err)
	}
	return hasCompleteKernelModules(stash), nil
}

func (s *Syncer) renderSecureBootEntries(ns, preferred string, restoring bool, profiles map[string][]Profile) error {
	live := s.currentImage(preferred)
	if live == "" || !IsDir(s.imageDir(live)) {
		return fmt.Errorf("no boot image stored for %s; run omarchy-boot-rebuild", preferred)
	}
	liveVmlinuz := s.imageSignedVmlinuz(live)
	ok, err := s.verifySignedEFI(liveVmlinuz)
	if err != nil {
		return err
	}
	if !ok {
		return fmt.Errorf("refusing to publish unsigned kernel %s while Secure Boot is enabled", liveVmlinuz)
	}
	verified := map[string]bool{live: true}
	isSigned := func(image string) (bool, error) {
		if v, seen := verified[image]; seen {
			return v, nil
		}
		v, err := s.verifySignedEFI(s.imageSignedVmlinuz(image))
		if err != nil {
			return false, err
		}
		verified[image] = v
		return v, nil
	}

	ok, err = s.verifySignedEFI(s.SignedLoader)
	if err != nil {
		return err
	}
	if !ok {
		return fmt.Errorf("signed systemd-boot loader is missing or not trusted by %s (%s)", s.CAPEM, s.SignedLoader)
	}
	// Publish preferred live image first so loader.conf moves onto it before
	// secondary kernels or fallback entries reclaim space on tight ESPs.
	otherImages := make([]string, 0, len(profiles))
	for img := range profiles {
		if img != live {
			otherImages = append(otherImages, img)
		}
	}
	slices.Sort(otherImages)
	candidateImgs := make([]string, 0, len(profiles))
	if len(profiles[live]) > 0 {
		candidateImgs = append(candidateImgs, live)
	}
	candidateImgs = append(candidateImgs, otherImages...)

	images := make([]string, 0, len(candidateImgs))
	for _, image := range candidateImgs {
		signed, err := isSigned(image)
		if err != nil {
			return err
		}
		if !signed {
			if restoring {
				for _, p := range profiles[image] {
					if p.ID == "omarchy-restore" || p.ID == "omarchy-restored" {
						return fmt.Errorf("refusing to publish unsigned restore image %s while Secure Boot is enabled", image)
					}
				}
			}
			continue
		}
		images = append(images, image)
	}

	// Determine fallback signed kernel up front so reclamation keeps it protected.
	// Prefer a distinct kernel version over an older build of the live version,
	// and only offer a fallback whose kernel modules are still present on root.
	lastPub, err := s.stateGet("last_signed_" + preferred)
	if err != nil {
		return err
	}
	previous := s.previousImage(preferred)
	liveKver, err := s.imageGet(live, "KVER")
	if err != nil {
		return err
	}
	readCandKver := func(img string) (string, error) {
		if img == "" || img == live || !IsDir(s.imageDir(img)) {
			return "", nil
		}
		kver, err := s.imageGet(img, "KVER")
		if err != nil && !errors.Is(err, os.ErrNotExist) {
			return "", err
		}
		return kver, nil
	}
	lastKver, err := readCandKver(lastPub)
	if err != nil {
		return err
	}
	prevKver, err := readCandKver(previous)
	if err != nil {
		return err
	}
	type prevCandidate struct {
		img  string
		kver string
	}
	candidates := []prevCandidate{{lastPub, lastKver}, {previous, prevKver}}
	if lastKver != "" && lastKver == liveKver && prevKver != "" && prevKver != liveKver {
		candidates = []prevCandidate{{previous, prevKver}, {lastPub, lastKver}}
	}

	nextPrev := ""
	nextPrevKver := ""
	keepPreviousPin := false
	for _, c := range candidates {
		cand, kver := c.img, c.kver
		if kver == "" {
			continue
		}
		hasMods, err := s.retainKernelModules(kver)
		if err != nil {
			return err
		}
		if cand == previous && hasMods {
			keepPreviousPin = true
		}
		if !hasMods {
			continue
		}
		signed, err := isSigned(cand)
		if err != nil {
			return err
		}
		if signed {
			nextPrev = cand
			nextPrevKver = kver
			break
		}
	}

	oneshot := ReadEFIVarString(s.EFIVarsDir, "LoaderEntryOneShot")
	lastBooted := ReadEFIVarString(s.EFIVarsDir, "LoaderEntryLastBooted")
	curDefault := s.loaderDefault()
	if strings.EqualFold(curDefault, "@saved") {
		curDefault = lastBooted
	}
	efiDefault := ReadEFIVarString(s.EFIVarsDir, "LoaderEntryDefault")
	if strings.EqualFold(efiDefault, "@saved") {
		efiDefault = lastBooted
	}
	curDefaultDir := s.type1ProtectedDir(ns, curDefault)

	keepImgs := map[string]bool{}
	for _, img := range images {
		keepImgs[img] = true
	}
	if nextPrev != "" {
		keepImgs[nextPrev] = true
	}
	for _, keepConf := range []string{oneshot, efiDefault} {
		if keepDir := s.type1ProtectedDir(ns, keepConf); keepDir != "" {
			keepImgs[keepDir] = true
		}
	}

	if !s.DeferDefault {
		if s.ESP == s.Boot {
			if need := s.signedLoaderNeededBytes(); need > 0 {
				if err := s.reclaimType1Space(need+8*1024*1024, ns, keepImgs, curDefaultDir); err != nil {
					return err
				}
			}
		}
		if err := s.syncSignedLoader(); err != nil {
			return err
		}
	}

	wantedImg := map[string]bool{}
	wantedConf := map[string]bool{}
	var entries []string
	liveConf := type1ConfName(ns, live, "omarchy")

	for _, image := range images {
		if err := s.publishType1Image(ns, image, keepImgs, curDefaultDir); err != nil {
			return err
		}
		wantedImg[image] = true
		kver, err := s.imageGet(image, "KVER")
		if err != nil {
			return err
		}
		for _, p := range SortProfilesDesc(profiles[image]) {
			if p.ID == "" {
				continue
			}
			confName := type1ConfName(ns, image, p.ID)
			displayTitle := p.Pretty
			if p.Title != "" {
				displayTitle += " (" + p.Title + ")"
			}
			sbCmd := CmdlineWithSecureBoot(p.Cmdline, s.SecureBootSwitches)
			if err := s.publishType1Conf(ns, image, p.ID, displayTitle, kver, sbCmd); err != nil {
				return err
			}
			wantedConf[confName] = true
			entries = append(entries, fmt.Sprintf("%s\t%s\t%s", p.ID, confName, displayTitle))
		}
		if image == live && !s.DeferDefault && wantedConf[liveConf] {
			if err := s.setLoaderEditorNo(); err != nil {
				return err
			}
			if err := s.setLoaderDefault(liveConf); err != nil {
				return err
			}
			curDefault = s.loaderDefault()
			curDefaultDir = s.type1ProtectedDir(ns, curDefault)
		}
	}

	if nextPrev != "" {
		if err := s.publishType1Image(ns, nextPrev, keepImgs, curDefaultDir); err != nil {
			return err
		}
		wantedImg[nextPrev] = true
		prevCmd, err := s.imageGet(nextPrev, "CMDLINE")
		if err != nil {
			return err
		}
		confName := type1ConfName(ns, nextPrev, "previous")
		sbCmd := CmdlineWithSecureBoot(prevCmd, s.SecureBootSwitches)
		if err := s.publishType1Conf(ns, nextPrev, "previous", "Omarchy (previous)", nextPrevKver, sbCmd); err != nil {
			return err
		}
		wantedConf[confName] = true
		entries = append(entries, fmt.Sprintf("omarchy-previous\t%s\tOmarchy (previous — %s)", confName, nextPrevKver))
	}

	if err := s.writeEntries(entries); err != nil {
		return err
	}

	if restoring {
		journal := filepath.Join(s.Store, "restore/journal")
		if err := s.reconcileRestoreOneshot(journal, oneshot, func(v string) bool {
			return strings.Contains(v, "omarchy-restore")
		}); err != nil {
			return err
		}
	}

	if !wantedConf[liveConf] {
		return fmt.Errorf("live boot entry %s was not published", liveConf)
	}
	if err := s.setLoaderEditorNo(); err != nil {
		return err
	}
	if err := s.setLoaderDefault(liveConf); err != nil {
		return err
	}

	if s.ModeOverride == "" {
		if !s.DeferDefault {
			if nextPrev != "" {
				if err := AtomicSymlink("../images/"+nextPrev, filepath.Join(s.Store, "previous", preferred)); err != nil {
					return err
				}
			}
			if err := s.stateSet("last_signed_"+preferred, live); err != nil {
				return err
			}
		}

		confPrefix := fmt.Sprintf("omarchy-%s-", ns)
		for _, keepConf := range []string{oneshot, curDefault} {
			if !strings.HasPrefix(keepConf, confPrefix) || !strings.HasSuffix(keepConf, ".conf") {
				continue
			}
			wantedConf[keepConf] = true
			if keepDir := s.type1ProtectedDir(ns, keepConf); keepDir != "" {
				wantedImg[keepDir] = true
			}
		}

		s.cleanupType1Artifacts(ns, wantedConf, wantedImg, true, false)

		if !s.DeferDefault && nextPrev == "" && previous != "" && !keepPreviousPin {
			prevConf := filepath.Join(s.Boot, "loader/entries", type1ConfName(ns, previous, "previous"))
			if !FileExists(prevConf) {
				_ = os.Remove(filepath.Join(s.Store, "previous", preferred))
			}
		}

		oneshotBase, _, _ := strings.Cut(oneshot, "@")
		curDefaultBase, _, _ := strings.Cut(curDefault, "@")
		linuxDir := filepath.Join(s.Boot, "EFI/Linux")
		for _, pat := range []string{fmt.Sprintf("omarchy-%s-*.efi", ns), fmt.Sprintf("omarchy-%s-*.efi.new", ns)} {
			matches, _ := filepath.Glob(filepath.Join(linuxDir, pat))
			for _, f := range matches {
				base := filepath.Base(f)
				if (oneshotBase != "" && base == oneshotBase) || (curDefaultBase != "" && base == curDefaultBase) {
					continue
				}
				if err := os.Remove(f); err == nil {
					_ = os.Remove(filepath.Join(s.Store, "published", base+".key"))
					s.log("removed %s", base)
				}
			}
		}
		s.gcImages()
	}
	return nil
}
