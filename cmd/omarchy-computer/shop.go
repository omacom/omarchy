package main

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"sync"
	"time"
)

const mostOffers = 8

// offer is a product in one of the Shopify stores, found through Shop's own command.
type offer struct {
	N        int    `json:"n"`
	Title    string `json:"title"`
	Price    string `json:"price"`
	Shop     string `json:"shop"`
	Site     string `json:"site"`
	Delivery string `json:"delivery,omitempty"`
	ID       string `json:"id"`
	Domain   string `json:"domain"`
	Checkout string `json:"checkout"`
}

type placed struct {
	Order string `json:"order"`
	What  string `json:"what"`
	Total string `json:"total"`
	Shop  string `json:"shop"`
}

func shopSearches() bool { return installed("shop") }

// shopping runs Shop's command and reads what it answers. What it refuses carries the code that it gives.
func shopping(wait time.Duration, into, given any, args ...string) error {
	return shoppingContext(context.Background(), wait, into, given, args...)
}

func shoppingContext(ctx context.Context, wait time.Duration, into, given any, args ...string) error {
	if !shopSearches() {
		return fail("Searching shops needs Shop's command: the person installs and connects it with omarchy agent browser wallet --use shop")
	}
	// Not through a pipe: it exits before one has taken more than 64 KB, and a long answer comes out cut.
	out, err := os.CreateTemp(os.Getenv("XDG_RUNTIME_DIR"), "omarchy-shop-")
	if err != nil {
		return err
	}
	defer out.Close()
	os.Remove(out.Name())
	if given == nil {
		given = object{}
	}
	ctx, cancel := context.WithTimeout(ctx, wait)
	defer cancel()
	shop := exec.CommandContext(ctx, "shop", args...)
	shop.Stdin, shop.Stdout = strings.NewReader(plain(given)), out
	if err := shop.Start(); err != nil {
		return err
	}
	_ = shop.Wait()
	out.Seek(0, 0)
	var told struct {
		OK    bool
		Data  json.RawMessage
		Error struct{ Code, Message string }
	}
	if json.NewDecoder(out).Decode(&told) != nil {
		return fail("Shop did not answer")
	}
	if !told.OK || !strings.HasPrefix(string(told.Data), "{") {
		why := told.Error.Message
		if why == "" {
			why = "no reason given"
		}
		return fail("Shop refused: %s", line(why, 300)).with(object{"shop": told.Error.Code})
	}
	json.Unmarshal(told.Data, into) // what is not as expected is left out
	return nil
}

type address = object

type shopAccount struct {
	Addresses          []address
	PreferredAddressID any `json:"preferred_address_id"`
}

type accountAnswer struct {
	account shopAccount
	err     error
}

type earlyAccount struct {
	done   chan accountAnswer
	cancel context.CancelFunc
}

// early is the person's account, asked for while the search is still on, since buying needs it next.
var (
	earlyMu sync.Mutex
	early   *earlyAccount
)

func askAccount(ctx context.Context, to chan accountAnswer) {
	var a accountAnswer
	a.err = shoppingContext(ctx, 40*time.Second, &a.account, nil, "account")
	to <- a
}

func setEarly(start bool) *earlyAccount {
	var next *earlyAccount
	if start {
		ctx, cancel := context.WithCancel(context.Background())
		next = &earlyAccount{done: make(chan accountAnswer, 1), cancel: cancel}
		go askAccount(ctx, next.done)
	}
	earlyMu.Lock()
	prev := early
	early = next
	earlyMu.Unlock()
	if prev != nil {
		prev.cancel()
		<-prev.done
	}
	return next
}

func dropEarly(mine *earlyAccount) {
	if mine == nil {
		return
	}
	earlyMu.Lock()
	owned := early == mine
	if owned {
		early = nil
	}
	earlyMu.Unlock()
	if owned {
		mine.cancel()
		<-mine.done
	}
}

// account is asked for once for each order, so that one changed since is seen.
func account() (shopAccount, error) {
	earlyMu.Lock()
	pending := early
	early = nil
	earlyMu.Unlock()
	if pending == nil {
		var a shopAccount
		err := shopping(40*time.Second, &a, nil, "account")
		return a, err
	}
	defer pending.cancel()
	a := <-pending.done
	return a.account, a.err
}

// line is a shop's words, on one line.
func line(text string, most int) string {
	if text = words(text); cut(text, most) != text {
		return cut(text, most-1) + "\u2026"
	}
	return text
}

type price struct {
	Amount   json.Number
	Currency string
}

func (p price) units() (int64, bool) {
	units, err := p.Amount.Int64()
	return units, err == nil && p.Currency != ""
}

func (p price) String() string {
	units, _ := p.units()
	digits, odd := noHundredths[p.Currency]
	if !odd {
		digits = 2
	}
	said := fmt.Sprintf("%0*d", digits+1, max(units, -units))
	whole, cents := said[:len(said)-digits], said[len(said)-digits:]
	for i := len(whole) - 3; i > 0; i -= 3 {
		whole = whole[:i] + "," + whole[i:]
	}
	if cents != "" {
		whole += "." + cents
	}
	if units < 0 {
		whole = "-" + whole
	}
	if p.Currency == "USD" {
		return "$" + whole
	}
	return whole + " " + p.Currency
}

// country is where this computer is by its time zone, which is where what is bought should go.
func country() string {
	at, _ := filepath.EvalSymlinks("/etc/localtime")
	_, zone, _ := strings.Cut(at, "/zoneinfo/")
	table, _ := os.ReadFile("/usr/share/zoneinfo/zone.tab")
	for row := range strings.SplitSeq(string(table), "\n") {
		if columns := strings.Split(row, "\t"); !strings.HasPrefix(row, "#") && len(columns) > 2 && columns[2] == zone {
			return columns[0]
		}
	}
	return "US"
}

// Two searches can return identical offers. Only the search the person approved may be spent.
type searchResult struct {
	ID     string
	Offers []offer
}

func withOffers(do func(string) error) error {
	return (&caller{}).turn(func(dir string) error { return do(filepath.Join(dir, "offers.json")) })
}

func secureAddress(said string) string {
	if at := parsed(said); at.Scheme == "https" && strings.Contains(at.Hostname(), ".") {
		return said
	}
	return ""
}

func searchShops(query string, buying bool) (*result, error) {
	mine := setEarly(buying)
	var found struct {
		Products []struct {
			Title    string
			Variants []struct {
				ID, Title    string
				Price        price
				CheckoutURL  string `json:"checkout_url"`
				Seller       struct{ URL, Domain, Name string }
				Availability struct{ Available bool }
				Fulfillment  struct {
					Methods []struct {
						Options []struct {
							Title string
							Total price
						}
					}
				}
			}
		}
	}
	here := country()
	err := shopping(40*time.Second, &found, object{"catalog": object{"query": query, "context": object{"address_country": here},
		"filters": object{"ships_to": object{"country": here}}, "pagination": object{"limit": mostOffers}}}, "search", "--arguments", "-")
	if err != nil {
		dropEarly(mine)
		return nil, err
	}
	offers := []offer{}
	for _, product := range found.Products {
		for _, v := range product.Variants {
			site := parsed(v.Seller.URL).Hostname()
			if _, ok := v.Price.units(); !ok || v.ID == "" || secureAddress(v.CheckoutURL) == "" || site == "" || v.Seller.Domain == "" || !v.Availability.Available {
				continue
			}
			o := offer{N: len(offers) + 1, Title: line(product.Title, 120), Price: v.Price.String(), Shop: line(v.Seller.Name, 60),
				Site: strings.TrimPrefix(site, "www."), ID: v.ID, Domain: v.Seller.Domain, Checkout: v.CheckoutURL}
			if o.Shop == "" {
				o.Shop = site
			}
			if kind := line(v.Title, 60); kind != "Default Title" && !strings.Contains(o.Title, strings.TrimRight(kind, "\u2026")) {
				o.Title += ", " + kind
			}
			least := int64(-1)
			for _, m := range v.Fulfillment.Methods {
				for _, way := range m.Options {
					if units, ok := way.Total.units(); ok && (least < 0 || units < least) {
						least, o.Delivery = units, strings.TrimSpace(way.Total.String()+" "+line(way.Title, 40))
					}
				}
			}
			offers = append(offers, o)
			break
		}
	}
	err = withOffers(func(path string) error {
		return os.WriteFile(path, encoded(searchResult{unique(), offers}), 0o600)
	})
	if err != nil {
		dropEarly(mine)
	}
	return &result{Offers: offers}, err
}

func listed(offers []offer) string {
	var lines []string
	for _, o := range offers {
		said := fmt.Sprintf("offer %d %s %s at %s (%s)", o.N, quoted(o.Title), o.Price, o.Shop, o.Site)
		if o.Delivery != "" {
			said += ", delivery from " + o.Delivery
		}
		lines = append(lines, said)
	}
	if lines == nil {
		return "no shop has that: try other words"
	}
	return strings.Join(lines, "\n")
}

type checkout struct {
	ID, Status, Currency string
	Totals               any
	Fulfillment          struct {
		Methods []struct {
			To     any `json:"selected_destination_id"`
			Groups []struct {
				By any `json:"selected_option_id"`
			}
		}
	}
	LineItems []struct {
		Item     struct{ ID string }
		Quantity int
		ParentID any `json:"parent_id"`
	} `json:"line_items"`
	Payment     struct{ Instruments []object }
	ContinueURL string `json:"continue_url"`
	Summary     string `json:"checkout_summary"`
	Order       struct{ ID, Label string }
}

// sameAs is whether it is still the order that the person approved, all of it.
func (c checkout) sameAs(o checkout) bool {
	return c.ID == o.ID && c.Status == o.Status && c.Currency == o.Currency && same(c.Totals, o.Totals) && same(c.Fulfillment, o.Fulfillment) &&
		same(c.LineItems, o.LineItems) && c.instrument()["id"] == o.instrument()["id"]
}

// instrument is what it is paid with, if that is one thing.
func (c checkout) instrument() object {
	var offered, chosen []object
	for _, i := range c.Payment.Instruments {
		if text(i["id"]) == "" {
			continue
		}
		if offered = append(offered, i); i["selected"] == true {
			chosen = append(chosen, i)
		}
	}
	if chosen == nil {
		chosen = offered
	}
	if len(chosen) == 1 {
		return chosen[0]
	}
	return nil
}

func (c checkout) total() (price, bool) {
	var found []price
	all, _ := c.Totals.([]any)
	for _, one := range all {
		if t, _ := one.(object); t["type"] == "total" {
			if units, ok := t["amount"].(float64); ok && units == float64(int64(units)) {
				found = append(found, price{json.Number(strconv.FormatInt(int64(units), 10)), c.Currency})
			}
		}
	}
	if len(found) != 1 || c.Currency == "" {
		return price{}, false
	}
	return found[0], true
}

var howMany = regexp.MustCompile(`(/\d+:)1([?/]|$)`)

// buyOffer buys one through the person's Shop account, on their approval of the finished order. Where that takes anything
// more than their approval, such as an address or signing in, it gives the address of its filled checkout instead.
func buyOffer(number, quantity int, c *confirmation) (r *result, open string, err error) {
	var kept []byte
	err = withOffers(func(path string) error {
		kept, _ = os.ReadFile(path)
		return nil
	})
	if err != nil {
		return nil, "", err
	}
	var found searchResult
	json.Unmarshal(kept, &found)
	at := slices.IndexFunc(found.Offers, func(o offer) bool { return o.N == number })
	if at < 0 || found.ID == "" {
		return nil, "", notFound("There is no offer %d: search again", number)
	}
	o := found.Offers[at]
	what := fmt.Sprintf("%d \u00d7 %s", quantity, o.Title)
	reason := func(total string) string {
		return cut(fmt.Sprintf("%s, from %s, for %s. The buyer asked their agent on their own computer to find this and buy it for them, and approves the final order themselves.",
			what, o.Shop, total), 500)
	}
	page := o.Checkout // the same address with the number of them in its path
	if m := howMany.FindStringSubmatchIndex(page); quantity > 1 {
		if m == nil {
			return nil, "", fail("Shop's checkout for offer %d takes one only", number)
		}
		page = page[:m[3]] + strconv.Itoa(quantity) + page[m[4]:]
	}
	who, err := account()
	var f *failure
	if errors.As(err, &f) && f.details["shop"] == "auth_required" {
		return nil, page, nil
	} else if err != nil {
		return nil, "", err
	}
	homes := slices.DeleteFunc(who.Addresses, func(a address) bool { return text(a["id"]) == "" })
	home := address(nil)
	for _, a := range homes {
		if a["id"] == who.PreferredAddressID || len(homes) == 1 {
			home = a
		}
	}
	if home == nil {
		return nil, page, nil
	}
	each := o.Price
	if quantity > 1 {
		each += " each"
	}
	var asked checkout
	err = shopping(40*time.Second, &asked, object{"shop": o.Domain, "meta": object{"idempotency-key": unique()},
		"checkout": object{"line_items": []object{{"item": object{"id": o.ID}, "quantity": quantity}},
			"context":     object{"reviewer": "human", "intent": reason(each)},
			"fulfillment": object{"methods": []object{{"type": "shipping", "destinations": []object{home}, "selected_destination_id": home["id"]}}}}},
		"checkout", "create", "--arguments", "-")
	if err != nil {
		return nil, "", err
	}
	if asked.Status != "ready_for_complete" || asked.instrument() == nil {
		if there := secureAddress(asked.ContinueURL); there != "" {
			page = there
		}
		return nil, page, nil
	}
	units, clear := asked.total()
	mine := 0
	for _, i := range asked.LineItems {
		if i.ParentID == nil || i.ParentID == "" {
			mine++
			clear = clear && i.Item.ID == o.ID && i.Quantity == quantity
		}
	}
	if !clear || mine != 1 {
		return nil, "", fail("%s put together another order than the one asked for, so nothing was bought", o.Shop)
	}
	total := units.String()
	shown := &order{Total: "Total: " + total, Site: o.Site, Shop: o.Shop, summary: line(asked.Summary, 2000)}
	display, _ := asked.instrument()["display"].(object)
	if last := text(display["last_digits"]); len(last) == 4 && threeOrFour.MatchString(last) {
		shown.card, shown.hosts = last, []string{o.Site}
	}
	if _, err := c.check(request{label: "Pay with Shop", question: func() string { return "Place this order and pay for it?" }, about: what, order: shown}); err != nil {
		return nil, "", err
	}
	again := func() (now checkout, err error) {
		err = shopping(40*time.Second, &now, nil, "checkout", "get", asked.ID, "--shop", o.Domain)
		return now, err
	}
	now, err := again()
	if err == nil && !now.sameAs(asked) {
		err = fail("The order changed while it was being approved, so nothing was bought. Order it again")
	}
	if err != nil {
		return nil, "", err
	}
	err = withOffers(func(path string) error {
		current, err := os.ReadFile(path)
		if err != nil || !bytes.Equal(current, kept) || os.Remove(path) != nil {
			return declined("Offer %d was ordered or replaced meanwhile, so it was not ordered again. Search again for another", number)
		}
		return nil
	})
	if err != nil {
		return nil, "", err
	}
	var done checkout
	shopping(2*time.Minute, &done, now.instrument(), "checkout", "complete", asked.ID, "--shop", o.Domain, "--reviewer", "human", "--intent", reason(total), "--instrument", "-")
	if done.Status != "completed" {
		done, _ = again()
	}
	if done.Status != "completed" || done.Order.ID == "" {
		return nil, "", fail("No word came back from %s about the order, which may have been placed all the same. Do not order it again: ask the person to look at their orders in Shop", o.Shop).
			with(object{"unsure": true})
	}
	label := done.Order.Label
	if label == "" {
		label = done.Order.ID[strings.LastIndex(done.Order.ID, "/")+1:]
	}
	return &result{Placed: &placed{line(label, 60), what, total, o.Shop}}, "", nil
}
