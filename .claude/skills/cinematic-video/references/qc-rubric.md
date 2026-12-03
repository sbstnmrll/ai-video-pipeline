# QC Rubric

Evaluate every generated asset (still or video) against these groups of criteria, then classify.

## Technical realism

- anatomy: proportions, joints, believable body mechanics
- hands: fingers, grip, contact with objects (the most frequent failure point)
- faces: structure, symmetry without being uncanny, skin texture
- eyes: natural movement, correct gaze target, believable blinks
- object consistency: an object stays the same object, in the same place, across the shot
- physical motion: weight, momentum, follow-through
- temporal coherence: no flicker, warping or identity drift frame to frame
- environment coherence: the space stays geometrically consistent
- vehicle and machine geometry: nothing missing, duplicated or physically impossible
- text: flag any generated text. Illegible background texture is fine; text that matters must be correct or absent, and a cropped word that changes meaning counts as wrong
- screen/UI integrity: fake or garbled UI is an automatic flag regardless of everything else (see `/video-system/negative-constraints.md`)

## Cinematography

- composition: matches the intended framing and the variety principles in `/video-system/cinematography-language.md`
- depth: depth of field controlled and believable
- camera movement: motivated, or generic and excessive
- lighting: matches the shot's lighting notes and the grade logic
- visual hierarchy: the eye goes where the shot intends

## Brand fit

- matches `/brand/brand-dna.md`: tone, grade, treatment of people, brand-specific negatives
- premium, cinematic, restrained
- believable and human
- not generic corporate
- not obviously AI (the "would this be mistaken for a demo reel" test in `/video-system/master-cinematic-dna.md`)

## Project fit

- matches the project's `film-dna.md` (palette tendency, motif, world)
- narratively useful: does it do the job `shots.json` assigned it?
- respects the shot's own `negative_constraints`
- compatible with adjacent shots: will it cut next to its neighbors without a jarring mismatch in light, color or energy?
- for a still that is a match-cut or hidden-join target: is the element that has to line up actually where it needs to be?

## Grade check

For shots under a numeric grade lock, record the before/after numbers printed by `scripts/color_lock.py` in the QC note. A small correction means the generation was already close; a large one is worth noting as a prompt or reference problem.

## Classification

- **SELECT**: usable as-is, or with only trivial correction (crop, speed, grade) in finishing.
- **POSSIBLE**: usable with a real reservation (a minor artifact in a background element, a serviceable but not ideal composition). Keep as a fallback while a better take is attempted.
- **REGENERATE**: the shot concept is right but this generation has a fixable technical or fit problem. Try again, possibly adjusting the prompt or switching method.
- **REJECT**: a fundamental problem (broken realism, wrong feeling, violates a negative constraint) or a concept that is not working after repeated attempts. Reconsider the shot itself, not just the prompt.

Always write the concise reasoning behind the verdict: which criterion drove it. When the cause is known (for example a clause in the suffix that invited something the shot forbids), write the cause too. A verdict without reasoning is not usable QC output.
