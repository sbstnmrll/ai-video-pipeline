---
name: cinematic-voiceover
description: Cinematic voiceover production for brand films: script analysis, performance direction, voice selection, engine selection, generation, variants, QC and organized project output. Use when asked to generate, record or produce narration for a film, turn a script into spoken audio, or pick and approve a narrator voice. Not generic text-to-speech; every take is checked against the brand's Voice DNA. Does not write the script and does not edit films; output is audio takes, direction notes and QC verdicts for a person to select from.
---

# Cinematic Voiceover Skill

This skill produces narration for brand films: the audio counterpart to `.claude/skills/cinematic-video`. It works in `/voiceovers`, a sibling of `/projects`, `/brand` and `/video-system`.

Read `/voiceovers/voice-dna.md` first if it has not been read this session. It is the permanent Level 1 spec every project's direction is built from. If it still contains template placeholders, say so and ask whether to fill it first.

## Pipeline

```
SCRIPT -> PERFORMANCE DIRECTION -> VOICE SELECTION -> ENGINE SELECTION -> GENERATION -> VARIANTS -> QC -> ORGANIZED OUTPUT
```

## Engines

The pipeline is engine-agnostic; two engines are documented because they were used in production:

1. **ElevenLabs direct API** (preferred when configured). Adapter: `scripts/elevenlabs-tts.js`. Setup, model choice and settings: `references/engine-elevenlabs.md`. If `ELEVENLABS_API_KEY` is not set, the adapter says so and exits. Tell the user what is missing and how to fix it; do not silently skip past it.
2. **Artlist through its MCP connection** (alternate engine, A/B comparison, or the practical default while the direct API is unconfigured). It exposes ElevenLabs models among others, with fewer controls. Quirks: `references/engine-artlist.md`.

Any other engine can be added the same way: a short `references/engine-<name>.md` documenting which controls it actually exposes. Never claim an integration that is not actually connected. Before assuming a general-purpose generation service can do dedicated narration, check its model list.

## Workflow: FIRST-RUN VOICE DISCOVERY

Triggered when `/voiceovers/voices/approved.json` is empty and no project names a specific voice.

1. Query the available voices on the chosen engine.
2. Filter for: capable in the target language, adult, narration or documentary in character (judge by listening, not by trusting a catalog name), avoiding anything the metadata suggests is announcer, hype or commercial coded.
3. Select a small pool, around 2-3 per gender if gender is open.
4. Generate a short preview per candidate (a neutral test line, or the project's own opening line) into `/voiceovers/voices/candidates/`. Use the same text and settings for every candidate so they are comparable.
5. Run the technical pass (`scripts/probe-audio.sh`) on each preview.
6. Present the pool to the user by name and traits. Never paste raw voice ids in chat; they go in the JSON files. Do not claim any candidate meets the accent target before a person has listened.
7. On approval, append an entry to `approved.json` (shape in `/voiceovers/README.md`). A rejected candidate goes to `rejected.json` with the reason.
8. Future projects use `approved.json` first. Re-run discovery only if the user asks, or if no approved voice fits a project's needs.

## Workflow: NEW PROJECT

Triggered by a script for a voiceover that has no `/voiceovers/projects/<slug>` folder yet.

1. **Scaffold**: `scripts/new-vo-project.sh <slug>`. It never overwrites; a taken slug becomes `<slug>-v02`, `-v03`, and so on.
2. **Capture inputs.** Required: the script. Optional, each with a Voice DNA default; ask only if something is genuinely ambiguous:
   - project name (derive a slug from the script's subject)
   - desired duration (ask only if it changes pacing decisions; otherwise flag fit during analysis)
   - gender preference (default: open, choose from the approved pool)
   - specific approved voice (default: recommend from `approved.json`, or run discovery if empty)
   - emotional direction (default: the Voice DNA baseline)
   - reference voiceover (only if supplied)
   - number of variants (default: 2)
   - engine (default: the order above)
3. **Analyze the script** into `direction.md` per `references/script-analysis-guide.md`. Never rewrite the approved words. A TTS-optimized punctuation version may sit alongside the verbatim script, never instead of it.
4. **Write performance direction** in `direction.md` per `references/performance-direction-guide.md`. Precise performance language, not a mood word.
5. **Select the voice** from `approved.json`, or run discovery.
6. **Select the engine** and record which one and why in `manifest.json`.
7. **Generate.** Translate `direction.md` into the engine's actual controls (the two `engine-*.md` files list exactly which knobs exist; they are not identical). Log every generation in `manifest.json`, whatever the outcome.
8. **Variants.** At least two performance variants when useful, for example TAKE A (restrained baseline) and TAKE B (slightly more intimate and slower), plus TAKE C only if a second approved voice is specifically wanted. Do not generate more variants than there is a creative reason for.
9. **QC.** `scripts/probe-audio.sh` on every take, then the creative pass per `references/qc-rubric.md`. Append to `qc.md`; never overwrite.
10. **Report** in the format below.

## File naming

`<slug>_<ENGINE-TAG>__take-<letter>.<ext>`, for example:

```
night-shift_EL__take-A.mp3
night-shift_EL__take-B.mp3
night-shift_ARTLIST__take-A.mp3
```

Engine tags: `EL` (ElevenLabs direct), `ARTLIST` (Artlist, any underlying model; record the model in `manifest.json`). Lowercase slugs, hyphens only.

## Manifest

One `manifest.json` per project, one `takes[]` entry per generation, each with: `take_id`, `engine`, `model`, `voice_name`, `voice_id`, `settings`, `output_file`, `duration_seconds`, `generated_at`, `qc_status`, `qc_notes`. This is what makes an approved voiceover reproducible. Never skip logging a generation because it was not selected.

## Stop before spending

Building the pipeline and scaffolding projects cost nothing. Discovery previews are a small, deliberate exception to "do not spend before approval": short single-line generations whose purpose is to let a person choose. Do not generate full-script takes across every candidate, and do not generate more variants than requested, before a voice has been picked. If an engine asks for cost confirmation, stop and show the cost; never confirm on the user's behalf.

## Output report

```
PROJECT
VOICE
ENGINE / MODEL
TAKES GENERATED
DURATION OF EACH
QC RESULT
OUTPUT PATHS
```

Then recommend the strongest take. A person has final authority; this skill proposes, it does not decide.

## Do not overengineer

Default to the simplest path that produces a working script -> direction -> voice -> generation -> QC chain for the project at hand.
