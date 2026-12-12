/-
  Universal proofs of the memory-profile policy in bin/omarchy-apply-memory-profile
  and default/systemd/zram-generator.conf.d/90-omarchy.conf.

  Every theorem holds for ALL natural numbers, not for a sampled grid. The file
  uses only Lean 4 core (`Init`, the `omega` decision procedure): no Mathlib, no
  `sorry`, no axioms beyond Lean's own. Sizes are in MiB except where the name
  says Kib. Run:  lean test/proofs/MemoryProfile.lean
-/

namespace MemoryProfile

/-- `clamp v lo hi`, as the script's `clamp()` (assumes `lo ≤ hi`). -/
def clamp (v lo hi : Nat) : Nat := max lo (min hi v)

/-- zram-generator: `zram-size = min(2 * ram, 8192)`. -/
def zramMib (ram : Nat) : Nat := min (2 * ram) 8192

/-- vm.swappiness: 100 up to 8 GiB, 60 below 64 GiB, 10 from 64 GiB. -/
def swappiness (ram : Nat) : Nat :=
  if ram ≤ 8192 then 100 else if ram < 65536 then 60 else 10

/-- vm.dirty_bytes in MiB; slow root storage caps it at 256 MiB. -/
def dirtyMib (ram : Nat) (slow : Bool) : Nat :=
  if slow then min (clamp (ram / 16) 64 2048) 256 else clamp (ram / 16) 64 2048

/-- vm.dirty_background_bytes in MiB. -/
def dirtyBgMib (ram : Nat) (slow : Bool) : Nat :=
  clamp (dirtyMib ram slow / 4) 16 256

/-- session MemoryLow in MiB. -/
def memoryLowMib (ram : Nat) : Nat := clamp (ram / 16) 256 4096

/-- app-graphical.slice MemoryMax in MiB; none below 40 GiB. -/
def appCapMib (ram : Nat) : Option Nat :=
  if 40960 ≤ ram then some (ram - 11264) else none

/-- oomd SwapUsedLimit in percent. Sizes are KiB; at most 4 GiB (4194304 KiB)
    of disk swap counts towards the trigger. (The script writes no limit at all
    when there is no disk swap; this total function is the clamp it applies
    otherwise.) -/
def oomdSwapLimitPct (zramKib diskKib : Nat) : Nat :=
  clamp ((zramKib + min (diskKib / 10) 4194304) * 100 / (zramKib + diskKib)) 1 90

/-- omarchy-setup-disk-swap: swapfile MiB that tops `ram` up to the 24 GiB floor,
    kept within 4-16 GiB. (The script does nothing at 24576 MiB or more.) -/
def diskSwapMib (ram : Nat) : Nat := clamp (24576 - ram) 4096 16384

/-- omarchy-apply-memory-profile: zswap runs only on fast disk swap with no active zram. -/
def zswapEnabled (disk zram : Nat) (slow : Bool) : Bool :=
  decide (0 < disk) && decide (zram = 0) && !slow

/-- oomd SwapUsedLimit in percent under zswap, for a swapfile over 16 GiB (KiB sizes);
    at most 16 GiB (16777216 KiB) is no limit at all (the 90% default stands). -/
def zswapOomdLimitPct (disk : Nat) : Nat := clamp (16777216 * 100 / disk) 1 90

theorem zram_pos_and_bounds (ram : Nat) :
    0 < ram → 0 < zramMib ram ∧ zramMib ram ≤ 2 * ram ∧ zramMib ram ≤ 8192 := by
  intro h
  unfold zramMib
  omega

theorem zram_monotone (r1 r2 : Nat) : r1 ≤ r2 → zramMib r1 ≤ zramMib r2 := by
  intro h
  unfold zramMib
  omega

theorem swappiness_bounds (ram : Nat) : 10 ≤ swappiness ram ∧ swappiness ram ≤ 100 := by
  unfold swappiness
  repeat' split
  all_goals omega

theorem swappiness_antitone (r1 r2 : Nat) : r1 ≤ r2 → swappiness r2 ≤ swappiness r1 := by
  intro h
  unfold swappiness
  repeat' split
  all_goals omega

theorem dirty_bounds (ram : Nat) (slow : Bool) :
    64 ≤ dirtyMib ram slow ∧ dirtyMib ram slow ≤ 2048 := by
  unfold dirtyMib clamp
  repeat' split
  all_goals omega

theorem dirty_slow_cap (ram : Nat) : dirtyMib ram true ≤ 256 := by
  unfold dirtyMib clamp
  simp only [↓reduceIte]
  omega

theorem dirty_monotone (r1 r2 : Nat) (slow : Bool) :
    r1 ≤ r2 → dirtyMib r1 slow ≤ dirtyMib r2 slow := by
  intro h
  unfold dirtyMib clamp
  repeat' split
  all_goals omega

theorem dirty_bg_bounds_and_quarter (ram : Nat) (slow : Bool) :
    16 ≤ dirtyBgMib ram slow ∧ dirtyBgMib ram slow ≤ 256 ∧
      dirtyBgMib ram slow ≤ dirtyMib ram slow / 4 := by
  have h := dirty_bounds ram slow
  unfold dirtyBgMib clamp
  omega

theorem memory_low_bounds (ram : Nat) : 256 ≤ memoryLowMib ram ∧ memoryLowMib ram ≤ 4096 := by
  unfold memoryLowMib clamp
  omega

theorem memory_low_monotone (r1 r2 : Nat) : r1 ≤ r2 → memoryLowMib r1 ≤ memoryLowMib r2 := by
  intro h
  unfold memoryLowMib clamp
  omega

theorem app_cap_above_memory_low (ram : Nat) :
    ram ≥ 40960 → ram - 11264 > memoryLowMib ram := by
  intro h
  unfold memoryLowMib clamp
  omega

theorem reserve_covers_session_and_zram (ram : Nat) :
    ram ≥ 40960 → memoryLowMib ram + zramMib ram / 2 ≤ 11264 := by
  intro h
  unfold memoryLowMib zramMib clamp
  omega

theorem oomd_swap_limit_bounds (zram disk : Nat) :
    1 ≤ oomdSwapLimitPct zram disk ∧ oomdSwapLimitPct zram disk ≤ 90 := by
  unfold oomdSwapLimitPct clamp
  omega

theorem oomd_spill_bounded (zram disk : Nat) :
    0 < zram → 0 < disk → oomdSwapLimitPct zram disk > 1 →
      (zram + disk) * oomdSwapLimitPct zram disk / 100 ≤ zram + 4194304 := by
  intro hz hd hp
  unfold oomdSwapLimitPct clamp at *
  generalize hq : (zram + min (disk / 10) 4194304) * 100 / (zram + disk) = q at *
  have hpq : max 1 (min 90 q) ≤ q := by omega
  have h1 : q * (zram + disk) ≤ (zram + min (disk / 10) 4194304) * 100 := by
    rw [← hq]; exact Nat.div_mul_le_self _ _
  have h2 : (zram + disk) * max 1 (min 90 q) ≤ (zram + min (disk / 10) 4194304) * 100 :=
    calc (zram + disk) * max 1 (min 90 q) ≤ (zram + disk) * q := Nat.mul_le_mul_left _ hpq
      _ = q * (zram + disk) := Nat.mul_comm _ _
      _ ≤ _ := h1
  have h3 : (zram + disk) * max 1 (min 90 q) / 100 ≤ (zram + min (disk / 10) 4194304) * 100 / 100 :=
    Nat.div_le_div_right h2
  have h4 : (zram + min (disk / 10) 4194304) * 100 / 100 = zram + min (disk / 10) 4194304 :=
    Nat.mul_div_cancel _ (by decide)
  omega

theorem disk_swap_bounds_and_floor (ram : Nat) :
    0 < ram → ram < 24576 →
      4096 ≤ diskSwapMib ram ∧ diskSwapMib ram ≤ 16384 ∧
        (8192 ≤ ram → 24576 ≤ ram + diskSwapMib ram) := by
  intro _ _
  unfold diskSwapMib clamp
  omega

theorem disk_swap_antitone (r1 r2 : Nat) : r1 ≤ r2 → diskSwapMib r2 ≤ diskSwapMib r1 := by
  intro h
  unfold diskSwapMib clamp
  omega

theorem zswap_zram_mutex (disk zram : Nat) (slow : Bool) :
    ¬(0 < zram ∧ zswapEnabled disk zram slow = true) := by
  rintro ⟨hz, he⟩
  unfold zswapEnabled at he
  simp only [Bool.and_eq_true, decide_eq_true_eq] at he
  omega

theorem zswap_oomd_limit_bounds (disk : Nat) :
    16777216 < disk → 1 ≤ zswapOomdLimitPct disk ∧ zswapOomdLimitPct disk ≤ 90 := by
  intro _
  unfold zswapOomdLimitPct clamp
  omega

/-- Up to 1600 GiB of swapfile the 1% floor never binds, so the limit keeps used swap at or
    under 16 GiB. Beyond that the 1% floor applies. -/
theorem zswap_oomd_caps_used_swap (disk : Nat) :
    16777216 < disk → disk ≤ 1677721600 → disk * zswapOomdLimitPct disk / 100 ≤ 16777216 := by
  intro h1 h2
  unfold zswapOomdLimitPct clamp
  generalize hq : 16777216 * 100 / disk = q
  have hq1 : 1 ≤ q := by
    rw [← hq]; exact (Nat.le_div_iff_mul_le (by omega)).2 (by omega)
  have h3 : q * disk ≤ 16777216 * 100 := by
    rw [← hq]; exact Nat.div_mul_le_self _ _
  have h4 : disk * max 1 (min 90 q) ≤ 16777216 * 100 :=
    calc disk * max 1 (min 90 q) ≤ disk * q := Nat.mul_le_mul_left _ (by omega)
      _ = q * disk := Nat.mul_comm _ _
      _ ≤ _ := h3
  have h5 : disk * max 1 (min 90 q) / 100 ≤ 16777216 * 100 / 100 := Nat.div_le_div_right h4
  omega

/-! Anchors tying the definitions to the figures the shell checks print. -/
example : memoryLowMib 2048 = 256 := by decide
example : memoryLowMib 56032 = 3502 := by decide
example : memoryLowMib 131072 = 4096 := by decide
example : zramMib 2048 = 4096 := by decide
-- 8 GiB zram + a 512 GiB hibernation swapfile: 2%, not the 10% an older floor gave.
example : oomdSwapLimitPct 8388604 536870912 = 2 := by decide
example : diskSwapMib 4096 = 16384 := by decide
example : diskSwapMib 12288 = 12288 := by decide
example : diskSwapMib 16384 = 8192 := by decide
example : zswapOomdLimitPct 63543040 = 26 := by decide
-- A 512 GiB hibernation swapfile: 3% (15.4 GiB), where a 20% floor allowed 102 GiB.
example : zswapOomdLimitPct 536870912 = 3 := by decide

end MemoryProfile

#print axioms MemoryProfile.zram_pos_and_bounds
#print axioms MemoryProfile.zram_monotone
#print axioms MemoryProfile.swappiness_bounds
#print axioms MemoryProfile.swappiness_antitone
#print axioms MemoryProfile.dirty_bounds
#print axioms MemoryProfile.dirty_slow_cap
#print axioms MemoryProfile.dirty_monotone
#print axioms MemoryProfile.dirty_bg_bounds_and_quarter
#print axioms MemoryProfile.memory_low_bounds
#print axioms MemoryProfile.memory_low_monotone
#print axioms MemoryProfile.app_cap_above_memory_low
#print axioms MemoryProfile.reserve_covers_session_and_zram
#print axioms MemoryProfile.oomd_swap_limit_bounds
#print axioms MemoryProfile.oomd_spill_bounded
#print axioms MemoryProfile.disk_swap_bounds_and_floor
#print axioms MemoryProfile.disk_swap_antitone
#print axioms MemoryProfile.zswap_zram_mutex
#print axioms MemoryProfile.zswap_oomd_limit_bounds
#print axioms MemoryProfile.zswap_oomd_caps_used_swap
