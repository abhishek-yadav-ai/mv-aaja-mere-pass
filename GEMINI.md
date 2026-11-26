# Club Ka Bwaal — AI Music Video Production Bible

## 1. Technical & Timeline Constants
- **Audio Track:** `Club_Ka_Bwaal.mp3` (`2:54.58` / `174.58s`), verified **`120.00 BPM`** anchored at `0:00.12` *(zero phase drift from `0:16.12` to `2:48.12`; Act 1 and Act 2A were previously assembled using `125 BPM` math and re-locked onto the exact `120.00 BPM` downbeat at `0:32.125` / `771 frames` via `06_chorus1_tag.sh`)*.
- **Timeline Frame Rate:** `24 fps`
- **Verified `120.00 BPM` Integer Beat-to-Frame Math (Zero Drift):**
  - `1 beat` = `0.50s` (`12 frames`)
  - `2 beats` = `1.00s` (`24 frames`)
  - `4 beats` = `2.00s` (`48 frames`)
  - `6 beats` = `3.00s` (`72 frames` — 1 full raw Flow clip)
  - `8 bars (32 beats)` = `16.00s` (`384 frames`)
- **Resolution & Rendering:** Keep native Google Flow resolution (`640×360`). Never run Real-ESRGAN or AI upscalers (they over-sharpen dark club haze and introduce banding in shadow gradients).
- **FFmpeg Standard Encode:** `-r 24 -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an`

---

## 2. Characters & Set Ingredients (Google Flow)
- **`@char_aryan`:** Open black satin bomber jacket with intricate gold sleeve embroidery, black t-shirt, layered silver chain necklaces, confident closed-mouth smirk. **Sunglasses Continuity:** Wears **tinted amber sunglasses across ALL of Act 1 and ALL of Act 2 (`#01`, `#04`, `#05`, `#09`, `#10B`, `#13`, `#14`, `#17`, `#18`)** — keep them ON in Chorus 1B and Act 3 unless an intentional sunglasses-off beat is scripted.
- **`@char_zoya`:** Sparkling dark/purple sequined corset top, black high-waisted trousers, silver hoop earrings, stacked silver bangles, wavy dark hair, confident closed-mouth smirk/grin.
- **`@loc_club_crowded`:** Intimate upscale lounge-club room plate (etched glass partition, high-top cocktail table with cyan & magenta cocktails, red-and-gold draped doorway). Used in Act 1 (`#01`–`#09`) only; **omit** in dancefloor scenes so Google Flow does not lock onto Act 1's camera axis.
- **`@loc_marble_bar` & `@loc_club_floor`:** Verified project location plates in Google Flow (`Add ingredients` picker) alongside `@loc_void_lasers` — actively use `@loc_marble_bar` (backlit bar shelves, marble counter), neon corridors, VIP velvet booths/mirrors, and distinct lighting palettes in Rap 2 / Bridge / Final Chorus 3 so scenes do not repeatedly default to the same cyan-magenta LED ceiling grid dancefloor.
- **`@loc_void_lasers`:** High-contrast dark laser grid void used for `0.50s` (`12f` / `1-beat`) or `1.00s` (`24f` / `2-beat`) rhythmic punches.
- **Crowd Scale Rule:** When depicting club crowds, specify an intimate upscale lounge-club with **~15 loosely spaced silhouetted clubgoers**—never large festival crowds.

---

## 3. Google Flow Generation & Speed-Ramp Rules
- **Tag Placement:** Include `@char_aryan`, `@char_zoya`, `@loc_club_crowded`, and `@loc_void_lasers` **ONLY in Step 4 (Keyframe Image Prompts)**. Use **zero `@` tags in Step 5 (Video Animation Prompts)**—refer to characters generically as *"the man"* and *"the woman"* so Flow interpolates smoothly without resetting faces or outfits.
- **Keyframe & Clip Naming:** Always rename generated Step 4 keyframes in Google Flow to `kf_<shot_id>_start` (Start Frame) and `kf_<shot_id>_end` (End Frame, when used; Start-Only shots have only `kf_<shot_id>_start`), and rename Step 5 videos to `shot_<shot_id>`.
- **Flow Mode Selection:**
  - Use **Start + End Frame** for directional camera pushes or orbital arcs where the start and end angles differ substantially.
  - Use **Start Frame Only** for complex dancing, spins, or fast beat pulses (End Frames on spins cause limb warping, and End Frames on similar angles cause slow-motion pacing).
- **Avoid Full Body Turns:** Never prompt characters to turn their torso away while looking back over their shoulder (Omni rotates the body without rotating the head cleanly). Keep shoulders and face oriented forward and use straight backward steps or camera arcs instead.
- **Camera Grammar & Environment Variety (Anti-Repetition):** Never stack consecutive centered MCU slow push-ins, and **do not reuse the same cyan-magenta LED ceiling grid dancefloor setup across consecutive sections**. Vary environments (bar counter `@loc_marble_bar`, VIP lounge mirror/booth, neon glass corridor, `@loc_void_lasers`, floor-level reflections), lighting palettes (amber-only chiaroscuro, warm gold + deep shadow, crimson/cyan split, stark white strobe), and solo/macro cutaways alongside `90°` top-down spins, `16mm` footwork, dirty-foreground slides, and reverse pullbacks.
- **Mandatory Full-Res (`1K`) Keyframe Identity & Face Quality Gate (`0` Credits):** Never judge keyframes solely from small gallery grid thumbnails. Before spending ANY `3`-credit video budget, download each `Nano Banana 2.1` (`0`-credit) keyframe at **`1K Original size`** (or inspect full-screen) and verify at full resolution against the canonical `@char_aryan` / `@char_zoya` plates:
  1. **Character Likeness:** Reject and regenerate (`0` cr) any frame where Aryan or Zoya drifts into a generic lookalike (check facial proportions, eyes, nose, jawline, hairline, beard).
  2. **Face Sharpness & Anatomy:** Reject soft, smudged, or distorted faces (common in wider two-shots—tighten framing or regenerate until crisp) and check hands/bangles/sunglasses.
  3. **Sunglasses & Wardrobe Continuity:** Verify Aryan's tinted amber sunglasses, gold-embroidered bomber, and silver chains, and Zoya's purple sequined corset, hoops, and bangles match cleanly.
- **Native Dialogue / Singing Sync (Short Hooks):** For 4–5 syllable hook phrases (`1.5s–2.0s`), drop `"closed-mouth smirk"` in Step 4 in favor of `"lips slightly parted mid-song"`, prompt phonetic Hindi spacing + `"upbeat 120 BPM 2-second delivery"` + `"clean borderless cinema frame with no subtitles, no captions, and no on-screen text"` in Step 5 with Flow audio enabled (`Settings` -> `"Return silent videos toggle"` OFF), then align Veo's audio syllable onsets to `Club_Ka_Bwaal.mp3` via FFmpeg `setpts` time-warping (and mute Flow audio `-an`).
- **Speed Ramping (`120.00 BPM`):** Only compress (`1.25×`–`1.5×`) clips that actually render slow-mo (`~0.7×`); keep already-active dance clips (`shot_c1b_1`, `shot_c1b_2`) and natural gesture, reaction, orbital, and transition shots at **`1.0×`–`1.1×`** (`24f` / `36f` / `48f` / `72f`) to avoid fast-forward jitter. Also trim sluggish static `0:00–1:00` intros (e.g., `shot_c1b_5`).

---

## 4. Current Assembly State & Full Song Structure Map (`0:00.00 – 2:54.58`)

### Workspace Documents & Scripts
- **Prompt Guides:** `act_1_production_prompts_trim_sheet.md`, `act_2_production_prompts_edit_guide.md`, `act_2b_chorus1b_prompts.md`, `act_3_production_prompts.md`, `prechorus_1_production_prompts.md`, `chorus_2_production_prompts.md`, `rap_verse_2_production_prompts.md`
- **Assembly Scripts:** `01_assemble_act1.sh`, `05_assemble_act2.sh`, `06_chorus1_tag.sh`, `07_assemble_chorus1b.sh`, `08_assemble_act3.sh`, `09_assemble_prechorus1.sh`, `10_assemble_chorus2.sh`, `11_assemble_rap2.sh`

### Current Assembly State (`0:00.00 – 2:02.125`)
- **Act 1 (`0:00.00 – 0:15.42`, Shots `#01`–`#09`, `370f`):** Assembled via `01_assemble_act1.sh` (combined inside `act1_2_rough_cut.mp4`).
- **Act 2A / Chorus 1A (`0:15.42 – 0:30.75`, Shots `#10A`–`#18`, `368f`):** Complete (`act2_rough_cut.mp4`, `act1_2_rough_cut.mp4`, `act1_2_with_music.mp4` — `738f` total).
- **Chorus 1A Closing Tag (`0:30.75 – 0:32.125`, `33f`, zero Flow credits):** Assembled via `06_chorus1_tag.sh` (`chorus1_tag_rough_cut.mp4` = `33f`, `act1_2_tagged_rough_cut.mp4` = `771f`, `act1_2_tagged_with_music.mp4` = `771f` / `32.125s`).
- **Act 2B / Chorus 1B v2 (`0:32.125 – 0:48.125`, `384f`, zero Act 1/2 recycling + 2 native lip-sync hooks):** Complete via `07_assemble_chorus1b.sh` (`chorus1b_rough_cut.mp4` = `384f`, `act1_2b_rough_cut.mp4` = `1155f`, `act1_2b_with_music.mp4` = `1155f` / `48.125s`), ending on `shot_c1b_t1` (`90°` cyan spotlight orbit) dead-on the `0:48.125` Act 3 rap entry.
- **Act 3 / Rap Verse 1 (`0:48.125 – 1:04.125`, Shots `#20`–`#27`, `384f`, 4 syllable-synced rap clips):** Complete via `08_assemble_act3.sh` (`act3_rough_cut.mp4` = `384f`, `act1_3_rough_cut.mp4` = `1539f`, `act1_3_with_music.mp4` = `1539f` / `64.125s`), ending on `shot_27` face-to-face orbital glide into Pre-Chorus 1 (`1:04.125`).
- **Pre-Chorus 1 (`1:04.125 – 1:16.125`, Shots `#28`–`#33`, `288f`, 2 syllable-synced vocal clips + upgraded non-stare choreography):** Complete via `09_assemble_prechorus1.sh` (`prechorus1_rough_cut.mp4` = `288f`, `act1_4_rough_cut.mp4` = `1827f`, `act1_4_with_music.mp4` = `1827f` / `76.125s`), placing `#31` (*"maza tu utha!"*) cleanly at `1:14.125–1:16.125` right into Chorus 2A (`1:16.125`).
- **Chorus 2A & 2B (`1:16.125 – 1:48.125`, Shots `#34`–`#47` + banked hits, `768f`, 4 syllable-synced vocal clips):** Complete via `10_assemble_chorus2.sh` (`chorus2_rough_cut.mp4` = `768f`, `act1_5_rough_cut.mp4` = `2595f`, `act1_5_with_music.mp4` = `2595f` / `108.125s`), ending on `shot_47` stark spotlight transition into Rap Verse 2 (`1:48.125`).
- **Rap Verse 2 (`1:48.125 – 2:02.125`, Shots `#48`–`#54` + banked `#53A`/`#53B`, `336f`, 5 syllable-synced rap clips):** Complete via `11_assemble_rap2.sh` (`rap2_rough_cut.mp4` = `336f`, `act1_6_rough_cut.mp4` = `2931f`, `act1_6_with_music.mp4` = `2931f` / `122.125s`), breaking out of the cyan-magenta dancefloor into `@loc_marble_bar`, VIP velvet booth & smoked mirror, and neon glass corridor (`18` Flow credits spent; `1,032` Flow credits + `4,260` Flow Music credits remaining).

### Verified `120.00 BPM` Song Structure Map (`0:00.00 – 2:54.58`)

| Section | Timeline | Bars / Beats | Frames (`24 fps`) | Status & Key Lyrics / Musical Cues |
| :--- | :--- | :--- | :--- | :--- |
| **Intro (Act 1)** | `0:00.00 – 0:16.12` | 8 bars / 32b | `387f` *(cut at `370f`)* | **Done** • Instrumental + adlibs (*"Ooh yeah"*, *"Check it"*, *"Let's go"*, *"Tum aur main, let's make it go"*) • `0:15.1–0:16.1` vocal chop riser |
| **Chorus 1A (Act 2A + Tag)** | `0:16.12 – 0:32.12` | 8 bars / 32b | `384f` *(total w/ tag `771f`)* | **Done** • *"Aaja mere paas..."* → *"Beat pe hum dono milte hain jab"* • `0:31.40–0:32.10` bass dropout + *"Go, go!"* |
| **Chorus 1B (Act 2B)** | `0:32.12 – 0:48.12` | 8 bars / 32b | `384f` *(total `1155f`)* | **Done** (`07_assemble_chorus1b.sh`) • Zero-recycle v2 w/ `#C1B-S1`/`#C1B-S2` lip-sync, top-down spin, floor footwork, & `#C1B-T1` orbit |
| **Rap Verse 1 (Act 3)** | `0:48.12 – 1:04.12` | 8 bars / 32b | `384f` *(total `1539f`)* | **Done** (`08_assemble_act3.sh`) • *"Beat pe focus..."* • Syllable-synced `#20`/`#23`/`#24`/`#25`, `#26A` macro sunglasses, `#26B` laser void, `#27` face-to-face |
| **Pre-Chorus 1** | `1:04.12 – 1:16.12` | 6 bars / 24b | `288f` *(total `1827f`)* | **Done** (`09_assemble_prechorus1.sh`) • Syllable-synced `#28`/`#31`, `#29` `120°` hand-spin, `#30` crane laugh, `#32A` macro sleeve, `#32B` void bank, `#33` 3/4 crowd surge |
| **Chorus 2A** | `1:16.12 – 1:32.12` | 8 bars / 32b | `384f` *(total `2211f`)* | **Done** (`10_assemble_chorus2.sh`) • DJ-deck wide, diagonal stride (`#35`), under-arm spin (`#36`), dual groove (`#37`), whip-arc (`#38`), `60°` spotlight snap (`#39`) |
| **Chorus 2B** | `1:32.12 – 1:48.12` | 8 bars / 32b | `384f` *(total `2595f`)* | **Done** (`10_assemble_chorus2.sh`) • `20mm` floor-up (`#40`), steadicam weave (`#41`), diagonal arc (`#42`), silver chains macro (`#43`), bar-rail slide (`#44`), `90°` high-five (`#45`), rap transition (`#47`) |
| **Rap Verse 2** | `1:48.12 – 2:02.12` | 7 bars / 28b | `336f` | **Done** (`11_assemble_rap2.sh`, total `2931f`) • *"Style tera killer..."* → *"Tere bina life meri empty net"* in `@loc_marble_bar`, VIP booth, glass corridor, + `#53A`/`#53B` |
| **Bridge & Title Drop** | `2:02.12 – 2:18.12` | 8 bars / 32b | `384f` | Pending • *"Ab to bas tera... hi khayal hai / Is club mein hamara... hi bwaal hai!"* |
| **Final Chorus (Chorus 3)** | `2:18.12 – 2:34.12` | 8 bars / 32b | `384f` | Pending • Peak Chorus • `2:32.12–2:34.10` bass dropout |
| **Dance Break (Chant)** | `2:34.12 – 2:42.12` | 4 bars / 16b | `192f` | Pending • Heavy groove + crowd chant **"Hey! Hey! Hey! Hey!"** |
| **Outro Hook & Cold Tag** | `2:42.12 – 2:51.50` | 3 bars + tag | `~225f` | Pending • *"Beat pe hum dono..."* → *"Aaja mere paas..."* → *"Hum dono." — "Huh?"* (silence tail to `2:54.58`) |

### Unused Banked Clips Ledger (Post-Chorus 2 State)
- **`shot_02.mp4` (subwoofer macro):** `2.50–2.96s` (`11f`) unused (`0.00–1.00s` used in `#43B`; `1.00–1.96s` used in Act 1 `#02`; `2.00–2.50s` used in `#34A`).
- **`shot_07.mp4` (`@loc_void_lasers` Zoya):** `1.31–1.75s` (`10f`) unused (`0.35–1.31s` used in Act 1 `#07`; `1.75–2.71s` used in Act 2 `#12`).
- **`shot_17_34ef19af.mp4` (Aryan laser bounce):** `2.42–2.92s` (`12f`) unused (`0.00–0.50s` used in `#38C`; `0.50–2.42s` used in `#17`).
- **`shot_18_51539dca.mp4` (duo hype two-shot):** `0.00–0.85s` (`20f`) unused (`0.85–2.77s` used in `#18`).
- **`shot_c1b_4_15ad0386.mp4` (calm duo-parting walk):** Full `3.00s` (`72f`) banked untouched in root folder (reserved for Bridge `2:02.12`).
- **`shot_26b_8ed0cca1.mp4` (Zoya `@loc_void_lasers` hair-toss 3-hit bank):** `2.00–3.00s` (`24f`, reserved for Outro) unused (`0.00–1.00s` used in Act 3 `#26B`; `1.00–2.00s` used in Chorus 2A `#36B`).
- **`shot_43_30b89d5f.mp4` (`100mm` macro silver chains 3-hit bank):** `1.25–2.00s` (`18f`, reserved for Final Chorus 3) unused (`0.25–1.25s` used in Chorus 2B `#43A`; `2.00–3.00s` used in Rap 2 `#53A`).
- **Spent Clips (no remaining unique windows):** `shot_04.mp4`, `shot_08.mp4`, `shot_10a_a81f0a57.mp4`, `shot_c1b_m1_0b7aad01.mp4`, and `shot_32b_e72ac59b.mp4` (`0.00–1.00s` Pre-Chorus 1 `#32B`; `1.00–2.00s` Chorus 2A `#38B`; `2.00–3.00s` Rap 2 `#53B`).

### Workflow Findings & Next-Session TODOs
- **Google Flow Tab Automation & Rate Limiting:** Parallel tabs work cleanly at the DOM/session level (independent composers, zero auth conflicts, resilient set-difference matching by `data-media-id` / `src` + immediate rename via `[aria-label="Rename tile"]` before any reload), **but** rapid 3-tab concurrent bursts trip Google Flow's `reCAPTCHA Enterprise` `"We noticed some unusual activity"` check. **Production Rule:** Run sequentially in **1 single desktop tab (`>= 1280x800`)** inside project `Aaja Mere Pass` (`flow.google.com/project/c10cce7b-9f31-4dba-b148-854126085b3d`), download/inspect every `0`-credit `Nano Banana 2.1` keyframe at **full `1K` resolution** (checking `@char_aryan`/`@char_zoya` facial likeness, face sharpness, sunglasses continuity, anti-stare choreography, and visual variety) before spending `3` cr/video on `Omni 1.2 Flash · 360p · 3s · x1`.
- **Flow Music (`flowmusic.app`) Hybrid Rule:** Separate `4,260`-credit pool (`PLUS` tier), outputs native **`720p`** (`16:9`/`9:16`) multi-cut sequences at **`12.5 credits/sec`** (`30s = 375 cr`, 10–30 min turnaround). Does **not** share Flow `@` ingredients or Start/End keyframes—requires uploading `Subject`/`Style` image plates and FFmpeg-trimmed MP3 slices. Best suited for **Final Chorus 3 + Dance Break (`2:18.125–2:48.125`, `30s`)**; keep rough-cut assembly at `640×360` (downscaling any `720p` cuts only for rough-cut concat while preserving raw `720p` sources for the final master).
- **No Burned-In Subtitles Rule:** Always include `"clean borderless cinema frame with no subtitles, no captions, and no on-screen text"` in Step 5 lip-sync/rap prompts so Veo/Omni never burns Devanagari or English captions into the frame.
- **720p Regeneration Plan:** Keep all `kf_*` and `shot_*` names clean in Flow (`Aaja Mere Pass`) so final approved cuts can be regenerated cleanly at `720p` (`Omni 1.2 Flash` @ `9` cr/video) without wasting credits on bad angles. Also note earlier drifted/soft keyframes in Acts 1–Chorus 2 can be refreshed at `0` credits during the final `720p` polish pass.

---

## 5. Antigravity Agent Starter Prompt
> `Read GEMINI.md and inspect Club_Ka_Bwaal.mp3 (2:02.125–2:54.58) to load our verified 120.00 BPM rules, keyframe naming rule (kf_<shot_id>_start / kf_<shot_id>_end), full-res 1K keyframe identity/face quality gate, anti-repetition environment/lighting rules, no-subtitle & anti-MCU-stare rules, single-tab sequential Flow workflow (project "Aaja Mere Pass", 1,032 Flow credits), Flow Music (flowmusic.app, 4,260 credits, 720p @ 12.5 cr/sec) hybrid guidelines, and current timeline state (0:00.00–2:02.125 / 2931f via 11_assemble_rap2.sh). Listen to Club_Ka_Bwaal.mp3 from 2:02.125–2:18.125 to lock exact bar-to-lyric timestamps for Bridge & Title Drop (8 bars / 384f — "Ab to bas tera... hi khayal hai / Is club mein hamara... hi bwaal hai!"), draft bridge_production_prompts.md using banked shot_c1b_4_15ad0386.mp4 (72f) plus distinct non-repetitive sets/lighting and native singing lip-sync, verify every 0-credit keyframe at full 1K resolution for strict @char_aryan/@char_zoya likeness and sharpness before spending any video credits, generate Bridge 360p clips sequentially (3 cr/video), syllable-sync via FFmpeg setpts, and write/run 12_assemble_bridge.sh stitched onto act1_6_rough_cut.mp4 (total 3315f) muxed with Club_Ka_Bwaal.mp3. Also let me know when ready to slice 2:18.125–2:48.125 (30.000s) for a parallel flowmusic.app 720p Final Chorus 3 + Dance Break batch (375 cr).`
