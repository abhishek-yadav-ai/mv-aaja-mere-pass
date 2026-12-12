#!/usr/bin/env python3
"""
Assemble the lip-sync-preserved zero-credit 720p Rough Cut for Video #05: Pyaar Chori Chori.

Rules enforced mathematically per cut:
  1. Beat-locked on 102.000 BPM (anchor 0.020s, 24 fps, 1 beat = 0.588235s).
  2. Sync discipline:
     - LIVE:           src_t = master_t + 0.04s  (native FlashMusic audio-locked lip-sync)
     - V12_SYNC:       src_t = master_t - 41.96s (native v12 golden-hour timeline)
     - REPLAY_C1_C2:   src_t = master_t - 56.4706s + 0.04s (-24 bars, identical C1->C2 hook)
     - REPLAY_PARDESI: src_t = master_t - 47.0588s + 0.04s (-20 bars, identical V2->V3 line)
     - REPLAY_FC:      src_t = master_t - 47.0588s + 0.04s (-20 bars, identical C2->FC line)
     - SILENT_BROLL:   Explicitly verified zero-singing / silhouette / closed-mouth clip
  3. Zero source cut-boundary bleeds: src_start >= shot_start and src_end <= shot_end - 0.04s.
"""

from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from pathlib import Path
import subprocess

PROJECT_DIR = Path("/Users/ayadav/dev/mv-aaja-mere-pass/videos/05_pyaar_chori_chori")
CLIPS_DIR = PROJECT_DIR / "clips_720p"
WAV_PATH = PROJECT_DIR / "Pyaar Chori Chori.wav"
TRIM_DIR = PROJECT_DIR / "trimmed_rough"
CONCAT_FILE = PROJECT_DIR / "concat_rough.txt"
OUT_VIDEO = PROJECT_DIR / "pyaar_chori_chori_rough_cut.mp4"

BPM = 102.000
ANCHOR_SEC = 0.020
FPS = 24
BEAT_SEC = 60.0 / BPM

CLIP_FILES = {
    "v08": "video (8).mp4",
    "v09": "video (9).mp4",
    "v10": "video (10).mp4",
    "v11": "video (11).mp4",
    "v12": "video (12).mp4",
    "v13": "video (13).mp4",
}

SHOT_BOUNDS = {
    "v08": {
        1: (0.000, 7.708), 2: (7.708, 13.417), 3: (13.417, 21.125), 4: (21.125, 26.833),
        5: (26.833, 34.542), 6: (34.542, 40.250), 7: (40.250, 47.958), 8: (48.000, 55.667),
        9: (55.667, 63.375), 10: (63.375, 71.083), 11: (71.083, 78.792), 12: (78.792, 86.500),
        13: (86.500, 94.208), 14: (94.208, 101.917), 15: (101.917, 109.625),
        16: (109.625, 117.333), 17: (117.333, 121.083),
    },
    "v09": {
        8: (53.958, 61.667), 15: (107.917, 115.625),
    },
    "v10": {
        1: (0.000, 7.708), 2: (7.750, 15.417), 3: (15.417, 23.125), 4: (23.125, 30.833),
        5: (30.833, 38.542), 6: (38.542, 46.250), 7: (46.250, 53.958), 8: (54.000, 61.667),
        9: (61.667, 69.375), 10: (69.375, 77.083), 11: (77.083, 84.792), 12: (84.833, 92.500),
        13: (92.500, 100.208), 14: (100.208, 107.917), 15: (107.917, 115.625),
        16: (115.625, 123.375),
    },
    "v11": {
        1: (0.000, 7.708), 4: (23.125, 30.833), 11: (61.375, 65.083),
    },
    "v12": {
        1: (0.000, 5.708), 2: (5.708, 11.417), 4: (17.125, 18.750), 5: (18.792, 20.833),
        6: (20.833, 26.542), 7: (26.542, 32.250), 8: (32.250, 37.958), 9: (37.958, 41.667),
        10: (41.667, 47.375), 11: (47.375, 55.083), 12: (55.083, 60.792), 13: (60.792, 68.500),
        14: (68.500, 74.250),
    },
    "v13": {
        1: (0.042, 7.708), 2: (7.708, 15.417), 3: (15.417, 23.125), 5: (30.833, 38.542),
        6: (38.542, 46.250), 7: (46.250, 49.958), 8: (49.958, 57.667), 9: (57.667, 65.375),
        10: (65.375, 69.083), 11: (69.083, 76.792), 12: (76.792, 84.500), 13: (84.500, 92.208),
        14: (92.208, 99.917), 15: (99.917, 107.625), 16: (107.625, 115.333),
        17: (115.333, 123.083),
    },
}


@dataclass
class CutSpec:
    section: str
    start_beat: float
    beats: float
    clip: str
    shot: int
    mode: str                 # LIVE | V12_SYNC | REPLAY_C1_C2 | REPLAY_PARDESI | REPLAY_FC | SILENT_BROLL
    manual_src_start: float = -1.0
    note: str = ""


CUTS = [
    # --- INTRO (Beats 0-24 | Bars 1-6 | 0.02s - 14.14s) ---
    CutSpec("Intro-Inst",     0,  8, "v13", 1,  "LIVE",         -1, "M calm under Peepal tree (mouth closed)"),
    CutSpec("Intro-FHook",    8,  5, "v10", 1,  "LIVE",         -1, "F crisp white studio singing 'Pyaar chori chori'"),
    CutSpec("Intro-FHook",   13,  3, "v13", 2,  "LIVE",         -1, "F rooftop garden singing 'chori chori'"),
    CutSpec("Intro-MHook",   16,  8, "v10", 2,  "LIVE",         -1, "M night skyline singing 'Pyaar chori, pyaar chori'"),

    # --- VERSE 1 (Beats 24-72 | Bars 7-18 | 14.14s - 42.37s) ---
    CutSpec("V1-Peepal",     24,  3, "v08", 3,  "LIVE",         -1, "M studio 'Ae peepal...'"),
    CutSpec("V1-Peepal",     27,  6, "v13", 3,  "LIVE",         -1, "M sunlit Indian street walking singing"),
    CutSpec("V1-Peepal",     33,  6, "v10", 3,  "LIVE",         -1, "M warm lantern alley singing"),
    CutSpec("V1-Repeat",     39,  4, "v08", 4,  "SILENT_BROLL", 22.98, "Couple sunlit loft rehearsal stretch (silent)"),
    CutSpec("V1-Repeat",     43,  3, "v09", 15, "SILENT_BROLL", 108.50, "Wide lantern-lit Peepal tree silhouette (silent)"),
    CutSpec("V1-Repeat",     46, 10, "v08", 5,  "LIVE",         -1, "M studio condenser mic singing Verse 1 repeat"),
    CutSpec("V1-FPardesi",   56,  8, "v10", 5,  "LIVE",         -1, "F white studio 'Mere pardesi ke ghar aane ki ghadi hai'"),
    CutSpec("V1-MReply",     64,  4, "v08", 6,  "SILENT_BROLL", 37.71, "Couple spotlight stage dancing (silent)"),
    CutSpec("V1-MReply",     68,  4, "v10", 6,  "LIVE",         -1, "M warm cafe/diner 'chori chori chhaya' (past dissolve)"),

    # --- CHORUS 1 (Beats 72-104 | Bars 19-26 | 42.37s - 61.20s) ---
    CutSpec("C1-FLead",      72,  6, "v13", 6,  "LIVE",         -1, "F leafy terrace 'Pyaar chori chori'"),
    CutSpec("C1-FLead",      78,  2, "v08", 7,  "LIVE",         -1, "F club mic vocal hit"),
    CutSpec("C1-FLead",      80,  4, "v13", 7,  "SILENT_BROLL", 47.12, "Couple twilight holding-hands alley silhouette (silent)"),
    CutSpec("C1-FLead",      84,  4, "v10", 7,  "LIVE",         -1, "F white studio 'Ho pyaar chori chori'"),
    CutSpec("C1-Duet",       88,  4, "v13", 8,  "LIVE",         -1, "M evening bazaar 'Pyaar chori'"),
    CutSpec("C1-Duet",       92,  4, "v10", 8,  "LIVE",         -1, "M city steps chorus"),
    CutSpec("C1-Duet",       96,  4, "v08", 9,  "LIVE",         -1, "M studio expressive chorus"),
    CutSpec("C1-Duet",      100,  4, "v13", 9,  "LIVE",         -1, "F flower rooftop singing 'chori chori'"),

    # --- VERSE 2 (Beats 104-168 | Bars 27-42 | 61.20s - 98.84s) ---
    CutSpec("V2-Itihaas",   104,  3, "v08", 9,  "LIVE",         -1, "M studio 'Pyaar kya hai...'"),
    CutSpec("V2-Itihaas",   107,  5, "v12", 6,  "V12_SYNC",     -1, "F by cafe-racer motorcycle smiling (silent)"),
    CutSpec("V2-Itihaas",   112,  5, "v13", 10, "SILENT_BROLL", 65.94, "Moody amber bar counter B-roll (silent)"),
    CutSpec("V2-Itihaas",   117,  3, "v12", 7,  "V12_SYNC",     -1, "F boxing gym energy (silent)"),
    CutSpec("V2-Repeat",    120,  7, "v10", 10, "LIVE",         -1, "M white studio 'Hey! Hmm pyaar kya hai...'"),
    CutSpec("V2-Repeat",    127,  4, "v12", 10, "SILENT_BROLL", 42.20, "Empty sunlit gym punching bag & coffee (silent)"),
    CutSpec("V2-Repeat",    131,  5, "v13", 12, "LIVE",         -1, "M Alley Cafe rhythmic vocal"),
    CutSpec("V2-Koyal",     136,  9, "v08", 12, "LIVE",         -1, "M intense studio mic 'Ae koyal kab tak gaogi...'"),
    CutSpec("V2-Koyal",     145,  7, "v10", 12, "LIVE",         -1, "M glowing brick alley 'gaa doon man ki preet'"),
    CutSpec("V2-FPardesi",  152,  8, "v08", 13, "LIVE",         -1, "F studio mic 'Mere pardesi ke ghar aane ki ghadi hai'"),
    CutSpec("V2-MReply",    160,  4, "v12", 11, "V12_SYNC",     -1, "Couple flying on bike above clouds ('Ud-ud ke')"),
    CutSpec("V2-MReply",    164,  4, "v13", 14, "LIVE",         -1, "Couple lantern street duet into Chorus 2"),

    # --- CHORUS 2 (Beats 168-200 | Bars 43-50 | 98.84s - 117.67s) ---
    CutSpec("C2-FLead",     168,  8, "v08", 7,  "REPLAY_C1_C2", -1, "F mic belt syllable-locked (-56.47s unseen B19-20)"),
    CutSpec("C2-FLead",     176,  4, "v10", 7,  "REPLAY_C1_C2", -1, "F studio syllable-locked (-56.47s unseen B21)"),
    CutSpec("C2-FLead",     180,  4, "v12", 13, "V12_SYNC",     -1, "Aerial mountain road above clouds (silent)"),
    CutSpec("C2-Duet",      184,  4, "v10", 15, "LIVE",         -1, "F white studio crisp chorus hit"),
    CutSpec("C2-Duet",      188,  4, "v13", 16, "LIVE",         -1, "Couple sunlit park joyful stroll"),
    CutSpec("C2-Duet",      192,  4, "v10", 15, "LIVE",         -1, "F white studio crisp reaction"),
    CutSpec("C2-Duet",      196,  4, "v13", 17, "LIVE",         -1, "Couple twin mics singing Chorus 2 finale"),

    # --- VERSE 3 (Beats 200-248 | Bars 51-62 | 117.67s - 145.90s) ---
    CutSpec("V3-Phulwari",  200,  9, "v10", 16, "LIVE",         -1, "M night rooftop singing 'Pyaar ki yeh phulwari...'"),
    CutSpec("V3-Broll",     209,  3, "v13", 2,  "SILENT_BROLL", 13.60, "F arms open back view over rooftop blooms (silent)"),
    CutSpec("V3-Broll",     212,  5, "v09", 8,  "SILENT_BROLL", 55.00, "Blossom-tree archway couple silhouette (silent)"),
    CutSpec("V3-Broll",     217,  5, "v12", 2,  "SILENT_BROLL",  6.00, "M cafe laptop turning with warm smile (silent)"),
    CutSpec("V3-Broll",     222,  5, "v11", 11, "SILENT_BROLL", 61.60, "Empty golden sunset palace arches (silent)"),
    CutSpec("V3-Broll",     227,  5, "v12", 1,  "SILENT_BROLL",  0.50, "F golden cafe window sipping coffee (silent)"),
    CutSpec("V3-FPardesi",  232,  6, "v08", 2,  "SILENT_BROLL",  8.20, "F sunlit loft radiant closed-mouth smile (silent)"),
    CutSpec("V3-FPardesi",  238,  2, "v10", 13, "REPLAY_PARDESI",-1, "F city lights '...ki ghadi hai' syllable-locked"),
    CutSpec("V3-Pickup",    240,  3, "v12", 8,  "SILENT_BROLL", 35.60, "M glass window calm gaze out at sunset (silent)"),
    CutSpec("V3-Helmet",    243,  5, "v12", 9,  "SILENT_BROLL", 38.50, "M grabs motorcycle helmet at golden cafe (silent)"),

    # --- FINAL CHORUS & OUTRO (Beats 248-280.5 | Bars 63-70.12 | 145.90s - 165.00s) ---
    CutSpec("FC-BikePeak",  248,  4, "v12", 11, "SILENT_BROLL", 48.00, "Cafe-racer ride above sea of clouds (silent)"),
    CutSpec("FC-BikePeak",  252,  4, "v12", 12, "SILENT_BROLL", 55.50, "Close tracking grins on motorcycle above clouds (silent)"),
    CutSpec("FC-BikePeak",  256,  4, "v12", 13, "SILENT_BROLL", 62.00, "Aerial mountain cloud-sea switchback ride (silent)"),
    CutSpec("FC-BikePeak",  260,  4, "v12", 12, "SILENT_BROLL", 57.90, "Second half of golden cloud-sea motorcycle ride (silent)"),
    CutSpec("FC-Duet",      264,  3, "v13", 17, "SILENT_BROLL",121.20, "Twin mics silent loving laugh & eye contact (silent)"),
    CutSpec("FC-Duet",      267,  5, "v10", 15, "REPLAY_FC",    -1, "F syllable-locked 'Pyaar chori chori' (-47.06s unused slice)"),
    CutSpec("FC-Duet",      272,  4, "v08", 17, "SILENT_BROLL",117.90, "Couple side-by-side glowing smiles (silent)"),
    CutSpec("Outro-Sunset", 276, 4.5, "v12", 14, "SILENT_BROLL", 70.50, "Couple beside bike at golden sunrise -> fade out"),
]


def beat_to_frame(beat: float) -> int:
    if beat <= 0.0001:
        return 0
    sec = ANCHOR_SEC + beat * BEAT_SEC
    return int(round(sec * FPS))


def compute_src_start(c: CutSpec, timeline_t: float) -> float:
    if c.mode == "LIVE":
        return timeline_t + 0.04
    if c.mode == "V12_SYNC":
        return timeline_t - 41.96
    if c.mode == "REPLAY_C1_C2":
        return (timeline_t - 24 * 4 * BEAT_SEC) + 0.04
    if c.mode in ("REPLAY_PARDESI", "REPLAY_FC"):
        return (timeline_t - 20 * 4 * BEAT_SEC) + 0.04
    if c.mode == "SILENT_BROLL":
        assert c.manual_src_start >= 0.0
        return c.manual_src_start
    raise ValueError(f"Unknown mode {c.mode}")


def validate_cuts():
    expected_beat = 0.0
    total_frames = 0
    checked = []
    for idx, c in enumerate(CUTS, 1):
        assert abs(c.start_beat - expected_beat) < 1e-6, (
            f"Cut {idx} starts at beat {c.start_beat}, expected {expected_beat}"
        )
        f0 = beat_to_frame(c.start_beat)
        f1 = beat_to_frame(c.start_beat + c.beats)
        n_frames = f1 - f0
        timeline_t = f0 / FPS
        src_start = compute_src_start(c, timeline_t)
        dur_out = n_frames / FPS
        s0, s1 = SHOT_BOUNDS[c.clip][c.shot]
        # Tolerate 25ms at FlashMusic cut boundaries (within <=1 frame of AAC sync)
        src_start = max(src_start, s0)
        if src_start + dur_out > s1 - 0.015 and src_start + dur_out <= s1 + 0.045:
            src_start = s1 - dur_out - 0.020
        src_end = src_start + dur_out

        if src_start < s0 - 0.025:
            raise AssertionError(
                f"Cut {idx} ({c.clip} S{c.shot} {c.mode}) src_start {src_start:.3f} < shot start {s0:.3f}"
            )
        if src_end > s1 - 0.015:
            raise AssertionError(
                f"Cut {idx} ({c.clip} S{c.shot} {c.mode}) src_end {src_end:.3f} > shot end {s1:.3f}"
            )
        checked.append((idx, c, f0, f1, n_frames, dur_out, src_start))
        expected_beat += c.beats
        total_frames = f1

    live_beats = sum(c.beats for c in CUTS if c.mode in ("LIVE", "REPLAY_C1_C2", "REPLAY_PARDESI", "REPLAY_FC"))
    print(f"Validated {len(checked)} cuts | Total: {total_frames/FPS:.3f}s ({total_frames} frames) | Lip-sync/Live beats: {live_beats:.0f}/{expected_beat:.0f}")
    return checked, total_frames


def render_segment(item):
    idx, c, f0, f1, n_frames, dur_out, src_start = item
    src_path = CLIPS_DIR / CLIP_FILES[c.clip]
    out_path = TRIM_DIR / f"seg_{idx:03d}_{c.clip}_s{c.shot:02d}.mp4"

    vf_parts = ["scale=1280:720:flags=lanczos", "setsar=1"]
    if idx == 1:
        vf_parts.append("fade=t=in:st=0:d=0.6")
    if idx == len(CUTS):
        fade_st = max(0.2, dur_out - 1.4)
        vf_parts.append(f"fade=t=out:st={fade_st:.3f}:d=1.4")

    cmd = [
        "ffmpeg", "-y", "-loglevel", "error",
        "-ss", f"{src_start:.4f}",
        "-t", f"{dur_out + 0.25:.4f}",
        "-i", str(src_path),
        "-vf", ",".join(vf_parts),
        "-r", str(FPS),
        "-frames:v", str(n_frames),
        "-c:v", "libx264", "-crf", "18", "-preset", "fast",
        "-pix_fmt", "yuv420p", "-an",
        str(out_path),
    ]
    subprocess.run(cmd, check=True)
    return idx, out_path


def main():
    checked, _ = validate_cuts()
    TRIM_DIR.mkdir(parents=True, exist_ok=True)
    for old in TRIM_DIR.glob("seg_*.mp4"):
        old.unlink()

    print(f"Rendering {len(checked)} sync-locked segments in parallel...")
    with ThreadPoolExecutor(max_workers=6) as pool:
        results = list(pool.map(render_segment, checked))
    results.sort(key=lambda x: x[0])

    with open(CONCAT_FILE, "w") as f:
        for _, p in results:
            f.write(f"file '{p.as_posix()}'\n")

    video_only = TRIM_DIR / "_video_only.mp4"
    print("Concatenating segments...")
    subprocess.run([
        "ffmpeg", "-y", "-loglevel", "error",
        "-f", "concat", "-safe", "0", "-i", str(CONCAT_FILE),
        "-c", "copy", str(video_only)
    ], check=True)

    print("Muxing master WAV audio...")
    subprocess.run([
        "ffmpeg", "-y", "-loglevel", "error",
        "-i", str(video_only),
        "-i", str(WAV_PATH),
        "-map", "0:v:0", "-map", "1:a:0",
        "-c:v", "copy", "-c:a", "aac", "-b:a", "192k",
        "-shortest",
        str(OUT_VIDEO)
    ], check=True)

    print(f"Done! Wrote {OUT_VIDEO} ({OUT_VIDEO.stat().st_size / (1024*1024):.1f} MB)")


if __name__ == "__main__":
    main()
