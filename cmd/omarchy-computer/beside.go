package main

import (
	"fmt"
	"strings"
	"time"
	"unicode/utf8"
)

const mostBeside = 6

// beside is the text of several pages, each loaded in a tab of its own at the same time as the others, with the current tab
// left as it is.
func (t *tab) beside(addresses []string, limit int) (*result, error) {
	type loading struct {
		*tab
		mark int
	}
	var all []loading
	defer func() {
		for _, one := range all {
			t.call("Target.closeTarget", object{"targetId": one.target.ID}, way{})
		}
	}()
	for _, address := range addresses {
		made, err := t.newTab(true)
		if err != nil {
			return nil, err
		}
		one, err := t.attach(made)
		if err != nil {
			return nil, err
		}
		all = append(all, loading{one, len(t.events)})
		one.set("Page.navigate", object{"url": address})
	}
	var said []string
	for i, one := range all {
		one.waitLoaded(one.mark, true)
		v, err := ask[*view](one.tab, on("text", limit/len(all)), way{wait: 5 * time.Second, acts: true})
		if err != nil {
			said = append(said, fmt.Sprintf("%s could not be read: %v", addresses[i], err))
			continue
		}
		if strings.HasPrefix(v.URL, "chrome-error:") {
			said = append(said, addresses[i]+" did not open")
			continue
		}
		text := deref(v.Text)
		if more := v.Total - utf8.RuneCountInString(text); more > 0 {
			text += fmt.Sprintf("\n… %d more characters", more)
		}
		said = append(said, fmt.Sprintf("page %s %s\n%s", quoted(v.Title), v.URL, text))
	}
	page, err := t.page()
	whole := strings.Join(said, "\n\n")
	return &result{view: view{Page: &page, Text: &whole}}, err
}
