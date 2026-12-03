# AI Video Pipeline

A file-based production system for making short cinematic brand films (30-60 seconds) from AI-generated footage, run with Claude Code. It covers creative direction, pre-production, prompt writing, generation orchestration and quality control. It does not edit the film; a person does that.

[Leer en español](README.es.md)

## The problem

Image and video models can render a convincing shot, but left to themselves they produce something that looks like an AI demo reel: centered hero shots, glossy CGI, plastic skin, fake dashboards, a different look in every clip. The usual workaround, one long "cinematic, ultra-realistic" prompt pasted into every generation, makes it worse: the few words that describe the actual shot get drowned out, and the look still drifts from clip to clip.

This repository is the system I built to avoid that while producing brand films with generated footage in real client work. It separates what never changes from what changes per film and per shot, keeps a person in charge of every creative decision, and treats generation tools as render engines rather than directors.

## The idea: direction in layers

```
LEVEL 1  Permanent DNA (written once)
         video-system/   general film craft: shot grammar, color, realism,
                         editing, narrative, negative constraints, style suffix
         brand/          the brand's own DNA: what it stands for, its grade,
                         how it shows people, what it never looks like
            |
            v
LEVEL 2  Film DNA (one per film)
         projects/<slug>/film-dna.md
                         this film's world, light, palette, motif, pace
            |
            v
LEVEL 3  Shot (one per generation)
         projects/<slug>/shots.json + prompts/
                         subject, framing, camera, light, risks, negatives
            |
            v
         Final prompt = Level 3 backbone
                      + only the Level 2 tendencies this shot needs
                      + only the Level 1 qualifiers at risk in this shot
                      + a short fixed style suffix
```

The layers are combined with judgment for each shot, never concatenated. The final prompt reads like a cinematographer's note, not a brand guideline.

Four rules hold across the whole system:

1. **Generation tools are render engines, not directors.** They execute a shot; they do not decide what the film is about.
2. **A person has final authority** over shot selection, pacing, music and finishing.
3. **Stills first.** Composition, light and subject are approved as a still before any video budget is spent animating it.
4. **No spending before approval.** No paid generation runs until a person has approved the project's prompts.

## Workflow

1. **Brand DNA.** Fill in `brand/brand-dna.md` once (and `voiceovers/voice-dna.md` if you use the voiceover pipeline).
2. **Scaffold a project.** `projects/<slug>/` with a brief, voiceover, film DNA, storyboard and `shots.json`.
3. **Analyze the script.** Break it into hook, setup, tension, turn, climax and payoff; mark the lines that need silence after them.
4. **Check spoken duration.** Word count at 110-140 wpm against the target runtime. If the voiceover fills the film, shorten the script before any visual work.
5. **Write the Film DNA.** This film's environment, light, palette, motif, camera tendencies, texture and pace, inside Level 1.
6. **Storyboard and `shots.json`.** Same shots, two views. `shots.json` is the source of truth; its fields are documented in `projects/_template/shots.schema.md`.
7. **Prompts.** One file per shot: a still prompt (one frame, one moment) and a motion-only video prompt for image-to-video.
8. **Generation strategy per shot.** Text-to-video, still first, reference-driven, stock, a 2.5D move in post, or not generated at all, chosen by the shot's realism risks.
9. **Stop.** A person reviews and approves the prompts.
10. **Generate.** Stills first, 3-5 variants for important beats, grouped by narrative block; each project's output stored apart from every other project's.
11. **QC.** Every asset gets a written verdict (SELECT, POSSIBLE, REGENERATE, REJECT) with the criterion that drove it.
12. **Reference library.** Clear selects and clear rejects can be filed (with permission) in `references/approved/` and `references/rejected/` as standing preferences for future films.
13. **Hand off.** Selected clips go to an editor. Pacing, music, sound and finishing happen there.

Voiceover runs as a parallel pipeline with the same shape: Voice DNA, then per-script performance direction, voice selection, generation, variants, and QC by ear and by measurement.

## Getting started

Requirements: [Claude Code](https://claude.com/claude-code), bash, ffmpeg and ffprobe (reference analysis and audio QC), Python 3 with numpy and Pillow (grade nudge), Node 18+ (ElevenLabs adapter, optional).

```bash
git clone <this repo>
cd ai-video-pipeline

# 1. Describe your brand
#    edit brand/brand-dna.md (see brand/examples/aldermoss-brand-dna.md)

# 2. Start a film
.claude/skills/cinematic-video/scripts/new-project.sh my-first-film

# 3. Open Claude Code in the repo and hand it the script or brief
claude
> New film project my-first-film. Here is the voiceover: ...
```

Claude Code picks up `CLAUDE.md` and the two skills in `.claude/skills/` automatically. The `cinematic-video` skill takes the project from brief to approved prompts and stops; generation and QC are separate, explicitly requested steps.

For narration:

```bash
.claude/skills/cinematic-voiceover/scripts/new-vo-project.sh my-first-film
```

To see what finished pre-production looks like, read `projects/example-aldermoss-night-shift/` (a 35-second film for a fictional water cooperative) from `brief.md` through `prompts/`.

## Repository layout

```
CLAUDE.md                      permanent facts Claude Code reads every session
video-system/                  Level 1: general film craft
brand/                         Level 1: brand DNA template (+ examples/)
projects/_template/            files copied into each new project; shots.json schema
projects/example-aldermoss-night-shift/
                               complete pre-production example, fictional brand
references/                    reference library: source, analysis, approved, rejected
voiceovers/                    Voice DNA template, voice library, voiceover projects
.claude/skills/cinematic-video/       video workflow, guides, templates, scripts
.claude/skills/cinematic-voiceover/   voiceover workflow, guides, engine notes, scripts
```

Media files are gitignored. The repository versions the thinking (briefs, DNA, shot lists, prompts, QC notes), not the renders.

## Tools

What the repository itself contains and runs:

| Tool | Used for |
|---|---|
| Claude Code | Runs the two skills; reads the DNA and writes briefs, storyboards, prompts and QC notes |
| ffmpeg / ffprobe | `analyze-reference.sh` (frames and contact sheet from a reference clip), `probe-audio.sh` (duration, peaks, silence) |
| Python (numpy, Pillow) | `color_lock.py`, a deterministic grade nudge toward measured reference targets |
| ElevenLabs API | `elevenlabs-tts.js`, a small direct adapter for narration; reads the key from `ELEVENLABS_API_KEY` |

Examples of engines and tools the workflow was used with, which are not bundled here:

| Tool | Role |
|---|---|
| Krea, Artlist | Image and video generation, reached from Claude Code through their MCP connections. Artlist was also used for narration. Any engine that takes a text prompt and, ideally, a first frame or reference image fits the same workflow. |
| Premiere Pro, After Effects | Editing, compositing, 2.5D moves on stills, type and end cards, downstream of this repository. |

Model lineups change often. The skills tell Claude to check what an engine currently offers before recommending a model, instead of hardcoding one.

## Credits

Designed and built by Sebastian Murillo, from his work producing brand films with generated footage. The rules in `video-system/` come from that production work: several of them (the ban on single frontal faces, the one-frame-per-prompt rule, the numeric grade lock, the leaking-addendum warning) exist because a real generation failed in exactly that way.

Written and operated with Claude Code. Released under the MIT License.
