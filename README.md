# Pipó Rally 5.2

A bolt-on, two-tone enclosure for the **Keyestudio 4WD V2** with a transverse two-cell 18650 holder. The raised cab clears the Bluetooth module. The lower rear deck gives access to the batteries without taking the body off. The external slider operates the original board switch.

![Graphite and yellow Rally shell](docs/cover.png)

**[Assembly manual (PDF)](docs/assembly.pdf)** · **[Bambu Studio project](print/Pipo_Rally_52_H2D.3mf)** · **[Individual STLs](print/stl)** · **[OpenSCAD source](cad/Pipo.scad)**

## Check the fit first

The reference build uses a 94 mm straight deck and six screw centres spaced 120 mm across and 84 mm between rows. The sensor end is front. Match the notched rail and wall to the USB socket. The wall posts face inward. Print the rails first if your kit differs. The front sensor assembly is not included.

## Print one set

Use the project **or** print each STL once, including both identical hooks. Keep the supplied bed orientations at 100%. The project targets the Bambu Lab H2D, 0.4 mm nozzle, Generic PLA, textured PEI and 0.20 mm layers. No supports or prime tower. Use one colour per plate; check filament assignments in the slicer before printing.

| Plate | Colour | Pieces |
|---|---|---:|
| 1 · Rails | Graphite | 2 |
| 2 · Body and fittings | Graphite | 10 |
| 3 · Armour, lid and slider | Yellow | 5 |
| 4 · Screw guard | Charcoal | 1 |

Approximate slicer estimate: 178 g and 6 h 07 min. Some Bambu CLI summaries mislabel plates 3 and 4 as filament 1; the project and layer assignments use filaments 2 and 3 respectively.

## Build and service

Read pages 3–4 of the manual before bonding anything. Reuse the six chassis fasteners. The shell uses M3 button heads, a hand tap and small amounts of PLA-compatible adhesive. Page 9 is a full-size hook template: print it at actual size and check the 50 mm scale bar.

![Rear hatch lifted](docs/hatch.png)

Upgrading from 5.1? Replace only [the ramp](print/stl/ramp.stl). It moves the guide 10 mm towards USB. Read the labels from the battery end. OFF goes away from USB. Keep the fork vertical; if the retaining collar is bonded, reprint the slider and stop rather than forcing them apart. See pages 7 and 12.

Open `cad/Pipo.scad` with Liberation Sans installed. The default shows the assembly. Select a part for export, e.g. `openscad -D 'part="ramp"' -o ramp.stl cad/Pipo.scad`. The two hooks use the same `hook` selector.

Remove cells and disconnect USB before assembly. Check wheel and servo travel, cable slack, switch engagement and hatch retention before use. Adult assembly and supervision required; this is not a certified toy. Keep loose parts and lithium cells away from children.

Independent project by [Simao-Lopes](https://github.com/Simao-Lopes), not affiliated with Keyestudio or Bambu Lab. No reuse licence has been granted in this repository.
