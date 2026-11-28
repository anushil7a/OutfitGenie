# Using the sheets in Google Flow (and other generators)

## Attach order

Flow weights the first reference most heavily.

1. **Sheet A (front/back)** — attach first. This sets silhouette, length, proportion and closure.
2. **Sheet B (details)** — attach second. This supplies hardware, trim and weave.
3. Paste the prompt block from the spec file as the text prompt.

If a tool accepts only one image reference, use Sheet A and lean harder on the written spec for
the details. If it accepts three, add a single tight crop of the one feature that keeps drifting.

## Writing the prompt

State the garment once, in full, at the top of the prompt, then describe the shot. Generators
drop detail that appears late in a long prompt.

> A person wearing **the exact black herringbone jacket shown in the reference images** — boxy
> cropped cut, black-and-white tweed braid trim on the collar, five engraved antique-silver
> buttons. Walking through a covered market at golden hour, handheld medium shot, 35mm.

Name the garment as "the exact jacket shown in the reference images". Phrasing it as a
description alone ("a black jacket with tweed trim") invites the model to design its own.

## Keeping it consistent across shots

- **Reuse the identical pair of sheets for every shot.** Swapping in a frame you generated
  earlier compounds drift — each generation is a lossy copy of the last.
- **Keep the garment sentence byte-identical** between prompts. Vary only the scene, camera and
  action text.
- **Lock the seed** where the tool exposes one, when you want two shots to match closely.
- **Re-attach the sheets on every generation.** Do not rely on the tool remembering the
  reference from a previous run in the same project.

## Known failure modes

| Symptom | Cause | Fix |
| --- | --- | --- |
| Buttons change shape or count between shots | Buttons too small in the reference | Add a tight single-button crop as a third reference; state the count in the prompt |
| Trim renders as plain piping or disappears | Trim is a fine detail at full-garment scale | Make the trim tile larger on Sheet B; name it explicitly ("black-and-white woven tweed braid edging") |
| Garment colour drifts warm or washes to grey | Tiles disagreed on colour, or the scene lighting overrides | Re-grade the sheets to agree; add "deep matte black, not grey" to the prompt |
| Generated garment looks like a snapshot of clothing on a bed | Background clutter in the reference crops | Re-crop tighter; the sheets should read as flat studio imagery |
| Silhouette becomes a generic fitted blazer | Text prompt described it loosely | Put the cut first in the sentence: "boxy, cropped, dropped-shoulder" |

## Why photos and not an AI-generated reference

A generated "clean studio version" of the garment is already one lossy step away from the real
thing — it will have invented the button engraving, the braid weave and the herringbone scale.
Feeding that into Flow compounds the error. Composited real photographs keep the ground truth,
which is the entire reason the reference exists.
