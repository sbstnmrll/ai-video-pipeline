# Reference Library

How reference material gets turned into usable creative direction instead of "make something like this", and how approved and rejected work becomes a standing preference library for future films.

This folder ships empty. Fill it with your own material.

## Layout

```
references/
  source/videos/   reference clips (editing rhythm, camera movement, voiceover/image relationship)
  source/stills/   single frames or photos (light, composition, color, framing)
  analysis/<name>/ derived files: metadata, frames, contact sheet, dna.md
  approved/        short verdict notes: what to keep doing
  rejected/        short verdict notes: what to stop doing
```

`source/` is upload-only and inspect-only. Nothing in it is ever modified in place; every analysis writes to `analysis/`.

## When a reference video is added

1. Put the file in `references/source/videos/<name>.<ext>`.
2. Run the extraction script:
   `.claude/skills/cinematic-video/scripts/analyze-reference.sh references/source/videos/<name>.mp4 references/analysis/<name>`
   It uses ffprobe for metadata and ffmpeg for evenly spaced frames, scene-change frames and a contact sheet. It never touches the source file.
3. Look at the contact sheet and frames, then write `references/analysis/<name>/dna.md` covering the dimensions below.
4. Decide whether the reference (or specific shots in it) belongs in `approved/` or `rejected/`, and write the short note explaining why.

## When a still is added

No extraction needed. Put it in `references/source/stills/`, look at it directly, and write a short `analysis/<name>/dna.md` covering whichever dimensions apply (usually cinematography, light and color; editing and performance over time do not apply to one frame). File a verdict the same way.

## Analysis dimensions

- **Cinematography**: shot-scale distribution, composition, subject placement, negative space, apparent lens choices, depth of field, camera movement.
- **Lighting**: key direction, practicals, contrast, exposure tendencies.
- **Color**: warm/cool relationship, skin treatment, saturation, blacks, highlight behavior. Measure where possible instead of describing (see `/video-system/color-language.md`).
- **Editing**: approximate shot duration, cut frequency, use of pauses, visual progression, voiceover-to-image relationship.
- **Human direction**: posed or documentary, eye contact, body language, expression intensity.
- **Overall feeling**: what makes the reference feel premium, and just as important, what must not be copied literally (a specific actor's face, an identifiable set, a shot-for-shot sequence).

## Approved / rejected note format

Each file in `approved/` or `rejected/` is a short note, not a full analysis:

```
# <asset name>

VERDICT: APPROVED | REJECTED

Reasons:
- <specific, concrete reason>
- <specific, concrete reason>
```

Useful vocabulary (not exhaustive):

- APPROVED: naturalistic performance, strong foreground layering, believable skin, restrained grade, strong negative space, a repeated image building a throughline
- REJECTED: plastic skin, obviously generated hands, fake UI, unreadable typography, generic corporate composition, excessive camera movement, posed performance, exaggerated grade, CGI abstraction standing in for an idea, captions doing the voiceover's job

## Your own generations count

A QC verdict of SELECT, or a REJECT with a clear, generalizable reason, is a candidate for this library. Ask before filing it: once here, it becomes a standing preference for every future project. This is a creative preference library, not model training.

## Rights

Only store material you have the right to use for internal reference. Do not commit third-party footage or images to a public repository; the `.gitignore` excludes common media formats for that reason.
