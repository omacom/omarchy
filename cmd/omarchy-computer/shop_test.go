package main

import "testing"

func TestSearchSkipsMalformedOffers(t *testing.T) {
	t.Setenv("XDG_RUNTIME_DIR", t.TempDir())
	programs(t, map[string]string{"shop": `echo '{"ok":true,"data":{"products":[{"title":"Book","variants":[
		{"id":"bad-checkout","checkout_url":"https://[broken.test]/buy","seller":{"url":"https://shop.test","domain":"shop.test"},"price":{"amount":900,"currency":"USD"},"availability":{"available":true}},
		{"id":"bad-seller","checkout_url":"https://shop.test/buy","seller":{"url":"https://[broken]","domain":"shop.test"},"price":{"amount":900,"currency":"USD"},"availability":{"available":true}},
		{"id":"good","checkout_url":"https://shop.test/buy","seller":{"url":"https://shop.test","domain":"shop.test"},"price":{"amount":900,"currency":"USD"},"availability":{"available":true}}
	]}]}}'`})
	got, err := searchShops("book", false)
	if err != nil {
		t.Fatal(err)
	}
	if len(got.Offers) != 1 || got.Offers[0].ID != "good" {
		t.Errorf("offers: %v", got.Offers)
	}
}
