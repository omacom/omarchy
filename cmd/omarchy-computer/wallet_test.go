package main

import (
	"net/url"
	"testing"
)

func TestAmount(t *testing.T) {
	for _, c := range []struct {
		line     string
		units    int
		currency string
	}{
		{"Total 1.299,00 EUR", 129900, "EUR"},
		{"Total: $48.38 CAD", 4838, "CAD"},
		{"Total: CHF 1’234.50", 123450, "CHF"},
		{"Total $5 · Total $9", 0, ""},
		{"Total HK$50.00", 0, ""},
		{"Total: CAD $48.38", 4838, "CAD"},
		{"AUD$12.00", 1200, "AUD"},
		{"TOTAL $48.38", 4838, "USD"},
		{"Total $10 20% off", 1000, "USD"},
		{"Total 50,000 UGX", 0, ""},
		{"Total 1 KWD", 0, ""},
		{"Total: $184467440737095517.00", 0, ""},
		{"Total 1.5 USD", 0, ""},
	} {
		units, currency, err := amount(c.line)
		if units != c.units || currency != c.currency || (err != nil) != (c.currency == "") {
			t.Errorf("%s: got %d %s, %v", c.line, units, currency, err)
		}
	}
	if !validNumber("4242424242424242") || validNumber("4242424242424241") {
		t.Error("a card's number is told from another by its last digit")
	}
}

func TestIsSecureWebURL(t *testing.T) {
	if isSecureWebURL(nil) {
		t.Error("nil URL must be rejected")
	}
	for raw, want := range map[string]bool{
		"https://shop.example/checkout":  true,
		"HTTPS://shop.example/checkout":  true,
		"http://localhost:3000/pay":      true,
		"http://localhost.:3000/pay":     true,
		"http://LOCALHOST:3000/pay":      true,
		"http://127.0.0.1:8080/pay":      true,
		"http://[::1]:8080/pay":          true,
		"http://localhost..:3000/pay":    false,
		"http://shop.example/checkout":   false,
		"file://localhost/tmp/pay.html":  false,
		"file://localhost./tmp/pay.html": false,
		"ftp://127.0.0.1/pay":            false,
		"javascript:alert(1)":            false,
		"https:///missing-host":          false,
		"":                               false,
	} {
		at, err := url.Parse(raw)
		if err != nil {
			t.Fatalf("%q: %v", raw, err)
		}
		if got := isSecureWebURL(at); got != want {
			t.Errorf("isSecureWebURL(%q) = %v, want %v", raw, got, want)
		}
	}
}

func TestIsShopifyHost(t *testing.T) {
	if isShopifyHost(nil) {
		t.Error("nil URL must be rejected")
	}
	for raw, want := range map[string]bool{
		"https://shopifycs.com/card":              true,
		"https://checkout.shopifycs.com:443/card": true,
		"https://checkout.shopifycs.com./card":    true,
		"https://pay.shopifyinc.com/card":         true,
		"https://checkout.shopify.com:443/card":   true,
		"https://evilshopifycs.com/card":          false,
		"https://evilshopifyinc.com/card":         false,
		"https://shopify.com/card":                false,
		"https://example.com/card":                false,
	} {
		at, err := url.Parse(raw)
		if err != nil {
			t.Fatalf("%q: %v", raw, err)
		}
		if got := isShopifyHost(at); got != want {
			t.Errorf("isShopifyHost(%q) = %v, want %v", raw, got, want)
		}
	}
}
