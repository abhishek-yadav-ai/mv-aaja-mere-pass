# Pyaar Chori Chori — Production Bible

> **Universal channel, Google Flow, FFmpeg, Lookbook QA, and YouTube release rules** live in the root [`GEMINI.md`](../../GEMINI.md). This file tracks *Pyaar Chori Chori*-specific constants, characters, locations, timeline, and asset ledger.

## 1. Release & Timeline Constants
- **Planned YouTube Title:** `Pyaar Chori Chori – Upbeat Hindi Romantic Pop Duet | Official AI Music Video`
- **Audio Master:** `videos/05_pyaar_chori_chori/Pyaar Chori Chori.wav` (`167.51s` master file, audible music `0.02s–163.97s`, `48 kHz` stereo `pcm_s16le`)
- **Verified BPM & Downbeat Anchor:** **`102.000 BPM`** | Downbeat Anchor **`0.020s`** (`24 fps` timeline)
- **Google Flow Project:** [`Pyaar Chori Chori`](https://flow.google.com/project/455cd1df-2275-405f-be53-24533f1d6e8f) (`flow.google.com/project/455cd1df-2275-405f-be53-24533f1d6e8f`)
- **Production Workflow:** Full Lean Studio Rebuild (`CHAR_Kabir` & `CHAR_Meera` across `4` sunset-to-midnight world plates with native Google Flow Hindi lip-sync + `0`-credit Lookbook QA, following *Neon Bawaal*'s `360p -> 720p` workflow)
- **YouTube ID:** *Pending Upload (`Unlisted` per Studio Upload Defaults)*

### Verified Beat-to-Frame Math (`24 fps` • `102.000 BPM`)
- **1 Beat:** `0.588235s` (`~14.12f`) • **2 Beats:** `1.176471s` (`~28.24f`)
- **1 Bar (4 Beats):** `2.352941s` (`~56.47f`) • **2 Bars:** `4.705882s` (`~112.94f`) • **4 Bars:** `9.411765s` (`~225.88f`)
- *Cut timing rule:* Always compute cumulative cut boundaries from `frame = round((0.020 + (bar - 1) * 4 * 60 / 102) * 24)` across all `70` bars so cuts stay locked with zero frame drift.

---

## 2. Story Premise, Cast & Set Ingredients (Google Flow)
- **Narrative Premise / Visual Concept (*"Almost Said It"* Mutual Crush Arc):** Two stylish leads in the same dusk-to-midnight circle share a strong unspoken crush — stealing subtle glances (*chori chori*), almost closing the distance, yet holding back behind effortless cool until midnight breaks the tension. *(Visual storytelling weaves mood and chemistry directly—never literal "peepal / koyal / flower / hide-and-seek" translations.)*
- **Cast Decision:** Standalone luxury pop duo locked at `1K` (`16:9` 4-panel turnarounds) in Google Flow:
  - **`@CHAR_Kabir`:** 27yo North Indian man, textured black crop quiff, designer stubble, flat brushed-gold Cuban link chain, rust-cognac suede cropped Harrington jacket open over sand-ivory crewneck tee, midnight-indigo pleated trousers, two-tone ivory/cognac court sneakers.
  - **`@CHAR_Meera`:** 24yo North Indian woman, sleek high glossy black ponytail, geometric matte-gold hoop earrings, burnished saffron-amber matte-satin corset top with brushed-gold strap buckles, matching wide-leg pleated palazzo trousers, brushed-gold ankle-strap block heels.

### Set & Location Palette (4-Act Golden-Hour to Midnight Story Progression)
1. **`@LOC_CobbleBoulevard`** (*Act 1: Intro + Verse 1*, `0:00–0:42`) — **The Subtle Notice:** Late afternoon sun along the vaulted colonnade café. Meera steals a quiet look from her bistro table as Kabir arrives; neither lets on too much as they begin strolling side by side down the promenade.
2. **`@LOC_CoastalTerrace`** (*Act 2: Chorus 1 + Verse 2*, `0:42–1:39`) — **The Spark & Dare:** Sunset Mediterranean terrace over the sea. Playful proximity, near-touches on the cliffside parapet, and teasing tension where whoever catches the other looking smiles and looks out toward the ocean.
3. **`@LOC_SaltMirage`** (*Act 3: Chorus 2 + Verse 3*, `1:39–2:26`) — **Unspoken Stillness:** Pastel blue-hour mirror salt flats & steel monoliths. Away from the crowd, the teasing drops into quiet eye contact and fingers finally grazing/interlacing before nightfall.
4. **`@LOC_DesertPlaya`** (*Act 4: Final Chorus + Outro*, `2:26–2:45`) — **The Guard Drops:** Midnight desert dunes, vintage silver roadster, cold-sparkler fountains & golden ring-stage. No more holding back — shared euphoria, dance chemistry, and gold confetti under the lights.

### Section Prompt Guides
- **Block 1 (`0:00.00 – 0:14.13` Intro):** [`block1_prompts.md`](block1_prompts.md) (`b1_01`–`b1_06`, `339f`)

---

## 3. Song Structure Map (`24 fps`)

| # | Section | Timeline | Bars | Frames (`24 fps`) | Key Lyrics & Musical / Vocal Lead Cues |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | **Intro** | `0:00.00 – 0:14.13` | Bars 1–6 | `0 – 339` (`339f`) | Inst (`B1–2`), **F:** *"Pyaar chori chori..."* (`B3–4`), **M:** *"Pyaar chori..."* (`B5–6`) |
| 2 | **Verse 1** | `0:14.13 – 0:42.38` | Bars 7–18 | `339 – 1017` (`678f`) | **M:** *"Ae peepal kab tak doge..."* (×2, `B7–14`), **F:** *"Mere pardesi ke..."* (`B15–16`), **M:** *"Main bhi to de sakta hoon..."* (`B17–18`) |
| 3 | **Chorus 1** | `0:42.38 – 1:01.21` | Bars 19–26 | `1017 – 1469` (`452f`) | **F Lead** (`B19–22`) → **Duet Call/Response** (`B23–26`) |
| 4 | **Verse 2** | `1:01.21 – 1:38.83` | Bars 27–42 | `1469 – 2372` (`903f`) | **M:** *"Pyaar kya hai..."* (×2, `B27–34`) + *"Ae koyal..."* (`B35–38`), **F:** *"Mere pardesi ke..."* (`B39–40`), **M:** *"Ud-ud ke bas gaaunga..."* (`B41–42`) |
| 5 | **Chorus 2** | `1:38.83 – 1:57.67` | Bars 43–50 | `2372 – 2824` (`452f`) | **F Lead** (`B43–46`) → **Duet Call/Response** (`B47–50`) |
| 6 | **Verse 3** | `1:57.67 – 2:25.92` | Bars 51–62 | `2824 – 3502` (`678f`) | **M:** *"Pyaar ki yeh phulwari..."* (×2, `B51–58`), **F:** *"Mere pardesi ke..."* (`B59–60`), **M:** *"Saj dhaj ke..."* (`B61–62`) |
| 7 | **Final Chorus & Outro** | `2:25.92 – 2:45.00` | Bars 63–70.12 | `3502 – 3960` (`458f`) | Full **Duet** `LOC_DesertPlaya` ring-stage + silver convertible + sparkler/confetti climax; fades `2:43.6–2:45.0` |

---

## 4. Full Embedded Lyrics Reference

```text
[Intro]
F: Pyaar chori chori, pyaar chori chori
M: Pyaar chori, pyaar chori, pyaar chori

[Verse 1]
M: Ae peepal kab tak doge tum hi bas yeh chhaya
   Mujhko bhi to banne do na ek chhoti si shaakha (x2)
F: Mere pardesi ke ghar aane ki ghadi hai
M: Main bhi to de sakta hoon chori chori chhaya

[Chorus 1]
F/M Duet: Pyaar chori chori, pyaar chori chori
          Ho pyaar chori chori, ho pyaar chori chori
          Pyaar chori, chori chori...

[Verse 2]
M: Pyaar kya hai main bhi to yeh dikhla sakta hoon
   Apna pyaar itihaason mein likhwa sakta hoon (x2)
   Ae koyal kab tak gaogi tum hi bas yeh geet
   Mujhko bhi to sur de do na gaa doon man ki preet
F: Mere pardesi ke ghar aane ki ghadi hai
M: Ud-ud ke bas gaaunga main pyaar ki yeh reet

[Chorus 2]
F/M Duet: Pyaar chori chori...

[Verse 3]
M: Pyaar ki yeh phulwari main mehka sakta hoon
   Pyaar karna hi bas nahi nibha bhi sakta hoon (x2)
   (Adlib: Par tu naya...)
F: Mere pardesi ke ghar aane ki ghadi hai
M: Saj dhaj ke aaj unhein main kar doonga...

[Final Chorus / Outro]
F/M Duet: Pyaar chori chori...
```

---

## 5. Production Status Checklist (Lean Studio Loop)

- [x] **Session 1 (Song Prep & Legacy Audit — `0` Video Credits):** Moved `Pyaar Chori Chori.wav` into project folder, verified `102.000 BPM` (`0.020s` anchor, `24 fps`) & full lyrics/vocal map, audited legacy FlashMusic runs (`01`/`02` rough cuts).
- [ ] **Session 2 (Pivot to Full Rebuild — `CHAR_Kabir` & `CHAR_Meera`):**
  - [x] **Block 1 Lookbook (`0` Video Credits):** Generated & Gate-A QA-verified all `6` `1K` keyframes (`kf_b1_01_start`..`kf_b1_06_start`) in `LOC_CobbleBoulevard` → [`lookbook_b1.jpg`](lookbook_b1.jpg) *(Approved @ Review 1)*.
  - [x] **Block 1 Clips & Rough Cut (`0:00–0:14.13`, `18` cr → `414` left):** Rendered `6` `360p` prototypes (`shot_b1_01`–`06.mp4`), assembled [`block1_360p_with_music.mp4`](block1_360p_with_music.mp4) (`339f` / `14.125s`). **Paused @ Review 2:** replace artificial FFmpeg `setpts` slow-down with native `1.0×` speed + shorter `2–3 beat` cuts, and fix `b1_02` awkward away-head-turn before generating Block 2.
- [ ] **Final Assembly & Launch:** Remaining blocks (`B2` `CobbleBoulevard` → `B3/B4` `CoastalTerrace` → `B5/B6` `SaltMirage` → `B7` `DesertPlaya`), native `720p` upgrades, full FFmpeg master, 9:16 Shorts, Drive backup (`./scripts/stage_backup.sh videos/05_pyaar_chori_chori`), and 7-point YouTube release.
