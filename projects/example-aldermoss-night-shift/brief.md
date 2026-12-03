# Project Brief - example-aldermoss-night-shift

> Example project for the fictional Aldermoss Water Cooperative (`/brand/examples/aldermoss-brand-dna.md`). Pre-production only: nothing has been generated. Every shot is `prompt-ready`, waiting for human approval, which is exactly where the pipeline stops before spending.

## Source material

- Voiceover / script: see `voiceover.md`. Treated as locked.
- Target duration: 35 s.
- Aspect ratio: 16:9 (members' meeting screening and website header). Set by the brief-giver for this project.
- References: none supplied. The film relies on the brand DNA alone.
- Creative notes from the brief-giver: "We want people to notice, once, the work they never see. No heroics, no screens."

## Storage locations

- Local: `projects/example-aldermoss-night-shift/generations/shot-NN/`
- Image/video engine: one dedicated folder named `Aldermoss - example-aldermoss-night-shift`, created when generation is approved. If the chosen engine has no folders, download each result straight into the local folder above.

## Narrative breakdown

- **Hook**: "Cada mañana abres la llave y el agua llega." An ordinary act, stated flatly.
- **Setup**: "No lo piensas. / No tendrías por qué." The non-event is the premise, and the second line already concedes the brand's point.
- **Tension**: "Detrás hay cuatrocientos kilómetros de tubería, / un sistema que se vigila solo..." Scale and automation; the viewer expects the film to end on the machine.
- **Turn / climax**: "y una persona que pasó la noche escuchándolo." The film's real claim: the system watches itself, and someone watches the system.
- **Payoff**: "Aldermoss. Para que no tengas que pensarlo." Back to the non-event, now understood.
- **Lines requiring silence after them**: "No tendrías por qué." (a short held beat before the scale arrives) and "...escuchándolo." (the longest silence in the film, before the payoff).

## Duration check

- Word count: 43.
- Estimated spoken duration at ~120 wpm (deliberate): about 21-22 s.
- Target duration: 35 s.
- Verdict: fits comfortably. About 13 s remain for the two silence beats and the end card.

## Prompts

`prompts/` holds one file per shot. The two highest-risk shots (01 and 06, hands) have separate still and video prompt files (`shot-NN-still.md`, `shot-NN.md`); the others keep the still prompt and the motion-only video prompt in one file.

## Open questions / assumptions

- End card (logo) is built in post and not generated. Its length is the editor's call; the storyboard reserves the last 2 s of shot 08.
- The kitchen in shots 01 and 08 is assumed to be the same space. If the engine cannot hold the room across two separate generations, shot 08 becomes image-to-video from a still that uses shot 01's approved still as a reference.
- No music direction supplied. Pump hum and water sound are expected to carry the night section; the editor decides.
