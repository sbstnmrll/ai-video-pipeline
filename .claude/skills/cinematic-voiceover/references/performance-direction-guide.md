# Performance Direction Guide

`direction.md` is the bridge between the permanent Voice DNA (`/voiceovers/voice-dna.md`) and one script's generation. It combines three inputs into precise performance language, never concatenated as separate lists and never left as a vague mood word:

1. **Voice DNA**: the permanent character and performance rules.
2. **This script's narrative arc**: from the script analysis.
3. **User creative direction**: anything the user asked for on this project. It can sharpen or add to the DNA but never contradict it (a user can ask for "slightly more intimate", not for "announcer energy" if the DNA rules it out).

## Writing style

Avoid:

> "epic cinematic voice"

Prefer precise, sequenced performance language:

> "Restrained documentary narration. Calm, observational opening. A quiet turn into reflection at the midpoint. Subtle tension as the contrast lands. Quiet, confident resolution, with no upward lift at the end."

## What `direction.md` must cover

- **Emotional progression**: how the delivery moves across the script, tied to actual lines (quote the line, state the intended feeling).
- **Pace**: overall tempo and where it varies, and why.
- **Intensity**: where the read carries more or less weight. Restraint holds even at the most intense point: intensity means focus and gravity, not volume.
- **Pauses**: specific held beats before or after specific lines.
- **Words and sentences needing weight**: the emphasis points from the analysis.
- **Ending behavior**: how the final line lands (composed, unresolved, quietly confident), never a commercial "and that's why you should choose us" lift.

## Using it downstream

Translate the direction into whatever the chosen engine lets you control (see `engine-elevenlabs.md` and `engine-artlist.md`). Not every nuance maps to a slider; some of it only shows up in how the script is split into generation chunks, where punctuation or pause markup goes, or which variants are generated. When a piece of direction cannot be represented by the engine's controls, say so in `manifest.json`'s notes so QC knows to check for it by ear.
