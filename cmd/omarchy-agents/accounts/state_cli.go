package accounts

import (
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"time"
)

func printJSON(v any) error {
	b, err := marshalCompact(v)
	if err != nil {
		return err
	}
	_, err = fmt.Println(string(b))
	return err
}

// RunState implements the omarchy-agent-account-state CLI.
func RunState(argv []string) int {
	if len(argv) == 0 {
		fmt.Fprintln(os.Stderr, "The account registry behind `omarchy agent account`.")
		return 1
	}
	command, args := argv[0], argv[1:]
	if err := dispatchState(command, args); err != nil {
		fmt.Fprintln(os.Stderr, err)
		return 1
	}
	return 0
}

func dispatchState(command string, args []string) error {
	switch command {
	case "registry":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		return printJSON(buildSummary(provider, loadRegistry(provider)))

	case "list":
		list := providerOrder
		if len(args) > 0 {
			provider, err := providerArg(args)
			if err != nil {
				return err
			}
			list = []string{provider}
		}
		out := make([]providerSummary, 0, len(list))
		for _, p := range list {
			out = append(out, buildSummary(p, loadRegistry(p)))
		}
		return printJSON(out)

	case "home":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		raw := readJSONMap(registryPath(provider))
		if len(raw) == 0 {
			return nil
		}
		reg := normalizeRegistry(provider, raw)
		a := activeAccount(reg)
		if provider == "agy" {
			return nil
		}
		if providers[provider].Seated {
			if a.ID != reg.seatedID() {
				fmt.Println(storeHome(provider, a))
			}
		} else if !a.Primary {
			fmt.Println(accountHome(provider, a))
		}
		return nil

	case "homes":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		reg := loadRegistry(provider)
		for _, a := range reg.Accounts {
			act := "0"
			if a.ID == reg.Active {
				act = "1"
			}
			prim := "0"
			if a.Primary {
				prim = "1"
			}
			fmt.Printf("%s\t%s\t%s\t%s\n", a.ID, loginHome(provider, reg, a), act, prim)
		}
		return nil

	case "desktop":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		target := ""
		if len(args) > 1 {
			target = args[1]
		}
		info, err := desktopInfo(provider, target)
		if err != nil {
			return err
		}
		return printJSON(info)

	case "refresh":
		list := providerOrder
		if len(args) > 0 {
			provider, err := providerArg(args)
			if err != nil {
				return err
			}
			list = []string{provider}
		}
		for _, p := range list {
			if pathExists(registryPath(p)) || isDir(filepath.Join(accountsRoot(), p)) {
				if err := refreshProvider(p); err != nil {
					return err
				}
			}
		}
		return nil

	case "begin":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		label := ""
		if len(args) > 1 {
			label = args[1]
		}
		owner := 0
		if len(args) > 2 {
			owner, err = strconv.Atoi(args[2])
			if err != nil {
				return accountErr("invalid owner pid: %s", args[2])
			}
		}
		home, err := beginLogin(provider, label, owner)
		if err != nil {
			return err
		}
		fmt.Println(home)
		return nil

	case "recover":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		return printJSON(recoverProvider(provider))

	case "register":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		if len(args) < 3 {
			return accountErr("register <provider> <label> <pending-home>")
		}
		entry, err := registerAccount(provider, args[1], args[2])
		if err != nil {
			return err
		}
		return printJSON(entry)

	case "use":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		target := "next"
		if len(args) > 1 {
			target = args[1]
		}
		prev, acc, followed, err := useAccount(provider, target)
		if err != nil {
			return err
		}
		out := map[string]any{
			"previous": prev,
			"active":   acc,
			"seated":   followed.Seated,
			"moved":    followed.Moved,
			"holders":  followed.Holders,
		}
		if providers[provider].Seated {
			out["running"] = followed.Running
			if followed.Staying != nil {
				out["staying"] = *followed.Staying
			}
		}
		return printJSON(out)

	case "relogin":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		if len(args) < 3 {
			return accountErr("relogin <provider> <account> <pending-home>")
		}
		entry, err := reloginAccount(provider, args[1], args[2])
		if err != nil {
			return err
		}
		return printJSON(entry)

	case "remove":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		if len(args) < 2 {
			return accountErr("remove <provider> <account>")
		}
		entry, err := removeAccount(provider, args[1])
		if err != nil {
			return err
		}
		return printJSON(entry)

	case "launch-mode":
		if len(args) != 2 || args[0] == "" || (args[1] != "cli" && args[1] != "gui") {
			return accountErr("launch-mode <key> <cli|gui>")
		}
		mode, _ := json.Marshal(args[1])
		return updateLaunchModes(nil, []orderedEntry{{key: args[0], val: mode}})

	case "rename":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		if len(args) < 3 {
			return accountErr("rename <provider> <account> <label>")
		}
		entry, err := renameAccount(provider, args[1], strings.Join(args[2:], " "))
		if err != nil {
			return err
		}
		return printJSON(entry)

	case "threshold":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		if len(args) < 2 {
			return accountErr("threshold <provider> <percent>")
		}
		return setThreshold(provider, args[1])

	case "link":
		provider, err := providerArg(args)
		if err != nil {
			return err
		}
		if len(args) < 2 {
			return accountErr("link <provider> <home>")
		}
		return linkShared(provider, args[1])

	case "alert":
		list := providerOrder
		if len(args) > 0 {
			provider, err := providerArg(args)
			if err != nil {
				return err
			}
			list = []string{provider}
		}
		for _, p := range list {
			if pathExists(registryPath(p)) {
				if err := runAlert(p, time.Now().UTC()); err != nil {
					return err
				}
			}
		}
		return nil

	default:
		return accountErr("Unknown command: %s", command)
	}
}
