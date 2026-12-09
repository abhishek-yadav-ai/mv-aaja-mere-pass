# Neon Bawaal — Session Learnings Log

Running record of production experiments, failures, and breakthroughs across all sessions on *Neon Bawaal*. Universal lessons promoted to [`../../GEMINI.md`](../../GEMINI.md) are marked `Yes`.

---

### Session 1–2 (2026-11-21 – 2026-11-23) — BPM Lock, Flow Tagging & Speed-Ramping
- **Worked:** Locking the timeline onto exact integer `120.00 BPM` frame math (`12f` = 1 beat, `24f` = 2 beats, `48f` = 4 beats at `24 fps`) via `06_chorus1_tag.sh` eliminated cumulative drift across the entire `2:54.58` cut. Separating `@` ingredient tags into Step 4 (keyframes) only—and referring to `"the man"` / `"the woman"` in Step 5—kept character faces/outfits stable during interpolation.
- **Didn't work / Gotchas:** Act 1 & Act 2A were initially cut at `125 BPM` before measuring true `120.00 BPM` phase, requiring a corrective closing tag. Using Start+End frames on spins caused limb warping; compressing already-active dance clips past `1.1×` caused unnatural fast-forward jitter. Prompting torso-away over-the-shoulder turns rotated the body cleanly without the head.
- **Promoted to `GEMINI.md`?** `Yes`

### Session 3–4 (2026-11-24) — Keyframe Quality Gate, Lip-Sync & Visual Variety
- **Worked:** Inspecting every `0`-credit `Nano Banana 2.1` keyframe at full **`1K` Original size** before spending `3` video credits caught drifted/soft faces early. Native Hindi singing/rap lip-sync worked cleanly when swapping `"closed-mouth smirk"` for `"lips slightly parted mid-song"`, using phonetic Hindi spacing + `"clean borderless cinema frame with no subtitles, no captions, and no on-screen text"`, enabling Flow audio, and aligning syllable onsets to `Club_Ka_Bwaal.mp3` via FFmpeg `setpts` (`-an` on output).
- **Didn't work / Gotchas:** Reusing `@loc_club_crowded` or the same cyan-magenta LED ceiling grid made consecutive sections feel visually identical; stacking centered MCU slow push-ins caused "MCU stare" fatigue. Rapid 3-tab parallel Flow generation tripped Google Flow's `reCAPTCHA Enterprise` rate limit.
- **Promoted to `GEMINI.md`?** `Yes`

### Session 5–6 (2026-11-25 – 2026-12-03) — Non-Repetitive Sets, Hybrid Flow Music & 720p Upgrade
- **Worked:** Breaking out of the dancefloor into `@loc_marble_bar`, VIP velvet booths, glass corridors, and `loc_rooftop_club` gave Rap 2, Bridge, and Finale distinct visual chapters. Prototyping at `360p` (`3 cr/clip`) first and upgrading final approved shots via `clips_720p/` in `15_assemble_full_patched_cut.sh` kept iteration cheap. Using `flowmusic.app` (`720p`, `30s`, `375` credits) for the rooftop Finale delivered high-energy multi-cut coverage—and patching its drifted windows (`0:00–0:04`, `0:16–0:19`, `0:20–0:23`, `0:28–0:30`) in `13_assemble_finale_30s.sh` with verified Flow clips produced a zero-drift `720p` finale.
- **Didn't work / Gotchas:** AI upscalers (Real-ESRGAN) over-sharpened dark club haze and introduced shadow banding—always regenerate natively at `720p` instead. Flow Music does not share Flow `@` ingredients, so unpatched segments drifted on Zoya close-ups.
- **Promoted to `GEMINI.md`?** `Yes`

### Session 7–8 (2026-12-04 – 2026-12-08) — 9:16 Captioned Shorts, Thumbnails & YouTube SEO Audit
- **Worked:** Rendering crisp `720×1280` transparent PNG overlays with Swift CoreGraphics (`render_caption.swift`) + FFmpeg `overlay=enable='between(...)'` (`16_assemble_shorts.sh`) enabled frame-accurate `120 BPM` kinetic Shorts with top hook pills and bottom `FULL 2:55 MV ↓` CTAs. Locking Studio Upload Defaults (`Unlisted`, credits, 1-click `&list=PLbOlS9Lerc5w` URLs, `Most recent upload` dynamic End Screens, and pinned timestamp comments) standardized channel growth funnels (`CHG-01`–`CHG-14`).
- **Didn't work / Gotchas:** Uncaptioned `0:33` Short (`CLaZX1Pt4Es`) with duplicated long-form title/chapters hit only `29.5%` `Stayed to watch`. Long-form titles overloaded with unfamiliar character names (`| Aryan & Zoya`) and inaccurate `"Punjabi"` keywords depressed mobile CTR (`2.8%`). Re-uploading identical older Shorts or running 1-click Studio `"Promote"` during the 30-day organic window hurts retention signals.
- **Promoted to `GEMINI.md`?** `Yes`
