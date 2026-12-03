# Negative Constraints (Level 1)

The consolidated avoid-list. Every generation prompt draws its negatives from this file, from the brand DNA, and from whatever shot-specific risks apply, instead of reinventing the list each time.

## Always avoid, every shot

- plastic skin, malformed hands, facial morphing, uncanny eye movement, obvious generative artifacts (see `realism-standards.md`)
- fake software UI, fake dashboards, fake screens with legible text
- garbled or unreadable on-screen typography of any kind (signage, labels, screens)
- held frontal or near-frontal close-ups of a single person's face (see `master-cinematic-dna.md`)
- generic modern stock-footage composition: centered hero shot, flat front lighting, direct smiling eye contact to camera
- excessive, unmotivated camera movement (drone-swoop energy, constant handheld shake)
- posed, "beauty commercial" performance
- exaggerated grade: aggressive teal/orange, oversaturated AI-generation color (see `color-language.md`)
- sci-fi or futuristic visual language (holograms, glowing HUDs, neon circuitry) unless the brand is explicitly about that
- glossy 3D-render orbs, particle galaxies or rainbow-refraction abstractions used as a stand-in for something intangible ("AI", "data", "the network", "innovation")
- on-screen captions or text overlays synced to the voiceover; the film has a voiceover and does not need caption crutches
- literal, on-the-nose illustration of every voiceover line (see `narrative-principles.md`)
- filling the whole runtime with constant voiceover or constant visual events, with no silence

## One frame, one moment

Do not write "montage of inserts" or "sequence of X, Y and Z" in a single still or single-shot prompt. In production, asking one generation for several instruments or details returned a stacked multi-panel collage instead of one usable frame. A still or a video shot is one composition. If a beat needs several details, that is several shots cut together in the edit.

## Why fake UI is banned

A real product interface can be shown accurately in product marketing, but a cinematic film is the wrong format for it. A rendered, inevitably slightly wrong dashboard is one of the fastest ways to break believability and make the whole film read as a demo reel. Represent "the system working" through environment, light, sound (left to the edit) and human reaction instead. If a real interface must appear, it is composited in post from real assets, not generated.

## Shot-specific negatives

A shot's `negative_constraints` field in `shots.json` lists only what is additional to this file for that shot (for example, a hands-heavy insert might add "no extra or fused fingers, no object clipping through the hand"). Do not paste this whole file into every prompt; `/.claude/skills/cinematic-video/references/prompt-writing-guide.md` explains how much of it travels into the final prompt.
