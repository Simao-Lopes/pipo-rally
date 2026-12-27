# Pipó Rally · v1.0

A removable two-tone enclosure for the two-cell Keyestudio 4WD V2. Keep the six chassis mounts, move the original power switch through the external slider and reach the batteries through a hooked hatch.

**[Download the complete v1.0 kit](https://github.com/Simao-Lopes/pipo-rally/releases/download/v1.0/Pipo-Rally-v1.0.zip)** · [PDF](Assembly.pdf) · [Offline HTML](https://github.com/Simao-Lopes/pipo-rally/releases/download/v1.0/Assembly.html) · [Assembly animation](https://github.com/Simao-Lopes/pipo-rally/releases/download/v1.0/Assembly.mp4) · [Exploded view](Images/Exploded-1.png) · [H2D project](Rally_H2D.3mf)

![Pipó Rally assembled geometry](Preview.png)

[Parts gallery](Images/Parts/) · [MakerWorld listing text](MakerWorld/Description.txt) · [Description + manual](MakerWorld/Pipo-Rally-Description-and-Manual.pdf)

## Start here

1. Check for a 94 mm straight upper deck, 120 mm between opposite screw centres and 84 mm between rows. The design assumes a rear transverse two-cell holder and a sliding power switch. Match the notched rail to the physical USB port. Print the rails first.
2. Open `Assembly.html` locally in a browser. Use the page picker, search, arrow keys and zoom. Mark a page done to track your build (saved locally if your browser permits). For a paper copy use `Assembly.pdf`.
3. Print the **3MF or the [individual STLs](STL/)**, not both. Print each of the 18 files once at 100%, in millimetres. Keep the supplied bed orientation. Do not mirror.

## Plates and hardware

| Plate | Material / task | Objects |
|---|---|---|
| 1 | Rails - graphite | `plain_rail`, `USB_rail` |
| 2 | Body and fittings - graphite | `plain_side`, `USB_side`, `rear`, `deck`, `ramp`, `roof`, `stop`, `lock`, `hook_A`, `hook_B` |
| 3 | Armour and switch - yellow | `slider`, `hatch`, `flash_L`, `flash_R`, `badge` |
| 4 | Screw guard - charcoal | `guard` |

Bambu Lab H2D · 0.4 mm nozzle · textured PEI · Generic PLA · 0.20 mm. Estimated **178 g · 6 h 07 min**. One colour per plate, no supports or prime tower. Select each physical spool before printing. Some Bambu CLI summaries show the first spool for later plates; verify the active colour in Preview. Normal startup purge still applies. For other printers, use the STLs and slice with your own profile.

Six original chassis screws, six M3 × 8, two M3 × 6, eight M3 × 10 and one additional magnetic M3 × 10 button head (Ø5.7 × 1.7 mm maximum). Use a magnetised straight driver, M3 × 0.5 hand tap and PLA-compatible adhesive. Print PDF page 48 (Note 16) at **actual size** and verify its 50 mm scale bar before positioning hooks.

## Edit and rebuild

Open [Pipo.scad](Pipo.scad) in OpenSCAD (tested with 2021.01). Use the Customizer **part** menu, render with F6 and export STL. The assembly is a preview, not one printable object. Install Liberation Sans for any lettering. Alternatively use Python 3.9+ with OpenSCAD on PATH:

```sh
python export.py ramp
python export.py --all
```

Exports go to `build/`, never over the supplied meshes. Replace the changed objects in a copy of the slicer project and recheck all clearances. The 3MF is not linked to the source.

X points towards USB, the sensor is at negative Y and the top acrylic is Z = 0. `F` and `E` locate the USB port. `Hon`, `Hoff` measure from the USB-side middle screw; `J` is the distance behind that row. `K`, `L`, `M` describe tab width, projection and height. `N`, `P`, `Q` set battery width, length and distance of its leading edge ahead of the rear screw row. The cab slope uses fixed coordinates: changing `H` or `B` alone is not safe. Keep the 45° slope, side cut, posts and fork in sync. `hook_A` and `hook_B` both use `part="hook"`. The assembly preview is for placement; use the individual part selectors for bed orientation, particularly the armour and engraved parts.

## Before power

Unplug USB and remove both cells for assembly. Check free movement, cable slack, retention and sharp edges before use. Secure the chassis with the wheels clear for the first powered test. Adult supervision required; this is not a certified toy. Keep batteries and small parts away from children.

Independent design by [Simao-Lopes](https://github.com/Simao-Lopes). Not affiliated with Keyestudio or Bambu Lab.

## CC0 1.0

The original Pipó design, CAD, meshes, instructions, code and renders are dedicated to the public domain under CC0 1.0 Universal. Copy, share, remix and sell them. Credit is appreciated, never required. This covers only the creator’s rights, not third-party marks, software or vendor profiles. See [LICENSE](LICENSE).
