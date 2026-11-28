---
name: garment-reference-sheet
description: Turn raw phone photos of a single real garment into clean, composited reference sheets (front/back + construction details) plus a written garment spec, for use as image references in Google Flow, Veo, Midjourney --cref, Runway or any other generative video/image tool that needs to keep one specific garment consistent across shots. Use whenever someone supplies photos of a jacket, coat, shirt, dress, trousers or accessory and asks for a reference image, reference sheet, style sheet, consistency reference, or "something I can feed to Flow".
---

# Garment reference sheet

Build **photographic** reference sheets from the user's own photos. Do **not** generate a
synthetic/AI image of the garment — an AI redraw invents buttons, weave scale and trim and
defeats the whole point. The value here is that every pixel is the real garment.

## Output

Two JPEGs plus one Markdown spec:

| File | Contents | Purpose in Flow |
| --- | --- | --- |
| `<slug>-ref-A-front-back.jpg` | Flat-lay front and back, side by side, equal height | Primary image reference — silhouette, proportion, closure |
| `<slug>-ref-B-details.jpg` | 4–6 tiles: collar, cuff/sleeve, buttons, trim, fabric macro | Secondary reference — hardware, trim, weave |
| `<slug>-spec.md` | Written description + a paste-ready prompt block | Text prompt to pair with the images |

**Never bake text labels into the sheets.** Captions and arrows leak into generated frames as
garbled lettering. Keep the sheets pure imagery; all naming lives in the spec file.

## Procedure

### 1. Sort the photos
Group the supplied shots into: full front, full back, and detail macros. Note which photos share
a lighting condition — flat-lays on a bed and macros under indoor light usually do not match, and
you will have to grade them together in step 3.

### 2. Crop each source
One `ffmpeg` call per crop. `crop=W:H:X:Y` where X,Y is the top-left corner:

```bash
ffmpeg -y -loglevel error -i IN.jpg -vf "crop=1200:1260:0:290" -q:v 2 OUT.jpg
```

Crop rules:
- Full shots: tight to the garment, but keep the whole silhouette including sleeve ends.
- Detail shots: fill the frame with the feature. Crop out hands, feet, furniture and floor —
  anything recognisably "a room" will push the generator toward a snapshot look.
- **Always view each crop before composing.** Read the file back and check the framing;
  do not trust the numbers.

### 3. Match the tones
Macro shots are usually warmer and lighter than flat-lays. Pull them into line, then re-view:

```bash
GRADE="eq=saturation=0.30:gamma=0.80:brightness=-0.045:contrast=1.08"
ffmpeg -y -loglevel error -i IN.jpg -vf "crop=1000:620:125:730,$GRADE" -q:v 2 OUT.jpg
```

Tune per garment: `saturation` below ~0.35 neutralises a colour cast on black/grey/navy cloth;
`gamma` below 1 deepens the blacks. For a saturated garment, leave `saturation` near 1 and
correct the cast with `colorbalance=rm=…:gm=…:bm=…` instead. A sheet whose tiles disagree about
the garment's colour will produce an inconsistent garment in Flow.

### 4. Compose
`scripts/build_sheet.sh` places pre-cropped tiles on a flat canvas. Each tile is scaled to cover
its box and centre-cropped, so the box aspect ratio does not have to match the source.

```bash
scripts/build_sheet.sh OUT.jpg WIDTHxHEIGHT BG_HEX path:x:y:w:h [path:x:y:w:h ...]
```

Canvas conventions: 60 px outer padding, 50 px gutters, background `EFEAE2` (warm neutral — reads
as seamless paper and keeps attention on the garment). Long edge 2500–3000 px.

Sheet A, two panels of equal height:
```bash
scripts/build_sheet.sh jacket-ref-A-front-back.jpg 2890x1520 EFEAE2 \
  front.jpg:60:60:1333:1400 \
  back.jpg:1453:60:1377:1400
```

Sheet B, two large tiles over three small ones:
```bash
scripts/build_sheet.sh jacket-ref-B-details.jpg 2570x1660 EFEAE2 \
  collar.jpg:60:60:1200:900    cuff.jpg:1310:60:1200:900 \
  yoke.jpg:60:1010:783:590     buttons.jpg:893:1010:783:590 \
  texture.jpg:1726:1010:783:590
```

### 5. Check the result
Read both finished sheets back and confirm: no cropped-off sleeve ends, no stray body parts or
furniture, tiles agree on colour, every distinguishing feature is legible at tile size. Fix and
recompose rather than shipping a sheet with a flaw in it.

### 6. Write the spec
Produce `<slug>-spec.md` from `references/spec-template.md`. Describe only what is visible in the
photos. Count the buttons. Name the weave. Do not guess at brand, fibre content or price.

## Requirements

`ffmpeg` on PATH. No Python, no Pillow, no network. `drawtext` is not required and not used.

## Further reading

- `references/flow-prompting.md` — how to attach the sheets in Google Flow and keep a garment
  consistent across shots.
- `references/spec-template.md` — the garment spec structure and its paste-ready prompt block.
