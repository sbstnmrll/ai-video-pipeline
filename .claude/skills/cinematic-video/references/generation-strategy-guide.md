# Generation Strategy Guide

Not every shot should use the same model or workflow. Choose per shot, based on what that shot is asking for.

## Strategies

- **Text-to-video**: fastest to try; fine where composition does not need to be precise (environmental shots, abstract-but-real detail inserts, wides with no critical human performance).
- **Still first, then image-to-video** (the default for anything that matters): generate and iterate a still until composition, light and subject are right, get it approved, then animate it. Video budget is only spent on a frame a person has already accepted. Use this whenever framing precision matters more than motion complexity, or a specific person, pose or object must be locked before motion is added.
- **Reference-image-driven generation**: when a style reference or reference image should anchor the look, or when a recurring motif must read as the same motif across shots.
- **Start frame and end frame**: some video models accept both. Useful for controlled moves; unreliable when the two frames are far apart (two unrelated compositions). Split such moves into several clips.
- **Real stock footage**: legitimate when a shot is generic enough (pure environment, nothing brand-specific) that real footage is more efficient and more reliably realistic than generation.
- **Existing footage**: reuse from a prior project or shoot when it is on-DNA.
- **Still plus post move**: for a shot whose only motion is a camera push on a static scene, a 2.5D push in a compositor (for example After Effects) on the approved still can beat generation: no risk of the model deforming labels or geometry that took several attempts to get right.
- **Hybrid**: a real plate with a generated element, or a generated shot cut next to real footage graded to match.
- **Not generated at all**: typography, logos and real product UI are built in post from real assets.

## Choosing per shot

Weigh the decision by the shot's `realism_risks`:

- High risk (hands manipulating objects, faces close up, several people interacting, fast complex motion, vehicle or machine geometry) -> still first and image-to-video, or real footage if the risk is severe and the shot is not brand-critical.
- Low risk (environmental wides, abstract detail inserts, slow simple motion, no legible faces) -> text-to-video is usually enough, though a still first is still cheaper than a bad video.
- A recurring motif across shots -> reference-image-driven generation, or image-to-video from a still that deliberately echoes the earlier shot.

## Generate in batches by narrative block, with variants

Do not generate a single take per shot and call it done. Group the storyboard into its narrative blocks and, for each important beat, generate 3-5 variants. The editor gets real footage to choose between and to cut together for consistency, instead of being stuck with whichever single generation came back. Reserve single takes for low-stakes connective shots.

## Consistency across shots

Identity-lock or edit-style reference models tend to behave as an edit of the input image rather than a new composition of the same subject. When that happens, keep consistency across a block through descriptive language (the same wardrobe, materials, light and environment details repeated in each prompt) and record the intended relationship in `reference_stills`, rather than forcing literal image chaining.

## Recommend, do not assume

`generation_method` and `preferred_engine` in `shots.json` are recommendations for a person to confirm before any paid generation, not dispatch instructions. If a shot's best strategy is unclear, say so in `performance_notes` instead of guessing.

## Budget

Credits are shared and finite. If several projects or sessions draw on the same engine account, coordinate before a large batch; one session can drain the balance another one is counting on. Check the balance before assuming an engine is available for a video pass.

## Engine capabilities change

Model lineups shift. Before recommending a specific model, check the engine's current options (model list, model schema, prompting guide) instead of relying on this guide or on a past session.
