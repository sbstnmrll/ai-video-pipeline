# Prompt-Writing Guide

How to turn a `shots.json` entry into a focused final prompt for an engine by combining the three layers without dumping all of them in.

## The failure mode this avoids

Pasting the whole Level 1 DNA, the whole Film DNA and every shot field into one prompt produces vague, unfocused generations. Models weight everything roughly equally, so a 400-word prompt in which 350 words are generic "cinematic, realistic" boilerplate drowns the 50 words that specify this shot. The prompt should read like a cinematographer's shot note, not a brand-guideline dump.

## What goes into the final prompt

1. **From Level 3 (the shot)**, always: subject, action, environment, composition, shot size, camera position and movement, lighting, emotional intention. This is the backbone.
2. **From Level 2 (Film DNA)**, only the tendencies that apply to this shot: which side of the palette it sits on, whether it carries the film's motif, its place in the emotional progression.
3. **From Level 1 (video system and brand)**, only brief, load-bearing qualifiers: "photorealistic live-action", "natural skin texture", "controlled depth of field", the specific realism risks of this shot, and a measured grade spec if the brand has one. Never restate the "overall feeling" prose in a prompt. Its job was to shape the shot before you got here.

## Negatives

Include the shot-specific negatives from `shots.json` plus whichever items from `/video-system/negative-constraints.md` and the brand DNA are genuinely at risk for this shot. A shot with no hands in frame does not need a hands negative.

## Say what the shot is first

If a shot is a still-life, an empty room or an exterior with no people, say so in the first sentence ("No person, no hands, no reflection of a person"). Otherwise stray clauses from a suffix or addendum can pull people into the frame.

## One frame, one moment

A still or a single video clip is one composition. Do not ask for "a montage of", "a sequence of" or "several shots of" anything; that produces a collage. Several details means several shots.

## Still prompts vs. video prompts

- A **still prompt** describes one frozen composition: subject, environment, framing, light, color. No camera-movement or duration language.
- A **video prompt** for image-to-video describes motion only: what moves, how much, what the camera does and, when stability matters, what it does not do (no banking, no orbit, no acceleration, no change of direction). The approved still already carries the look; do not re-describe it at length or the model may drift away from it.

## Append the master style suffix

Every rendered prompt ends with the literal text from `/video-system/master-style-prompt-suffix.md`, or the brand's addendum for that shot class. It is a short fixed suffix, not a substitute for the content above it.

## Structure

```
SHOT: <shot_id> - <one-line description>

PROMPT:
<subject + action>, <environment>, <shot size + composition>, <camera position/movement>,
<lighting>, <color/palette note>, <lens feeling>, photorealistic live-action cinematography,
<the one or two realism qualifiers that matter for this shot>
[Append master-style-prompt-suffix.md verbatim before sending to an engine.]

NEGATIVE / AVOID:
<shot-specific risks + only the relevant items from negative-constraints.md>

NOTES FOR GENERATION:
<method, aspect ratio, duration, first-frame reference if image-to-video>
```

## Engine-specific notes

Engines take prompts differently (parameter names, whether a negative prompt field exists, whether a first frame, end frame or style reference is supported, how literally they follow camera language). Before finalizing prompts for a shot, check the target engine's current capabilities (model list, model schema, prompting guide) rather than assuming. Some video models fail when the end frame is too far from the start frame; plan such moves as several clips with a hidden join (see `/video-system/editing-principles.md`).
