# Master Style Prompt Suffix (Level 1)

A short, literal, reusable suffix. It is not a substitute for shot-specific prompting. Append it to the end of a shot's rendered prompt (see `/.claude/skills/cinematic-video/references/prompt-writing-guide.md`); never let it replace or precede the shot-specific content.

It exists because a short, consistent suffix genuinely helps consistency across many separately generated shots, and having one canonical version stops each prompt from re-deriving (and subtly drifting from) the same handful of words.

## The default suffix

> Highly cinematic live-action footage, premium film quality, not AI-generated looking. Elegant composition, realistic human behavior, sharp focus, controlled shallow depth of field, rich natural detail, consistent cinematic color grade. Believable, high-end, visually cohesive with the rest of the film. Avoid AI artifacts, distorted faces, unreadable text, unrealistic hands, plastic skin, fake interfaces, glossy 3D-render orbs or particle/CGI abstraction, on-screen captions or text overlays, exaggerated sci-fi aesthetics, generic corporate stock-photo composition.

A brand can replace the grade clause ("consistent cinematic color grade") with its own short grade description from `/brand/brand-dna.md`. Keep the result short; the suffix is a stabilizer, not a style guide.

## Conditional addenda

Some shot classes need a different stabilizer. The pattern that worked in production: a brand defines an addendum for a class of shot (for example, every shot where a person is visible) that replaces the realism clause of the suffix for those shots only. The base suffix and the addendum are mutually exclusive per shot: a shot either belongs to the class or it does not.

Write addenda in `/brand/brand-dna.md`, not here.

One caution, learned the hard way: an addendum written for shots with people can leak instructions into shots without them. A people addendum containing "cropped to hands and objects" made a still-life generation add hands that the shot explicitly forbade. If you reuse an addendum on a shot outside its class (for example to keep a grade consistent), state the shot's own constraints first and unambiguously in the prompt body.

## Using it

Drop the suffix in as-is at the end of a shot's prompt. If a shot has no realistic risk of one of the listed failure modes, it is fine that the suffix still mentions it; a short fixed suffix does not need per-shot pruning the way the full negative list does.
