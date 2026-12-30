package commitment

import "testing"

func TestConsequence(t *testing.T) {
	for label, want := range map[string]string{
		"Delete account": Erases, "_Delete (Ctrl+D)": Erases, "Don’t save": Erases, "Konto löschen": Erases, "KONTO LÖSCHEN": Erases,
		"アカウントを削除": Erases, "已删除": "", "हटाएं": Erases, "удалить": Erases, "gem ikke": Erases, "ikke gemte ændringer": "",
		"Send message": Sends, "Send options": "", "Send message history": Sends, "Отправить": Sends,
		"Pay now": Spends, "zahlungspflichtig bestellen": Spends, "nu kopen": Spends, "Save": "", "Delete key": "", "nicht senden": "",
	} {
		if got := Consequence(label, nil); got != want {
			t.Errorf("%s: got %q, want %q", label, got, want)
		}
	}
	if got := Consequence("OK", func() string { return "The file will be permanently deleted" }); got != Erases {
		t.Errorf("an OK takes what it answers: got %q", got)
	}
	if Answers("Remove", false, "Batteries, 2 packs") || !Answers("Remove", false, "Remove this account?") {
		t.Error("an ordinary word answers what stands nearby only if that asks about it")
	}
}
