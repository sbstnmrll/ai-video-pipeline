# Color Language (Level 1)

Permanent grading logic for the films. This governs the film's color, not a product's UI palette or a logo's colors. A brand's interface colors and its cinematic grade are deliberately different systems; a film is not a video skin of a website.

## Default balance

The default this system was built around, which a brand can replace in `/brand/brand-dna.md`:

- Cooler ambient tones as the base.
- Restrained warm practical highlights. Warmth is earned, not everywhere; it tends to appear at moments of human decision or connection, not as a general wash.
- Natural, believable skin tones. Skin is never graded to serve the palette at the expense of looking human.
- Controlled saturation. Rich but believable blacks: dense with detail, not the textureless pure black of a fake-HDR look.
- No aggressive teal/orange grade. No oversaturated "AI generation" color (the slightly too vivid, slightly too clean look that reads as synthetic even when the image content is convincing).

## How projects use this

A project's Film DNA sets specific palette tendencies (for example "cooler blue-grey for the machine world, restrained amber for human decision moments") as long as they stay inside the brand's base logic. A Film DNA should not invert that logic without a specific creative reason written down in its `film-dna.md`.

## Locking a look numerically

Describing a grade in words ("warm", "retro", "faded") is not precise enough. In production, prompting plus a reference image still overshot the target: a model interprets "warm" or "retro" more aggressively than the references actually are. When a brand or project needs a consistent look across many separately generated shots, enforce it in three steps:

1. Measure the target from real reference images (per-channel balance, saturation, contrast) and quote that measured spec in the prompt instead of vague adjectives.
2. Pass one or two of those reference images to the engine as style or reference inputs, where the engine supports it.
3. Run every approved still through a deterministic grade nudge before it is used for video generation or QC. `/.claude/skills/cinematic-video/scripts/color_lock.py` does this: a per-channel gain toward a target red/blue ratio plus a light relative saturation trim. It preserves contrast, black point and local detail, and prints before/after statistics so the match can be checked. Its target constants are meant to be set from your own measured references.

A first version of that script remapped mean and standard deviation together and forced an absolute saturation; it flattened the image into an opaque filter. The lesson: nudge color temperature and saturation, leave luminance and contrast alone.

Grain and other texture finishing happen in post, not in the generation prompt.

## Flag at QC

Color is one of the fastest tells for "AI demo reel" rather than "cinematic brand film". At QC, flag footage that is oversaturated, teal/orange graded, has plastic or over-smoothed skin tone, or has blacks clipped to flat, textureless digital black.
