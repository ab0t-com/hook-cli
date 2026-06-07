# Brand image prompts v2 — hook-cli
## "Bell the Signalman" — cute cartoon edition

Fifteen image-generation prompts for the public repo (`ab0t-com/hook-cli`) and
its landing page — **version 2 art direction**: cute, flat, mascot-driven
cartoon. Think *Japanese train-station mascot poster meets American SaaS
product-launch graphic* — Suica-penguin warmth with Slack-launch polish.
Maps scene-for-scene to the photographic v1 ("The Signal Box",
`branding-image-prompts.md`) and shares the same fifteen asset slots and shape
manifest, so the reshape-checker is unchanged.

Each prompt is a brief to a human artist, built like a Photoshop document:
flat layers, simple shapes, emotion first.

**No words, letters, numbers, logos, or UI text anywhere.** Blank enamel
plates and empty speech bubbles are allowed and encouraged — real type is set
later.

---

## The brand, in one breath (v2 voice)

`hook` is the **signalman for agent behavior** — and in this art direction
that's a small, earnest signal-bell creature who stands at the junction,
rings the safe trains through, and politely stops the dangerous one. The v1
photographs say it with brass and night fog; v2 says it with *delight*: the
relief of a tiny, competent helper who has the whole busy line under control
and is visibly proud of it. The audience is still developers who want
guardrails over autonomous agents — v2 just leads with the warm feeling of
*"someone trustworthy is watching, and stopping the wrong thing looks easy
and even cheerful."* Japanese mascot culture proves cute and competent
coexist (railways literally have signal mascots); American flat illustration
proves friendly still ships to enterprise. **Adorable, but nothing dangerous
gets past it.**

### Meet Bell (use in every prompt that features the mascot)

- **Bell** — the hook-cli mascot, fourth ab0t sibling (after Beep the mint
  browser-bot, Boop the sky-blue computer-bot, Kado the cream skills-card).
  Bell is a **little hand-bell / signal-bell**: a flat **coral** `#FF8B7B`
  dome body (coral = the family's watchful-but-kind colour, perfect for a
  gatekeeper), a jaunty brass-yellow **ringer-knob** on top like a hat, the
  family eye language (two charcoal ovals, single white highlight, no mouth —
  expression lives in eyes + posture), tiny stub arms, and a small brass
  clapper peeking at the base like little feet.
- **Signature gestures:** the **gentle halt** (one stub palm raised, calm
  closed-arc eyes — "let me just check"); the **ring-through** (Bell tipped
  to one side, a few sunny-yellow sound-sparkles, eyes happy — cleared!); the
  **soft no** (upright, one stub arm barred across a door, a single coral
  blush — declining without drama).
- **The trains:** lifecycle events are small cream rounded **capsule-trains**
  with tiny dot-eyes that trundle up to doors. **The doors/signals:** simple
  rounded doorways (sky-blue frames) — rim **mint green** = clear/allowed,
  rim **coral** = danger/held. **The levers:** stubby brass-yellow pull-levers;
  a row of them is the event catalog.
- Identical stroke weight + eye spacing to Beep/Boop/Kado — a true set.

### Brand system v2 (family-locked — applies to every prompt)

- **Six flats, nothing else:** cream `#FAF6EF` (background + capsule-trains);
  ink charcoal `#2B2B33` (every outline); mint green `#4EDB9B` (CLEAR: lit
  green door rims, go-signals, sparkles of approval); sky blue `#7CC4F5`
  (door frames, the signal box, furniture); coral `#FF8B7B` (Bell's body +
  DANGER: held doors, the soft no — the only "stop" colour); sunny yellow
  `#FFD66B` (ringer-knob, levers, brass, sound-sparkles, celebration).
- **Line:** thick, even, rounded-cap charcoal outlines, confident marker pen,
  consistent weight within and across the set.
- **Shading:** flat fills only — no gradients, no airbrush. One hard-edged
  darker tone per colour max; soft round single-tone drop shadows under
  floating objects; optional low-density halftone inside large shapes.
- **Geometry:** rounded rectangles, circles, capsules. Flat or gently
  isometric — never dramatic angles.
- **Faces on objects:** doors/trains/levers MAY get tiny dot-eyes when the
  story needs it (max one extra-expressive prop per image; Bell is the star).
- **Emotion library:** joy = closed-arc eyes + sparkles; effort = one coral
  sweat-drop; vigilance = steady open eyes + raised palm; pride = chin up +
  a yellow spark; calm = symmetry.

## Shape manifest (shared checker — same as v1)

| Key | Ratio | Target px | Use |
|---|---|---|---|
| `HERO` | 3:1 | 3840×1280 | README/landing banner |
| `OG` | 1.91:1 | 2400×1260 | social card |
| `SQUARE` | 1:1 | 2048×2048 | avatar / icon / favicon |
| `FEATURE` | 16:9 | 2560×1440 | landing feature sections |
| `TALL` | 4:5 | 1638×2048 | feature cards / posts |

Compose with ~6% safe margins.

---

## Prompt 01 — The Signal Box · `HERO` 3:1 · 3840×1280

**Use:** README banner + landing hero. **Feel:** the tidiest little junction
in the world, and its keeper is glad you came.

- **L1 / Background:** flat cream. Across the width, a cheerful row of rounded
  sky-blue doorways over a few simple charcoal track-lines; slightly varying
  door widths so it feels hand-made, not tiled.
- **L2 / Story:** most doors are rimmed mint green; a cream capsule-train
  trundles happily through one, two yellow sound-sparkles trailing it. ONE
  door left-of-centre is rimmed coral and gently shut.
- **L3 / Subject:** Bell stands on a little brass stool by a stubby pull-lever,
  one stub arm on the lever (just pulled), happy closed-arc eyes, ringer-knob
  catching a highlight, a tiny proud yellow spark above it.
- **L4 / Negative space:** right third = calm cream sky with one faint
  single-line doodled door low in the corner — reserved for the wordmark.
- **L5 / Finish:** soft charcoal drop shadows under Bell, stool, doors; 5%
  halftone in the largest blue shapes. Flat, bright, printable.

Emotion: *the whole line minded, the safe train waved through, one held —
and the keeper is delighted.*

---

## Prompt 02 — Cleared to Proceed · `OG` 1.91:1 · 2400×1260

**Use:** GitHub social card; reads at 200px. **Feel:** "go — I checked it!"

- **L1 / Background:** flat cream, one hard pale shadow ellipse.
- **L2 / Subject (large, centred):** Bell tipped joyfully mid-ring, three
  sunny sound-sparkles arcing off the ringer-knob, happy closed-arc eyes;
  just behind, a cream capsule-train passing through a big mint-rimmed door,
  thrilled dot-eyes.
- **L3 / Thumbnail discipline:** at 200px it must read cream field + coral
  Bell + mint door + yellow spark. Nothing else competes.
- **L4 / Finish:** thickest outline of the set; flat fills; one hard shadow.

Emotion: *clearance, with a cheer.*

---

## Prompt 03 — The Mark · `SQUARE` 1:1 · 2048×2048

**Use:** avatar / icon / favicon. Holds at 32px. **Feel:** instant
trustworthy gatekeeper.

- **L1 / Background:** flat **sunny-yellow disc** on a flat ink-charcoal field
  (family avatar convention).
- **L2 / Subject:** Bell head-and-shoulders, centred, ~60% of the disc: coral
  dome, brass ringer-knob, two big charcoal eyes + highlights, one stub palm
  raised in a small friendly halt at the bottom edge. A single mint sparkle
  by the knob = the only green.
- **L3 / Discipline:** ≤3 shapes beyond the body; symmetry except the raised
  palm; thick outlines for favicon survival; no background props.

Emotion: *a kind keeper you'd hand the levers to.*

---

## Prompt 04 — Clear vs Danger · `FEATURE` 16:9 · 2560×1440

**Use:** landing "why" (allow/block — the core duality). **Feel:** the calm
of two correct calls.

- **L1 / Composition:** flat scene, two rounded doors side by side; lighting
  and posture tell the story, no literal divider.
- **L2 / Left (DANGER):** a coral-rimmed door, shut; a cream capsule-train
  halted in front with patient dot-eyes, a tiny coral "!" spark (abstract,
  not a character) over it — held, safe, fine about it.
- **L3 / Right (CLEAR):** a mint-rimmed open door; a capsule-train zipping
  through with a dotted motion trail and two mint sparkles.
- **L4 / Subject:** Bell stands dead-centre between them, one stub arm toward
  each — palm-up "wait" to the left, an open welcoming stub to the right —
  steady confident eyes.
- **L5 / Finish:** left side a touch denser halftone (stillness), right side
  clean + motion lines.

Emotion: *stop the one that should stop, wave the one that should fly — both
on purpose.*

---

## Prompt 05 — The Lever Frame (the catalog) · `FEATURE` 16:9 · 2560×1440

**Use:** `hook events` — the verified catalog. **Feel:** every control
counted, labelled, in reach.

- **L1 / Background:** flat cream; a long row of stubby brass-yellow
  pull-levers in a sky-blue floor-frame, each with a blank enamel plate above
  (no text), gentle isometric recede.
- **L2 / State:** most levers stand upright; a few are pulled forward, and
  above each pulled one a tiny lamp glows — three mint, one coral — the live
  state read along the row.
- **L3 / Subject:** Bell at the near end, both stub arms on one lever
  mid-pull, effortful squeezed-eye expression (no tongue/mouth), a yellow
  spark of accomplishment.
- **L4 / Finish:** flat, tidy, even rhythm; halftone only inside the floor
  frame; soft shadows.

Emotion: *the whole event surface in one row, nothing hidden.*

---

## Prompt 06 — The Standard Ticket (the envelope) · `TALL` 4:5 · 1638×2048

**Use:** the normalized cross-harness envelope. **Feel:** one ticket every
train carries, whatever line it came from.

- **L1 / Background:** flat cream, vertical, gentle isometric flat-lay feel.
- **L2 / Subject:** Bell doing a **two-hand present** of a single cream
  ticket-card (ruled with abstract charcoal glyphs + a little mint stamp-ring,
  no letters) toward the viewer, proud closed-arc eyes, a brass sparkle by
  the knob.
- **L3 / Provenance:** three little capsule-trains queued below, each wearing
  a DIFFERENT tiny emblem (different lines) but each holding the SAME
  ticket-card shape — many sources, one form.
- **L4 / Tool:** a stubby brass stamp resting beside Bell with one mint tick
  already pressed on the presented ticket.
- **L5 / Finish:** warm, tidy, tactile; halftone only inside the ticket;
  even vertical rhythm.

Emotion: *every event normalized to one ticket you can read at a glance.*

---

## Prompt 07 — The Junction (the pipeline) · `FEATURE` 16:9 · 2560×1440

**Use:** `wire`/`actions` — routing events through triggers. **Feel:** gentle
mechanism; the right track chosen.

- **L1 / Background:** flat cream; a cute rounded **points/switch** where one
  track splits into three, drawn as simple charcoal-outlined rails with a
  little sky-blue switch-blade.
- **L2 / The set route:** the blade is thrown to one branch, which lights mint
  green ahead (flat wedge of light, no gradient); the other two branches stay
  charcoal/dim. A cream capsule-train rolls toward the chosen green track,
  happy dot-eyes.
- **L3 / Subject:** Bell beside a little ground-lever pushing the switch,
  body at a comic 20° lean, one coral effort-drop, dotted motion lines, a
  proud yellow spark.
- **L4 / Finish:** ≤5 props; the green-lit branch leads the eye; flat fills,
  drop shadows.

Emotion: *one event, several tracks, the right one set with a cheerful shove.*

---

## Prompt 08 — The Block Bells (live monitor) · `FEATURE` 16:9 · 2560×1440

**Use:** `hook tail` / live telemetry. **Feel:** the whole line visible from
one happy wall of bells.

- **L1 / Background:** flat cream (or dusk-mode flat charcoal for a "night
  poster" variant); a wall shelf of little round dial-faces and signal-bells
  (simple circles, charcoal needles).
- **L2 / State:** several needles point to a mint aspect (line clear), one to
  coral (train on line); one little bell mid-ring with tiny motion arcs and a
  yellow sound-sparkle.
- **L3 / Subject:** Bell stands centre on a tiny stepstool watching the dials
  with big sparkly-circle eyes, one stub arm raised mid-point at the ringing
  bell — marvelling, in control.
- **L4 / Finish:** dead-symmetric instrument row; needles as the only "data";
  flat, calm, one yellow accent on Bell's knob.

Emotion: *the whole line breathing, on a wall of honest little bells.*

---

## Prompt 09 — The Inspection (doctor) · `TALL` 4:5 · 1638×2048

**Use:** `hook doctor`. **Feel:** fair, kind, careful checking.

- **L1 / Background:** flat cream; a small sky-blue inspection bench with one
  lever laid on it.
- **L2 / Subject:** Bell leans over the lever holding a comically oversized
  round magnifier (brass-yellow ring, pale-blue lens disc). INSIDE the lens
  only: the lever's pivot drawn bigger with three tiny mint check-ticks and
  ONE small coral circle around a misaligned part — findings made visible.
- **L3 / Care:** a stubby oil-can and a feeler-gauge beside the bench; a tiny
  clipboard leaning on the leg with blank rules + two pre-ticked mint boxes.
- **L4 / Expression:** Bell's serious-work face — both eyes slightly narrowed,
  ringer-knob tilted like a tipped cap.
- **L5 / Finish:** restrained palette (cream/charcoal/yellow + lens findings);
  single drop shadows; no sparkles — this is the rigor scene.

Emotion: *the mechanism examined honestly — most true, one to fix.*

---

## Prompt 10 — The Soft No (block / danger) · `TALL` 4:5 · 1638×2048

**Use:** the block path / secret-catching feature. **Feel:** caught it,
quietly, before anything passed. The set's strongest coral.

- **L1 / Background:** dusk-mode flat charcoal field; cozy props absent —
  the quiet platform.
- **L2 / Subject:** one coral-rimmed door, firmly shut, its rim glowing coral
  in a flat cone onto the floor. Bell plants in front of it, one stub arm
  barred across the door in the **soft no**, calm half-arc eyes (handling it,
  not alarmed), one small coral blush.
- **L3 / The held train:** a cream capsule-train stopped a nose short of the
  door, tiny worried-but-okay dot-eyes (it didn't realize it was carrying
  something off). A little charcoal "danger" squiggle (abstract) on its side
  shows why.
- **L4 / Reassurance:** off to one side, a mint-rimmed OPEN door with a soft
  charcoal arrow-curl — Bell blocks the bad path, not the goal.
- **L5 / Finish:** flattest, stillest composition; coral appears NOWHERE
  except the door rim + blush + squiggle; one mint accent; a single yellow
  "handled" spark above Bell's knob.

Emotion: *stopped the dangerous one, pointed at the safe one — vigilant
kindness.*

---

## Prompt 11 — The Token (verified) · `SQUARE` 1:1 · 2048×2048

**Use:** verified/trust / install section; secondary avatar. **Feel:** the
ceremony of authority-to-proceed, miniaturized.

- **L1 / Background:** flat cream; perfect centre, mandala discipline.
- **L2 / Subject:** Bell holding up a round brass-yellow **token/staff**
  (a ring object) with both stub arms in a tiny proud presentation, a small
  **mint lens glowing in the token's centre** — possession = permission,
  made luminous. Happy closed-arc eyes.
- **L3 / Ritual:** a little token-slot instrument beside Bell with one warm
  reflection; two mint glow-ticks radiating from the token like a quiet
  fanfare; two capsule-trains at the bottom corners watching with dot-eyes.
- **L4 / Finish:** symmetric, poster-like, ≤6 shapes beyond the subjects;
  thick outlines — works as a sticker.

Emotion: *the one token that authorizes passage — held, therefore trusted.*

---

## Prompt 12 — Many Lines, One Box (cross-harness) · `HERO` 3:1 · 3840×1280

**Use:** the `.agents`/multi-harness banner. **Feel:** one box, every railway
— and the family's home.

- **L1 / Background:** flat cream. Across the width, **five rounded doorways**
  in a row, each a different muted flat tint (sky blue, pale mint, pale
  yellow, pale coral, soft charcoal), each over its own little track and with
  a blank enamel plate above — five lines, no logos, no text.
- **L2 / Control:** in front runs ONE stubby brass lever-frame; thin
  brass-yellow wires fan from it to all five doors (taut, catching light) —
  one box governing all the lines.
- **L3 / Family cameo (the heart):** at the mint door, **Beep** (mint
  block-cursor sibling, little antenna) points excitedly at an incoming
  capsule-train; at the sky-blue door, **Boop** (sky-blue square-bodied
  sibling, mitten hands, tiny lanyard) waves a train through; **Bell** stands
  at the lever-frame centre, ringing, the stationmaster of the set. Identical
  line weight + eye spacing across all three.
- **L4 / Negative space:** leftmost fifth = calm cream for a headline.
- **L5 / Finish:** the most "product-launch poster" image — balanced, bright,
  gridded; soft shadows; one cleared train mid-motion on the mint line.

Emotion: *five railways, one rule-book, one happy little crew — the standard
won.*

---

## Prompt 13 — The Rounds (maintenance) · `TALL` 4:5 · 1638×2048

**Use:** `doctor`/care card. **Feel:** tended gently, not fixed-in-crisis.

- **L1 / Background:** flat cream, soft morning feel; a vertical crop of the
  lever frame, calm — except one.
- **L2 / The patient:** one lever sits slightly crooked with a tiny coral
  band-aid patch and dizzy-swirl dot-eyes on its little plate; a brass collar
  ring around it (taken out of use, gently).
- **L3 / The keeper:** Bell wears a tiny head-mirror (yellow disc on a band)
  and oils the lever's pivot with a stubby long-spout oil-can, the other stub
  arm patting it reassuringly; a doctor's-bag (charcoal, yellow clasp) open at
  Bell's feet with a brush + a coil of mint thread.
- **L4 / The ward:** neighbouring levers lean in 2–3° like concerned friends
  — the only time the row is allowed to bend.
- **L5 / Finish:** warmest, gentlest scene; one sparkle hovering over the
  patient as the prognosis: good.

Emotion: *kept in good order, one careful pull at a time.*

---

## Prompt 14 — Pull and Clear (wire → fire) · `FEATURE` 16:9 · 2560×1440

**Use:** authoring/automation — a rule goes live. **Feel:** cause and effect
in one cheerful motion.

- **L1 / Composition:** side view; LEFT, Bell pulls a stubby lever forward
  with both stub arms, comic effort, two yellow effort-sparkles; RIGHT, a
  distant door's rim pops **mint green** at the same instant, a little
  capsule-train brightening with surprised-happy dot-eyes.
- **L2 / The link (hero idea):** a taut brass-yellow wire runs from the
  lever's base across the floor to the distant door, with one mint sparkle
  travelling along it like a bead — the pull and the clear connected, one
  motion, two places.
- **L3 / Environment:** warm flat cream, a finished lever standing proud
  behind Bell in soft focus, soft drop shadows.
- **L4 / Physics of the impossible:** treat the travelling sparkle as the
  only motion cue besides the lever-top blur — believable cartoon cause→effect.
- **L5 / Finish:** flat fills; focus reads on the wire's mid-run — the
  connection is the subject.

Emotion: *one pull here, the road clears there — wired, immediate, fun.*

---

## Prompt 15 — The Wallpaper · `HERO` 3:1 · 3840×1280

**Use:** landing footer band, section dividers, dark-mode wallpaper. Sits
QUIETLY under text. **Feel:** the brand humming under everything.

- **L1 / Base:** flat ink charcoal `#2B2B33`, full bleed.
- **L2 / Pattern:** a sparse repeating doodle-grid of the brand's objects in
  thin single-weight lines ONE step lighter than the background (subtle,
  blueprint-quiet): little doorways, stubby levers, signal-bells, capsule-
  trains, a curl of wire, a sleeping train with closed-lash eyes — placed
  with hand-made irregularity, never touching, generous spacing.
- **L3 / Single accents:** exactly TWO tiny filled elements across the width:
  one mint-lit door rim (left third), one coral-lit door rim (right third),
  at ~25% glow — easter eggs for the people who look.
- **L4 / Texture:** faintest paper-grain so the flat field doesn't band.
- **L5 / Discipline:** contrast low enough that white 16px text passes
  anywhere; tiles horizontally; no focal point besides the two lamps; Bell
  does NOT appear (the wallpaper is the world, not the character).

Emotion: *the junction is always there, lights low, holding the line safe.*

---

## Production notes (don't over-engineer)

- 3–4 generations per prompt; thumbnail test FIRST (cream field + coral Bell +
  a mint/coral door must read at 240px), emotion second, detail last.
- Character consistency is the v2 battle: lock Bell's proportions (dome body ≈
  as wide as tall, ringer-knob always on top, one palm raised in halt/ring
  poses, family eye spacing), and reuse the same reference generation as image
  conditioning where the pipeline allows.
- Hard fouls — reject on sight: any letters/numbers/logos/UI; gradients or
  airbrush; more than one extra-expressive prop per image; coral used for
  anything but Bell + the danger/blocked state; Bell without the ringer-knob;
  mouths.
- Shape manifest + reshape-checker are identical to v1, so cute and
  photographic assets fill the same slots while we A/B the two looks.
