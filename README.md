# WindFlowXStand

[English](#english) | [Česky](#česky)

## English

3D-printed desk stand for the MECHANIC WindFlow X fume extractor.

A one-piece sleeve slides onto the exhaust end of the extractor. At the back,
flexible tongues in its side walls carry pins that snap into the two blind
holes in the extractor's exhaust cap (there is no thread in them; nothing to
open, drill or glue). Further forward each side wall has a boss with a pocket
on the inside face for a low square nut M4 (DIN 562). The sleeve hangs between
two arms on the two included knurled thumb screws (M4 x 16), which go through
the arms into these nuts. The screws are the tilt pivot and the tilt lock (loosen, tilt, tighten); the fan face
already looks down, and the stand adds ±30°. Contact rings on the inner faces
of the arms press on the nut bosses of the sleeve. The arms lean back so the USB-C plug
on the right-hand side clears them at any tilt. The look follows the extractor:
flat faces, 45° chamfers, cut corners, an octagonal base and grille-like grooves.

### Parts

| File | Print |
|---|---|
| `output/base_socket.stl` | flat on the bed; counterbores for socket head bolts |
| `output/base_countersunk.stl` | the same with 90° countersinks for countersunk bolts |
| `output/arm_right.stl` | lying on its flat outer face (layers run along the arm, nut pockets open upward) |
| `output/arm_left.stl` | the same, mirrored |
| `output/sleeve.stl` | standing on the exhaust end (walls vertical, diamond nut pockets, pins with 45° cones); print in PETG, the tongues have to flex |
| `output/print_all_socket.stl`, `output/print_all_countersunk.stl` | all four parts on one plate in print orientation, 254 x 242 mm (fits a 256 mm bed) |
| `output/base_socket_slicer_bridge.stl`, `output/print_all_socket_slicer_bridge.stl` | the same with plain counterbores, for OrcaSlicer / Bambu Studio with "Bridge counterbore holes" turned on |

No supports: the counterbores under the base print with two bridge layers
above the bolt head bore (set `layer_h` to the slicer layer height, default
0.2 mm). Printing in OrcaSlicer or Bambu Studio, you can set
`bridge_in_model = false` for a plain counterbore and turn on the slicer
setting "Bridge counterbore holes" instead. The M3 holes in the arms lie
horizontally when printed: they are round with a short one-layer bridge on
top (`bridged_hole`), so the bolts go in without drilling. Silver or aluminium-grey matte filament matches the extractor.

Hardware: 4x M3x12 socket head bolt (ISO 4762) or 4x M3x14 countersunk bolt
(ISO 10642), matching the base variant; 4x M3 square nut (DIN 562);
optionally 4 stick-on rubber feet (10 mm); 2x low square nut M4 (DIN 562) for
the sleeve.

### Assembly

1. Put a square nut M4 into each pocket on the inside of the sleeve walls.
2. Slide the sleeve onto the exhaust end of the extractor until both pins
   snap into the holes in the exhaust cap; the extractor now keeps the nuts in
   their pockets.
3. Push a square nut into each pocket on the inner side of the arm feet.
4. Set the arms into the sockets in the base and bolt them from below
   (2 bolts per arm).
5. Hold the extractor with the sleeve between the arms and screw the thumb
   screws through the arms into the nuts in the sleeve.

If the one-piece sleeve cracks when sliding on, the fallback is a sleeve made
of two halves bolted together.

### Files

- `stand.scad` – parametric model (OpenSCAD 2021.01). In the Customizer:
  `part` (assembly / print_all / base / arm_right / arm_left / arms / sleeve), `show_device`,
  `show_hardware`, `head_type`, `tilt`.
- Requires the library [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib),
  attached with `use <OpenscadPrintLib/holes/...>` (counterbore, countersink,
  bridged_hole, nut_pockets): clone it next to this
  project (`..\OpenscadPrintLib`) and add the folder that holds it to `OPENSCADPATH`
  (see its README).
- `render.ps1` – renders the STLs and preview images into `output/`.
- `questionnaire/index.html` – measuring sheet with drawings.

### Status

The extractor dimensions are **estimates from photos**. Before printing,
measure and fill in (Extractor and Screws sections of `stand.scad`):

- `body_t` – distance between the side faces with the screw holes (0.1 mm)
- `hole_back`, `hole_off`, `hole_d` – blind hole position (from the exhaust end, from the middle) and diameter
- holes on both sides directly opposite each other?
- `sl_len`, `tongue_len`, `piv_x`, `piv_off` – the sleeve must end before the USB-C port and the buttons; the pivot (nut bosses) sits on the sleeve
- thumb screws: M4 x 16 (known), head diameter (`head_d`)
- `body_len`, `body_w`, `fan_angle`, `fan_face`, `fan_d`, `fan_len`
- USB-C port on the right side face: `usb_x`, `usb_z` (then run the plug collision check: `part="usbcheck"` must render empty)

Then re-render and check the clearance at ±30° tilt and the tipping stability.

## Česky

Stojánek na stůl pro odsávačku MECHANIC WindFlow X, tisk na 3D tiskárně.

Na zadní konec odsávačky (výfuk) se nasune jednodílná objímka. Vzadu nesou
pružné jazýčky v jejích bocích výstupky, které zacvaknou do dvou slepých otvorů
v zadním víčku odsávačky (závit v nich není; nic se nerozebírá, nevrtá ani
nelepí). Dál vpředu má každý bok nálitek s kapsou na vnitřní straně pro nízkou
čtvercovou matici M4 (DIN 562). Objímka visí mezi dvěma stojnami na dvou
přiložených rýhovaných šroubech (M4 x 16), které procházejí stojnami do těchto
matic. Šrouby jsou
osa náklonu i jeho aretace (povolit, naklonit, utáhnout); plocha s ventilátorem
už sama míří dolů a stojánek přidá ±30°. Přítlačné kroužky na vnitřní straně
stojen tlačí na nálitky objímky s maticemi. Stojny jsou skloněné dozadu, aby jim USB-C
konektor na pravém boku nepřekážel při žádném náklonu. Vzhled odpovídá
odsávačce: rovné plochy, sražení 45°, seříznuté rohy, osmiúhelníková základna
a drážky jako mřížka výfuku.

### Díly

| Soubor | Tisk |
|---|---|
| `output/base_socket.stl` | naplocho na podložku; válcová zahloubení pro šrouby s válcovou hlavou |
| `output/base_countersunk.stl` | totéž s kuželovými zahloubeními 90° pro šrouby se zapuštěnou hlavou |
| `output/arm_right.stl` | naležato na rovné vnější ploše (vrstvy po délce stojny, kapsy na matice nahoru) |
| `output/arm_left.stl` | totéž, zrcadlově |
| `output/sleeve.stl` | nastojato na zadním konci (stěny svisle, kapsy na matice ve tvaru kosočtverce, výstupky s kužely 45°); tisknout z PETG, jazýčky musí pružit |
| `output/print_all_socket.stl`, `output/print_all_countersunk.stl` | všechny čtyři díly na jedné podložce v orientaci pro tisk, 254 x 242 mm (vejde se na podložku 256 mm) |
| `output/base_socket_slicer_bridge.stl`, `output/print_all_socket_slicer_bridge.stl` | totéž s obyčejným válcovým zahloubením, pro OrcaSlicer / Bambu Studio se zapnutou volbou „Bridge counterbore holes“ |

Bez podpěr: válcová zahloubení ve spodku základny se tisknou se dvěma vrstvami mostů
nad otvorem pro hlavu šroubu (`layer_h` nastavte na výšku vrstvy ve sliceru,
výchozí 0,2 mm). Při tisku v OrcaSliceru nebo Bambu Studiu můžete nastavit
`bridge_in_model = false` pro obyčejné válcové zahloubení a místo toho zapnout ve
sliceru volbu „Bridge counterbore holes“. Otvory M3 ve stojnách leží při
tisku vodorovně: jsou kulaté s krátkým mostem přes jednu vrstvu nahoře
(`bridged_hole`), takže šrouby projdou bez vrtání. K odsávačce ladí stříbrný nebo hliníkově šedý matný filament.

Spojovací materiál: 4x šroub M3x12 s válcovou hlavou (ISO 4762) nebo 4x šroub
M3x14 se zapuštěnou hlavou (ISO 10642), podle varianty základny; 4x čtvercová
matice M3 (DIN 562); případně 4 samolepicí gumové nožičky (10 mm); 2x nízká
čtvercová matice M4 (DIN 562) do objímky.

### Sestavení

1. Do kapes na vnitřní straně boků objímky vložte čtvercové matice M4.
2. Objímku nasuňte na zadní konec odsávačky, až oba výstupky zacvaknou do
   otvorů v zadním víčku; odsávačka pak drží matice v kapsách.
3. Do kapes na vnitřní straně pat stojen zasuňte čtvercové matice.
4. Stojny vložte do lůžek v základně a zespodu přišroubujte (2 šrouby na stojnu).
5. Odsávačku s objímkou podržte mezi stojnami a rýhované šrouby zašroubujte
   přes stojny do matic v objímce.

Kdyby jednodílná objímka při nasouvání praskla, náhradou bude objímka ze dvou
polovin sešroubovaných k sobě.

### Soubory

- `stand.scad` – parametrický model (OpenSCAD 2021.01). V Customizeru:
  `part` (sestava / všechny tištěné díly / základna / pravá a levá stojna / obě stojny / objímka), `show_device`,
  `show_hardware`, `head_type`, `tilt`.
- Potřebuje knihovnu [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib),
  připojenou přes `use <OpenscadPrintLib/holes/...>` (counterbore, countersink,
  bridged_hole, nut_pockets): naklonujte ji vedle
  tohoto projektu (`..\OpenscadPrintLib`) a složku, ve které leží, přidejte do
  `OPENSCADPATH` (viz její README).
- `render.ps1` – vytvoří STL a náhledy do `output/`.
- `questionnaire/index.html` – měřicí list s výkresy.

### Stav

Rozměry odsávačky jsou **odhad z fotek**. Před tiskem je potřeba změřit a
doplnit (oddíly Extractor a Screws ve `stand.scad`):

- `body_t` – vzdálenost bočních ploch s otvory pro šrouby (na 0,1 mm)
- `hole_back`, `hole_off`, `hole_d` – poloha slepého otvoru (od výfuku, od středu) a jeho průměr
- jsou otvory na obou bocích přesně proti sobě?
- `sl_len`, `tongue_len`, `piv_x`, `piv_off` – objímka musí končit před USB-C a tlačítky; osa náklonu (nálitky s maticemi) leží na objímce
- rýhované šrouby: M4 x 16 (známo), průměr hlavy (`head_d`)
- `body_len`, `body_w`, `fan_angle`, `fan_face`, `fan_d`, `fan_len`
- USB-C na pravém boku: `usb_x`, `usb_z` (pak kontrola kolize konektoru: `part="usbcheck"` musí vyjít prázdný)

Pak znovu vyrenderovat a zkontrolovat vůli při náklonu ±30° a stabilitu proti převržení.

## License

MIT, see [LICENSE](LICENSE).

## AI Disclosure

Model and documentation were created with the help of Claude Code (Anthropic).
