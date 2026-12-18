/*
 * ThinkPad X1 Carbon Gen 11: let the NVMe root port power off in s2idle.
 *
 * Lenovo's firmware sets the GNVS variable STD3 to 1 (storage D3 only).
 * \_SB.PC00.PEG0._INI copies it into RD3C, and with RD3C != 2, PEG0._S0W
 * returns D0 and GPRS() turns the PXP power resource into a no-op. The root
 * port of the NVMe drive (00:06.0) then stays powered through s2idle and the
 * package never gets past PC3, so the machine never reaches S0ix.
 *
 * Loaded after boot (PEG0._INI has already run) by
 * omarchy-thinkpad-x1-carbon-gen11-sleep.service, this sets RD3C to 2, the
 * value the same firmware uses for storage RTD3: _S0W returns D3cold and
 * PXP._OFF/_ON drive the drive's PERST# and power-enable GPIOs. It only acts
 * when the firmware selected storage D3 only and both GPIOs are configured.
 *
 * Build: iasl -p thinkpad-x1-carbon-gen11-peg0-rtd3 thinkpad-x1-carbon-gen11-peg0-rtd3.asl
 */
DefinitionBlock ("", "SSDT", 2, "OMRCHY", "PEG0RTD3", 0x00000001)
{
    External (\_SB.PC00.PEG0.RD3C, IntObj)
    External (\SD2P, FieldUnitObj)
    External (\SD2R, FieldUnitObj)

    If (CondRefOf (\_SB.PC00.PEG0.RD3C) && CondRefOf (\SD2P) && CondRefOf (\SD2R))
    {
        If ((\_SB.PC00.PEG0.RD3C == One) && (\SD2P != Zero) && (\SD2R != Zero))
        {
            \_SB.PC00.PEG0.RD3C = 0x02
        }
    }
}
