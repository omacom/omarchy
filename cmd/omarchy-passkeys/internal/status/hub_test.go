package status

import (
	"bufio"
	"encoding/json"
	"net"
	"path/filepath"
	"sync"
	"testing"
	"time"
)

func TestHubHelloAlwaysPrecedesPublish(t *testing.T) {
	sock := filepath.Join(t.TempDir(), "status.sock")
	h := NewHub(func(uint32) bool { return true }, func() Snapshot {
		time.Sleep(5 * time.Millisecond)
		return Snapshot{
			Version:     "1.0.0",
			PINSet:      true,
			PINRetries:  8,
			ConfirmSpec: "leftctrl+rightctrl",
			ConfirmKeys: []string{"Left Ctrl", "Right Ctrl"},
		}
	})
	l, err := h.Listen(sock)
	if err != nil {
		t.Fatal(err)
	}
	defer l.Close()

	stop := make(chan struct{})
	var pubWG sync.WaitGroup
	pubWG.Add(1)
	go func() {
		defer pubWG.Done()
		var id uint64
		for {
			select {
			case <-stop:
				return
			default:
			}
			id++
			h.Publish(map[string]any{
				"type": "prompt",
				"prompt": Prompt{
					ID:        id,
					Op:        "sign-in",
					RPID:      "example.com",
					TimeoutMs: 30000,
				},
			})
			time.Sleep(time.Millisecond)
		}
	}()

	const readers = 16
	var wg sync.WaitGroup
	errs := make(chan error, readers)
	for i := 0; i < readers; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			conn, err := net.DialTimeout("unix", sock, 2*time.Second)
			if err != nil {
				errs <- err
				return
			}
			defer conn.Close()
			_ = conn.SetReadDeadline(time.Now().Add(2 * time.Second))
			line, err := bufio.NewReader(conn).ReadBytes('\n')
			if err != nil {
				errs <- err
				return
			}
			var msg struct {
				Type  string   `json:"type"`
				State Snapshot `json:"state"`
			}
			if err := json.Unmarshal(line, &msg); err != nil {
				errs <- err
				return
			}
			if msg.Type != "hello" || msg.State.Version != "1.0.0" {
				errs <- errUnexpectedFirstLine{raw: string(line)}
			}
		}()
	}

	wg.Wait()
	close(stop)
	pubWG.Wait()
	close(errs)
	for err := range errs {
		t.Fatalf("hello ordering failed: %v", err)
	}
}

type errUnexpectedFirstLine struct{ raw string }

func (e errUnexpectedFirstLine) Error() string { return "unexpected first line: " + e.raw }
