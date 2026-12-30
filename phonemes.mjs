// Reads a JSON list of phrases on stdin, writes {phrase: phonemes}.
import { phonemize } from 'phonemizer';
import fs from 'node:fs';
const out = {};
for (const t of JSON.parse(fs.readFileSync(0, 'utf8'))) out[t] = t ? (await phonemize(t, 'en-us')).join(' ') : '';
process.stdout.write(JSON.stringify(out));
