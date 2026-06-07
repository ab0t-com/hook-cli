# Brand image prompts — hook-cli
## "The Signal Box" — photographic edition (v1)

Fifteen image-generation prompts for the public repo (`ab0t-com/hook-cli`) and
its landing page. Each is a brief to a human artist, built like a Photoshop
document — named layers, back to front — and doubles as a complete, verbose
prompt for an image-generation model. Emotion first, decoration last. Sibling
art direction to skill-cli's "Card Catalog": same warm-analog-institution
world, same family palette; where that one is a library, this one is a
railway signal box. (The cute-cartoon "Bell" edition lives in
`branding-image-prompts-v2.md`; same shape manifest, so the reshape-checker
is shared.)

**No words, letters, numbers, logos, or UI text anywhere in any image.**
Image models butcher type; the wordmark is set in real typography later.
Where text would live, reserve clean negative space.

---

## The brand, in one breath

`hook` is the **signalman for agent behavior**. Every lifecycle event is a
train approaching a junction; `hook` is the lever frame and the signals that
decide — clear it through, route it down a different track, or throw the
danger signal and stop it. The product feeling is **calm authority over
something fast and powerful**: a quiet box above the tracks where one
attentive operator, with brass levers and a track diagram, keeps a whole
railway safe without ever seeming hurried. The audience is developers who
want guardrails over autonomous agents — they distrust magic and trust
mechanism: interlocking, positive control, a signal you can SEE is set. Our
images should make them feel: *nothing passes here unwatched, and stopping
the wrong thing is a single, deliberate, satisfying pull.* Order over chaos.
Mechanism you can trust. Warm brass, not cold steel.

## Brand system (applies to every prompt)

- **Palette — five tones (the family palette; red earns a bigger role here
  because blocking is the point):**
  - Ink `#11141B` — near-black blue-charcoal. Night sky, shadow, the box's dark.
  - Parchment `#F2EAD9` — warm off-white. Lamp-glow, paper diagrams, enamel.
  - Signal green `#3DFFA2` — the CLEAR aspect. Anything proceeding, allowed,
    verified. Used precisely — a lit lens, never a wash.
  - Brass `#C99B4A` — the levers, instrument cases, lamp housings, the
    operator's craft. Matte, oiled, never chrome.
  - Danger red `#C9524A` — the STOP aspect. The blocked, the held, the
    flagged. Core to the brand but still disciplined: one red signal reads
    louder than ten.
- **Material world:** oiled brass, enamelled iron, frosted glass, varnished
  wood lever floors, painted track-diagram boards, coal-smoke haze. No
  plastic, no screens, no holograms, no circuitry.
- **The recurring objects:**
  - **The lever** — a tall brass-topped signal lever in a polished frame.
    Pulled = active. A row of them is the *event catalog*.
  - **The signal** — a semaphore arm or colour-light: green lens = clear,
    red lens = danger/blocked. The single clearest read in any image.
  - **The diagram board** — an enamel track-schematic with inset lamps;
    the system's state at a glance.
- **Light:** single warm source — an oil/gas lamp or low signal-lamp glow
  inside the box — PLUS the cool coloured throw of the signals themselves
  (green/red lenses casting onto fog, brass, the operator's hands). The
  warm-lamp-vs-coloured-signal dialogue is this brand's lighting signature
  (skill-cli's amber-vs-phosphor, restated for the railway).
- **Camera:** every image is a competition photograph — 35–85mm prime feel,
  shallow-to-medium depth of field, deliberate composition (thirds or dead
  symmetry, never accidental), fine film grain, no HDR, no flares.
- **Grading:** lift blacks toward ink-blue, warm the mids, keep the green and
  red lenses pure and saturated. Kodak-Portra-meets-railway-night.
- **People:** hands and silhouettes only (the signalman's gloved hand on a
  lever, a shoulder in lamplight). No faces — the mechanism is the hero.

## Shape manifest (for the reshape-checker — shared with skill-cli)

| Shape key | Ratio | Target px | Used by |
|---|---|---|---|
| `HERO` | 3:1 | 3840×1280 | README banner, landing hero |
| `OG` | 1.91:1 | 2400×1260 | GitHub social card, link unfurls |
| `SQUARE` | 1:1 | 2048×2048 | avatar, app icon, favicon source |
| `FEATURE` | 16:9 | 2560×1440 | landing feature sections, docs |
| `TALL` | 4:5 | 1638×2048 | feature cards, social posts |

Every prompt declares one shape key; compose with ~6% safe margins so nothing
critical dies in a reshape.

---

## Prompt 01 — The Signal Box · `HERO` 3:1 · 3840×1280

**Use:** README banner + landing hero. **Feel:** quiet command of something
powerful; you exhale because someone is watching the line.

- **L1 / Background:** the interior of a railway signal box at dusk, shot
  along the full width — a wall of tall windows looking out over dark
  converging tracks that recede to a vanishing point right-of-centre; faint
  coal-smoke haze; a few distant signal lamps as pinpricks.
- **L2 / Subject:** spanning the lower third, a polished brass **lever
  frame** — a long row of upright signal levers in a varnished floor. ONE
  lever, left-of-centre on the thirds line, is pulled forward; through the
  window beyond it a single **semaphore arm has dropped to clear** and its
  **green lens glows**, throwing a soft green wash onto the brass and the
  haze. The only green in the frame.
- **L3 / Light:** a warm gas-lamp glow from the upper left inside the box,
  catching the tops of the levers as a row of amber glints; the right side
  falls into ink shadow.
- **L4 / Negative space:** the upper-right window panes are calm dark sky —
  reserved for the wordmark.
- **L5 / Grade:** film grain, ink-blue blacks, warm mids, pure green lens.
  35mm, f/4, focus on the pulled lever, the line beyond melting soft.

Emotion: *one deliberate pull, the road cleared, the whole yard at rest.*

---

## Prompt 02 — Cleared to Proceed · `OG` 1.91:1 · 2400×1260

**Use:** GitHub social card; must read at thumbnail. **Feel:** "go — I've
checked it."

- **L1 / Background:** ink-dark, near-empty; a low fog bank along the bottom.
- **L2 / Subject (dead centre, large):** a single colour-light signal head
  filling ~45% of frame height, its **green lens lit** and blooming gently
  into the fog, brass housing catching one warm highlight.
- **L3 / Supporting:** the suggestion of a rail curving past its base,
  out of focus, a green reflection running along the polished railhead.
- **L4 / Discipline:** at 200px it must read ink field + brass housing +
  green glow. Nothing competes.
- **L5 / Grade:** 85mm, f/2, grain; the green is the heartbeat.

Emotion: *clearance.* Checked, and let through.

---

## Prompt 03 — The Mark · `SQUARE` 1:1 · 2048×2048

**Use:** avatar / app icon / favicon source. Survives at 32px. **Feel:** a
signalman's badge.

- **L1 / Background:** flat ink `#11141B`, clean, no vignette.
- **L2 / Subject:** a single pictographic emblem, centred, ~55% of frame:
  the FRONT of one brass signal lever rendered as bold flat shapes — a
  vertical brass bar with a rounded grip top, set in a small frame plinth,
  and beside its tip a four-point **green spark** (the cleared aspect).
  Three colours + ink. Crisp geometric flats — this is GRAPHIC DESIGN, not
  photography: no texture, no gradient.
- **L3 / Discipline:** equal optical margins; shapes on an invisible grid;
  the spark is the only green; nothing else in frame.

Emotion: *positive control, stamped into a maker's mark.* The one
non-photographic prompt.

---

## Prompt 04 — Clear vs Danger · `FEATURE` 16:9 · 2560×1440

**Use:** landing "why" section (allow/block — the core duality). **Feel:**
the calm of a decision made correctly.

- **L1 / Composition:** two adjacent semaphore signals against a dusk sky,
  shot from low, splitting the frame — the lighting and the arms tell the
  story, no literal divider.
- **L2 / Left (DANGER):** a semaphore arm horizontal (stop), its **red lens
  lit**, casting a red throw onto a halted goods train just visible below in
  shadow — held, waiting, safe.
- **L3 / Right (CLEAR):** a second arm dropped 45° (proceed), **green lens
  lit**, a passenger train streaking past below as a long-exposure light
  smear — flowing freely.
- **L4 / Storytelling:** the two throws (red pool, green pool) meet in the
  middle of the frame without mixing — two correct decisions side by side.
- **L5 / Grade:** left cooler/stiller, right warmer with motion blur; one
  frame, two aspects. f/5.6.

Emotion: *stop the one that should stop, fly the one that should fly.*

---

## Prompt 05 — The Lever Frame (the catalog) · `FEATURE` 16:9 · 2560×1440

**Use:** `hook events` section — the verified catalog. **Feel:** every
control accounted for, labelled, in reach.

- **L1 / Subject:** a long brass lever frame photographed down its length in
  one-point perspective — dozens of upright levers in a varnished floor,
  each with a small blank enamel description plate above (no text), receding
  into soft focus.
- **L2 / State:** most levers stand vertical (normal); a handful are pulled
  forward (active), and above each pulled lever a tiny inset lamp glows —
  three green, one red — the system's live state read along the row.
- **L3 / Hands:** at the near end, a signalman's gloved hand rests on one
  lever mid-pull, motion implied, lamplight on the brass.
- **L4 / Light:** warm overhead gas glow down the centre line of the frame;
  the far end darkening.
- **L5 / Grade:** 50mm, f/2.8, focus on the near pulled lever, the row a
  receding shimmer of brass.

Emotion: *the whole event surface, one frame, nothing hidden.*

---

## Prompt 06 — The Standard Order (the envelope) · `TALL` 4:5 · 1638×2048

**Use:** the normalized cross-harness envelope section. **Feel:** one form
every train carries, whatever railway it's from.

- **L1 / Background:** a signalman's desk under a pool of warm lamplight, dark
  beyond — overhead flat-lay, competition still-life discipline.
- **L2 / Subject:** a single printed **train order / waybill** — heavy
  parchment, ruled fields filled with neat embossed marks (NOT letters —
  abstract glyphs, ticks, a stamp ring), lying at a confident slight angle,
  filling ~half the frame.
- **L3 / Provenance detail:** three smaller order-slips fanned at the frame
  edge, each headed by a DIFFERENT little emblem (different railways), but
  all the SAME form — the point: many sources, one standard shape.
- **L4 / Tools:** a brass stamp and a green grease-pencil resting beside it;
  one clean green tick already pressed in a field.
- **L5 / Grade:** macro warmth, visible paper tooth, f/5.6 flat-lay sharpness.

Emotion: *every event, normalized to one form you can read at a glance.*

---

## Prompt 07 — The Junction (the pipeline) · `FEATURE` 16:9 · 2560×1440

**Use:** `wire`/`actions` — routing events through triggers. **Feel:**
elegant mechanism; the right path chosen and set.

- **L1 / Subject:** a railway **points/switch** photographed close and low at
  dusk — the moving blade mid-throw, polished steel rails diverging into
  three routes, one rail catching a green signal-throw down its length.
- **L2 / The set route:** one branch is clearly set and lit green ahead; the
  others fall to red/dark — the decision made physical.
- **L3 / Mechanism:** the brass point-rodding and a small ground lever in
  the foreground, oiled, exact; a wisp of steam.
- **L4 / Depth:** focus on the switch blade; the diverging routes soften into
  fog — the ROUTING is the subject.
- **L5 / Grade:** f/2.8, the green-lit rail leading the eye down the chosen
  road.

Emotion: *one event, many possible tracks, the right one set and locked.*

---

## Prompt 08 — The Block Instruments (live monitor) · `FEATURE` 16:9 · 2560×1440

**Use:** `hook tail` / live telemetry. **Feel:** the line made visible —
you can see every train without leaving the box.

- **L1 / Subject:** a shelf of brass-and-glass **block instruments and a
  signalling bell** on the box wall — round dial faces with needles pointing
  to inset enamel aspects, photographed straight-on, symmetric.
- **L2 / State:** several needles point to a softly-lit green aspect (line
  clear), one to red (train on line); the signalling bell mid-vibration
  (faint motion blur on the tapper).
- **L3 / Warmth:** the gas lamp reflects in the curved glass dial fronts; a
  logbook open below, ruled lines filling with neat tally marks (no letters).
- **L4 / Composition:** astro-still calm, dead-symmetric instrument row,
  needles as the only "data."
- **L5 / Grade:** f/8 straight-on rigor, grain, brass glints.

Emotion: *the whole line, breathing, on a wall of honest dials.*

---

## Prompt 09 — The Inspection (doctor) · `TALL` 4:5 · 1638×2048

**Use:** `hook doctor`. **Feel:** craftsmanship checked by a fair, careful
eye.

- **L1 / Subject:** an open **interlocking machine** — the locking bed beneath
  the lever frame, a beautiful array of brass tappers and locking bars — lit
  by a single inspection lamp held just out of frame.
- **L2 / The finding:** the lamp's tight cone falls on one locking bar that
  sits slightly out of true; a small green chalk tick marks the bars already
  checked, one tiny red chalk circle around the misaligned one.
- **L3 / Tools:** an oil can and a feeler gauge resting on the bed; a gloved
  hand reaching in.
- **L4 / Light:** everything beyond the lamp cone is ink dark; brass
  fluorescing warm where the light lands.
- **L5 / Grade:** macro exactness, f/4, one warm highlight on the oil can.

Emotion: *the mechanism examined honestly — most true, one to fix.*

---

## Prompt 10 — Danger (block / secrets) · `TALL` 4:5 · 1638×2048

**Use:** the block path / secret-catching feature. **Feel:** caught it — the
arm thrown to danger before anything passed. The set's heaviest red.

- **L1 / Background:** a foggy night cutting; all warm lamps out of frame —
  cold, quiet, tense.
- **L2 / Subject:** a single semaphore signal, its arm snapped fully
  horizontal to DANGER, **red lens blazing** through the fog, the cone of red
  light catching the rails and a halted locomotive's silhouette nosed right
  up to it — stopped a metre short.
- **L3 / The held thing:** the loco dark and patient behind the red — not a
  crash, a CATCH. A wisp of released brake steam.
- **L4 / Mood:** forensic stillness; the red is the only saturated colour;
  ink everywhere else.
- **L5 / Grade:** hardest contrast of the set — red lens, fog, ink. A
  whisper of warm lamp at the very frame edge: the box, watching.

Emotion: *thrown to danger in time. Nothing got through.*

---

## Prompt 11 — The Token (verified) · `SQUARE` 1:1 · 2048×2048

**Use:** verified/trust / install section; secondary avatar. **Feel:** the
ritual of authority to proceed.

- **L1 / Subject:** dead-centre top-down macro: a brass **single-line token
  / staff** (the physical object that, on a railway, is the one and only
  authority to enter a section) resting on dark leather, just lifted from its
  instrument.
- **L2 / The seal:** the token's engraved ring catches light; set into its
  centre, a small **green lens glows** from within — possession = permission,
  made luminous.
- **L3 / Ritual:** the brass token instrument's slot beside it, a curl of
  felt, one warm reflection.
- **L4 / Light:** single warm raking source; green only in the token's eye.
- **L5 / Grade:** macro, f/5.6, centred-mandala discipline — would hang in a
  product-photography annual.

Emotion: *the one token that authorizes passage — held, therefore trusted.*

---

## Prompt 12 — Many Lines, One Frame (cross-harness) · `HERO` 3:1 · 3840×1280

**Use:** the `.agents`/multi-harness banner. **Feel:** one box, every
railway, write the rule once.

- **L1 / Subject:** a grand junction at dusk seen from the signal box window
  across the full 3:1 width — **five sets of tracks** from five directions
  all converging through one interlocking, each line's distant signal a
  different coloured throw (green, amber, red, green, dim), five railways
  meeting under one authority.
- **L2 / The control:** in the near foreground, ONE brass lever frame governs
  all of it — rodding and wires fanning out from it toward all five lines
  (drawn as taut brass runs, catching light).
- **L3 / Traffic:** one train cleared on the leftmost line (green, slight
  motion smear); the others held or approaching.
- **L4 / Negative space:** leftmost fifth is calm dark sky for a headline.
- **L5 / Grade:** stage-grand but hushed; long-lens compression; frame sharp,
  lines softening to fog.

Emotion: *five railways, one rule-book, one operator — the standard won.*

---

## Prompt 13 — The Rounds (maintenance) · `TALL` 4:5 · 1638×2048

**Use:** `doctor`/care feature card. **Feel:** tended, not fixed-in-crisis.

- **L1 / Subject:** morning light in the box; a gloved hand oiling a single
  lever's pivot with a long-spouted brass oil can, the rest of the frame in
  soft grey-gold window light, dust motes.
- **L2 / Care detail:** a folded cloth over the lever, a small toolroll open
  on the floor, one lever wearing a "do not pull" collar (a brass ring, no
  text) — taken out of use gently while it's seen to.
- **L3 / Everything else:** the rest of the frame stands ready and clean,
  shallow focus — the problem is singular, contained, loved.
- **L4 / Grade:** Vermeer morning tenderness; f/2.8; the oiled pivot
  dead-sharp, one bright bead of oil catching light.

Emotion: *kept in good order, one careful pull at a time.*

---

## Prompt 14 — Pull and Clear (wire → fire) · `FEATURE` 16:9 · 2560×1440

**Use:** authoring/automation — the moment a rule goes live. **Feel:** cause
and effect in one motion.

- **L1 / Composition:** a split-depth shot along the line: NEAR, a gloved
  hand pulling a brass lever forward in the box; FAR, through the window, the
  distant semaphore arm caught mid-drop to clear, **green lens just igniting**.
- **L2 / The link (hero idea):** the taut signal wire runs from the lever's
  base out the floor and away toward the distant signal — a single bright
  brass thread connecting the pull to the drop, catching lamplight along its
  length.
- **L3 / Simultaneity:** motion blur on both the lever top and the dropping
  arm — the same action, two places, one instant.
- **L4 / Light:** warm box lamp on the hand and lever; cool green igniting in
  the distance; the wire bridging the two temperatures.
- **L5 / Grade:** f/2.8, focus pulled to the wire's mid-run — the connection
  is the subject.

Emotion: *one pull here, the road clears there — wired, immediate.*

---

## Prompt 15 — The Diagram (footer texture) · `HERO` 3:1 · 3840×1280

**Use:** landing footer band, section dividers, dark-mode wallpaper. Must sit
QUIETLY under text. **Feel:** the brand humming under everything.

- **L1 / Base:** flat ink `#11141B` field, full bleed.
- **L2 / Pattern:** a precise hand-drafted **track-circuit / interlocking
  diagram** in thin lines at VERY low contrast — track schematics, point
  symbols, signal circles, lever-frame notation — line work a blue-grey
  barely two steps above the background (drafting pencil on slate). Repeating
  with subtle irregularity (a point set here, a signal off there) so it reads
  as drawn, not tiled.
- **L3 / Single accents:** exactly TWO lit elements across the whole width —
  one green signal circle (left third) and one red (right third) at ~30%
  glow — easter eggs for the people who look.
- **L4 / Texture:** faintest paper-grain so the dark field doesn't band.
- **L5 / Discipline:** contrast LOW enough that white 16px text over any
  region stays readable; no focal point besides the two lamps; edges tile
  horizontally if cropped.

Emotion: *the interlocking is always there, holding the whole line safe.*

---

## Production notes (don't over-engineer)

- 3–4 options per prompt; **thumbnail test first** (does it read at 240px?),
  emotion second, detail last.
- The reshape-checker enforces the shape manifest (shared with skill-cli);
  compose with the 6% safe margins and these survive any crop.
- Reject any generation that sneaks in text, letters, logos, screens, faces,
  or an extra green/red wash — those are the brand's only hard fouls.
- Consistency beats novelty: same five tones, same brass/signal objects, the
  same warm-lamp-vs-coloured-signal light dialogue in every asset. Fifteen
  images, one signal box. Family-matched to skill-cli's "Card Catalog" —
  warm analog institutions where mechanism is the hero.
