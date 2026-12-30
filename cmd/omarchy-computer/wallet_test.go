package main

import "testing"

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
