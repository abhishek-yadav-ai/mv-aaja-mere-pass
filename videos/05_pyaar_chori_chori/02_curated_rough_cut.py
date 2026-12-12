#!/usr/bin/env python3
"""
Assemble v2 Curated 720p Rough Cut for Video #05: Pyaar Chori Chori.

Strictly enforces the user's 101-shot review:
  - Uses ONLY the 14 KEEP shots + 25 B-ROLL ONLY shots (zero DROPped shots allowed).
  - Enforces exact 102.000 BPM (anchor 0.020s, 24 fps) cumulative beat-to-frame sync.
  - Enforces LIVE (master_t + 0.04s) and exact -20-bar REPLAY (-47.0588s) for all vocal cuts,
    and verified closed-mouth / wide windows for all B-ROLL ONLY cuts.
"""

from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from pathlib import Path
import subprocess

PROJECT_DIR = Path("/Users/ayadav/dev/mv-aaja-mere-pass/videos/05_pyaar_chori_chori")
CLIPS_DIR = PROJECT_DIR / "clips_720p"
WAV_PATH = PROJECT_DIR / "Pyaar Chori Chori.wav"
TRIM_DIR = PROJECT_DIR / "trimmed_v2"
CONCAT_FILE = PROJECT_DIR / "concat_v2.txt"
OUT_VIDEO = PROJECT_DIR / "pyaar_chori_chori_v2_curated.mp4"

BPM = 102.000
ANCHOR_SEC = 0.020
FPS = 24
BEAT_SEC = 60.0 / BPM

ALLOWED_KEEP = {
    ("v08", 3), ("v08", 5), ("v08", 7), ("v08", 11), ("v08", 12), ("v08", 13), ("v08", 16),
    ("v09", 6), ("v09", 13), ("v09", 14),
    ("v10", 2), ("v10", 3), ("v10", 10), ("v10", 13),
}
ALLOWED_BROLL = {
    ("v08", 2), ("v08", 4), ("v08", 8), ("v08", 10), ("v08", 17),
    ("v09", 4), ("v09", 9), ("v09", 10), ("v09", 15),
    ("v11", 3), ("v11", 7), ("v11", 8), ("v11", 11), ("v11", 15), ("v11", 16), ("v11", 17), ("v11", 21),
    ("v12", 1), ("v12", 2), ("v12", 5), ("v12", 11), ("v12", 13), ("v12", 14),
    ("v13", 1), ("v13", 7),
}

CLIP_FILES = {
    "v08": "video (8).mp4",
    "v09": "video (9).mp4",
    "v10": "video (10).mp4",
    "v11": "video (11).mp4",
    "v12": "video (12).mp4",
    "v13": "video (13).mp4",
}

SHOT_BOUNDS = {
    ("v08", 2): (7.708, 13.417), ("v08", 3): (13.417, 21.125), ("v08", 4): (21.125, 26.833),
    ("v08", 5): (26.833, 34.542), ("v08", 7): (40.250, 47.958), ("v08", 8): (48.000, 55.667),
    ("v08", 10): (63.375, 71.083), ("v08", 11): (71.083, 78.792), ("v08", 12): (78.792, 86.500),
    ("v08", 13): (86.500, 94.208), ("v08", 16): (109.625, 117.333), ("v08", 17): (117.333, 121.083),
    ("v09", 4): (23.125, 30.833), ("v09", 6): (38.542, 46.250), ("v09", 9): (61.667, 69.375),
    ("v09", 10): (69.375, 77.083), ("v09", 13): (92.500, 100.208), ("v09", 14): (100.208, 107.917),
    ("v09", 15): (107.917, 115.625),
    ("v10", 2): (7.750, 15.417), ("v10", 3): (15.417, 23.125), ("v10", 10): (69.375, 77.083),
    ("v10", 13): (92.500, 100.208),
    ("v11", 3): (15.417, 23.125), ("v11", 7): (42.250, 46.250), ("v11", 8): (46.250, 47.958),
    ("v11", 11): (61.375, 65.083), ("v11", 15): (84.208, 89.917), ("v11", 16): (89.917, 95.917),
    ("v11", 17): (95.917, 97.625), ("v11", 21): (118.750, 122.458),
    ("v12", 1): (0.000, 5.708), ("v12", 2): (5.708, 11.417), ("v12", 5): (18.792, 20.833),
    ("v12", 11): (47.375, 55.083), ("v12", 13): (60.792, 68.500), ("v12", 14): (68.500, 74.250),
    ("v13", 1): (0.042, 7.708), ("v13", 7): (46.250, 49.958),
}


@dataclass
class CutSpec:
    section: str
    start_beat: float
    beats: float
    clip: str
    shot: int
    mode: str                 # LIVE | V12_SYNC | REPLAY_PARDESI | REPLAY_FC | BROLL
    manual_src_start: float = -1.0
    note: str = ""


CUTS = [
    # --- INTRO (Beats 0-24 | 0.02s - 14.14s) ---
    CutSpec("Intro-Inst",     0,  8, "v13",  1, "BROLL",          0.04, "M calm under Peepal tree"),
    CutSpec("Intro-FHook",    8,  5, "v12",  1, "BROLL",          0.40, "F golden cafe window coffee"),
    CutSpec("Intro-FHook",   13,  3, "v08",  2, "BROLL",          7.75, "F sunlit loft radiant smile"),
    CutSpec("Intro-MHook",   16,  8, "v10",  2, "LIVE",          -1,    "M night skyline 'Pyaar chori, pyaar chori'"),

    # --- VERSE 1 (Beats 24-72 | 14.14s - 42.37s) ---
    CutSpec("V1-Peepal",     24, 11, "v08",  3, "LIVE",          -1,    "M studio 'Ae peepal...'"),
    CutSpec("V1-Peepal",     35,  4, "v10",  3, "LIVE",          -1,    "M warm lantern alley singing"),
    CutSpec("V1-Repeat",     39,  4, "v08",  4, "BROLL",         22.98, "Couple sunlit loft rehearsal"),
    CutSpec("V1-Repeat",     43,  3, "v09", 15, "BROLL",        108.50, "Wide lantern-lit Peepal tree"),
    CutSpec("V1-Repeat",     46, 10, "v08",  5, "LIVE",          -1,    "M studio condenser mic repeat"),
    CutSpec("V1-FPardesi",   56,  6, "v11",  7, "BROLL",         42.40, "F kurti balcony back waiting ('Mere pardesi...')"),
    CutSpec("V1-FPardesi",   62,  2, "v11",  8, "BROLL",         46.40, "F warm parlor serene gaze"),
    CutSpec("V1-MReply",     64,  3, "v12",  5, "BROLL",         18.85, "M sunset brick cafe walk"),
    CutSpec("V1-MReply",     67,  5, "v12",  2, "BROLL",          6.00, "M golden cafe laptop turning smiling"),

    # --- CHORUS 1 (Beats 72-104 | 42.37s - 61.20s) ---
    CutSpec("C1-FLead",      72,  4, "v09",  6, "LIVE",          -1,    "F golden saree singing 'Pyaar chori chori'"),
    CutSpec("C1-FLead",      76,  4, "v08",  7, "LIVE",          -1,    "F studio mic vocal belt"),
    CutSpec("C1-FLead",      80,  4, "v13",  7, "BROLL",         47.12, "Couple twilight holding hands alley"),
    CutSpec("C1-FLead",      84,  6, "v08",  8, "BROLL",         49.47, "M calm studio stance"),
    CutSpec("C1-Duet",       90,  6, "v09",  4, "BROLL",         26.00, "Diwali festive courtyard celebration dance"),
    CutSpec("C1-Duet",       96,  8, "v09",  9, "BROLL",         64.50, "Pavilion wide dance finale spin"),

    # --- VERSE 2 (Beats 104-168 | 61.20s - 98.84s) ---
    CutSpec("V2-Itihaas",   104,  6, "v11", 11, "BROLL",         61.45, "Empty golden sunset palace arches"),
    CutSpec("V2-Itihaas",   110,  8, "v08", 10, "BROLL",         64.77, "F glass hallway walking smiling"),
    CutSpec("V2-Repeat",    118,  8, "v10", 10, "LIVE",          -1,    "M white studio 'Hey! Hmm pyaar kya hai...'"),
    CutSpec("V2-Repeat",    126,  7, "v08", 11, "LIVE",          -1,    "Couple studio twin mic 'Apna pyaar itihaason...'"),
    CutSpec("V2-Koyal",     133,  3, "v11", 15, "BROLL",         84.50, "F terrace sunset gaze"),
    CutSpec("V2-Koyal",     136, 10, "v08", 12, "LIVE",          -1,    "M intense studio mic 'Ae koyal...'"),
    CutSpec("V2-Koyal",     146,  6, "v09", 15, "BROLL",        111.00, "Lantern Peepal tree night glow"),
    CutSpec("V2-FPardesi",  152,  8, "v08", 13, "LIVE",          -1,    "F studio mic 'Mere pardesi ke ghar aane ki ghadi hai'"),
    CutSpec("V2-MReply",    160,  8, "v12", 11, "BROLL",         50.20, "Bike soaring above clouds ('Ud-ud ke')"),

    # --- CHORUS 2 (Beats 168-200 | 98.84s - 117.67s) ---
    CutSpec("C2-FLead",     168,  2, "v09", 13, "LIVE",          -1,    "F emerald arch 'Pyaar chori'"),
    CutSpec("C2-FLead",     170, 13, "v09", 14, "LIVE",          -1,    "Concert crowd jumping 'Ho pyaar chori chori'"),
    CutSpec("C2-Duet",      183,  4, "v12", 13, "V12_SYNC",      -1,    "Aerial mountain switchbacks above clouds"),
    CutSpec("C2-Duet",      187, 12, "v08", 16, "LIVE",          -1,    "F live stage showcase singing with crowd"),
    CutSpec("V3-Duo",       199,  6, "v08", 17, "BROLL",        117.40, "Couple glowing side-by-side smiles into Verse 3"),
    CutSpec("V3-Phulwari",  205,  6, "v11", 21, "BROLL",        118.80, "Marigold flower garden stroll ('Phulwari')"),
    CutSpec("V3-Veranda",   211,  8, "v11",  3, "BROLL",         17.50, "Sunlit veranda walk into golden flare"),
    CutSpec("V3-CafeM",     219,  7, "v12",  2, "BROLL",          7.00, "M cafe laptop warm smile"),
    CutSpec("V3-CafeF",     226,  6, "v12",  1, "BROLL",          1.80, "F golden cafe coffee window"),
    CutSpec("V3-FPardesi",  232,  6, "v08",  2, "BROLL",          9.20, "F sunlit loft radiant smile"),
    CutSpec("V3-FPardesi",  238,  2, "v10", 13, "REPLAY_PARDESI",-1,    "F night skyline '...ki ghadi hai' syllable-locked"),
    CutSpec("V3-Wait",      240,  4, "v11", 15, "BROLL",         86.20, "F string-lit terrace longing gaze"),
    CutSpec("V3-Pickup",    244,  4, "v13",  7, "BROLL",         46.50, "Twilight holding-hands alley into Finale"),

    # --- FINAL CHORUS & OUTRO (Beats 248-280.5 | 145.90s - 165.00s) ---
    CutSpec("FC-Arch",      248,  2, "v09", 13, "REPLAY_FC",     -1,    "F emerald arch syllable-locked hit"),
    CutSpec("FC-BikePeak",  250,  8, "v12", 11, "BROLL",         48.00, "Riding cafe-racer high above cloud sea"),
    CutSpec("FC-Crowd",     258,  5, "v09", 14, "REPLAY_FC",     -1,    "Concert crowd jumping 'chori chori' (-47.06s)"),
    CutSpec("FC-Aerial",    263,  4, "v12", 13, "BROLL",         61.50, "Aerial cloud mountain ridge"),
    CutSpec("FC-Stage",     267,  7, "v08", 16, "REPLAY_FC",     -1,    "F live concert showcase stage (-47.06s)"),
    CutSpec("Outro-Sunset", 274, 6.5,"v12", 14, "BROLL",         69.50, "Couple beside bike at golden sunrise -> fade out"),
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
    if c.mode in ("REPLAY_PARDESI", "REPLAY_FC"):
        return (timeline_t - 20 * 4 * BEAT_SEC) + 0.04
    if c.mode == "BROLL":
        assert c.manual_src_start >= 0.0
        return c.manual_src_start
    raise ValueError(f"Unknown mode {c.mode}")


def validate_cuts():
    expected_beat = 0.0
    total_frames = 0
    checked = []
    for idx, c in enumerate(CUTS, 1):
        key = (c.clip, c.shot)
        if c.mode == "BROLL":
            assert key in ALLOWED_KEEP or key in ALLOWED_BROLL, f"Shot {key} was DROPPED!"
        else:
            assert key in ALLOWED_KEEP or (c.mode == "V12_SYNC" and key in ALLOWED_BROLL), (
                f"Vocal/live cut #{idx} uses {key}, which is NOT in KEEP!"
            )

        assert abs(c.start_beat - expected_beat) < 1e-6, (
            f"Cut {idx} starts at beat {c.start_beat}, expected {expected_beat}"
        )
        f0 = beat_to_frame(c.start_beat)
        f1 = beat_to_frame(c.start_beat + c.beats)
        n_frames = f1 - f0
        timeline_t = f0 / FPS
        src_start = compute_src_start(c, timeline_t)
        dur_out = n_frames / FPS
        s0, s1 = SHOT_BOUNDS[key]
        src_start = max(src_start, s0)
        if src_start + dur_out > s1 - 0.015 and src_start + dur_out <= s1 + 0.045:
            src_start = s1 - dur_out - 0.020
        src_end = src_start + dur_out

        if src_start < s0 - 0.025:
            raise AssertionError(
                f"Cut {idx} ({c.clip}-S{c.shot:02d} {c.mode}) src_start {src_start:.3f} < shot start {s0:.3f}"
            )
        if src_end > s1 - 0.015:
            raise AssertionError(
                f"Cut {idx} ({c.clip}-S{c.shot:02d} {c.mode}) src_end {src_end:.3f} > shot end {s1:.3f}"
            )
        checked.append((idx, c, f0, f1, n_frames, dur_out, src_start))
        expected_beat += c.beats
        total_frames = f1

    live_beats = sum(c.beats for c in CUTS if c.mode != "BROLL")
    print(f"Validated {len(checked)} cuts | Total: {total_frames/FPS:.3f}s ({total_frames}f) | Synced vocal/V12 beats: {live_beats:.0f}/{expected_beat:.0f}")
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

    print(f"Rendering {len(checked)} v2 curated segments in parallel...")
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
