# Engine: ElevenLabs direct API

Preferred engine when configured. Read this file before assuming it is usable.

## Configuration

The adapter reads the key from the `ELEVENLABS_API_KEY` environment variable and nothing else.

1. Create an API key in your ElevenLabs account.
2. Export it as `ELEVENLABS_API_KEY` in the shell that runs Claude Code (or put it in a local `.env` that your shell loads; `.env` is gitignored).
3. Re-run the generation step. The adapter detects the key; no code changes needed.

Never hardcode a key into this file, the adapter or any committed config. If the variable is unset, the adapter exits non-zero with a message pointing here. It never falls back to another engine by itself; the skill's engine-selection step decides that, and says so out loud.

## The adapter

`scripts/elevenlabs-tts.js`: plain Node 18+, no npm install (uses the global `fetch`).

```bash
node scripts/elevenlabs-tts.js list-voices
node scripts/elevenlabs-tts.js tts --voice-id <id> --model eleven_multilingual_v2 \
  --text "..." --out "path/to/take.mp3" \
  --stability 0.55 --similarity 0.75 --style 0 --speed 0.93
```

- `list-voices`: GET `/v1/voices`, prints name, voice_id, labels and preview URL as JSON lines.
- `tts`: POST `/v1/text-to-speech/{voice_id}`, writes an MP3. `--text-file <path>` can replace `--text`.

## Model choice

Eleven Multilingual v2 (`eleven_multilingual_v2`) was the starting point for restrained, non-English narration in production. It is a starting point, not a lock: when a newer model is demonstrably better on an actual take (prosody, pause handling, artifact rate), switch and update this note.

## Settings: starting points, not rules

| Parameter | Starting range | Notes |
|---|---|---|
| `speed` | 0.90-0.96 | Deliberate, but do not push lower to fill a long film; use pauses and silence instead (see the Voice DNA). |
| `stability` | 0.50-0.65 | Lower is more expressive and variable, higher more consistent and flatter. Restraint usually sits mid-range. |
| `similarity_boost` | 0.70-0.80 | How closely output adheres to the reference timbre. |
| `style` | 0 | Raise only if a take needs more lift and a test proves it helps. Style exaggeration trends toward trailer voice. |

All four are voice- and project-dependent. Two voices at identical settings can land very differently; listen to the take.

## Reproducibility

Log every generation (selected or not) in the project's `manifest.json`: engine `elevenlabs`, model, voice name, voice id, every setting, output file, status.
