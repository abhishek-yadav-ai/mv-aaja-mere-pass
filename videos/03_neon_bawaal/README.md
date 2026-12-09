# Neon Bawaal (*Club Ka Bwaal*) — Production Bible

> **Universal channel, Google Flow, FFmpeg, and YouTube release rules** live in the root [`GEMINI.md`](../../GEMINI.md). This file tracks *Neon Bawaal*-specific constants, characters, locations, timeline, and asset ledger.

## 1. Release & Timeline Constants
- **YouTube Release:** [`uzt8oh45BII`](https://youtu.be/uzt8oh45BII) (`Neon Bawaal – Hindi Club Party Anthem | Official AI Music Video`, published `2026-12-05`)
- **Master Export:** `Neon_Bawaal_Official_AI_Music_Video_720p.mp4` (`2:54.58` / `4190 frames` @ `24 fps`, `1280×720`)
- **Audio Track:** `Club_Ka_Bwaal.mp3` (`2:54.58` / `174.58s`), verified **`120.00 BPM`** anchored at `0:00.12` *(Act 1 & Act 2A were originally assembled at `125 BPM` math and re-locked onto the exact `120.00 BPM` downbeat at `0:32.125` / `771 frames` via `06_chorus1_tag.sh`)*
- **Google Flow Project:** `Aaja Mere Pass` (`flow.google.com/project/c10cce7b-9f31-4dba-b148-854126085b3d`)
- **Flow Music Project:** [`Club Ka Bwaal 30s Finale Cover`](https://www.flowmusic.app/song/c6f22c56-95ba-41cf-aa36-d0cba003e3c7) (`flowmusic_batch/README.md`, `375` Flow Music credits)

### Verified `120.00 BPM` Integer Beat-to-Frame Math
- `1 beat` = `0.50s` (`12 frames`) | `2 beats` = `1.00s` (`24 frames`) | `4 beats` = `2.00s` (`48 frames`)
- `6 beats` = `3.00s` (`72 frames` — 1 raw Flow clip) | `8 bars (32 beats)` = `16.00s` (`384 frames`)

---

## 2. Characters & Set Ingredients (Google Flow)
- **`@char_aryan`:** Open black satin bomber jacket with intricate gold sleeve embroidery, black t-shirt, layered silver chain necklaces, confident closed-mouth smirk. **Sunglasses Continuity:** Wears **tinted amber sunglasses across ALL of Act 1 and ALL of Act 2 (`#01`, `#04`, `#05`, `#09`, `#10B`, `#13`, `#14`, `#17`, `#18`)** and throughout Chorus 1B–Outro.
- **`@char_zoya`:** Sparkling dark/purple sequined corset top, black high-waisted trousers, silver hoop earrings, stacked silver bangles, wavy dark hair, confident closed-mouth smirk/grin.
- **`@loc_club_crowded`:** Intimate upscale lounge-club room plate (etched glass partition, high-top cocktail table with cyan & magenta cocktails, red-and-gold draped doorway). Used in Act 1 (`#01`–`#09`) only; **omitted** in dancefloor scenes so Flow does not lock onto Act 1's camera axis.
- **`@loc_marble_bar` & `@loc_club_floor`:** Used across Rap Verse 2, VIP velvet booth/mirror, and neon glass corridors to avoid repeating the cyan-magenta LED ceiling grid.
- **`@loc_void_lasers`:** High-contrast dark laser grid void used for `0.50s` (`12f` / `1-beat`) or `1.00s` (`24f` / `2-beat`) rhythmic punches.
- **`loc_rooftop_club`:** Rooftop glass-pavilion nightclub overlooking night city skyline (warm honey-gold columns, violet/teal wet-stone floor reflections) used in Finale & Outro (`2:18.125–2:54.58`).
- **Crowd Scale:** Intimate upscale lounge-club with **~15 loosely spaced silhouetted clubgoers** (never festival crowds).

---

## 3. Final Assembly Status (`0:00.00 – 2:54.58` / `4190f` — Complete)

### Prompt Guides & Assembly Scripts (run from `videos/03_neon_bawaal/`)
- **Master Full-Song Assembler:** `15_assemble_full_patched_cut.sh` (prefers `clips_720p/*_720p*.mp4`, falls back to 360p, stitches `flowmusic_batch/flowmusic_30s_finale_720p.mp4` for Finale segments; `TARGET_RES=720p ./15_assemble_full_patched_cut.sh`)
- **9:16 Captioned Shorts Assembler:** `16_assemble_shorts.sh` (sources `../../scripts/build_shorts.sh` -> builds 4 Shorts in `shorts/`)
- **Section Prompt Guides:** `act_1_production_prompts_trim_sheet.md`, `act_2_production_prompts_edit_guide.md`, `act_2b_chorus1b_prompts.md`, `act_3_production_prompts.md`, `prechorus_1_production_prompts.md`, `chorus_2_production_prompts.md`, `rap_verse_2_production_prompts.md`, `bridge_production_prompts.md`, `outro_production_prompts.md`, `flowmusic_batch/README.md`
- **Section Rough-Cut Scripts:** `01_assemble_act1.sh`, `05_assemble_act2.sh`, `06_chorus1_tag.sh`, `07_assemble_chorus1b.sh`, `08_assemble_act3.sh`, `09_assemble_prechorus1.sh`, `10_assemble_chorus2.sh`, `11_assemble_rap2.sh`, `12_assemble_bridge.sh`, `13_assemble_finale_30s.sh`, `14_assemble_outro.sh`

### Complete Song Structure Map (`0:00.00 – 2:54.58`)

| Section | Timeline | Bars / Beats | Frames (`24 fps`) | Script & Key Lyrics / Musical Cues |
| :--- | :--- | :--- | :--- | :--- |
| **Intro (Act 1)** | `0:00.00 – 0:15.42` | ~8 bars | `370f` | `01_assemble_act1.sh` • Instrumental + adlibs (*"Ooh yeah"*, *"Check it"*, *"Tum aur main, let's make it go"*) |
| **Chorus 1A + Tag** | `0:15.42 – 0:32.12` | 8 bars / 32b | `401f` (`771f` tot) | `05_assemble_act2.sh` + `06_chorus1_tag.sh` • *"Aaja mere paas..."* → `120 BPM` downbeat lock |
| **Chorus 1B (Act 2B)** | `0:32.12 – 0:48.12` | 8 bars / 32b | `384f` (`1155f` tot) | `07_assemble_chorus1b.sh` • Zero-recycle v2 w/ native lip-sync, top-down spin, floor footwork, & `#C1B-T1` orbit |
| **Rap Verse 1 (Act 3)** | `0:48.12 – 1:04.12` | 8 bars / 32b | `384f` (`1539f` tot) | `08_assemble_act3.sh` • *"Beat pe focus..."* • Syllable-synced `#20`/`#23`/`#24`/`#25`, `#26A` macro sunglasses, `#26B` laser void |
| **Pre-Chorus 1** | `1:04.12 – 1:16.12` | 6 bars / 24b | `288f` (`1827f` tot) | `09_assemble_prechorus1.sh` • *"Baahon mein aaja... maza tu utha!"* • Syllable-synced `#28`/`#31`, `#29` `120°` spin, `#30` crane laugh |
| **Chorus 2A** | `1:16.12 – 1:32.12` | 8 bars / 32b | `384f` (`2211f` tot) | `10_assemble_chorus2.sh` • DJ-deck wide, diagonal stride (`#35`), under-arm spin (`#36`), dual groove (`#37`), whip-arc (`#38`) |
| **Chorus 2B** | `1:32.12 – 1:48.12` | 8 bars / 32b | `384f` (`2595f` tot) | `10_assemble_chorus2.sh` • `20mm` floor-up (`#40`), steadicam weave (`#41`), silver chains macro (`#43`), `90°` high-five (`#45`), `#47` transition |
| **Rap Verse 2** | `1:48.12 – 2:02.12` | 7 bars / 28b | `336f` (`2931f` tot) | `11_assemble_rap2.sh` • *"Style tera killer..."* → *"empty net"* in `@loc_marble_bar`, VIP booth, & glass corridor |
| **Bridge & Title Drop** | `2:02.12 – 2:18.12` | 8 bars / 32b | `384f` (`3315f` tot) | `12_assemble_bridge.sh` • *"Ab to bas tera... hi khayaal hai / Is club mein hamara... hi bwaal hai!"* |
| **Final Chorus 3 + Dance Break + Outro Hook** | `2:18.12 – 2:48.12` | 15 bars / 60b | `720f` (`4035f` tot) | `13_assemble_finale_30s.sh` • Hybrid `flowmusic_30s_finale_720p.mp4` (`loc_rooftop_club`) + zero-drift banked/verified cuts |
| **Outro Cold Tag** | `2:48.12 – 2:54.58` | ~3 bars | `155f` (`4190f` tot) | `14_assemble_outro.sh` • *"Hum dono."* (`#63`, `48f`) → *"Huh?"* (`#64`, `107f` w/ hold & fade to black) |

### Unused Banked Clips Ledger (Post-Release)
- **`shot_02` (subwoofer macro):** `2.50–2.96s` (`11f`) unused (`0.00–1.00s` `#43B`; `1.00–1.96s` `#02`; `2.00–2.50s` `#34A`).
- **`shot_07` (`@loc_void_lasers` Zoya):** `1.31–1.75s` (`10f`) unused (`0.35–1.31s` `#07`; `1.75–2.71s` `#12`). *(Note: `1.31s` window used in `#38C2`.)*
- **`shot_17` (Aryan laser bounce):** `2.42–2.92s` (`12f`) unused (`0.00–0.50s` `#38C1`; `0.50–2.42s` `#17`).
- **`shot_18` (duo hype two-shot):** `0.00–0.85s` (`20f`) unused (`0.85–2.77s` `#18`).
- **`shot_c1b_4_15ad0386.mp4` (calm duo-parting walk):** Full `3.00s` (`72f`) banked in `_archive_360p/` (unused in final Bridge cut).
