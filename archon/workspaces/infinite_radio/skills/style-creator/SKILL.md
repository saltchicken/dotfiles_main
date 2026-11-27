+++
command = "new-style"
description = "Create new music-generation style JSON files for infinite_radio under styles/ following the project schema, naming, and placeholder conventions."
name = "style-creator"
tools = [
    "create_file",
    "edit_file",
    "read_file",
    "search",
    "fs",
]

[[args]]
description = "What the style should sound like: genre, era, instruments, mood, references."
name = "concept"
required = true
type = "string"

[[args]]
description = "Target styles/ subfolder — an existing one (ethereal, folk, electronic/house_and_techno) or a NEW genre to create. Bare name = top-level styles/<genre>/; parent/name (e.g. electronic/dreamhouse) = nested. Defaults to misc."
name = "category"
required = false
type = "string"

[[args]]
description = "Anchor BPM around which the bpm choices list is built."
name = "tempo"
required = false
type = "int"

[[args]]
description = "If set, writes in that composer's idiom and places the file under styles/composers/<composer>/"
name = "composer"
required = false
type = "string"

[[hooks]]
tool = "search"

[hooks.args]
files_with_matches = true
path = "styles"
pattern = '"id":'
+++
# Style Creator (infinite_radio)

A **style** is a JSON prompt template under `styles/` consumed by the infinite-radio generator (`src/infinite_radio/cli.py`). For each track, the engine picks one random `choices` value per placeholder, one `lyrics` variant, resolves the target BPM, and sends the composed prompt to the YuE2 model. No code or registration is needed: the Web UI auto-discovers `styles/**/*.json` (5-minute cache TTL).

## Input

- **Concept:** {{concept}}
- **Category:** {{category}} — an existing folder, or a **new genre** to create (bare name = top-level `styles/<genre>/`; `parent/name` = nested `styles/parent/name/`). Leave unset to pick the best existing folder (fall back to `misc`).
- **Anchor BPM:** {{tempo}} — if unspecified, choose a genre-appropriate tempo
- **Composer:** {{composer}} — if set, place at `styles/composers/{{composer}}/<id>.json`, write in that composer's idiom, and prefix `id` with the surname (e.g. `mitsuda_sacred_cathedral`)

## Workflow

1. **Check for duplicates** — `search` `styles/` (`files_with_matches`) for the proposed `id` and 2-3 distinctive words from the concept. If a close existing style matches, report it and stop (or propose refining that file with `edit_file`).
2. **Survey & calibrate** — the activation hook lists every existing style. From that list, `read_file` 2-3 that best match the concept's genre/family: span one simple (bpm-only) and one complex (multi-placeholder) example, and include a `vocals/` style if the concept involves singing. Use them only to calibrate tone, descriptor density, and structure — never copy their ids or imagery.
3. **Choose the path (existing genre or a new one)** — the final file is `styles/<category>/<id>.json`.
   - **Existing genre** — pick the best-fit folder: `classical/`, `ethereal/`, `fantasy/`, `folk/`, `metal_and_rock/`, `misc/`, `vocals/`, `electronic/{dance, drum_and_bass, house_and_techno, synth_and_groove, trance_and_psy}/`, `composers/<name>/`.
   - **New genre** — only when the concept is a *family* that will hold several future styles. Name it lowercase `snake_case` (like `metal_and_rock`, `house_and_techno`). A bare name creates top-level `styles/<genre>/`; a `parent/name` creates nested `styles/parent/name/`. The Web UI auto-discovers new folders (`rglob` in `remote_api.py`) — no code change needed.
   - **Guard** — if it's really a single novel style (a one-off), do NOT create a one-file folder; place it under the best existing parent or `misc/` instead.
4. **Draft the JSON** using the schema and template below.
5. **Write it** with `create_file`, then **re-read** it and validate:
   - valid JSON (double quotes, no trailing commas, no comments)
   - `id` matches the filename and is unique across `styles/`
   - every `{key}` placeholder in `style` has a matching key in `choices`, and no stray braces anywhere
   - `lyrics` has 2-3 variants, each a self-contained array of 5-8 bracketed `[Phrase]` lines
   - `bpm` is 3-4 realistic 2-3 digit integers
6. **Report** — final path, category (note explicitly if you **created a new genre folder**), bpm band, and 2-3 suggested `#tags` the user can add in the Web UI (stored in `votes.db`, usable in the `#tag` selector).

## Schema

| Key | Type | Meaning |
|-----|------|---------|
| `id` | string | snake_case unique label (stripped before the model sees it; pure metadata) |
| `choices` | object | `{placeholder} → [options]`. `bpm` (3-4 ints) is special: one value becomes the **enforced target tempo**. Other keys are randomized text choices spliced into `style`. |
| `style` | string | The full prompt: comma-separated descriptors, starting with `{bpm} bpm, ...` and ending with the vocal/instrumental contract. |
| `lyrics` | array | 2-3 alternative variants. One variant is randomly selected per track and joined with newlines — each must stand on its own. Vocals: structural tags (`[Verse]`, `[Chorus]`); instrumentals: descriptive structure tags (`[Sweeping Pad Intro]`, `[Feedback Fade Out]`). |
| `cot` | string | `"full"` (default), `"melody"`, or `"all"` — selects which ABC score variant (`*-full.abc`, `*-melody.abc`, any) pairs with the style. |
| `seed` | integer | Seed passed to the model; memorable numbers are fine. |

Optional advanced keys (override defaults per style): `ar_lora`, `nar_lora`, `ar_scale`, `nar_scale`.

## Template

```json
{
  "id": "descriptive_snake_case",
  "choices": {
    "bpm": [100, 110, 120],
    "lead": [
      "first lead-instrument option",
      "second lead-instrument option",
      "third lead-instrument option"
    ]
  },
  "style": "{bpm} bpm, {lead}, <genre/era>, <supporting instrumentation>, <mood and imagery>, <production character: reverb, density, mix>, purely instrumental, zero vocals.",
  "lyrics": [
    ["[Intro Phrase]", "[Build Phrase]", "[Main Section Phrase]", "[Breakdown Phrase]", "[Climax Phrase]", "[Outro Phrase]"],
    ["[Alt Intro]", "[Alt Build]", "[Alt Main]", "[Alt Breakdown]", "[Alt Climax]", "[Alt Outro]"],
    ["[Third Intro]", "[Third Build]", "[Third Main]", "[Third Breakdown]", "[Third Climax]", "[Third Outro]"]
  ],
  "cot": "full",
  "seed": 12345678
}
```

## Hard rules (derived from `cli.py` behavior)

- Placeholder substitution is a **plain `str.replace("{key}", value)`** — literal `{`/`}` anywhere else in `style` or choice values reaches the model as junk.
- A placeholder without a matching `choices` key is left unresolved — a silent bug.
- With ABC scores attached, the tempo may be overridden by the score's `Q:` tag per config (`bpm_source`); `choices.bpm` primarily anchors the prompt.
- The generator **skips invalid JSON style files** after logging an error — validation is mandatory.
- Instrumental styles must end with `purely instrumental, zero vocals.`; vocal styles should instead end with their vocal descriptor.

## Writing good `style` strings

- Order: `{bpm} bpm,` → genre/era → lead instrumentation → supporting instrumentation → mood/imagery → production (reverb, density, mix) → vocal/instrumental contract.
- Name concrete instruments ("celesta", "washed-out fuzz guitar", "Baroque pipe organ"), never abstractions ("nice sound", "epic").
- Roughly 12-20 comma-separated descriptors; every token steers the model.
- Adding a 2-3 option `lead` (or other) placeholder is a nice variety lever; `bpm` is the only required one.
