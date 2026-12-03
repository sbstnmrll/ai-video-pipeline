# Voiceovers

Narration is produced by a separate pipeline from the footage, with the same layered logic:

```
voice-dna.md (permanent, per brand)
  -> projects/<slug>/direction.md (one script's performance direction)
    -> takes (generated audio) -> qc.md -> a person selects
```

## Layout

```
voiceovers/
  voice-dna.md               TEMPLATE: the brand's permanent voice spec (fill it in)
  voices/approved.json       voices a person has listened to and approved for the brand
  voices/rejected.json       voices rejected, with the reason
  voices/candidates/         short discovery previews (audio is gitignored)
  projects/_template/        files copied into every new voiceover project
  projects/<slug>/           script.txt, direction.md, manifest.json, qc.md, previews/, takes/
  examples/                  a filled-in Voice DNA for the fictional example brand
```

Workflow lives in `/.claude/skills/cinematic-voiceover/SKILL.md`. Start a project with:

```
.claude/skills/cinematic-voiceover/scripts/new-vo-project.sh <slug>
```

A voiceover slug does not have to match the film project's slug. Projects are never overwritten; a repeated slug becomes `<slug>-v02`.

## `voices/approved.json` entry shape

Both files start as `[]`. A person approves a voice after listening to a preview in the target language; then an entry is appended:

```json
{
  "engine": "elevenlabs | artlist | <other>",
  "model": "<model name as the engine reports it>",
  "voice_name": "<name as the engine lists it>",
  "voice_id": "<engine voice id, kept in the file, never pasted in chat>",
  "gender": "<...>",
  "metadata": { "<key>": "whatever the engine returned that is useful" },
  "why_it_fits": "<concrete reasons, tied to voice-dna.md>",
  "preferred_settings": { "stability": 0.55, "speed": 0.93 },
  "date_approved": "YYYY-MM-DD"
}
```

A rejected voice gets the same shape in `rejected.json`, with `why_rejected` instead of `why_it_fits`.
