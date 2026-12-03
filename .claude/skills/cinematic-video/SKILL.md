---
name: cinematic-video
description: Pre-production, prompt engineering and QC workflow for cinematic brand films made with AI-generated footage. Use when starting a new film project, turning a voiceover, script or brief into a storyboard or shot list, writing still or video generation prompts, analyzing a reference video or still, or running QC on generated footage or stills. Does not produce a finished edit; output is briefs, film DNA, storyboards, shots.json, prompts and QC verdicts for a person to act on.
---

# Cinematic Video Skill

This skill drives everything in this repo except the permanent DNA itself, which lives in `/video-system` and `/brand` and is read, not edited, during normal use.

Read `/CLAUDE.md` first if it has not been read this session; it holds the permanent facts this workflow assumes.

## Three-layer prompt system (core mental model)

Every generation prompt is assembled from three layers, combined with judgment, never concatenated wholesale:

1. **Level 1 - Permanent DNA**: `/video-system/*.md` (general craft) and `/brand/brand-dna.md` (the brand). Shared by every film.
2. **Level 2 - Film DNA**: `/projects/<slug>/film-dna.md`. This film's visual world.
3. **Level 3 - Shot**: one entry in `/projects/<slug>/shots.json`, rendered to a file in `prompts/`. Only what is specific to this one generation.

When writing a final prompt for an engine, pull the relevant pieces from all three layers into one focused paragraph. Do not paste every Level 1 bullet into every shot. Full method: `references/prompt-writing-guide.md`.

## Workflow: NEW PROJECT

Triggered by a voiceover, script or brief for a film that has no `/projects/<slug>` folder yet.

1. **Check the brand layer.** If `/brand/brand-dna.md` still contains template placeholders, say so and ask whether to fill it first or proceed on `/video-system` defaults alone.
2. **Scaffold**: run `scripts/new-project.sh <slug>` (or copy `/projects/_template` by hand) to get `brief.md`, `voiceover.md`, `film-dna.md`, `storyboard.md`, `shots.json` and the `prompts/ generations/ selects/ qc/` folders.
3. **Capture project-level inputs.** Aspect ratio and target duration are set per project (sometimes per cut). Never assume a default; ask if not given, and record the answer in `brief.md` and as `aspect_ratio` in `shots.json`.
4. **Analyze the narrative.** Put the script in `voiceover.md`, then break it into hook / setup / tension / turn / climax / payoff / silence beats per `/video-system/narrative-principles.md`. Write the analysis into `brief.md`.
5. **Estimate spoken duration.** Count words, apply a measured pace (roughly 110-140 wpm for deliberate delivery) and compare against the target duration plus room for silence. If the voiceover alone fills the runtime, flag that the script should be shortened before visual development. Do not quietly storyboard an overstuffed script.
6. **Write the Film DNA** (`film-dna.md`): environment, lighting logic, palette tendencies, recurring motifs, emotional progression, camera tendencies, texture, pace. Specific to this film, inside Level 1. See `/projects/example-aldermoss-night-shift/film-dna.md` for a worked example.
7. **Break the film into shots** and write `storyboard.md` in the table format below. Mix literal, associative, human-detail, environmental and abstract-but-grounded shots (see the literalism budget in `/video-system/narrative-principles.md`).
8. **Populate `shots.json`** with the same shots, following `/projects/_template/shots.schema.md`. Treat `shots.json` as the source of truth if the two drift.
9. **Write generation prompts**: one file per shot in `prompts/` (`templates/shot-prompt.md`), plus a still prompt (`templates/still-prompt.md`) for every shot that will go stills-first. Follow `references/prompt-writing-guide.md`.
10. **Recommend a generation strategy per shot** (`generation_method`, `preferred_engine`) using `references/generation-strategy-guide.md`. Mark each shot `prompt-ready`.
11. **Prepare storage.** `generations/` gets one subfolder per shot when generation actually starts, not during pre-production. If an engine offers folders, create one dedicated folder for this project and record its name in `brief.md` under "Storage locations". Never let two projects share an engine folder, and never let one project's output land in another project's `generations/`. If an engine keeps one flat history for the whole account, download each result straight into the right local `generations/shot-NN/` folder. This matters most when several projects are in progress at once against the same repo or the same engine account.
12. **Stop before spending money.** Do not call a paid generation tool for a project until a person has explicitly reviewed and approved that project's prompts. Pre-production (brief through prompts) is the deliverable of this workflow; generation is a separate, explicitly authorized step.

## Workflow: GENERATE (after approval)

1. **Stills first.** For each shot marked stills-first, generate the still, run QC on it, and get a person's approval before spending video budget on it. For any shot that falls under a brand grade lock, run the approved still through `scripts/color_lock.py` before QC and before animation.
2. **Variants by block.** Generate 3-5 variants for each important beat, grouped by narrative block, so the editor has real choices (see the strategy guide). Single takes only for low-stakes connective shots.
3. **Animate the approved still** (image-to-video) with a video prompt that describes motion only, using the still as the first frame.
4. **Log everything.** Save every result into `generations/shot-NN/`, update `status` in `shots.json`, and record `still_file` / `video_file` once a person approves an asset.
5. If an engine asks for cost confirmation, stop and show the cost to the person. Never confirm spend on their behalf.

## Workflow: ANALYZE REFERENCE

Triggered when a reference video or still is added. Clips go in `references/source/videos/`, stills in `references/source/stills/`. For video, run `scripts/analyze-reference.sh <video> references/analysis/<name>` (requires ffmpeg and ffprobe) to extract metadata, frames and a contact sheet without touching the source. Stills are inspected directly. Then write `references/analysis/<name>/dna.md` per `/references/README.md` and file a short verdict note in `references/approved/` or `references/rejected/`.

## Workflow: QC

Triggered when generated stills or video exist for one or more shots. Follow `references/qc-rubric.md`. Every verdict needs concise written reasoning, never a bare label. Write one QC note per asset into `projects/<slug>/qc/` (`templates/qc-note.md`), classify SELECT / POSSIBLE / REGENERATE / REJECT, and update that shot's `status` in `shots.json`. When a rejection has a cause worth remembering (a prompt clause that backfired, a model behavior), write the cause down in the note, not just the symptom.

A SELECT, or a strong REJECT with a clear, generalizable reason, is a candidate for `/references/approved` or `/references/rejected`. Ask before filing it there; it becomes a standing preference for future projects.

## Storyboard table format

```
| Shot ID | Approx Time | Voiceover | Silence | Visual | Shot Type | Camera | Emotional Function | Generation Strategy |
```

**Visual** describes what the audience experiences, not a restatement of the voiceover. **Silence** is blank or says what the silence is doing at that point (see `/video-system/editing-principles.md`).

## Engines

This skill is engine-agnostic. In production it was used with image and video models reached through MCP connections (Krea and Artlist were the two in use), but any engine that accepts a text prompt, and ideally a first-frame or reference image, fits. Before naming a specific model in a recommendation, check what the connected engine currently offers (its model list, model schema or prompting guide). Lineups change; do not rely on memory of a past session.

Treat the choice of engine, and of text-to-video / image-to-video / first-frame-then-animate / stock / hybrid, as a per-shot decision. Do not assume one engine or one method for a whole project.

## Do not overengineer

Default to the simplest path that produces a working brief -> film DNA -> storyboard -> shots -> prompts -> QC chain. Do not add project-management scaffolding, extra metadata fields or speculative automation that the project in front of you does not need.
