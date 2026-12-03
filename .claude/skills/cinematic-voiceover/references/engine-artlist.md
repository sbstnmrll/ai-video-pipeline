# Engine: Artlist (through its MCP connection)

Alternate engine: an A/B comparison against ElevenLabs direct, or the practical default while the direct API is unconfigured. Observations below were made in production in 2026; check the engine's current model list and model config before relying on any of them.

## What it exposed

Text-to-speech models from several providers, including ElevenLabs Multilingual v2 and Eleven v3, plus MiniMax and Cartesia models, and separate speech-to-speech and voice-cloning models (not relevant to fresh narration). ElevenLabs Multilingual v2 was the choice for restrained narration, being the same underlying model as the direct-API path. Look up the current model identifiers with the engine's model-listing tool; do not hardcode them.

## Voice names are the catalog's own labels

The voice list returns the platform's own generic names (mood words), not the underlying provider's voice names. Consequences:

- Prior knowledge of well-known provider voices does not transfer. Inspect the list every time.
- A name is useful as a first filter (skip hype- or announcer-coded names) but is not a substitute for listening to a sample.

## The `accent` control is English-only

The model config returned the same English accent options (American, British, Australian, Indian) whatever the language. It is not a regional-accent control for other languages. Leave it at default; accent fit is a property of the voice plus the language setting plus stability and speed, verified by listening.

## Settings it exposed

- `prompt` (the script text)
- `language` (defaults to English; set it explicitly)
- `accent` (see above)
- `voice_id` (from the voice list)
- `voice_stability` (continuous 0-1, maps to ElevenLabs stability)
- `voice_speed` (discrete steps of 0.1 only; a 0.90-0.96 target collapses to 0.9)
- `voiceEffect` (leave `NONE`; the other options, such as announcer, vintage radio or robotic assistant, contradict a restrained narration DNA)

It did not expose `similarity_boost` or `style`. Do not claim both engines offer the same controls; record which knobs a take actually used.

## Calling it

1. List voices for the chosen model, filtered by gender if useful. Present them by name and traits; keep ids in the JSON files, not in chat.
2. Read the model config for the chosen voice before generating.
3. Generate with explicit language, stability, speed and `voiceEffect: NONE`.
4. Generation is asynchronous: poll the status until done, then download the audio straight into the project's `previews/` or `takes/` folder.
5. If the tool reports that confirmation of cost is required, stop and show the cost to the user. Never confirm it on their behalf.

## Storage discipline

There was no per-project folder mechanism for audio: the generation history was one flat list for the whole account. Keep projects apart by downloading each generation into the right local `voiceovers/projects/<slug>/{previews,takes}/` folder immediately.
