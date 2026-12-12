# a3Y Music Videos — Channel OS & Universal AI MV Production Bible

> Universal standards for all **a3Y** (`@a3YMusic`) music videos, YouTube releases, and Shorts. Per-video timelines, character plates, prompts, and assembly scripts live under `videos/NN_<song_slug>/`.

---

## 1. Locked Channel Brand & YouTube Release Standards (Option A)
- **Channel:** `a3Y` (`@a3YMusic` • `UCX8IllUiSajPZ8TzJtWQYhQ`)
- **Label & Credits:** `Executive Producer: NK | Music Direction: a3Y` • Label: `Kykstart Music`
- **Flagship Playlist:** `a3Y Official Music Videos` (`https://www.youtube.com/playlist?list=PLbOlS9Lerc5w`)
- **Long-Form Title Formula:** `<Song Name> – <Accurate Genre / Vibe Hook> | Official AI Music Video`
  - **No** `"a3Y – "` prefix (wastes mobile title characters on cold impressions).
  - **No** unfamiliar character names in the title until a recurring cast spans **2+ videos**.
  - **Accuracy Rule:** Never include mismatched genre/language tags (e.g., never `"Punjabi"` on a Hindi/Hinglish track).
- **7-Point Pre-Publish Release Standard (Studio Upload Defaults set to `Unlisted`):**
  1. **Title & Thumbnail:** Mobile-legible title + clean `1280×720` thumbnail (prefer native high-contrast cinema still or 1 power word; consider Studio **Test & Compare**).
  2. **Description & Chapters:** 1-line story/vibe hook, **1-click playlist-embedded watch link** (`https://www.youtube.com/watch?v=<ID>&list=PLbOlS9Lerc5w`), accurate `0:00` timestamps, full lyrics, and locked `Kykstart Music` / `NK` / `a3Y` credits.
  3. **Tags & Language:** `8–16` accurate search tags (`a3Y`, `Kykstart Music`, `AI music video`, song/genre terms); Title & description language = `English` (matching prose); Category = `Music`.
  4. **Playlist & Funnel:** Add long-form MVs to `a3Y Official Music Videos` (keep **Shorts out** of the MV playlist so playlist AVD stays high).
  5. **Info Card & End Screen:** 1 playlist/next-MV Info Card near the final chorus; verify End Screen elements do not cover faces/punchlines in the final seconds (older MVs use **`Most recent upload`** dynamically).
  6. **Pinned Comment:** Engagement question + 2–3 hook timestamps to lift AVD past the early drop-off.
  7. **Organic Window & Re-Audit:** Do **not** run 1-click Studio *"Promote"* during the 30-day organic window. Log changes and Day +14 / Day +30 audits in [`channel/youtube_optimization_log.md`](channel/youtube_optimization_log.md) *(next review: Day +14 on `2026-12-22`)*.

---

## 2. Monorepo Conventions, Learnings & Media Storage

### Directory Layout
- `channel/` — Channel-wide YouTube analytics & optimization experiments ([`youtube_optimization_log.md`](channel/youtube_optimization_log.md)).
- `characters/` — Canonical character bibles (`characters/<slug>.md`) once a cast spans 2+ videos.
- `scripts/` — Reusable channel tooling (`render_caption.swift` + `build_shorts.sh`).
- `videos/NN_<slug>/` — Self-contained project folder per MV (`README.md` production bible, `LEARNINGS.md`, `*_prompts*.md`, numbered `01_*.sh` assembly scripts, and local gitignored media).

### Per-Video Running Learnings (`LEARNINGS.md`)
- Every active video keeps `videos/NN_<slug>/LEARNINGS.md`.
- **At the end of each working session**, append a short entry (`### Session N — YYYY-MM-DD — Topic`) with 3 bullets: **Worked**, **Didn't work / Gotchas**, and **Promoted to `GEMINI.md`? (`Yes`/`No`)**.
- When a video ships, promote only universal `Yes` rules into this root `GEMINI.md` so session knowledge compounds without bloating this file.

### Chat Session Naming Convention
- **Per-Video Chats:** `[V<NN>] <Song Name> — S<N>: <Phase>` (maps `S<N>` 1:1 to `### Session N` in `videos/NN_<slug>/LEARNINGS.md`).
- **Channel / Ops Chats:** `[CH] <Topic>` (e.g., `[CH] Monorepo Setup & Backup Workflow`, `[CH] YouTube Audit — Day +14 (2026-12-22)`).

### Media Storage Standard (Google One AI Pro 5 TB)
- **Git tracks text only** (scripts, prompts, markdown, Swift tools). `.gitignore` blocks all `.mp4/.mov/.mp3/.wav/.jpg/.png` binaries and scratch folders (`trimmed_*/`, `_archive*/`, `*_rough_cut.mp4`).
- **Back up irreplaceable keepers to Google Drive** mirroring the repo path:
  `Google Drive / a3y-music-videos / {characters/, videos/NN_<slug>/}`
  - **Keep & Back Up (~400–500 MB/video):** master audio, final `720p` export, `clips_720p/`, `shorts/`, `thumbnails/`, `flowmusic_batch/` plates/exports, and canonical character plates.
  - **Skip / Disposable (~900 MB/video):** `trimmed_*/`, `concat_*.txt`, `*_rough_cut.mp4`, `*_with_music.mp4`, and `_archive_360p/` (safe to delete locally after Drive backup is verified).
  - **Stage Clean Upload Folder:** Run `./scripts/stage_backup.sh videos/NN_<slug>` to copy only keepers into `_backup_staging/<slug>/` for drag-and-drop into Google Drive, then delete `_backup_staging/<slug>/`.

---

## 3. Universal AI Music Video Production Rules

### A. Audio-First Grid & FFmpeg Standards
- **Measure True BPM & Downbeat Anchor First:** Inspect the full audio track to lock exact BPM and phase before cutting any section (never assume round BPM without verifying across bars).
- **Timeline Frame Rate:** `24 fps` — lock every cut duration to exact integer beat-to-frame counts (e.g., at `120.00 BPM`: `1 beat = 12f`, `2 beats = 24f`, `4 beats = 48f`, `6 beats = 72f`).
- **Resolution & Upscaling:** Prototype/assemble cuts at `640×360` (`360p`), then upgrade approved shots natively at `720p` (`1280×720`). **Never run Real-ESRGAN or AI upscalers**—they over-sharpen dark club/night textures and cause shadow banding.
- **FFmpeg Standard Encode (Video-Only Segments):** `-r 24 -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p -an`

### B. Google Flow Generation Rules
- **Tag Placement:** Include `@char_*` and `@loc_*` tags **ONLY in Step 4 (Keyframe Image Prompts)**. Use **zero `@` tags in Step 5 (Video Animation Prompts)**—refer generically to *"the man"*, *"the woman"*, etc., so Flow interpolates smoothly without resetting faces or wardrobe.
- **Naming Convention:** Always rename Step 4 keyframes immediately in Flow (`[aria-label="Rename tile"]`) to `kf_<shot_id>_start` / `kf_<shot_id>_end`, and Step 5 videos to `shot_<shot_id>`.
- **Flow Mode Selection:**
  - **Start + End Frame:** Directional camera pushes or orbital arcs where start and end angles differ substantially.
  - **Start Frame Only:** Complex dancing, spins, fast beat pulses, or dialogue/singing (End Frames on spins warp limbs; End Frames on similar angles cause slow-motion pacing).
- **Avoid Full Torso Turns:** Never prompt a character to turn their torso away while looking back over their shoulder; keep shoulders/face oriented forward and move the camera or step backward instead.
- **Anti-Repetition Camera & Set Variety:** Never stack consecutive centered MCU slow push-ins ("MCU stare"), and never repeat the exact same room/lighting grid across consecutive song sections. Vary environments, lighting palettes, solo/macro cutaways, top-down angles, low-angle tracking, dirty-foreground slides, and orbital arcs.
- **Mandatory Full-Res (`1K`) Keyframe Quality Gate (`0` Credits):** Never approve keyframes from gallery grid thumbnails. Download/inspect every `0`-credit keyframe at **`1K` Original size** before spending video credits (`3 cr` @ `360p` / `9 cr` @ `720p`) and verify:
  1. **Character Likeness** against canonical plates (proportions, eyes, jawline, hairline, beard).
  2. **Face Sharpness & Anatomy** (reject soft/smudged wider two-shots, distorted hands, extra jewelry).
  3. **Wardrobe & Accessory Continuity** (eyewear, jackets, chains, earrings, bangles).
- **Native Lip-Sync & Zero-Subtitle Rule:** For short singing/rap hooks (`1.5s–2.0s`), replace `"closed-mouth smirk"` in Step 4 with `"lips slightly parted mid-song"`, prompt phonetic lyric spacing + tempo in Step 5, **always** append `"clean borderless cinema frame with no subtitles, no captions, and no on-screen text"`, enable Flow audio (`Return silent videos` toggle OFF), then time-warp syllable onsets to the master track via FFmpeg `setpts` (and mute Flow audio with `-an`).
- **Speed-Ramp Discipline:** Only compress (`1.25×`–`1.5×`) clips that actually render slow-mo (`~0.7×`). Keep natural gestures, reactions, orbitals, and already-active dance clips at **`1.0×`–`1.1×`**, and trim sluggish `0:00–1:00` static intros.
- **Single-Tab Sequential Automation:** Run Google Flow sequentially in **1 single desktop tab (`>= 1280×800`)**—rapid multi-tab bursts trigger `reCAPTCHA Enterprise` rate limits.
- **Flow Music (`flowmusic.app`) Hybrid Rule:** Great for high-energy `720p` multi-cut finales (`12.5 cr/sec`), but it does not share Flow `@` ingredients. Always upload crisp `Subject`/`Style` plates and patch any drifted close-ups using verified Google Flow clips.

### C. Captioned 9:16 Shorts Standard
- Reuse [`scripts/build_shorts.sh`](scripts/build_shorts.sh) + [`scripts/render_caption.swift`](scripts/render_caption.swift) from each video's `assemble_shorts.sh`.
- Use beat-synced (`16s–30s`) cuts with a top hook pill, kinetic 2-line lyrics in safe zones, and a bottom `FULL MV ↓` CTA pill; link the long-form MV via YouTube's **Related video** field, stagger uploads by 48–72h, and never duplicate-reupload identical Shorts MP4s.

### D. Lean Studio Production Loop (4 Roles + QA Critic)
- **One-Time Song Prep (`0` Video Credits):**
  1. **Music Analyst:** Measures exact BPM, downbeat anchor, `24 fps` bar/frame map, energy risers/drops, vocal splits, and lyrics.
  2. **Story & Casting Lead:** Writes the pure narrative beat sheet (zero camera/lens jargon) and locks cast, wardrobe, props, non-repeating sets, and `0`-credit `1K` `@char_*` & `@loc_*` plates.
- **Repeatable `10–16s` Block Loop (4–8 Bars per Pass):**
  3. **Visual Director *(Director + D.O.P.)*:** Converts the block's story beats into a beat-locked shot sheet (exact `24 fps` durations, lighting arc, shot-size/angle variety, blocking, `Start Frame Only` vs `Start+End`).
  4. **Flow Operator & Editor:** Generates `0`-credit `1K` starting frames (`kf_<id>_start`, plus `kf_<id>_end` for `Start+End` shots), stitches them into a **Comic-Book Lookbook** (`lookbook_secNN.jpg`), then renders approved clips, trims cold starts, and assembles the `10–16s` rough cut with music in FFmpeg.
  5. **QA Critic *(Automated Gate before Human Review)*:**
     - **Gate A (Lookbook QA — `0` Credits):** Checks the comic-book grid for likeness, prop/wardrobe continuity, and repetitive centered MCUs before spending video credits.
     - **Gate B (Clip QA — Post-Render):** Inspects extracted clip frames for director intent, AI artifacts (appearing/disappearing props, extra limbs, morphing sets), character drift, unnatural warps, and `0:00–0:01` static cold starts; regenerates/flags bad clips before human handoff.
- **Human Checkpoints (Executive Producer — Every `10–16s` Block):**
  - **Review 1 (`0` Credits):** Approve/tweak the **Comic-Book Lookbook** before video generation.
  - **Review 2 (Post-QA):** Review the QA-verified `10–16s` assembled cut with music before moving to the next block.

---

## 4. Channel Catalog Index

| # | Title | YouTube ID | Dur / Qual | Cast | Folder |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **01** | *Steaming Hot Momos – Kathmandu to Alaska Rap* | `1ievC-gCfuU` | `1:04` SD | Standalone | *(pre-repo)* |
| **02** | *Naya Daur – Hindi Motivational Hip-Hop Anthem* | `Lb1khJWHYbk` | `1:11` SD | Standalone | *(pre-repo)* |
| **03** | *Neon Bawaal – Hindi Club Party Anthem* | `uzt8oh45BII` | `2:55` HD (`720p`) | Aryan & Zoya | [`videos/03_neon_bawaal/`](videos/03_neon_bawaal/README.md) |
| **04** | *Chashma Utari Takoo – Maithili Summer Pop* | — | `1:58` (Planned `720p` • *Paused @ B1 Lookbook*) | Aarav & Neha *(Series Debut)* | [`videos/04_chashma_utari_takoo/`](videos/04_chashma_utari_takoo/README.md) |
| **05** | *Pyaar Chori Chori* | — | `TBD` (Planned `720p`) | TBD | [`videos/05_pyaar_chori_chori/`](videos/05_pyaar_chori_chori/README.md) |
