#!/usr/bin/env node
// Direct ElevenLabs API adapter. Plain Node, no npm install —
// uses the global fetch available in Node 18+.
//
// Requires the ELEVENLABS_API_KEY environment variable. Never hardcode a key
// here or anywhere in this repo — see references/engine-elevenlabs.md for how
// to set it up. This script refuses to run without it, on purpose.
//
// Usage:
//   node elevenlabs-tts.js list-voices
//   node elevenlabs-tts.js tts --voice-id <id> --text "..." --out take.mp3 \
//       [--model eleven_multilingual_v2] [--stability 0.55] [--similarity 0.75] \
//       [--style 0] [--speed 0.93]

const fs = require("fs");

const API_KEY = process.env.ELEVENLABS_API_KEY;

function requireApiKey() {
  if (!API_KEY) {
    console.error(
      "ERROR: ELEVENLABS_API_KEY is not set.\n" +
      "Direct ElevenLabs generation is unconfigured in this environment.\n" +
      "See .claude/skills/cinematic-voiceover/references/engine-elevenlabs.md for setup steps.\n" +
      "Choose another engine explicitly (see references/engine-artlist.md) or configure the key."
    );
    process.exit(1);
  }
}

function parseArgs(argv) {
  const args = { _: [] };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a.startsWith("--")) {
      const key = a.slice(2);
      const next = argv[i + 1];
      if (next === undefined || next.startsWith("--")) {
        args[key] = true;
      } else {
        args[key] = next;
        i++;
      }
    } else {
      args._.push(a);
    }
  }
  return args;
}

async function listVoices() {
  requireApiKey();
  const res = await fetch("https://api.elevenlabs.io/v1/voices", {
    headers: { "xi-api-key": API_KEY },
  });
  if (!res.ok) {
    console.error(`ERROR: ElevenLabs API returned ${res.status}: ${await res.text()}`);
    process.exit(1);
  }
  const data = await res.json();
  for (const v of data.voices || []) {
    console.log(JSON.stringify({
      voice_id: v.voice_id,
      name: v.name,
      labels: v.labels,
      preview_url: v.preview_url,
    }));
  }
}

async function tts(args) {
  requireApiKey();
  const voiceId = args["voice-id"];
  const text = args.text || (args["text-file"] ? fs.readFileSync(args["text-file"], "utf8") : undefined);
  const out = args.out;
  if (!voiceId || !text || !out) {
    console.error("usage: tts --voice-id <id> --text \"...\" --out <path.mp3> [--model eleven_multilingual_v2] [--stability 0.55] [--similarity 0.75] [--style 0] [--speed 0.93]");
    process.exit(1);
  }
  const modelId = args.model || "eleven_multilingual_v2";

  const voiceSettings = {};
  if (args.stability !== undefined) voiceSettings.stability = parseFloat(args.stability);
  if (args.similarity !== undefined) voiceSettings.similarity_boost = parseFloat(args.similarity);
  if (args.style !== undefined) voiceSettings.style = parseFloat(args.style);
  if (args.speed !== undefined) voiceSettings.speed = parseFloat(args.speed);

  const body = {
    text,
    model_id: modelId,
  };
  if (Object.keys(voiceSettings).length > 0) body.voice_settings = voiceSettings;

  const res = await fetch(`https://api.elevenlabs.io/v1/text-to-speech/${voiceId}`, {
    method: "POST",
    headers: {
      "xi-api-key": API_KEY,
      "Content-Type": "application/json",
      "Accept": "audio/mpeg",
    },
    body: JSON.stringify(body),
  });

  if (!res.ok) {
    console.error(`ERROR: ElevenLabs API returned ${res.status}: ${await res.text()}`);
    process.exit(1);
  }

  const buf = Buffer.from(await res.arrayBuffer());
  fs.writeFileSync(out, buf);
  console.log(`Wrote ${out} (${buf.length} bytes) — model=${modelId} voice_id=${voiceId} settings=${JSON.stringify(voiceSettings)}`);
}

async function main() {
  const [, , cmd, ...rest] = process.argv;
  const args = parseArgs(rest);
  if (cmd === "list-voices") {
    await listVoices();
  } else if (cmd === "tts") {
    await tts(args);
  } else {
    console.error("usage: node elevenlabs-tts.js <list-voices|tts> [...args]");
    process.exit(1);
  }
}

main().catch((err) => {
  console.error("ERROR:", err.message || err);
  process.exit(1);
});
