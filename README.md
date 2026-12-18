# WindFlowXStand

[English](#english) | [Česky](#česky)

## English

3D-printed desk stand for the MECHANIC WindFlow X fume extractor.

A one-piece sleeve slides onto the exhaust end of the extractor. At the back,
the flexing side walls carry pins that snap into the two blind
holes in the extractor's exhaust cap (there is no thread in them; nothing to
open, drill or glue). Further forward each side wall has a boss with a slot
from the back end for a low square nut M4 (DIN 562). The sleeve hangs between
two arms on the two included knurled thumb screws (M4 x 16), which go through
the arms into these nuts. The screws are the tilt pivot and the tilt lock (loosen, tilt, tighten); the fan face
already looks down, and the stand adds ±30°. Contact rings on the inner faces
of the arms press on the nut bosses of the sleeve. The arms lean back so the USB-C plug
on the right-hand side clears them at any tilt. The look follows the extractor:
flat faces, 45° chamfers, cut corners, an octagonal base and grille-like grooves.

### Parts

| File | Print |
|---|---|
| base: one of the variants below | flat on the bed |
| `output/arm_right.stl` | lying on its flat outer face (layers run along the arm, nut pockets open upward) |
| `output/arm_left.stl` | the same, mirrored |
| `output/sleeve.stl` | standing on the exhaust end (walls vertical, nut slots open on the bed, pins with 45° cones); print in PETG, the walls have to flex |
| `output/print_all_<variant>.stl` | all four parts on one plate in print orientation, 238 x 228 mm |

The M3 holes in the arms lie horizontally when printed: they are round with a
short one-layer bridge on top (`bridged_hole`), so the bolts go in without
drilling. Silver or aluminium-grey matte filament matches the extractor.

### Bill of materials

| Qty | Item | Where |
|---|---|---|
| 1 | base, printed (one variant, see Base variants) | on the desk |
| 2 | arm, printed (`arm_right`, `arm_left`) | in the sockets of the base |
| 1 | sleeve, printed in PETG | on the extractor |
| 4 | M3 bolt, length by base variant: M3x12 socket head (ISO 4762) or M3x16 countersunk (ISO 10642) | arms to base, from below |
| 4 | square nut M3 (DIN 562) | pockets in the arm feet |
| 2 | low square nut M4 (DIN 562) | bosses of the sleeve |
| 2 | knurled thumb screw M4 x 16 (included with the extractor) | through the arms into the sleeve, tilt pivot |
| 4 | thin stick-on felt pad, about 10 mm (optional) | under the base, flush with the short edges |

### Base variants

The arms are bolted to the base from below with M3 bolts; the base comes in
three variants for two kinds of bolt head (`head_type`). The bolt has to pass
the nut in the arm foot by at least 1 mm and must not reach the end of the
10 mm hole in the arm.

| Variant (files) | Bolt (4x) | Also fits | Recess from below | Printing |
|---|---|---|---|---|
| socket head (default): `base_socket.stl`, `print_all_socket.stl` | M3x12, ISO 4762 | M3x14 (M3x10 too short) | counterbore 6.4 mm, 3.2 mm deep | two bridge layers in the model above the head bore (`layer_h` = slicer layer height) |
| socket head, slicer bridges: `base_socket_slicer_bridge.stl`, `print_all_socket_slicer_bridge.stl` | M3x12, ISO 4762 | M3x14 | the same, plain | Bambu Studio / OrcaSlicer with "Bridge counterbore holes" on (`bridge_in_model = false`) |
| countersunk: `base_countersunk.stl`, `print_all_countersunk.stl` | M3x16, ISO 10642 | only M3x16 (M3x14 too short, M3x18 too long) | 90° countersink | 45° overhang, prints as it is |

Bridges over the counterbores: the bolt head bore is wider than the bolt
hole, so the roof above it hangs in the air. The default variant has the
bridges in the model: two layers that each span one direction, sized for
`layer_h` (keep it equal to the slicer layer height). The `slicer_bridge`
variant has a plain counterbore and leaves the bridges to the slicer: turn on
its option "Bridge counterbore holes" (Bambu Studio: group Advanced, find it by searching "bridge";
OrcaSlicer has the same name). Use it if the slicer bridges come
out cleaner or you print with a layer height other than `layer_h`.

Generating: `render.ps1` makes all variants into `output/` (run it after
changing `stand.scad`). One part by hand in OpenSCAD (Customizer or
command line):

```powershell
& "C:\Program Files\OpenSCAD\openscad.exe" -o base.stl -D 'part="base"' -D 'head_type="countersunk"' stand.scad
```

`part` = `base` or `print_all`; `head_type` = `socket` or `countersunk`;
add `-D bridge_in_model=false` for the slicer bridge variant (socket head
only), and `-D layer_h=0.16` for another layer height. In Windows PowerShell
5.1 write the quotes as `'part=\"base\"'`.

### Print settings (Bambu Studio, PETG)

All parts in one filament, PETG (the sleeve walls have to flex). Tested on a
Bambu Lab printer; what helped or is recommended:

- Layer height 0.2 mm: the bridges in the model (bolt holes, counterbores)
  are made for it (`layer_h`). No supports.
- Sparse infill 15 % (the default): the base then weighs about 88 g, enough
  for the close-to-the-work configuration without ballast (it needs at
  least about 70 g). Do not go below about 10 % (about 80 g); the slicer
  shows the weight after slicing. Tested: with 15 % the close-to-the-work
  configuration does not tip over. Optional: 20 to 25 % (about 96 to 103 g)
  for a little more margin against a tug on the cable.
- Rough top face of the base on one side: the first base came out rough
  and glossy along the edge and the sockets on one side only (flow
  calibrated, auxiliary part cooling fan off). With the base turned 90° on
  the plate the defect was gone, so it depends on the direction the base
  lies on the printer (top layer direction or part cooling from one side of
  the toolhead). This was on the printer used for testing; on another
  printer the default orientation may be fine. If the top face comes out
  rough on one side, try turning the base 90° on the plate.
- Z hop when retract 0.4 mm (Printer settings, Extruder; type Slope or
  Spiral) and "Avoid crossing walls" on: above the top face of the arm only
  the contact ring and the foot flange still print, and without z hop the
  nozzle drags over the finished face between them and tears it.
- If PETG oozes a lot, increase the retraction slightly.
- The bottom of the arm feet has a sharp bed edge (no chamfer, so the feet
  sit straight in the sockets): if the first layer bulges out and the foot
  goes into its socket stiffly, scrape the edge with a knife.

### Assembly

1. Slide the sleeve onto the exhaust end of the extractor until both pins
   snap into the holes in the exhaust cap.
2. Slide a square nut M4 into each boss from the back end (the slot opens
   on the exhaust side); the thumb screw then keeps it in place.
3. Push a square nut M3 into each pocket on the inner side of the arm feet.
4. Set the arms into the sockets in the base and bolt them from below
   (2 bolts per arm).
5. Hold the extractor with the sleeve between the arms and screw the thumb
   screws through the arms into the nuts in the sleeve.

If the one-piece sleeve cracks when sliding on, the fallback is a sleeve made
of two halves bolted together.

### Configurations

The same parts go together in two ways; the arm bolts are symmetric about
the foot centre, so each arm fits its socket either way round.

1. **Standard:** as in the previews. The pivot is 74 mm from the back edge
   and 95 mm from the front edge of the base; the base keeps the extractor
   from tipping over without extra weight.
2. **Close to the work:** each arm turned 180° and put into the opposite
   socket, the extractor hung in turned round. The pivot is then 16 mm from
   the edge it blows over, so the extractor gets right up to the work. Its
   centre of gravity is then up to about 37 mm past that edge (full tilt,
   extractor with sleeve 108 g). The printed base (88 g, its centre 84.5 mm
   from the edge) holds it with a margin of about 1.9 without ballast; it
   needs at least about 70 g for a margin of 1.5. Previews:
   `output/preview_close_assembly.png`, `output/preview_close_side.png`
   (`config = "close"` in the Customizer).

### Files

- `stand.scad` – parametric model (OpenSCAD 2021.01). In the Customizer:
  `part` (assembly / print_all / base / arm_right / arm_left / arms / sleeve), `show_device`,
  `show_hardware`, `head_type`, `tilt`, `config` (standard / close).
- Requires the library [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib),
  attached with `use <OpenscadPrintLib/holes/...>` (counterbore, countersink,
  bridged_hole, nut_pockets): clone it next to this
  project (`..\OpenscadPrintLib`) and add the folder that holds it to `OPENSCADPATH`
  (see its README).
- `render.ps1` – renders the STLs and preview images into `output/`.

### Status

Measured with a caliper (marked MEASURED in `stand.scad`): side faces apart
(`body_t` 51.26), side face height and length (`body_w` 57.39, `body_len`
102.66), blind hole centre (`hole_back` 5.11 from the exhaust end, `hole_top`
21.42 below the top edge) and diameter (`hole_d` 3.96), USB-C port (34 to 42.6
from the exhaust end, `usb_x` 38.3), the narrower back end (`back_h` 49.3
high up to 15 mm from the end, `h30` 53.5 at 30 mm, `back_t` 51 wide; exhaust
cap `cap_len` 14; edges rounded about r 1.5). The sleeve follows this profile.
The plug collision check
(`part="usbcheck"`) renders empty over ±30°.

Still estimates (they only shape the preview of the extractor): `fan_angle`,
`fan_face`, `fan_d`, `fan_len`, `usb_z`; the
thumb screw head diameter `head_d`.

Tested: the whole stand printed in PETG and assembled in both
configurations. The sleeve without tongue slots (`tongue_len = 0`) fits, the
USB-C plug goes in at full tilt, the arm feet (square-edged bottom) stand
straight in the sockets, both configurations go together without force, and
the close-to-the-work configuration does not tend to tip over with a base
printed at 15 % infill.

Feet: the stand tips over its feet, not over the base edge. Rubber feet in
recesses about 18 mm in from the edge made the close-to-the-work
configuration unstable, so the recesses were dropped. If you want feet, stick
thin felt pads flush with the short edges; tested, the stand stays stable with
them.

### Possible changes

- Square base with ballast: 117 x 117 mm instead of 169 x 117 mm, shortened
  only at the front, with 6 M12 nuts DIN 934 (19 mm across flats, 10 mm high,
  about 17 g each): 4 in a row along the front edge and 2 in a second row
  between the arm feet. The arms stay as they are and both configurations keep
  working. Calculated margin against tipping in the close-to-the-work
  configuration at full tilt: about 3.4 with 6 nuts (1.9 with the current
  base). Fewer nuts work too: 2 in the front corners give about 1.8, without
  nuts it tips over (0.9). The centre of gravity of the extractor is an
  estimate. Planned for later as one more base variant; the current base
  stays.
  - Pockets: closed hex cavities inside the base, corners pointing to the
    sides, 0.3 mm clearance per side (about 19.6 mm across flats), so the nut
    drops in freely. Nothing may be pressed in by force: the half-printed base
    could come off the bed or shift. Depth exactly the measured nut height,
    rounded to the 0.2 mm layer, so the nut cannot stick out into the nozzle's
    path. Base about 13 mm: 1 mm floor, 10 mm pocket, 2 mm top; the first top
    layer lies on the nut and only bridges the 12 mm thread hole.
  - Printing: a pause in Bambu Studio (right-click on the layer slider, "Add
    pause") after the last layer of the pockets, while they are open upwards;
    drop the nuts in, put a drop of hot glue (or another glue) into each
    nut's thread hole against rattling and resume. The nuts stay closed inside
    the base. The glue must not get under the nut (it would lift it) nor
    above its top face (both would be in the nozzle's path).
  - The bolt head recesses get 4 mm deeper (counterbore 7.2 mm instead of
    3.2 mm), so the same bolts fit as now; the extractor sits 4 mm higher.
- Alternative sleeve (not made): the exhaust end of the extractor is slanted
  at the top, so the sleeve sticks out past it there. Cut a wedge off the back
  end at the top (5.72 mm deep at the top edge, ending 19.08 mm below it; the
  pins at 21.4 mm stay untouched) and print the sleeve front end down without
  supports. For that the nut bosses run on to the front end of the sleeve
  (they stand on the bed; position, bolt hole and nut slot stay), and the
  one-layer bridge of the M4 bolt hole moves to the exhaust side. The nut
  slot then opens upward.
- USB-C power does not work with a USB-C to USB-C cable: the extractor most
  likely lacks the 5.1 kOhm pull-down resistors on CC1 and CC2 (one per pin to
  GND, never tie CC1 and CC2 together; SMD code 512). Look for unpopulated pads
  next to the connector. Needs the extractor opened. Until then a USB-A to
  USB-C cable or adapter works (tested with a USB-A to USB-C adapter). The stand is not affected as long as the port stays
  where it is.

## Česky

Stojánek na stůl pro odsávačku MECHANIC WindFlow X, tisk na 3D tiskárně.

Na zadní konec odsávačky (výfuk) se nasune jednodílná objímka. Vzadu nesou
pružné boky výstupky, které zacvaknou do dvou slepých otvorů
v zadním víčku odsávačky (závit v nich není; nic se nerozebírá, nevrtá ani
nelepí). Dál vpředu má každý bok nálitek se zářezem od zadního konce pro nízkou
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
| podstava: jedna z variant níže | naplocho na podložku |
| `output/arm_right.stl` | naležato na rovné vnější ploše (vrstvy po délce stojny, kapsy na matice nahoru) |
| `output/arm_left.stl` | totéž, zrcadlově |
| `output/sleeve.stl` | nastojato na zadním konci (stěny svisle, zářezy na matice otevřené na podložku, výstupky s kužely 45°); tisknout z PETG, boky musí pružit |
| `output/print_all_<varianta>.stl` | všechny čtyři díly na jedné podložce v orientaci pro tisk, 238 x 228 mm |

Otvory M3 ve stojnách leží při tisku vodorovně: jsou kulaté s krátkým mostem
přes jednu vrstvu nahoře (`bridged_hole`), takže šrouby projdou bez vrtání.
K odsávačce ladí stříbrný nebo hliníkově šedý matný filament.

### Kusovník

| Počet | Položka | Kam |
|---|---|---|
| 1 | podstava, tištěná (jedna varianta, viz Varianty podstavy) | na stůl |
| 2 | stojna, tištěná (`arm_right`, `arm_left`) | do lůžek podstavy |
| 1 | objímka, tištěná z PETG | na odsávačku |
| 4 | šroub M3, délka podle varianty podstavy: M3x12 s válcovou hlavou (ISO 4762) nebo M3x16 se zapuštěnou hlavou (ISO 10642) | stojny k podstavě, zespodu |
| 4 | čtvercová matice M3 (DIN 562) | kapsy v patách stojen |
| 2 | nízká čtvercová matice M4 (DIN 562) | nálitky objímky |
| 2 | rýhovaný šroub M4 x 16 (přiložený k odsávačce) | přes stojny do objímky, osa náklonu |
| 4 | tenká samolepicí filcová podložka, asi 10 mm (nepovinné) | pod podstavu, zarovnané s okrajem kratších stran |

### Varianty podstavy

Stojny se k podstavě přišroubují zespodu šrouby M3; podstava je ve třech
variantách pro dva druhy hlavy šroubu (`head_type`). Šroub musí projít maticí
v patě stojny aspoň o 1 mm a nesmí dosáhnout na konec 10 mm hluboké díry ve
stojně.

| Varianta (soubory) | Šroub (4x) | Vejde se i | Zahloubení zespodu | Tisk |
|---|---|---|---|---|
| válcová hlava (výchozí): `base_socket.stl`, `print_all_socket.stl` | M3x12, ISO 4762 | M3x14 (M3x10 není dost dlouhý) | válcové 6,4 mm, hloubka 3,2 mm | dvě vrstvy mostů v modelu nad otvorem pro hlavu (`layer_h` = výška vrstvy ve sliceru) |
| válcová hlava, mosty ze sliceru: `base_socket_slicer_bridge.stl`, `print_all_socket_slicer_bridge.stl` | M3x12, ISO 4762 | M3x14 | totéž, obyčejné | Bambu Studio / OrcaSlicer se zapnutou volbou „Bridge counterbore holes“ (`bridge_in_model = false`) |
| zapuštěná hlava: `base_countersunk.stl`, `print_all_countersunk.stl` | M3x16, ISO 10642 | jen M3x16 (M3x14 není dost dlouhý, M3x18 je moc dlouhý) | kuželové 90° | převis 45°, tiskne se tak, jak je |

Mosty nad zahloubeními: otvor pro hlavu šroubu je širší než otvor pro šroub,
takže strop nad ním visí ve vzduchu. Výchozí varianta má mosty přímo v
modelu: dvě vrstvy, každá přemosťuje jedním směrem, nastavené na `layer_h`
(musí odpovídat výšce vrstvy ve sliceru). Varianta `slicer_bridge` má obyčejné
zahloubení a mosty nechává na sliceru: zapnout v něm volbu pro přemostění
zahloubených otvorů „Bridge counterbore holes“ (Bambu Studio: skupina
Advanced, najde se hledáním „bridge“; OrcaSlicer má stejný název). Hodí se, když slicer dělá mosty čistší, nebo
když tisknete s jinou výškou vrstvy než `layer_h`.

Generování: `render.ps1` vytvoří všechny varianty do `output/` (spustit po
každé změně `stand.scad`). Jeden díl ručně v OpenSCADu (Customizer nebo
příkazová řádka):

```powershell
& "C:\Program Files\OpenSCAD\openscad.exe" -o base.stl -D 'part="base"' -D 'head_type="countersunk"' stand.scad
```

`part` = `base` nebo `print_all`; `head_type` = `socket` nebo `countersunk`;
pro variantu s mosty ze sliceru přidat `-D bridge_in_model=false` (jen
válcová hlava) a pro jinou výšku vrstvy `-D layer_h=0.16`. Ve Windows
PowerShellu 5.1 psát uvozovky jako `'part=\"base\"'`.

### Nastavení tisku (Bambu Studio, PETG)

Všechny díly z jednoho filamentu, PETG (boky objímky musí pružit). Vyzkoušeno
na tiskárně Bambu Lab; co pomohlo nebo se doporučuje:

- Výška vrstvy 0,2 mm: mosty v modelu (otvory pro šrouby, zahloubení) jsou
  na ni nastavené (`layer_h`). Bez podpěr.
- Výplň 15 % (výchozí): podstava pak váží asi 88 g, což stačí pro
  konfiguraci blízko práce bez zátěže (potřebuje aspoň asi 70 g). Nejít pod
  asi 10 % (asi 80 g); slicer ukáže hmotnost po slicování. Vyzkoušeno:
  s 15 % se konfigurace blízko práce nepřevrací. Volitelně 20 až 25 % (asi
  96 až 103 g) pro o něco větší rezervu proti zatažení za kabel.
- Drsná horní plocha podstavy na jedné straně: první podstava vyšla drsná
  a lesklá podél okraje a lůžek jen na jedné straně (průtok zkalibrovaný,
  pomocný ventilátor vypnutý). S podstavou otočenou na podložce o 90° vada
  zmizela, takže záleží na tom, jak podstava na tiskárně leží (směr horní
  vrstvy nebo chlazení z jedné strany tiskové hlavy). Platí to pro
  tiskárnu, na které se zkoušelo; na jiné může být výchozí orientace v
  pořádku. Když horní plocha vyjde na jedné straně drsná, zkuste podstavu
  na podložce otočit o 90°.
- Z hop when retract 0,4 mm (nastavení tiskárny, Extruder; typ Slope nebo
  Spiral) a zapnuté „Avoid crossing walls“: nad horní plochou ramene se už
  tiskne jen přítlačný kroužek a zesílení patky a bez zvednutí tryska mezi
  nimi přejíždí po hotové ploše a trhá ji.
- Když PETG hodně vytéká, mírně zvětšit retrakci.
- Spodek patek ramen má u podložky ostrou hranu (bez zkosení, aby stojny
  stály v lůžkách rovně): když se první vrstva rozteče a patka jde do lůžka
  ztuha, hranu seškrábnout nožem.

### Sestavení

1. Objímku nasuňte na zadní konec odsávačky, až oba výstupky zacvaknou do
   otvorů v zadním víčku.
2. Do každého nálitku zasuňte zezadu (od výfuku) čtvercovou matici M4;
   pak ji drží rýhovaný šroub.
3. Do kapes na vnitřní straně pat stojen zasuňte čtvercové matice M3.
4. Stojny vložte do lůžek v podstavě a zespodu přišroubujte (2 šrouby na stojnu).
5. Odsávačku s objímkou podržte mezi stojnami a rýhované šrouby zašroubujte
   přes stojny do matic v objímce.

Kdyby jednodílná objímka při nasouvání praskla, náhradou bude objímka ze dvou
polovin sešroubovaných k sobě.

### Konfigurace

Stejné díly jdou sestavit dvěma způsoby; šrouby patky jsou souměrné kolem
středu patky, takže stojna sedí v lůžku v obou směrech.

1. **Základní:** jako na náhledech. Osa náklonu je 74 mm od zadního a 95 mm
   od předního okraje podstavy; podstava drží odsávačku proti převržení bez
   další zátěže.
2. **Blízko práce:** každá stojna otočená o 180° a vložená do protějšího
   lůžka, odsávačka zavěšená obráceně. Osa náklonu je pak 16 mm od okraje,
   přes který odsávačka fouká, takže se dostane až k práci. Její těžiště je
   pak až asi 37 mm za tímto okrajem (plný náklon, odsávačka s objímkou
   108 g). Vytištěná podstava (88 g, její střed 84,5 mm od okraje) ji udrží
   s rezervou asi 1,9 bez zátěže; pro rezervu 1,5 musí vážit aspoň asi 70 g.
   Náhledy: `output/preview_close_assembly.png`,
   `output/preview_close_side.png` (v Customizeru `config = "close"`).

### Soubory

- `stand.scad` – parametrický model (OpenSCAD 2021.01). V Customizeru:
  `part` (sestava / všechny tištěné díly / základna / pravá a levá stojna / obě stojny / objímka), `show_device`,
  `show_hardware`, `head_type`, `tilt`, `config` (základní / blízko práce).
- Potřebuje knihovnu [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib),
  připojenou přes `use <OpenscadPrintLib/holes/...>` (counterbore, countersink,
  bridged_hole, nut_pockets): naklonujte ji vedle
  tohoto projektu (`..\OpenscadPrintLib`) a složku, ve které leží, přidejte do
  `OPENSCADPATH` (viz její README).
- `render.ps1` – vytvoří STL a náhledy do `output/`.

### Stav

Změřeno posuvkou (ve `stand.scad` označeno MEASURED): vzdálenost boků
(`body_t` 51,26), výška a délka boku (`body_w` 57,39, `body_len` 102,66),
střed slepého otvoru (`hole_back` 5,11 od výfuku, `hole_top` 21,42 pod horní
hranou) a jeho průměr (`hole_d` 3,96), USB-C (34 až 42,6 od výfuku, `usb_x`
38,3), užší zadní konec (`back_h` výška 49,3 do 15 mm od konce, `h30` 53,5 ve
30 mm, `back_t` šířka 51; víčko `cap_len` 14; hrany zaoblené asi r 1,5).
Objímka tento tvar kopíruje. Kontrola kolize konektoru (`part="usbcheck"`) vychází v rozsahu ±30°
prázdná.

Zbývá odhad (ovlivňuje jen náhled odsávačky): `fan_angle`, `fan_face`,
`fan_d`, `fan_len`, `usb_z`; průměr hlavy
rýhovaného šroubu `head_d`.

Vyzkoušeno: celý stojánek vytištěný z PETG a sestavený v obou
konfiguracích. Objímka bez zářezů jazýčků (`tongue_len = 0`) sedí, konektor
USB-C jde zasunout i při plném náklonu, patky stojen (spodek bez zkosení)
stojí v lůžkách rovně, obě konfigurace jdou smontovat bez násilí a
konfigurace blízko práce s podstavou vytištěnou s výplní 15 % nemá tendenci
se převrátit.

Nožičky: stojánek se převrací přes nožičky, ne přes hranu podstavy. Gumové
nožičky ve vybráních asi 18 mm od okraje udělaly konfiguraci blízko práce
nestabilní, proto byla vybrání zrušená. Kdo chce nožičky, ať nalepí tenké
filcové podložky zarovnané s okrajem kratších stran; vyzkoušeno, stojánek s nimi
zůstává stabilní.

### Výhled

- Čtvercová podstava se zátěží: 117 x 117 mm místo 169 x 117 mm, zkrácená jen
  vpředu, se 6 maticemi M12 DIN 934 (klíč 19 mm, výška 10 mm, asi 17 g kus):
  4 v řadě podél předního okraje a 2 ve druhé řadě mezi patkami stojen. Stojny
  zůstanou beze změny a obě konfigurace fungují dál. Vypočtená rezerva proti
  převržení v konfiguraci blízko práce při plném náklonu: asi 3,4 se
  6 maticemi (dnešní podstava 1,9). Stačí i méně: 2 matice v předních rozích
  dají asi 1,8, bez matic se převrátí (0,9). Těžiště odsávačky je odhad.
  Výhledově jako další varianta podstavy, dosavadní podstava zůstane.
  - Kapsy: uzavřené šestihranné dutiny uvnitř podstavy, rohy ke stranám, vůle
    0,3 mm na každou stranu (asi 19,6 mm přes plochy), takže matice volně
    spadne. Nic se nesmí zatlačovat silou: rozpracovaná podstava by se mohla
    utrhnout od podložky nebo posunout. Hloubka přesně podle změřené matice,
    zaokrouhlená na vrstvu 0,2 mm, aby matice nevyčnívala do dráhy trysky.
    Podstava asi 13 mm: dno 1 mm, kapsa 10 mm, strop 2 mm; první vrstva stropu
    leží na matici a mostem překlene jen závitový otvor 12 mm.
  - Tisk: pauza v Bambu Studiu (pravým tlačítkem na posuvník vrstev, „Add
    pause“) po poslední vrstvě kapes, kdy jsou otevřené nahoru; vložit matice, proti chrastění
    kápnout tavné (nebo jiné) lepidlo do závitového otvoru každé matice a
    pokračovat. Matice zůstanou uzavřené uvnitř podstavy. Lepidlo nesmí pod
    matici (nadzvedlo by ji) ani nad její horní plochu (obojí by bylo v dráze
    trysky).
  - Zahloubení pro hlavy šroubů bude o 4 mm hlubší (válcové 7,2 mm místo
    3,2 mm), takže stačí stejné šrouby jako dnes; odsávačka bude o 4 mm výš.
- Alternativní objímka (neprovedeno): zadní plocha odsávačky je nahoře
  šikmá, objímka ji tam přesahuje. U zadního konce nahoře odříznout klín
  (5,72 mm hluboký u horní hrany, končí 19,08 mm pod ní; výstupky ve 21,4 mm
  zůstanou) a objímku tisknout předním koncem dolů bez podpěr. Nálitky na
  matice k tomu povedou až k přednímu konci objímky (stojí na podložce; poloha,
  otvor i zářez na matici zůstanou) a most z jedné vrstvy v otvoru pro šroub
  M4 se přesune na stranu k výfuku. Zářez na matici se pak otevře nahoru.
- Napájení z USB-C nefunguje s kabelem USB-C na USB-C: odsávačce nejspíš
  chybí rezistory 5,1 kOhm na pinech CC1 a CC2 (každý pin vlastní rezistor na
  zem, CC1 a CC2 nikdy nespojovat; SMD s kódem 512). Hledat neosazená místa
  u konektoru. Vyžaduje rozebrání odsávačky. Do té doby funguje kabel nebo
  adaptér USB-A na USB-C (vyzkoušeno s adaptérem USB-A na USB-C). Stojánku se to netýká, pokud port zůstane na stejném místě.

## License

CC BY-NC-SA 4.0 (no commercial use) for the whole project (model, STL, previews, documentation), see [LICENSE](LICENSE). The library [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib) is a separate project under the same license.

CC BY-NC-SA 4.0 (bez komerčního využití) pro celý projekt (model, STL, náhledy, dokumentace), viz [LICENSE](LICENSE). Knihovna OpenscadPrintLib je samostatný projekt pod stejnou licencí.

## AI Disclosure

Model a dokumentace vznikly s pomocí Claude Code (Anthropic).

Model and documentation were created with the help of Claude Code (Anthropic).
