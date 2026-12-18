# KDE color scheme that qtengine turns into the Qt palette. Explicit normal
# and inactive groups keep inherited kdeglobals colours out. KColorScheme
# selects an Inactive subgroup instead of falling back to the normal group.
#
# Content (lists, text fields, editors) sits on background, the color the
# theme's hues are drawn against in the terminal, and the window chrome around
# it on dark_background. On dark themes buttons sit up to 15% toward the
# foreground, stopping where a readable label would be lost, so Fusion's
# checked-state darkening reads clearly; light themes keep the background.
# Button foreground roles are adjusted toward the label only as far as needed
# for 4.5:1 on both button surfaces and Fusion's rendered surfaces, and themes
# can override any of the derived button_* keys. Selected text uses the
# background on the accent, which holds its contrast across the themes
# where the foreground does not.

[General]
ColorScheme=Omarchy
Name=Omarchy

[KDE]
contrast=0

[ColorEffects:Disabled]
Enable=true
IntensityEffect=0
ColorEffect=0
ContrastEffect=1
ContrastAmount=0.55

[ColorEffects:Inactive]
Enable=false
ChangeSelectionColor=false

[Colors:Window]
BackgroundNormal={{ dark_background_rgb }}
BackgroundAlternate={{ mix_rgb dark_background foreground 5% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground dark_background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:Window][Inactive]
BackgroundNormal={{ dark_background_rgb }}
BackgroundAlternate={{ mix_rgb dark_background foreground 5% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground dark_background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:View]
BackgroundNormal={{ background_rgb }}
BackgroundAlternate={{ mix_rgb background foreground 4% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:View][Inactive]
BackgroundNormal={{ background_rgb }}
BackgroundAlternate={{ mix_rgb background foreground 4% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:Button]
BackgroundNormal={{ button_background_rgb }}
BackgroundAlternate={{ button_alternate_background_rgb }}
ForegroundNormal={{ button_foreground_rgb }}
ForegroundInactive={{ button_inactive_rgb }}
ForegroundActive={{ button_active_rgb }}
ForegroundLink={{ button_link_rgb }}
ForegroundVisited={{ button_visited_rgb }}
ForegroundNegative={{ button_negative_rgb }}
ForegroundNeutral={{ button_neutral_rgb }}
ForegroundPositive={{ button_positive_rgb }}
DecorationFocus={{ button_active_rgb }}
DecorationHover={{ button_active_rgb }}

[Colors:Button][Inactive]
BackgroundNormal={{ button_background_rgb }}
BackgroundAlternate={{ button_alternate_background_rgb }}
ForegroundNormal={{ button_foreground_rgb }}
ForegroundInactive={{ button_inactive_rgb }}
ForegroundActive={{ button_active_rgb }}
ForegroundLink={{ button_link_rgb }}
ForegroundVisited={{ button_visited_rgb }}
ForegroundNegative={{ button_negative_rgb }}
ForegroundNeutral={{ button_neutral_rgb }}
ForegroundPositive={{ button_positive_rgb }}
DecorationFocus={{ button_active_rgb }}
DecorationHover={{ button_active_rgb }}

[Colors:Selection]
BackgroundNormal={{ accent_rgb }}
BackgroundAlternate={{ mix_rgb accent background 30% }}
ForegroundNormal={{ background_rgb }}
ForegroundInactive={{ mix_rgb background accent 30% }}
ForegroundActive={{ background_rgb }}
ForegroundLink={{ background_rgb }}
ForegroundVisited={{ background_rgb }}
ForegroundNegative={{ background_rgb }}
ForegroundNeutral={{ background_rgb }}
ForegroundPositive={{ background_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:Selection][Inactive]
BackgroundNormal={{ accent_rgb }}
BackgroundAlternate={{ mix_rgb accent background 30% }}
ForegroundNormal={{ background_rgb }}
ForegroundInactive={{ mix_rgb background accent 30% }}
ForegroundActive={{ background_rgb }}
ForegroundLink={{ background_rgb }}
ForegroundVisited={{ background_rgb }}
ForegroundNegative={{ background_rgb }}
ForegroundNeutral={{ background_rgb }}
ForegroundPositive={{ background_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:Tooltip]
BackgroundNormal={{ background_rgb }}
BackgroundAlternate={{ mix_rgb background foreground 5% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:Tooltip][Inactive]
BackgroundNormal={{ background_rgb }}
BackgroundAlternate={{ mix_rgb background foreground 5% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:Header]
BackgroundNormal={{ dark_background_rgb }}
BackgroundAlternate={{ mix_rgb dark_background foreground 5% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground dark_background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:Header][Inactive]
BackgroundNormal={{ dark_background_rgb }}
BackgroundAlternate={{ mix_rgb dark_background foreground 5% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground dark_background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:Complementary]
BackgroundNormal={{ dark_background_rgb }}
BackgroundAlternate={{ mix_rgb dark_background foreground 5% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground dark_background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}

[Colors:Complementary][Inactive]
BackgroundNormal={{ dark_background_rgb }}
BackgroundAlternate={{ mix_rgb dark_background foreground 5% }}
ForegroundNormal={{ foreground_rgb }}
ForegroundInactive={{ mix_rgb foreground dark_background 34% }}
ForegroundActive={{ accent_rgb }}
ForegroundLink={{ blue_rgb }}
ForegroundVisited={{ magenta_rgb }}
ForegroundNegative={{ red_rgb }}
ForegroundNeutral={{ yellow_rgb }}
ForegroundPositive={{ green_rgb }}
DecorationFocus={{ accent_rgb }}
DecorationHover={{ accent_rgb }}
