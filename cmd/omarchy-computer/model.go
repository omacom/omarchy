package main

import (
	"bufio"
	"bytes"
	"context"
	"encoding/json"
	"io"
	"iter"
	"net/http"
	"net/url"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"time"
)

// said is one message of the conversation with a model.
type said struct {
	Role    string `json:"role"`
	Content string `json:"content"`
	image   string // a data: address of a picture that goes with it
}

func (s said) MarshalJSON() ([]byte, error) {
	told := object{"role": s.Role, "content": s.Content}
	if s.image != "" {
		told["content"] = []object{{"type": "text", "text": s.Content}, {"type": "image_url", "image_url": object{"url": s.image}}}
	}
	return json.Marshal(told)
}

// sees is whether the model takes pictures too, as far as its server says.
func (m *model) sees() bool {
	if !m.local {
		return false
	}
	at := *m.at
	at.Path = "/props"
	soon, over := context.WithTimeout(context.Background(), 2*time.Second)
	defer over()
	request, err := http.NewRequestWithContext(soon, "GET", at.String(), nil)
	if err != nil {
		return false
	}
	request.Header.Set("Authorization", "Bearer "+m.key)
	answer, err := modelClient.Do(request)
	if err != nil {
		return false
	}
	defer answer.Body.Close()
	var told struct{ Modalities struct{ Vision bool } }
	json.NewDecoder(answer.Body).Decode(&told)
	return told.Modalities.Vision
}

// How a model that sends messages to itself opens its turn, how it opens the one that is its answer, and what ends it.
const opens, answersTo = "<|start|>assistant", " to=user<|message|>"

var ends = []string{"<|eot|>", "<|eom|>", "<|start|>"}

// model is a streaming chat completion from an OpenAI-compatible server, over one connection kept open between turns.
type model struct {
	at         *url.URL
	name, key  string
	local      bool
	firstMS    int64 // how long the last reply took to begin
	cut        bool  // whether the last reply ran into its length limit, so its last line may be half a step
	think      bool  // whether the next reply is worth thinking over first
	weighs     bool  // whether it has several things to compare first, which any model gets to think about
	thinks     bool  // whether the model is one that does unless its answer is begun for it
	knowsWhich bool
}

func newModel(address, name, key string) (*model, error) {
	at := parsed(strings.TrimRight(address, "/"))
	local := slices.Contains(localHosts, at.Hostname())
	if at.Hostname() == "" || at.Scheme != "https" && !(at.Scheme == "http" && local) {
		return nil, usage("--url is http://127.0.0.1:PORT/v1, or an https address if what the app shows may leave this machine")
	}
	return &model{at: at, name: name, key: key, local: local}, nil
}

const longestSilence = 5 * time.Minute

// modelClient goes nowhere else than it was told to: what it sends is what the page or app shows.
var modelClient = &http.Client{CheckRedirect: func(*http.Request, []*http.Request) error { return http.ErrUseLastResponse }}

// post asks the server for something. The answer ends when stop is called, or where the server says nothing for long.
func (m *model) post(path string, body object) (answer *http.Response, silence *time.Timer, stop func(), err error) {
	ctx, cancel := context.WithCancel(context.Background())
	silence = time.AfterFunc(longestSilence, cancel)
	to := *m.at
	to.Path = path
	request, err := http.NewRequestWithContext(ctx, "POST", to.String(), strings.NewReader(plain(body)))
	if err == nil {
		request.Header.Set("Content-Type", "application/json")
		if m.key != "" {
			request.Header.Set("Authorization", "Bearer "+m.key)
		}
		answer, err = modelClient.Do(request)
	}
	stop = func() {
		silence.Stop()
		if answer != nil {
			answer.Body.Close() // part way, closing tells the server to stop writing
		}
		cancel()
	}
	if err != nil {
		stop()
		return nil, nil, nil, fail("The model at %s did not answer: %v", m.at.Host, err)
	}
	return answer, silence, stop, nil
}

// begun is the conversation as the model reads it, up to where its answer starts, for one that would first think in a
// message to itself and cannot be asked not to. "" where the server or the model does not work that way.
func (m *model) begun(messages []said) string {
	if !m.local || m.think || m.weighs || slices.ContainsFunc(messages, func(s said) bool { return s.image != "" }) || m.knowsWhich && !m.thinks {
		return ""
	}
	var told struct{ Prompt string }
	if answer, _, stop, err := m.post("/apply-template", object{"messages": messages, "chat_template_kwargs": object{"reasoning_effort": "low"}}); err == nil {
		all, _ := io.ReadAll(answer.Body)
		if stop(); answer.StatusCode == http.StatusOK {
			json.Unmarshal(all, &told)
		}
	}
	m.knowsWhich, m.thinks = true, strings.HasSuffix(told.Prompt, opens)
	if !m.thinks {
		return ""
	}
	return told.Prompt + answersTo
}

// chunk is a part of a reply, in either of the two forms it may come in.
type chunk struct {
	Error    any
	Content  string
	Stop     bool
	StopType string `json:"stop_type"`
	Choices  []struct {
		Delta        struct{ Content string }
		FinishReason string `json:"finish_reason"`
	}
}

// lines are the model's reply, each as soon as it is whole. The last has no line break where the reply ended without one.
func (m *model) lines(messages []said) iter.Seq2[string, error] {
	return func(yield func(string, error) bool) {
		asked := time.Now()
		m.firstMS, m.cut = 0, false
		path, body := "/completion", object{}
		if begun := m.begun(messages); begun != "" {
			body = object{"prompt": begun, "stream": true, "temperature": 0, "n_predict": 1200, "cache_prompt": true, "stop": ends}
		} else {
			path, body = m.at.Path+"/chat/completions", object{"model": m.name, "messages": messages, "stream": true}
			if m.local {
				// Some models cannot leave out thinking, only do less of it, and that counts towards the limit too.
				body["temperature"], body["max_tokens"], body["cache_prompt"] = 0, 1200, true
				body["chat_template_kwargs"] = object{"enable_thinking": m.weighs, "reasoning_effort": "low"}
				if m.weighs {
					body["max_tokens"] = 4000
				}
			}
		}
		m.weighs = false
		answer, silence, stop, err := m.post(path, body)
		if err != nil {
			yield("", err)
			return
		}
		defer stop()
		if answer.StatusCode != http.StatusOK {
			why, _ := io.ReadAll(io.LimitReader(answer.Body, 500))
			yield("", fail("The model at %s answered %d: %s", m.at.Host, answer.StatusCode, why))
			return
		}
		pending, ended := "", false
		in := bufio.NewReader(answer.Body)
		for {
			silence.Reset(longestSilence)
			raw, err := in.ReadBytes('\n')
			silence.Stop() // while a step runs, the server's own silence is not counted
			payload, isData := bytes.CutPrefix(bytes.TrimSpace(raw), []byte("data:"))
			payload = bytes.TrimSpace(payload)
			finished := isData && string(payload) == "[DONE]"
			if isData && !finished {
				var part chunk
				if bad := json.Unmarshal(payload, &part); bad != nil {
					yield("", fail("The model's reply broke off: %v", bad))
					return
				}
				if part.Error != nil {
					yield("", fail("The model stopped: %s", plain(part.Error)))
					return
				}
				text := part.Content
				m.cut = m.cut || part.StopType == "limit"
				for _, c := range part.Choices {
					text += c.Delta.Content
					m.cut = m.cut || c.FinishReason == "length"
					ended = ended || c.FinishReason != ""
				}
				if text != "" && m.firstMS == 0 {
					m.firstMS = time.Since(asked).Milliseconds()
				}
				finished = part.Stop
				for pending += text; ; {
					line, rest, whole := strings.Cut(pending, "\n")
					if !whole {
						break
					}
					if pending = rest; !yield(line+"\n", nil) {
						return
					}
				}
			}
			if finished {
				silence.Reset(longestSilence)
				io.Copy(io.Discard, in) // to its end, so the connection is kept
				ended = true
				err = io.EOF
			}
			if err == nil {
				continue
			}
			if err != io.EOF {
				yield("", fail("The model's reply broke off: %v", err))
			} else if !ended { // what came last may be half a step
				yield("", fail("The model's reply broke off"))
			} else if pending != "" {
				yield(pending, nil)
			}
			return
		}
	}
}

// findModel is the model asked for, or the local text model omarchy-local-ai has running.
func findModel(address, name string) (*model, error) {
	ours := os.Getenv("OMARCHY_COMPUTER_URL")
	if address == "" {
		address = ours
	}
	if name == "" {
		name = os.Getenv("OMARCHY_COMPUTER_MODEL")
	}
	if address != "" {
		// The key goes to the server it was set with, not to another one tried once.
		key, a, b := "", parsed(address), parsed(ours)
		if ours == "" || a.Scheme == b.Scheme && a.Host == b.Host {
			key = os.Getenv("OMARCHY_COMPUTER_API_KEY")
		}
		if name == "" {
			name = "default"
		}
		return newModel(address, name, key)
	}
	home := os.Getenv("HOME")
	kept, _ := os.ReadFile(filepath.Join(home, ".local/state/omarchy/agent-local/status.json"))
	var status struct {
		Last   string
		Models map[string]struct {
			Unit, Kind, Endpoint string
			External             bool
		}
	}
	json.Unmarshal(kept, &status)
	var running []string
	for n, m := range status.Models {
		// One added from a server Omarchy doesn't run sees the screen only when it's asked for by name.
		if m.Unit == "active" && (m.Kind == "" || m.Kind == "text") && m.Endpoint != "" && (n == name || name == "" && !m.External) {
			running = append(running, n)
		}
	}
	if running == nil {
		return nil, fail("No local model is running: start one with omarchy-local-ai, or give --url and --model")
	}
	slices.Sort(running)
	if slices.Contains(running, status.Last) {
		running[0] = status.Last
	}
	key, _ := os.ReadFile(filepath.Join(home, ".config/omarchy/agent-local/key"))
	found, err := newModel(status.Models[running[0]].Endpoint, running[0], strings.TrimSpace(string(key)))
	if err == nil && !found.local {
		err = fail("The model omarchy-local-ai lists is not on this machine: give it with --url to use it")
	}
	return found, err
}
