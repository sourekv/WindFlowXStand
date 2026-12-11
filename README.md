# WindFlowXStand

[English](#english) | [Česky](#česky)

## English

3D-printed desk stand for the MECHANIC WindFlow X fume extractor.

The extractor hangs between two arms on its two included knurled thumb screws
(M4 x 16), which go through the arms into its side faces. The holes there are
blind and have no thread, so the extractor is opened, the holes are drilled
through and a low square nut M4 (DIN 562) is glued on the inside of each wall
(see Assembly). The screws
are the tilt pivot and the tilt lock (loosen, tilt, tighten); the fan face
already looks down, and the stand adds ±30°. Contact rings on the inner faces
of the arms define where the arms press. The arms lean back so the USB-C plug
on the right-hand side clears them at any tilt. The look follows the extractor:
flat faces, 45° chamfers, cut corners, an octagonal base and grille-like grooves.

### Parts

| File | Print |
|---|---|
| `output/base_socket.stl` | flat on the bed; counterbores for socket head bolts |
| `output/base_countersunk.stl` | the same with 90° countersinks for countersunk bolts |
| `output/arm_right.stl` | lying on its flat outer face (layers run along the arm, nut pockets open upward) |
| `output/arm_left.stl` | the same, mirrored |
| `output/print_all_socket.stl`, `output/print_all_countersunk.stl` | all three parts on one plate in print orientation, 169 x 224 mm |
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
optionally 4 stick-on rubber feet (10 mm). For the extractor: 2x low square nut
M4 (DIN 562) and glue.

### Assembly

1. Extractor: open it, drill the two blind holes in its side faces through
   the wall (4.5 mm) and glue a low square nut M4 (DIN 562) on the inside of
   each wall, centred on the hole. The tightened screw pulls the nut against
   the wall; the glue only keeps it in place. The screw reaches 8.6 mm into the
   body: the wall may be at most about 6 mm thick, and behind the nut there
   must be free space of 8.6 mm minus wall minus 2.2 mm for the screw tip.
2. Push a square nut into each pocket on the inner side of the arm feet.
3. Set the arms into the sockets in the base and bolt them from below
   (2 bolts per arm).
4. Hold the extractor between the arms and screw in the thumb screws.

### Files

- `stand.scad` – parametric model (OpenSCAD 2021.01). In the Customizer:
  `part` (assembly / print_all / base / arm_right / arm_left / arms), `show_device`,
  `show_hardware`, `head_type`, `tilt`.
- Requires the library [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib),
  attached with `use <OpenscadPrintLib/holes/...>` (counterbore, countersink,
  bridged_hole): clone it next to this
  project (`..\OpenscadPrintLib`) and add the folder that holds it to `OPENSCADPATH`
  (see its README).
- `render.ps1` – renders the STLs and preview images into `output/`.
- `questionnaire/index.html` – measuring sheet with drawings.

### Status

The extractor dimensions are **estimates from photos**. Before printing,
measure and fill in (Extractor and Screws sections of `stand.scad`):

- `body_t` – distance between the side faces with the screw holes (0.1 mm)
- `hole_back`, `hole_off` – hole position (from the exhaust end, from the middle)
- holes on both sides directly opposite each other?
- thumb screws: thread (`screw_d`), thread length (must be > `arm_t` + `ring_h` + ~4 mm), head diameter (`head_d`)
- `body_len`, `body_w`, `fan_angle`, `fan_face`, `fan_d`, `fan_len`
- USB-C port on the right side face: `usb_x`, `usb_z` (then run the plug collision check: `part="usbcheck"` must render empty)

Then re-render and check the clearance at ±30° tilt and the tipping stability.

## Česky

Stojánek na stůl pro odsávačku MECHANIC WindFlow X, tisk na 3D tiskárně.

Odsávačka visí mezi dvěma stojnami na dvou přiložených rýhovaných šroubech
(M4 x 16), které procházejí stojnami do jejích boků. Otvory v bocích jsou slepé
a bez závitu, proto se odsávačka rozebere, otvory se provrtají skrz a na
vnitřní stranu každé stěny se přilepí nízká čtvercová matice M4 (DIN 562),
viz Sestavení. Šrouby jsou
osa náklonu i jeho aretace (povolit, naklonit, utáhnout); plocha s ventilátorem
už sama míří dolů a stojánek přidá ±30°. Přítlačné kroužky na vnitřní straně
stojen určují, kde stojna tlačí. Stojny jsou skloněné dozadu, aby jim USB-C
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
| `output/print_all_socket.stl`, `output/print_all_countersunk.stl` | všechny tři díly na jedné podložce v orientaci pro tisk, 169 x 224 mm |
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
matice M3 (DIN 562); případně 4 samolepicí gumové nožičky (10 mm). Pro
odsávačku: 2x nízká čtvercová matice M4 (DIN 562) a lepidlo.

### Sestavení

1. Odsávačka: rozeberte ji, oba slepé otvory v bocích provrtejte skrz stěnu
   (4,5 mm) a na vnitřní stranu každé stěny přilepte nízkou čtvercovou matici
   M4 (DIN 562) středem na otvor. Dotažený šroub matici přitáhne ke stěně,
   lepidlo ji jen drží na místě. Šroub zajede 8,6 mm do těla: stěna smí mít
   nejvýš asi 6 mm a za maticí musí být volné místo 8,6 mm minus stěna minus
   2,2 mm pro konec šroubu.
2. Do kapes na vnitřní straně pat stojen zasuňte čtvercové matice.
3. Stojny vložte do lůžek v základně a zespodu přišroubujte (2 šrouby na stojnu).
4. Odsávačku podržte mezi stojnami a zašroubujte rýhované šrouby.

### Soubory

- `stand.scad` – parametrický model (OpenSCAD 2021.01). V Customizeru:
  `part` (sestava / všechny tištěné díly / základna / pravá a levá stojna / obě stojny), `show_device`,
  `show_hardware`, `head_type`, `tilt`.
- Potřebuje knihovnu [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib),
  připojenou přes `use <OpenscadPrintLib/holes/...>` (counterbore, countersink,
  bridged_hole): naklonujte ji vedle
  tohoto projektu (`..\OpenscadPrintLib`) a složku, ve které leží, přidejte do
  `OPENSCADPATH` (viz její README).
- `render.ps1` – vytvoří STL a náhledy do `output/`.
- `questionnaire/index.html` – měřicí list s výkresy.

### Stav

Rozměry odsávačky jsou **odhad z fotek**. Před tiskem je potřeba změřit a
doplnit (oddíly Extractor a Screws ve `stand.scad`):

- `body_t` – vzdálenost bočních ploch s otvory pro šrouby (na 0,1 mm)
- `hole_back`, `hole_off` – poloha otvoru (od výfuku, od středu)
- jsou otvory na obou bocích přesně proti sobě?
- rýhované šrouby: závit (`screw_d`), délka závitu (musí být > `arm_t` + `ring_h` + asi 4 mm), průměr hlavy (`head_d`)
- `body_len`, `body_w`, `fan_angle`, `fan_face`, `fan_d`, `fan_len`
- USB-C na pravém boku: `usb_x`, `usb_z` (pak kontrola kolize konektoru: `part="usbcheck"` musí vyjít prázdný)

Pak znovu vyrenderovat a zkontrolovat vůli při náklonu ±30° a stabilitu proti převržení.

## License

MIT, see [LICENSE](LICENSE).

## AI Disclosure

Model and documentation were created with the help of Claude Code (Anthropic).
