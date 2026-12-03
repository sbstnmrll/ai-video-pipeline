# Voiceover QC Rubric

Run on every generated take before it is presented as a candidate. Same spirit as the video QC rubric: every verdict needs concise written reasoning, never a bare label.

## Technical pass (automated: `scripts/probe-audio.sh`)

For each file, record in `qc.md`:

- exact duration
- file format / codec
- sample rate
- channel configuration
- clipping (peak level; flag anything near 0 dBFS)
- leading silence
- trailing silence

This pass is objective and cheap. Always run it, even on a quick preview.

## Creative pass (a person decides; Claude can assist)

Evaluate explicitly against `/voiceovers/voice-dna.md`:

- Pronunciation: numbers, brand names and flagged risks correct?
- Naturalness: a person, not a TTS engine?
- Accent suitability: does it meet the accent target, or tip toward a specific region? Name which.
- Pacing: deliberate and breathing, or dragging or rushed?
- Phrase emphasis: did the emphasis points from the analysis land?
- Awkward pauses: any pause that reads as a glitch rather than an intentional beat?
- Robotic cadence: flat, metronomic rhythm?
- Unwanted regional characteristics: anything specific from the Voice DNA's avoid list?
- Consistency with the Voice DNA character list and its avoid list.
- Suitability for editing: does it leave room for the film's silence beats, or fight the pacing?

## Classification

- **SELECT**: ready to use as-is.
- **POSSIBLE**: usable with reservations; note exactly what would need to change.
- **REGENERATE**: the voice and direction are right, but this take has a fixable problem (mispronunciation, a bad pause, clipping).
- **REJECT**: this voice / settings / direction combination is not working; do not just retry with the same inputs.

Never delete a REJECT automatically. A clear rejection reason is future signal (see `voices/rejected.json` for the voice-level equivalent).

## Output

Append one `qc.md` entry per take, then roll the classifications into `manifest.json` and the final report. Recommend the strongest take, and state that a person has final authority.
