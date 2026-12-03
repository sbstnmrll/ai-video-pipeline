# Voice DNA - <Brand name>

<!--
TEMPLATE. Permanent, shared by every voiceover project for this brand.
This is Level 1 for audio, the way /video-system and /brand are Level 1 for picture.
A project's direction.md (Level 2) applies this DNA to one script and never contradicts it.
Replace placeholders and delete comments. See examples/aldermoss-voice-dna.md.
-->

## Language and accent

<!-- Language, and the accent target stated as precisely as you can.
     List the accents to avoid, not just the one to hit. -->

- Language: <...>
- Accent target: <...>
- Avoid: <...>

**Verification rule:** never mark a voice or a take as meeting the accent target in a manifest or QC note without a generated sample in the target language that a person has listened to. Catalog metadata (language lists, accent dropdowns) says what a voice can speak, not how it sounds in that language. This matters most with catalogs that rename or anonymize the underlying voices: the name tells you nothing about the accent.

## Character

<!-- Who the narrator is. Gender may be open. -->

Preferred qualities:

- <e.g. adult, composed, warm, natural, documentary-like, emotionally restrained>

Avoid:

- <e.g. announcer, commercial hard-sell, movie-trailer, influencer, radio host, overly cheerful corporate, melodrama, robotic pacing>

When screening a voice or a take, weigh it against these lists explicitly. "Warm and composed" or "tips into announcer energy" are the kinds of judgments that belong in `qc.md`, not a bare label.

## Performance

<!-- Default pace and use of silence. Keep the rule below unless you have a reason not to. -->

<...>

Short scripts must not be stretched by speaking unnaturally slowly to fill a runtime. If a script is short relative to the film, the gap is closed with pauses, silence and musical or visual breathing room, decided in the edit, never with artificially slowed speech.

## Pronunciation

<!-- The brand name, product names and any recurring terms, with the intended spoken form. -->

- <Brand name>: <...>

## How this DNA becomes a take

1. This file + the script's narrative arc + any user direction -> `direction.md` (see the skill's `references/performance-direction-guide.md`). Precise performance language, never "epic cinematic voice".
2. `direction.md` + the selected voice + engine settings -> generation.
3. Every take is checked against this file during QC, not only for technical correctness.
