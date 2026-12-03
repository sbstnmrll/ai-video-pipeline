# AI Video Pipeline

This repository is a local creative-production system for developing short (roughly 30-60 s) cinematic brand films whose footage is generated with AI video and image models.

## What this system is

- A creative-direction, pre-production, prompt-engineering, generation-orchestration and QC layer for AI-generated footage.
- NOT an auto-edit machine. It does not produce finished films. Editing, music, sound design and finishing happen downstream, by a person, in an editor (for example Premiere Pro or After Effects).

## Permanent facts

- Films prioritize cinematic storytelling over explanatory motion graphics.
- Generated footage must look like believable live-action cinematography: not an AI demo reel, not a sci-fi ad, not a template-driven social clip.
- Visual direction is layered and the layers are never collapsed into one giant repeated prompt:
  1. Permanent DNA: the general craft principles in `/video-system` plus the brand's own DNA in `/brand`.
  2. Film DNA: one film's visual world, in `/projects/<slug>/film-dna.md`.
  3. Shot prompt: one generation, in `/projects/<slug>/shots.json` and `/projects/<slug>/prompts/`.
- AI generation tools are render engines, not creative directors. They execute a shot; they do not decide what the film is about.
- Human creative judgment always has final authority over shot selection, pacing, music and finishing.
- Stills first: a shot's composition, lighting and subject are approved as a still before any video budget is spent animating it (see the video skill's generation-strategy guide for the exceptions).
- Original reference assets in `/references/source` are never modified in place. Analysis writes new files under `/references/analysis`.
- Approved and rejected generations become future visual references (`/references/approved`, `/references/rejected`). This is a creative preference library, not model training.
- Do not call a paid generation service for a project until a human has explicitly approved that project's prompts.
- Voiceover is a separate system living in `/voiceovers` (permanent Voice DNA, an approved-voice library, per-project takes), driven by `/.claude/skills/cinematic-voiceover`. It follows the same spirit (permanent DNA -> project direction -> generation -> QC), but audio and visuals are independent trees; a voiceover slug and a video project slug do not have to match.

## Conventions

- Every film lives in its own `/projects/<slug>` folder, scaffolded from `/projects/_template`. Nothing project-specific belongs in `/brand` or `/video-system`.
- Every voiceover lives in its own `/voiceovers/projects/<slug>` folder and is never overwritten: a repeated slug becomes `-v02`, `-v03`, and so on. Nothing project-specific belongs in `/voiceovers/voice-dna.md` or `/voiceovers/voices`.
- `shots.json` is the machine-readable source of truth for a project's shot list; `storyboard.md` is the human-readable view of the same shots. Keep them in sync, and trust `shots.json` if they drift. Its fields are documented in `/projects/_template/shots.schema.md`.
- Each project's generations are stored apart from every other project's: locally in that project's `generations/shot-NN/` folder, and in a dedicated per-project folder on any engine that offers folders. Record those storage locations in the project's `brief.md`.
- Procedural workflow (how to run a project through the pipeline) lives in `/.claude/skills/cinematic-video/SKILL.md` for visuals and `/.claude/skills/cinematic-voiceover/SKILL.md` for audio, not here. This file holds facts, not steps.
- API keys for any engine are read from environment variables or a local, gitignored `.env`. They are never written into a file in this repo.
