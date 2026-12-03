# `shots.json` schema

`shots.json` is the machine-readable source of truth for a project's shot list. `storyboard.md` is the human-readable view of the same shots. JSON has no comments, so the fields are documented here. `new-project.sh` does not copy this file into new projects.

All values are strings unless noted. Write them as a cinematographer's notes: short, concrete, specific to the shot.

## Top level

| Field | Required | Meaning |
|---|---|---|
| `project` | yes | The project slug; matches the folder name. |
| `aspect_ratio` | yes | Set per project (for example `16:9`, `9:16`, `4:5`). Never assumed. Every prompt references this value instead of hardcoding a ratio. |
| `target_duration_seconds` | yes | Target runtime from the brief. |
| `narrative_blocks` | no | Object mapping a block letter to a one-line description and shot range, for films organized in blocks (for example `{"A": "Night routine (01-03)"}`). |
| `shots` | yes | Array of shot objects, in film order. |

## Shot object

| Field | Required | Meaning |
|---|---|---|
| `shot_id` | yes | Two-digit id (`"01"`). Inserted shots can take a suffix (`"03b"`) instead of renumbering. |
| `block` | no | Narrative block letter, if the project uses `narrative_blocks`. |
| `voiceover` | yes | The exact line(s) under this shot, or `""` for a silence beat. Mark a continuing line with `(continues)`. |
| `duration_target` | yes | Proposed length, e.g. `"4s"`. A proposal for the editor. |
| `narrative_function` | yes | The beat this shot serves: hook, setup, tension, turn, climax, payoff, silence, bridge. |
| `visual_description` | yes | What the audience experiences, in one or two sentences. |
| `subject` | yes | What or who is in frame. |
| `environment` | yes | Where, specifically. |
| `shot_size` | yes | Establishing wide, medium, close-up, macro insert, etc. |
| `composition` | yes | Placement, foreground layering, negative space. |
| `camera_position` | yes | Height, angle, relationship to the subject. |
| `lens_feeling` | yes | Qualitative lens character, not focal lengths. |
| `camera_movement` | yes | Static, slow push-in, etc. State what the camera must not do when stability matters. |
| `lighting` | yes | Key, practicals, quality, time of day. |
| `color_notes` | yes | Where this shot sits in the film's palette progression. |
| `performance_notes` | yes | Direction for any person in frame; `"n/a"` if none. Also where to flag an unclear generation strategy. |
| `realism_risks` | yes | The specific failure risks for this shot (hands, faces, reflections, text, vehicle geometry, fast motion). QC checks against this field. |
| `negative_constraints` | yes | Only what is additional to `/video-system/negative-constraints.md` and the brand DNA for this shot. |
| `generation_method` | yes | Recommendation, e.g. `"still first, then image-to-video from the approved still"`, `"text-to-video"`, `"stock footage"`, `"2.5D push in post from the approved still"`. |
| `preferred_engine` | yes | Recommended engine or `"decide at generation time"`. A recommendation for a human to confirm, not a dispatch instruction. |
| `reference_stills` | no | Array of shot ids whose approved stills this shot should echo or be passed as references. Records the intended consistency relationship. |
| `still_file` | no | Path of the approved still, relative to the project folder, once it exists. |
| `video_file` | no | Path of the approved clip, relative to the project folder, once it exists. |
| `approved_by_user` | no | Boolean. `true` only after a person has approved the asset. |
| `status` | yes | See below. |

## `status` values

In pipeline order:

| Value | Meaning |
|---|---|
| `planned` | In the storyboard, prompt not written yet. |
| `prompt-ready` | Prompt written in `prompts/`; waiting for human approval before any paid generation. |
| `generating` | Approved for generation; generation in progress. |
| `generated` | Assets exist in `generations/shot-NN/`; not yet reviewed. |
| `qc-select` | QC verdict SELECT. |
| `qc-possible` | QC verdict POSSIBLE; kept as a fallback. |
| `qc-regenerate` | QC verdict REGENERATE; concept right, this take wrong. |
| `qc-reject` | QC verdict REJECT; reconsider the shot, not just the prompt. |
| `final` | Chosen by a person for the edit. |

## Rules

- Keep the schema consistent across all shots within one project. Adapt fields only if a project genuinely needs something different, and then apply the change to every shot.
- Do not add project-management fields that nothing reads.
- Regenerate `storyboard.md` from this file rather than hand-editing both.
