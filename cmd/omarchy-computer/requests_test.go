package main

import (
	"strings"
	"testing"
)

func TestFinalRequest(t *testing.T) {
	const request = `{"id":5,"verb":"watch"}`
	for _, size := range []int{len(request), longestRequest, longestRequest + 1, longestRequest + 65537} {
		line := request + strings.Repeat(" ", size-len(request))
		var out strings.Builder
		if err := (&requests{}).serve(strings.NewReader(line), &out); err != nil {
			t.Fatal(err)
		}
		lines := strings.Split(strings.TrimSpace(out.String()), "\n")
		if len(lines) != 2 || !strings.Contains(lines[1], `"code":2`) || strings.Contains(lines[1], `"id":5`) != (size <= longestRequest) {
			t.Errorf("%d bytes: %s", size, out.String())
		}
	}
}
