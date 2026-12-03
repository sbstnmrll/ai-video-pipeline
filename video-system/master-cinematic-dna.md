# Master Cinematic DNA (Level 1)

Permanent visual and storytelling principles shared by every film made with this system. Together with the brand's own DNA in `/brand`, this is the top layer of the three-layer prompt system (see `/.claude/skills/cinematic-video/SKILL.md`). Individual projects add a Film DNA (Level 2) that lives inside this family; they do not override it.

The files in this folder are general craft. They deliberately say nothing about any particular brand. Anything brand-specific (what the company stands for, a house look, a recurring treatment of people) belongs in `/brand/brand-dna.md`.

Detail on specific dimensions lives in sibling files:

- `cinematography-language.md`: shot grammar, composition, camera behavior
- `color-language.md`: grading and palette logic
- `realism-standards.md`: what "believable" means, human and otherwise
- `negative-constraints.md`: the consolidated avoid-list referenced by every shot prompt
- `editing-principles.md`: pace, cut rhythm, silence
- `narrative-principles.md`: how a script gets broken into beats before any visual work
- `master-style-prompt-suffix.md`: the literal, reusable suffix appended to every rendered prompt

## Overall feeling

Films should feel like premium cinematic brand films.

They should not feel like:

- generic corporate stock footage
- AI demo reels
- sci-fi advertisements
- AI-generated visual experiments
- explainer videos
- template-driven social content

If a shot could be mistaken for a stock-library result or an AI-tool showcase reel, it has failed, regardless of how technically clean the generation is.

## Storytelling

Footage does not need to illustrate every sentence of the voiceover literally. Use associative imagery, visual metaphor, detail shots, environment, reactions, stillness, scale and contrast. The edit should let the viewer connect ideas rather than being told them twice, once by the voiceover and once, redundantly, by the picture. See `narrative-principles.md` for how to apply this when breaking a script into shots.

## Silence

Silence is part of the storytelling, not dead air to be trimmed. Never fill the entire duration with voiceover or visual events. Major statements must be allowed to breathe: a held frame, a slower push-in, a quiet environmental shot with no voiceover. A storyboard with no silence beats is under-developed, not efficient.

## People on screen

Generation models are weakest exactly where audiences look hardest: a held, frontal human face. Experience in production showed that frontal or near-frontal single-face close-ups read as AI-generated almost immediately. Default to framing that does not ask the model to sustain a convincing face under scrutiny:

- backs, silhouettes, over-the-shoulder, reflections
- hands and objects (posture, controls, tools, materials)
- groups in an environment rather than one isolated individual carrying the frame
- wide establishing framing where people are part of a place

A central character can still anchor a shot narratively; shoot them obliquely. A brand may define a stricter or more stylized treatment of people in its own DNA (see `/brand/brand-dna.md`), for example a period look or a rule that faces never appear at all.

## Human authority

Generation tools are render engines, not creative directors. This file, the brand DNA, the Film DNA and the shot prompts constrain what a render engine produces. They do not automate the creative decisions of what the film is about, which takes are selected, or how it is cut. That authority stays with a person at every stage.
