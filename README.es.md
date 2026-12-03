# AI Video Pipeline

Un sistema de producción basado en archivos para hacer películas de marca cortas (30-60 segundos) con footage generado por IA, operado con Claude Code. Cubre dirección creativa, preproducción, escritura de prompts, orquestación de la generación y control de calidad. No edita la película: eso lo hace una persona.

[Read in English](README.md)

## El problema

Los modelos de imagen y video pueden renderizar una toma convincente, pero solos producen algo que parece un demo reel de IA: tomas heroicas centradas, CGI brillante, piel de plástico, dashboards falsos y un look distinto en cada clip. El atajo habitual, un prompt larguísimo de "cinematic, ultra-realistic" pegado en cada generación, lo empeora: las pocas palabras que describen la toma real se pierden, y el look igual se desvía de clip a clip.

Este repositorio es el sistema que armé para evitar eso mientras producía películas de marca con footage generado en trabajo real con clientes. Separa lo que nunca cambia de lo que cambia por película y por toma, deja a una persona a cargo de cada decisión creativa y trata a las herramientas de generación como motores de render, no como directores.

## La idea: dirección en capas

```
NIVEL 1  ADN permanente (se escribe una vez)
         video-system/   oficio general: gramática de planos, color, realismo,
                         edición, narrativa, restricciones negativas, sufijo de estilo
         brand/          el ADN propio de la marca: qué defiende, su gradación,
                         cómo muestra a las personas, qué nunca parece
            |
            v
NIVEL 2  ADN de la película (uno por película)
         projects/<slug>/film-dna.md
                         el mundo, la luz, la paleta, el motivo y el ritmo de esta película
            |
            v
NIVEL 3  Toma (una por generación)
         projects/<slug>/shots.json + prompts/
                         sujeto, encuadre, cámara, luz, riesgos, negativos
            |
            v
         Prompt final = columna vertebral del Nivel 3
                      + solo las tendencias del Nivel 2 que esta toma necesita
                      + solo los calificadores del Nivel 1 en riesgo en esta toma
                      + un sufijo de estilo corto y fijo
```

Las capas se combinan con criterio en cada toma; nunca se concatenan. El prompt final se lee como la nota de un director de fotografía, no como un manual de marca.

Cuatro reglas valen en todo el sistema:

1. **Las herramientas de generación son motores de render, no directores.** Ejecutan una toma; no deciden de qué trata la película.
2. **Una persona tiene la autoridad final** sobre la selección de tomas, el ritmo, la música y el acabado.
3. **Primero los stills.** Composición, luz y sujeto se aprueban como imagen fija antes de gastar presupuesto de video en animarla.
4. **Nada de gasto antes de la aprobación.** Ninguna generación paga corre hasta que una persona aprueba los prompts del proyecto.

## Flujo de trabajo

1. **ADN de marca.** Llenar `brand/brand-dna.md` una vez (y `voiceovers/voice-dna.md` si se usa el pipeline de voz en off).
2. **Crear el proyecto.** `projects/<slug>/` con brief, voz en off, film DNA, storyboard y `shots.json`.
3. **Analizar el guion.** Separarlo en gancho, planteamiento, tensión, giro, clímax y remate; marcar las líneas que necesitan silencio después.
4. **Revisar la duración hablada.** Conteo de palabras a 110-140 palabras por minuto contra la duración objetivo. Si la voz en off llena la película, se acorta el guion antes de cualquier trabajo visual.
5. **Escribir el film DNA.** Entorno, luz, paleta, motivo, tendencias de cámara, textura y ritmo de esta película, dentro del Nivel 1.
6. **Storyboard y `shots.json`.** Las mismas tomas en dos vistas. `shots.json` es la fuente de verdad; sus campos están documentados en `projects/_template/shots.schema.md`.
7. **Prompts.** Un archivo por toma: un prompt de still (un cuadro, un momento) y un prompt de video que describe solo el movimiento, para image-to-video.
8. **Estrategia de generación por toma.** Text-to-video, still primero, guiada por referencias, stock, un movimiento 2.5D en post o directamente no generada, según los riesgos de realismo de la toma.
9. **Alto.** Una persona revisa y aprueba los prompts.
10. **Generar.** Stills primero, 3-5 variantes para los momentos importantes, agrupadas por bloque narrativo; lo de cada proyecto se guarda separado de lo de los demás.
11. **QC.** Cada asset recibe un veredicto escrito (SELECT, POSSIBLE, REGENERATE, REJECT) con el criterio que lo decidió.
12. **Biblioteca de referencias.** Las selecciones claras y los rechazos claros se pueden archivar (con permiso) en `references/approved/` y `references/rejected/` como preferencias permanentes para películas futuras.
13. **Entrega.** Los clips elegidos pasan a edición. Ritmo, música, sonido y acabado se resuelven ahí.

La voz en off corre como un pipeline paralelo con la misma forma: Voice DNA, dirección de interpretación por guion, selección de voz, generación, variantes y QC por oído y por medición.

## Cómo empezar

Requisitos: [Claude Code](https://claude.com/claude-code), bash, ffmpeg y ffprobe (análisis de referencias y QC de audio), Python 3 con numpy y Pillow (ajuste de gradación), Node 18+ (adaptador de ElevenLabs, opcional).

```bash
git clone <este repo>
cd ai-video-pipeline

# 1. Describir la marca
#    editar brand/brand-dna.md (ver brand/examples/aldermoss-brand-dna.md)

# 2. Empezar una película
.claude/skills/cinematic-video/scripts/new-project.sh mi-primera-pelicula

# 3. Abrir Claude Code en el repo y darle el guion o el brief
claude
> Proyecto nuevo mi-primera-pelicula. Esta es la voz en off: ...
```

Claude Code lee `CLAUDE.md` y los dos skills de `.claude/skills/` automáticamente. El skill `cinematic-video` lleva el proyecto del brief a los prompts aprobados y se detiene; generación y QC son pasos aparte que se piden explícitamente.

Para la narración:

```bash
.claude/skills/cinematic-voiceover/scripts/new-vo-project.sh mi-primera-pelicula
```

Para ver cómo se ve una preproducción terminada, conviene leer `projects/example-aldermoss-night-shift/` (una película de 35 segundos para una cooperativa de agua ficticia) desde `brief.md` hasta `prompts/`.

## Estructura del repositorio

```
CLAUDE.md                      hechos permanentes que Claude Code lee en cada sesión
video-system/                  Nivel 1: oficio general de cine
brand/                         Nivel 1: plantilla de ADN de marca (+ examples/)
projects/_template/            archivos que se copian a cada proyecto; esquema de shots.json
projects/example-aldermoss-night-shift/
                               ejemplo completo de preproducción, marca ficticia
references/                    biblioteca de referencias: source, analysis, approved, rejected
voiceovers/                    plantilla de Voice DNA, biblioteca de voces, proyectos de voz
.claude/skills/cinematic-video/       flujo de video, guías, plantillas, scripts
.claude/skills/cinematic-voiceover/   flujo de voz, guías, notas de motores, scripts
```

Los archivos multimedia están en `.gitignore`. El repositorio versiona el pensamiento (briefs, ADN, listas de tomas, prompts, notas de QC), no los renders.

## Herramientas

Lo que el repositorio contiene y ejecuta:

| Herramienta | Uso |
|---|---|
| Claude Code | Corre los dos skills; lee el ADN y escribe briefs, storyboards, prompts y notas de QC |
| ffmpeg / ffprobe | `analyze-reference.sh` (cuadros y hoja de contactos de un clip de referencia), `probe-audio.sh` (duración, picos, silencios) |
| Python (numpy, Pillow) | `color_lock.py`, un ajuste de gradación determinista hacia valores medidos de referencias |
| API de ElevenLabs | `elevenlabs-tts.js`, un adaptador directo y pequeño para narración; lee la clave de `ELEVENLABS_API_KEY` |

Ejemplos de motores y herramientas con los que se usó el flujo y que no vienen incluidos:

| Herramienta | Rol |
|---|---|
| Krea, Artlist | Generación de imagen y video, desde Claude Code mediante sus conexiones MCP. Artlist también se usó para narración. Cualquier motor que acepte un prompt de texto e, idealmente, un primer cuadro o una imagen de referencia encaja en el mismo flujo. |
| Premiere Pro, After Effects | Edición, composición, movimientos 2.5D sobre stills, tipografía y cierres, después de este repositorio. |

Los catálogos de modelos cambian seguido. Los skills le indican a Claude que revise qué ofrece un motor en ese momento antes de recomendar un modelo, en vez de dejar uno fijo.

## Créditos

Diseñado y construido por Sebastian Murillo, a partir de su trabajo produciendo películas de marca con footage generado. Las reglas de `video-system/` salen de esa producción: varias (la prohibición de rostros frontales aislados, la regla de un cuadro por prompt, el bloqueo numérico de gradación, la advertencia sobre addendums que se filtran) existen porque una generación real falló justo de esa manera.

Escrito y operado con Claude Code. Publicado bajo licencia MIT.
