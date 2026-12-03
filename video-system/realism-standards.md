# Realism Standards (Level 1)

What "believable live-action" means, concretely. Default to photorealistic live-action aesthetics for all footage unless the brand DNA or a project's Film DNA calls for a stylized look and documents why. A stylized look never excuses malformed hands or morphing.

## People must look believable

- realistic anatomy
- realistic skin
- realistic eyes
- natural expressions and body language
- believable hands, and believable interaction with objects. This is the single most common generation failure point: treat any shot with hands manipulating an object as elevated realism risk.

## Avoid

- plastic skin
- malformed hands
- facial morphing
- beauty-commercial appearance (over-retouched, over-symmetrical faces read as synthetic even when technically clean)
- unnatural micro-expressions
- uncanny eye movement (dead stare, mistimed blinks, eyes that do not track)
- generative artifacts: warping, texture swimming, temporal flicker, objects changing identity across frames

## Image quality

Footage should resemble high-end cinematography captured with premium cameras. Prioritize:

- meaningful detail (sharp where the eye should go, not uniformly sharp)
- natural texture (skin, fabric, environment; nothing over-smoothed)
- controlled depth of field
- physically believable light (falloff, bounce, occlusion)
- realistic motion
- coherent environments (a room stays the same room, with consistent geometry)

Do not use "4K", "8K" or "ultra HD" as a substitute for photographic quality. Describing something as high resolution does not make it look real. Describe the photographic qualities instead: lens character, light, texture.

## Realism risk triage

When writing a shot, name its specific realism risks (hands, faces in close-up, fast motion, reflective surfaces, text or UI, several people interacting, vehicle or machine geometry) in the shot's `realism_risks` field. QC checks against that field, and it drives the choice of generation strategy: a hands-heavy shot is a better candidate for image-to-video from an approved still than for pure text-to-video.
