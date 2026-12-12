# Chashma Utari Takoo — Session Learnings Log

Running record of production experiments, failures, and breakthroughs across all sessions on *Chashma Utari Takoo*. Universal lessons promoted to [`../../GEMINI.md`](../../GEMINI.md) are marked `Yes`.

---

### Session 1 (2026-12-09) — Audio Analysis, Strategic Pivot & Scaffold
- **Worked:** Exporting lossless `.wav` (`48 kHz` PCM) from Flow Music preserved embedded lyrics metadata and sharp low-end kick transients, confirming exact **`120.00 BPM`** anchored at `0:00.00` with clean 4-bar (`8.0s` / `192f`) and 8-bar (`16.0s` / `384f`) section boundaries across `1:57.58`. Locking the channel pivot to **Aspirational / Modern Maithili** (with a fresh recurring couple **Aarav & Neha**) gives `a3Y` a clear, underserved high-CTR lane while keeping Hindi crossover accessibility.
- **Didn't work / Gotchas:** `numpy`/`librosa` are not installed in the system Python environment, so BPM/onset verification was run with `ffmpeg` PCM piping + pure Python stdlib. Also kept character names (`Aarav & Neha`) out of the Option A YouTube title and kept `characters/` reserved until their 2nd appearance (Video #5), per `GEMINI.md`.
- **Flow Music Pilot Test (`video_(7).mp4` / `flowmusic_chunk1_pilot_720p.mp4`):**
  - **What improved:** Seeding a fresh session with front-3/4 `kf_chunk1_duo_v3.jpg` + expansive `loc_white_villa_wide.jpg` eliminated random-guy swaps completely — both Aarav & Neha stayed on-model (`0s–2s`, `15s`) and yielded crisp `720p` B-roll keepers (`0:08–0:14` stairs/convertible drive, `0:17` cliffside car, `0:21–0:24` ocean sunset).
  - **Why we're switching main production back to Google Flow:** Flow Music still ignored `"NO singing / NO lip-syncing"` (forcing repetitive singing close-ups at `3s, 16s, 18s–20s`), broke story timeline (jumped into the convertible chase during `0:10–0:13` Hook 1), hallucinated duplicate sunglasses (`2s–6s`: Aarav wearing shades while shades also sat on table/Neha), showed a sky artifact (`7s`) and muddy dissolve (`14s`), and sidelined Aarav after `0:06`. Google Flow with `0`-credit `1K` gates (`@char_aarav` + `@char_neha_v2` + `@loc_*`) gives far tighter story, prop, and pacing control at lower cost—especially since *Dheere Dheere Se* narrative acting avoids heavy lip-syncing.
- **Promoted to `GEMINI.md`?** `No`

---

### Session 2 (2026-12-09 / 2026-12-10) — Story Lock, Fresh `2K` Casting & Wardrobe Plates
- **Worked:**
  - Upgraded from a literal lyric-by-lyric checklist to a cohesive ***Dheere Dheere Se*-style coastal rom-com meet-cute (Option A)**: Aarav is a guarded solo city guest on a workcation ignoring the sea behind black sunglasses; Neha is a solo Indian travel photographer staying in the neighboring wing of the Mediterranean cliffside villa estate who catches him on camera and hijacks his routine.
  - Verified **Nano Banana 3 @ native `2K` (`2720×1530`)** in Google Flow is **`0` credits** (`4×` pixel density vs `1K` `1344×756`).
  - Completed fresh casting auditions (`audition_aarav_1–4`, `audition_neha_1–4`) and locked series leads **`audition_aarav_1`** + **`audition_neha_4_portrait`** (`char_neha_master_2k.jpg`, root-fixed for symmetrical eyes & warm natural smile).
  - Locked **2-panel borderless studio reference sheet format** (`Left: Tight crown-to-collarbone close-up | Right: Full-body standing`, seamless neutral warm-gray backdrop, zero borders/text, exact same outfit in both halves) — locked true-`2K` (`2720×1530`) plates **`char_neha_v4_2k.jpg`** (Amalfi cobalt/gold/coral silk halter maxi dress) and **`char_aarav_v4_nosun_2k.jpg`** (open white linen, sand-beige tee, off-white trousers, silver watch, white sneakers), plus `1K` reference for `char_aarav_v4_shades.jpg`.
  - Wrote beat-locked **Block 1 (`0:00–0:16`, `384f` @ `24 fps`)** shot sheet & prompts in `block1_prompts.md`.
- **Didn't work / Gotchas:**
  - **Never re-describe facial anatomy** (`sculpted cheekbones`, `light-brown eyes`, etc.) when referencing a locked `@` face ingredient in Nano Banana 3 — text facial traits compete with the image chip and cause face drift! State only *"the exact person from `@<ref>` unchanged"*.
  - **Avoid `"turnaround sheet"` wording** in Flow — it triggers a 4-panel labeled `FRONT / 3/4 / SIDE / BACK VIEW` template with wasted t-shirt torso & white margins.
  - **Zoom-check eyes on original master portraits** before deriving wardrobe plates (`audition_neha_4.jpg` had subtle viewer-left eye asymmetry, which propagated until root-fixed into `audition_neha_4_portrait` / `char_neha_master_2k.jpg`).
  - **Google Flow `reCAPTCHA Enterprise`** blocks automated browser clicks on `Start generation` (`BOT_CHECK_DETECTED`), while **read-only gallery downloads work cleanly**; built-in Antigravity `image-generator` outputs `1344×756` (`1K`) and shares the rolling 5-hour AI Pro quota.
- **Promoted to `GEMINI.md`?** `Pending (promote Nano Banana 3 native 2K + zero-face-redescription + 2-panel studio sheet rules once Video #4 ships)`

---

### Session 3 — 2026-12-10 — Simplified Villa Plate, Chrome DevTools Flow Loop & Gate-A Lookbook QA *(Paused at Review 1)*
- **Worked:**
  - Replacing the multi-balcony/sun-lounger pergola with **one simplified, evenly front-lit location anchor (`loc_white_villa_v5.jpg`, `2720×1530`)** (left bougainvillea arch, horizontal center balustrade + sea, right 4 stone steps + upper landing, two slatted oak armchairs flanking one round travertine table) eliminated random chair-orientation flips, posture breaks, and Neha's backlit skin-tone drift.
  - Running an independent **Gate-A QA Critic (`qa_critic`)** on `loc_white_villa_v5.jpg` and every generated `2K` keyframe before stitching caught subtle defects at `0` video credits: `b1_01` downward lens aim (`_s2b`), `b1_02` missing left-wrist watch (`_s2c`), `b1_04` extra right-wrist bracelet (`_s2b`), `b1_05` duplicate watches + missing tabletop iced latte (`_s2c`), and `b1_06` watch on wrong wrist (`_s2b`).
  - Rebuilt [lookbook_b1.jpg](lookbook_b1.jpg) (`2800×2896`) from verified `2K` frames (`kf_b1_01_start.jpg`–`kf_b1_06_start.jpg`), clearing holistic Gate-A QA across all 6 panels with **`0` video credits spent**.
- **Didn't work / Gotchas:**
  - Flow camera-rotation presets (`b1_06` / `b1_05`) frequently duplicate wristwatches across both wrists or drop tabletop props visible in earlier wide angles unless explicitly pinned by coordinate/quadrant in surgical `@tile` edit passes.
  - Paused here cleanly at **Block 1 Executive Producer Review 1** (`0:00–0:16` ready to render `6 × 360p` clips = `18 credits` whenever Video #4 resumes).
- **Promoted to `GEMINI.md`?** `No` *(awaiting Video #4 ship)*
