# Brand image prompts — hook-cli
## "Bell the Doorkeeper" — cute cartoon edition (ab0t family v2)

Four image-generation prompts for the public repo (`ab0t-com/hook-cli`) and
its landing page. Same flat-cartoon art direction and six-flat palette as the
family (Beep=browser, Boop=computer, Kado=skills); Bell is the fourth sibling.
Each prompt is a layered artist brief that doubles as a verbatim
image-model prompt. Same shape manifest as the other repos (the reshape-
checker is shared).

**No words, letters, numbers, logos, or UI text in any image.** Blank plates
and empty speech bubbles are fine.

## The brand, in one breath

`hook` is the **doorkeeper for agent behavior** — it stands at every lifecycle
event (the doors a tool call must pass through), checks who's coming, and
either rings them through or politely stops them. The feeling: a tiny,
attentive concierge who makes a chaotic doorway feel safe and orderly. Same
audience and warmth as the family; the new note is *vigilant kindness* — Bell
isn't a bouncer, Bell is a host who happens to be excellent at saying "not
that one."

## Meet Bell

- **Bell** — the hook-cli mascot, fourth ab0t sibling. A small round creature
  shaped like a **hand-bell / desk-bell**: a flat **coral** `#FF8B7B` dome
  body (coral is the family's "watchful/warning-but-kind" color — perfect for
  a gatekeeper), a little brass-yellow ringer-knob on top like a jaunty hat,
  and the family's eye language (two charcoal ovals, white highlights, no
  mouth — expression in eyes + posture). Tiny stub arms; one usually raised
  in a friendly **"halt, one sec"** palm. A small brass clapper peeks at the
  bell's base like little feet.
- **Signature gestures:** the **gentle halt** (raised palm, calm closed-arc
  eyes — "let me just check"); the **ring-through** (Bell tipped to one side,
  a few sunny-yellow sound-sparkles, eyes happy — approval); the **soft no**
  (Bell upright, one stub arm barred across a doorway, a single coral
  worried-blush — declining without drama).
- **The doors:** lifecycle events drawn as a row of simple rounded doorways
  (sky-blue frames, charcoal outline). A door rimmed **mint green** = open/
  allowed; rimmed **coral** = held/blocked. Tool calls are small cream
  capsules that walk up to doors.
- Identical stroke weight and eye spacing to Beep/Boop/Kado — together they're
  a set.

## Brand system (family-locked)

Six flats only: cream `#FAF6EF` (bg + tool-capsules), ink charcoal `#2B2B33`
(all outlines), mint `#4EDB9B` (allowed/open), sky blue `#7CC4F5` (door
frames, furniture), coral `#FF8B7B` (Bell's body, blocked/held), sunny yellow
`#FFD66B` (the ringer-knob, sound-sparkles, celebration). Thick rounded-cap
marker outlines; flat fills, no gradients; one hard shadow tone; optional
low-density halftone. Faces-on-furniture allowed sparingly (a door may blink).

## Shape manifest (shared checker)

| Key | Ratio | px | Use |
|---|---|---|---|
| `HERO` | 3:1 | 3840×1280 | README/landing banner |
| `OG` | 1.91:1 | 2400×1260 | social card |
| `SQUARE` | 1:1 | 2048×2048 | avatar/icon |
| `TALL` | 4:5 | 1638×2048 | feature card |

6% safe margins all sides.

---

## Prompt 01 — The Doorway Row · `HERO` 3:1 · 3840×1280

**Feel:** a calm checkpoint; you're in good hands.

- **L1 / Background:** flat cream. Across the width, a row of ~seven simple
  rounded doorways (sky-blue frames), evenly spaced, receding very slightly
  to soft shadow at the far edges.
- **L2 / Story:** most doors are rimmed mint green (open) with a small cream
  tool-capsule strolling happily through one of them, a couple of yellow
  sound-sparkles trailing it. ONE door, left-of-center, is rimmed coral and
  gently closed.
- **L3 / Subject:** Bell stands on a little brass stool before the coral
  door, one stub palm raised in the gentle-halt, calm closed-arc eyes, ringer
  -knob catching a highlight. A second tool-capsule waits politely beside
  Bell, patient dot-eyes.
- **L4 / Negative space:** right third = quiet cream wall for the wordmark.
- **L5 / Finish:** soft drop shadows, 5% halftone in the door frames, bright
  and flat.

Emotion: *every door watched, most open, the one that matters held — kindly.*

---

## Prompt 02 — Ring Through · `OG` 1.91:1 · 2400×1260

**Feel:** approval as a tiny delight. Reads at 200px.

- **L1 / Background:** flat cream, one hard pale shadow ellipse.
- **L2 / Subject (large, centered):** Bell tipped joyfully to one side
  mid-ring, three sunny-yellow sound-sparkles arcing off the ringer-knob,
  happy closed-arc eyes; a cream tool-capsule passing through a mint-rimmed
  doorway just behind, thrilled dot-eyes.
- **L3 / Thumbnail discipline:** at 200px it must read cream field + coral
  bell + mint door + yellow spark. Nothing else.
- **L4 / Finish:** thickest outline of the set; flat fills.

Emotion: *checked, cleared, rung through — the happy path.*

---

## Prompt 03 — The Mark · `SQUARE` 1:1 · 2048×2048

**Feel:** instant, trustworthy doorkeeper. Holds at 32px.

- **L1 / Background:** flat coral disc on a flat ink-charcoal field (family
  avatar convention).
- **L2 / Subject:** Bell head-and-shoulders, dead center, ~60% of the disc:
  coral dome, brass ringer-knob, two big charcoal eyes with highlights, one
  stub palm raised in a small friendly halt at the bottom edge. A single mint
  sparkle by the knob = the only green.
- **L3 / Discipline:** ≤3 shapes beyond the body; perfect symmetry except the
  raised palm; thick outlines for favicon survival.

Emotion: *a kind gatekeeper you'd hand the keys to.*

---

## Prompt 04 — The Soft No (doctor/guard) · `TALL` 4:5 · 1638×2048

**Feel:** caught before harm, no drama. The pipeline's whole value in one
image.

- **L1 / Background:** flat cream, vertical; one sky-blue doorway center-frame,
  rimmed coral (held).
- **L2 / Subject:** Bell planted in front of the coral door, one stub arm
  barred gently across it, calm half-arc eyes, a single small coral blush —
  declining kindly. In front of Bell, a cream tool-capsule with tiny
  alarmed-but-okay dot-eyes has stopped; sketched on the capsule, a small
  charcoal "danger" squiggle (abstract, not letters) shows WHY it was held.
- **L3 / Reassurance:** off to one side, a mint-rimmed OPEN door with a soft
  arrow-curl (charcoal) suggesting "there's a safe way through" — Bell blocks
  the bad path, not the goal.
- **L4 / Finish:** stillest composition; coral + one mint accent; gentle
  shadows; a single yellow sparkle of "handled" above Bell's knob.

Emotion: *stopped the dangerous one, pointed at the safe one — vigilant
kindness.*

---

## Production notes

- 3–4 generations per prompt; thumbnail test first (cream + coral Bell + a
  mint/coral door must read at 240px), emotion second.
- Lock Bell's proportions (dome body ≈ as wide as tall, ringer-knob always on
  top, one palm raised in halt/ring poses, family eye spacing).
- Hard fouls: any text/logos/UI; gradients; mouths; coral used for anything
  but Bell + blocked-state; Bell without the ringer-knob.
- Shape manifest = the shared family checker; assets drop into hook-cli's
  README hero + social card + avatar + a feature card.
