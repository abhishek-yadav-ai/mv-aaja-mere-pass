# Club Ka Bwaal — Chorus 2A & 2B (`1:16.125 – 1:48.125`) Production Prompts & Trim Sheet

* **Tempo & Grid:** `120.00 BPM` • `24 fps` (`1 beat` = `0.50s` / `12f` | `2 beats` = `1.00s` / `24f` | `4 beats` = `2.00s` / `48f` | `6 beats` = `3.00s` / `72f`)
* **Total Chorus 2 Runtime:** `32.000s` (`16 bars` / `64 beats` = **`768 frames`** @ `24 fps`)
  * **Chorus 2A (`1:16.125 – 1:32.125`):** `8 bars` / `32 beats` = **`384 frames`** (`Bar 39–46`, bass dropout + *"Yeah!"* at `1:30.125–1:32.125`)
  * **Chorus 2B (`1:32.125 – 1:48.125`):** `8 bars` / `32 beats` = **`384 frames`** (`Bar 47–54`, bass dropout at `1:46.125` + `1:47.50` drum fill into Rap Verse 2)
* **Anti-Fatigue & Choreography Direction:**
  * **Zero Static MCU Camera-Stares:** Every cut uses active spatial blocking, physical dance choreography (under-arm spin, DJ-deck foreground framing, steadicam crowd weave, bar-rail rack focus, macro chain/bangle bass hits, overhead `60°` spotlight snap, `90°` shoulder-bump orbit), and varied focal lengths (`16mm`–`100mm`).
  * **Zero Chorus 1B Clip Recycling:** Never repeat `shot_c1b_s1`, `shot_c1b_s2`, `shot_c1b_w1`, `shot_c1b_sil`, `shot_c1b_1`, `shot_c1b_3`, or `shot_c1b_5`. Instead, combine **14 brand-new Chorus 2 clips** (`42` credits at `360p`) with **unused banked 24f windows** (`shot_02`, `shot_10a`, `shot_17`, `shot_26b`, `shot_32b`, and the unused `1.75–3.00s` tail of `shot_c1b_m1`).
* **Native Singing Lip-Sync (4 Hero Cuts):** Shots `#35` (*"Doo-ri na tu rakh"*), `#38` (*"Saath mein ab"*), `#40` (*"Aa-jaa me-re paas"*), and `#42` (*"Dil mein hai te-re"*) enable Google Flow native audio/dialogue (`lips slightly parted mid-song` in Step 4 + phonetic Hindi syllables + `120 BPM` delivery + `"clean borderless frame with no subtitles, no captions, and no on-screen text"` in Step 5), synced via FFmpeg syllable-onset `setpts` time-warping (muted `-an`).
* **Continuity & Pipeline Rules:** `@loc_club_crowded` omitted throughout; `~15` loosely spaced silhouetted clubgoers + cyan-magenta LED ceiling grid; **Aryan keeps his tinted amber sunglasses ON** across all shots; **zero `@` tags** in all Step 5 prompts; **zero character body turns**; rename Step 4 keyframes to `kf_<shot_id>_start` / `kf_<shot_id>_end` and Step 5 videos to `shot_<shot_id>`.

---

## Master Beat Grid & Trim Sheet (`768 Frames` Exact)

### Part A — Chorus 2A (`1:16.125 – 1:32.125`, `384 Frames`)

| Shot | Timeline | Bar / Beats | Frames | Lyric / Audio Cue | Lip-Sync? | Flow Mode / Source | Camera Grammar & Choreography |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **#34A** | `1:16.125 – 1:16.625` | Bar 39 b1 (1b) | `12f` | **DROP HIT!** *"Aa..."* | No | **Banked `shot_02.mp4`** (`00:00:02.00 @ 1.0×`, `0` cr) | `100mm` subwoofer cone bass shockwave (`12f` impact snap) |
| **#34B** | `1:16.625 – 1:18.125` | Bar 39 b2–4 (3b) | `36f` | *"...jaa me-re paas"* | No | **NEW Start Only** (`kf_34_start`) | **Dirty DJ-Booth Foreground Wide** — looking past spinning turntable & mixer onto Aryan & Zoya bouncing with `~15` hands-up dancers |
| **#35** | `1:18.125 – 1:20.125` | Bar 40 (4b) | `48f` | *"Doo-ri na tu rakh"* | **YES (Vocal #1)** | **NEW Start Only** (`kf_35_start`) | **Diagonal Tracking Stride** — Zoya walks forward pulling Aryan lightly by bomber lapel while singing *"Doo-ri na tu rakh"* |
| **#36** | `1:20.125 – 1:22.125` | Bar 41 (4b) | `48f` | *"Dil mein hai te-re"* | No | **NEW Start + End** (`kf_36_start`/`end`) | **`18mm` Low-Angle Under-Arm Dance Spin** — Aryan spins Zoya effortlessly under his raised arm in sweeping lasers (zero camera-stare) |
| **#36B** | `1:22.125 – 1:23.125` | Bar 42 b1–2 (2b) | `24f` | *"Me-ra hi..."* | No | **Banked `shot_26b*.mp4`** (`00:00:01.00 @ 1.0×`, `0` cr) | Zoya `@loc_void_lasers` playful hair-toss & smirk (Window 2 of 3) |
| **#36C** | `1:23.125 – 1:24.125` | Bar 42 b3–4 (2b) | `24f` | *"...haq"* | No | **Banked `shot_c1b_m1*.mp4`** (`00:00:01.75 @ 1.0×`, `0` cr) | `16mm` floor-level sneakers & heels sharp dance footwork (unused tail) |
| **#37** | `1:24.125 – 1:26.125` | Bar 43 (4b) | `48f` | *"Nach le tu me-re"* | No | **NEW Start Only** (`kf_37_start`) | **`28mm` Backlit Rim-Lit Dual Groove** — oblique Dutch-tilt side-by-side shoulder-pop & arm-wave choreography in cyan/magenta rim light |
| **#38** | `1:26.125 – 1:28.125` | Bar 44 (4b) | `48f` | *"Saath mein ab"* | **YES (Vocal #2)** | **NEW Start Only** (`kf_38_start`) | **`50mm` Whip-Arc Two-Shot** — Zoya sings *"Saath mein ab"* while Aryan grooves beside her as camera arcs `45°` around them |
| **#38B** | `1:28.125 – 1:29.125` | Bar 45 b1–2 (2b) | `24f` | *"Beat pe hum..."* | No | **Banked `shot_32b*.mp4`** (`00:00:01.00 @ 1.0×`, `0` cr) | Aryan `@loc_void_lasers` Dutch-tilt laser pulse (Window 2 of 3) |
| **#38C** | `1:29.125 – 1:30.125` | Bar 45 b3–4 (2b) | `24f` | *"...do-no"* | No | **Banked `shot_17*.mp4` (`00:00:00.00`, `12f`) + `shot_10a*.mp4` (`00:00:01.36`, `12f`)** | 1-beat Aryan laser bounce + 1-beat white crowd strobe snap |
| **#39** | `1:30.125 – 1:32.125` | Bar 46 (4b) | `48f` | *"Mil-te hain jab"* **[BASS DROPOUT + *"Yeah!"*]** | No | **NEW Start + End** (`kf_39_start`/`end`) | **`60°` Elevated Overhead Spotlight Snap** — strobes cut to single cyan-magenta cone as duo pauses diagonally & Aryan pumps fist on *"Yeah!"* |

*(Chorus 2A Frame Check: `12 + 36 + 48 + 48 + 24 + 24 + 48 + 48 + 24 + 24 + 48 = 384 frames` / `16.000s` exact.)*

---

### Part B — Chorus 2B (`1:32.125 – 1:48.125`, `384 Frames`)

| Shot | Timeline | Bar / Beats | Frames | Lyric / Audio Cue | Lip-Sync? | Flow Mode / Source | Camera Grammar & Choreography |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **#40** | `1:32.125 – 1:34.125` | Bar 47 (4b) | `48f` | **RE-DROP:** *"Aa-jaa me-re paas"* | **YES (Vocal #3)** | **NEW Start Only** (`kf_40_start`) | **Ultra-Low `20mm` Floor-Up Tracking Push** — Zoya grooves briskly forward through glowing floor mist singing *"Aa-jaa me-re paas"* |
| **#41** | `1:34.125 – 1:36.125` | Bar 48 (4b) | `48f` | *"Doo-ri na tu rakh"* | No | **NEW Start Only** (`kf_41_start`) | **`24mm` Through-Crowd Steadicam Weave** — tracking beside/behind Aryan & Zoya gliding hand-in-hand between glowing club silhouettes (zero camera-stare) |
| **#42** | `1:36.125 – 1:38.125` | Bar 49 (4b) | `48f` | *"Dil mein hai te-re"* | **YES (Vocal #4)** | **NEW Start Only** (`kf_42_start`) | **`28mm` Low-Angle Diagonal Arc** (upgraded `#C1B-S3`) — Zoya singing *"Dil mein hai te-re"* with sweeping cyan-magenta beams |
| **#43A** | `1:38.125 – 1:39.125` | Bar 50 b1–2 (2b) | `24f` | *"Me-ra hi..."* | No | **NEW Start Only** (`kf_43_start` — **3-hit bank**) | **`100mm` Macro Silver Chains & Sequins** — tight chest/collar bass bounce & strobe flares (banks 2 hits for Rap 2 / Chorus 3) |
| **#43B** | `1:39.125 – 1:40.125` | Bar 50 b3–4 (2b) | `24f` | *"...haq"* | No | **Banked `shot_02.mp4`** (`00:00:00.00 @ 1.0×`, `0` cr) | `100mm` subwoofer blast (unused `0.00–1.00s` window) |
| **#44** | `1:40.125 – 1:42.125` | Bar 51 (4b) | `48f` | *"Nach le tu me-re"* | No | **NEW Start Only** (`kf_44_start`) | **`50mm` Dirty Bar-Rail Cocktail Rack Slide** — gliding laterally past glowing neon cocktails onto Aryan & Zoya laughing/dancing together |
| **#45** | `1:42.125 – 1:44.125` | Bar 52 (4b) | `48f` | *"Saath mein ab"* | No | **NEW Start + End** (`kf_45_start`/`end`) | **Fast `90°` Circular Orbit — Duo Shoulder-Bump & High-Five** — pure physical celebration mid-floor (zero camera-stare) |
| **#46** | `1:44.125 – 1:46.125` | Bar 53 (4b) | `48f` | *"Beat pe hum do-no"* | No | **NEW Start Only** (`kf_46_start`) | **`24mm` Elevated `40°` Strobe Crowd Surge** — wide dancefloor energy as duo & `~15` clubgoers bounce together under blazing ceiling grid |
| **#47** | `1:46.125 – 1:48.125` | Bar 54 (4b) | `48f` | *"Mil-te hain jab"* **[BASS DROPOUT + `1:47.50` DRUM FILL]** → Rap 2 | No | **NEW Start + End** (`kf_47_start`/`end`) | **Strobe-Kill Transition to Stark Rap Lighting** — lights drop to moody amber-gold/cyan as Aryan steps forward adjusting his amber sunglasses/bomber collar into Rap Verse 2 |

*(Chorus 2B Frame Check: `48 + 48 + 48 + 24 + 24 + 48 + 48 + 48 + 48 = 384 frames` / `16.000s` exact. Total New Flow Credits: `14` videos × `3` cr = `42` credits — 6 in Chorus 2A + 8 in Chorus 2B.)*

---

## Chorus 2A Shot Prompts (Step 4 Keyframes & Step 5 Animations)

### Shot #34B — Dirty DJ-Booth Foreground Dancefloor Explosion
* **Target File:** `shot_34.mp4` • **Timeline:** `1:16.625 – 1:18.125` (`36f` @ `1.0×`–`1.1×`)
* **Mode:** Start Frame Only (`kf_34_start_v2`, refreshed `1K`-gated) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_34_start_v2`):**
> `35mm slightly high-angle medium two-shot framed just over the near edge of an upscale nightclub DJ booth looking past out-of-focus glowing mixer knobs in the lower foreground edge onto the dancefloor clearing close ahead: @char_aryan (left-center waist-up with crisp facial detail, open black satin bomber jacket with gold sleeve embroidery, silver chains, and tinted amber sunglasses) and @char_zoya (right-center waist-up with crisp facial detail, sparkling purple sequined corset top, silver hoops, and stacked silver bangles) bounce energetically side-by-side in the close midground surrounded by ~15 loosely spaced silhouetted clubgoers with raised hands, blinding cyan and electric magenta laser fans blasting from overhead LED ceiling grids.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Punchy handheld camera surge gliding slightly forward over the blurred glowing DJ mixer in the foreground at explosive 120 BPM club tempo: out on the hazy dancefloor clearing, the man and the woman bounce energetically to the drop with arms raised in sync with about fifteen surrounding silhouettes as blinding cyan and electric magenta strobes flash overhead.`

---

### Shot #35 — Diagonal Stride Lip-Sync (*"Doori na tu rakh"*)
* **Target File:** `shot_35.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `1:18.125 – 1:20.125` (`48f`, syllable-sync via FFmpeg `setpts` + `-an`)
* **Mode:** Start Frame Only (`kf_35_start_v2`, refreshed `1K`-gated) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_35_start_v2`):**
> `50mm eye-level chest-up dynamic tracking medium close-up inside an intimate upscale lounge-club dancefloor bathed in swirling cyan and magenta fog (faces large and razor-sharp): caught mid-stride walking diagonally forward, @char_zoya (left-center, exact canonical face, sparkling purple sequined corset top, silver hoop earrings, and stacked silver bangles, wavy dark hair flowing) holds @char_aryan's black satin bomber lapel playfully as she pulls him along with sparkling eyes and lips slightly parted mid-song; tight beside her on the right-center, @char_aryan (gold-embroidered black bomber jacket, silver chains, and tinted amber sunglasses) steps smoothly forward with an amused closed-mouth smirk, ~15 loosely spaced dark club silhouettes and cyan-magenta beams blurred behind them.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Dynamic lateral-reverse tracking glide matching the subjects' diagonal stride at upbeat 120 BPM club tempo: tugging playfully at the man's jacket lapel as they walk briskly forward together through glowing haze, the woman tosses her wavy hair and sings energetically with crisp Hindi dance-pop delivery, her lips clearly enunciating "Doo-ri na tu rakh" while the man steps smoothly beside her with a confident smirk, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #36 — `18mm` Low-Angle Under-Arm Dance Spin
* **Target File:** `shot_36.mp4` • **Timeline:** `1:20.125 – 1:22.125` (`48f`)
* **Mode:** Start + End Frame (`kf_36_start` + `kf_36_end`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_36_start`):**
> `18mm ultra-low-angle (22-degree upward) dynamic wide two-shot inside an intimate upscale lounge-club dancefloor swirling with cyan and hot magenta floor haze: @char_aryan (left, wearing his open black satin bomber jacket with gold sleeve embroidery, silver chains, and tinted amber sunglasses) raises his right arm high holding @char_zoya's hand to spin her smoothly forward—@char_zoya (right, wearing her sparkling purple sequined corset top, flowing black high-waisted trousers, and stacked silver bangles, wavy dark hair flaring outward mid-spin) leans joyfully into the turn looking toward Aryan with zero gaze at the camera, glowing cyan-magenta LED ceiling grid and about fifteen loosely spaced silhouettes sweeping overhead.`

**Step 4 — End Frame (`kf_36_end`) — Ingredients:** `kf_36_start`, `@char_aryan`, `@char_zoya`
> `18mm ultra-low-angle (22-degree upward) wide two-shot orbiting slightly right from the exact same dancefloor, fog, and LED ceiling grid of Start Frame kf_36_start: @char_zoya has completed the graceful under-arm spin landing close at @char_aryan's side facing forward-left with wavy hair settling and a bright laugh toward him while Aryan lowers their joined hands smoothly with a cool closed-mouth smirk, neither looking at the camera as bright cyan and magenta laser beams blaze overhead.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Fluid low-angle orbital gimbal sweep at steady 120 BPM club speed: keeping natural forward-aligned posture without awkward neck twists, the man raises his arm to spin the woman smoothly underneath in a graceful club turn while her wavy hair flares through the glowing cyan and magenta fog, landing close beside him with joyful chemistry.`

---

### Shot #37 — Backlit Rim-Lit Dual Groove (`28mm` Dutch Tilt)
* **Target File:** `shot_37.mp4` • **Timeline:** `1:24.125 – 1:26.125` (`48f`)
* **Mode:** Start + End Frame (`kf_37_start_v2` + `kf_37_end_v2`, refreshed `1K`-gated) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_37_start_v2`):**
> `35mm slightly low-angle oblique waist-up three-quarter two-shot with a 12-degree Dutch tilt inside a smoky upscale lounge-club (crisp, well-lit faces with >=22% frame height): rim-lit cleanly by electric cyan and hot magenta volumetric spotlights without obscuring facial features, @char_aryan (left-center, open black satin bomber jacket with gold sleeve embroidery, silver chains, and tinted amber sunglasses) and @char_zoya (right-center, sparkling purple sequined corset top, silver hoops, and stacked silver bangles) groove side-by-side angled forty-five degrees across the frame with synchronized shoulder drops and one hand lifted each in rhythm, never looking toward the camera, ~15 loosely spaced dark silhouettes in the glowing fog.`

**Step 4 — End Frame (`kf_37_end_v2`) — Ingredients:** `kf_37_start_v2`, `@char_aryan`, `@char_zoya`
> `35mm slightly low-angle oblique waist-up three-quarter two-shot pushed slightly closer and orbited 20 degrees around the exact same duo, Dutch tilt, and cyan-magenta lighting of Start Frame kf_37_start_v2: @char_aryan and @char_zoya have completed their synchronized beat pop smiling energetically toward each other mid-groove with crisp, undistorted canonical faces and zero gaze at the camera.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Energetic oblique tracking push gliding diagonally across the backlit haze at crisp 120 BPM club tempo: the man and the woman hit synchronized shoulder pops and rhythmic hand waves side-by-side angled across the frame without looking at the lens as bright cyan and magenta spotlights flare behind their rim-lit silhouettes.`

---

### Shot #38 — Whip-Arc Two-Shot Lip-Sync (*"Saath mein ab"*)
* **Target File:** `shot_38.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `1:26.125 – 1:28.125` (`48f`, syllable-sync via FFmpeg `setpts` + `-an`)
* **Mode:** Start Frame Only (`kf_38_start_v2`, refreshed `1K`-gated) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_38_start_v2`):**
> `65mm eye-level tight chest-up two-shot inside an intimate upscale lounge-club bathed in vibrant magenta and cyan laser rays (faces large and crisp >=28% frame height): framed asymmetrically off-center, @char_zoya (right-center foreground, exact canonical face, sparkling purple sequined corset top, silver hoops, and stacked silver bangles, wavy dark hair catching hot magenta rim light) leans energetically forward mid-dance with lips slightly parted mid-song and one hand raised toward the rhythm; tight beside her slightly staggered left, @char_aryan (gold-embroidered black bomber jacket, silver chains, and tinted amber sunglasses) bounces to the groove with a cool closed-mouth smirk, glowing cyan-magenta LED ceiling grid and ~15 blurred silhouettes behind them.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Fast 45-degree curved gimbal arc sweeping smoothly left-to-right around the dancing pair at upbeat 120 BPM tempo: bouncing energetically to the heavy beat while the man grooves beside her with sharp head-nods, the woman gestures rhythmically with her raised hand and sings crisply, her lips clearly enunciating "Saath mein ab" as vivid cyan and magenta lasers streak past behind them, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #39 — `60°` Elevated Spotlight Snap (Bass Dropout + *"Yeah!"*)
* **Target File:** `shot_39.mp4` • **Timeline:** `1:30.125 – 1:32.125` (`48f`)
* **Mode:** Start + End Frame (`kf_39_start` + `kf_39_end`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_39_start`):**
> `28mm elevated 60-degree high-angle shot looking diagonally down onto a darkened upscale lounge-club dancefloor where the room strobes have suddenly dropped into a single intense overhead cyan-magenta spotlight cone: caught mid-groove inside the glowing circle of floor fog, @char_aryan (wearing his open black satin bomber jacket with gold sleeve embroidery, silver chains, and tinted amber sunglasses) and @char_zoya (wearing her sparkling purple sequined corset top, black trousers, and wavy dark hair) stand angled forty-five degrees across from each other in crisp rim light, about fifteen darkened silhouettes frozen in shadow around the perimeter.`

**Step 4 — End Frame (`kf_39_end`) — Ingredients:** `kf_39_start`, `@char_aryan`, `@char_zoya`
> `28mm elevated 60-degree high-angle shot punching slightly tighter downward into the exact same single cyan-magenta overhead spotlight cone of Start Frame kf_39_start: @char_aryan snaps one fist upward in a hype accent pose while @char_zoya throws her head slightly back laughing with one arm lifted, intense white-cyan center flare beginning to build inside the swirling floor fog right before the next beat drop.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Crisp high-angle crane drop punching smoothly downward toward the spotlight circle at 120 BPM tempo: inside the isolated overhead beam as room lights dim around them, the man snaps one arm upward in an explosive hype gesture while the woman laughs with lifted arm and swirling mist flares brightly beneath them.`

---

## Chorus 2B Shot Prompts (Step 4 Keyframes & Step 5 Animations)

### Shot #40 — Ultra-Low `20mm` Floor-Up Tracking Push (*"Aaja mere paas"*)
* **Target File:** `shot_40.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `1:32.125 – 1:34.125` (`48f`, syllable-sync via FFmpeg `setpts` + `-an`)
* **Mode:** Start Frame Only (`kf_40_start_v2`, refreshed `1K`-gated) • **Ingredients (Step 4):** `@char_zoya`

**Step 4 — Start Frame (`kf_40_start_v2`):**
> `35mm low-angle (15-degree upward) dynamic waist-up tracking medium close-up inside an intimate upscale lounge-club dancefloor bursting with cyan and electric magenta laser beams (face large and crisp >=28% frame height): framed waist-up above rising neon floor fog, @char_zoya (exact canonical face, wearing her sparkling purple sequined corset top, silver hoops, and stacked silver bangles, wavy dark hair backlit in vibrant cyan) grooves forward mid-step with vibrant eye contact and lips slightly parted mid-song, glowing cyan-magenta LED ceiling grid and ~15 loosely spaced blurred silhouettes fanning behind her.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Fast low-angle reverse tracking glide skimming smoothly above the glowing floor fog at upbeat 120 BPM club tempo: striding forward dynamically on the beat with flowing hair and expressive shoulder bounce, the woman sings crisply with joyful dance-pop energy, her lips clearly enunciating "Aa-jaa me-re paas" as vibrant cyan and magenta ceiling beams blaze overhead, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #41 — Through-Crowd Steadicam Hand-in-Hand Weave
* **Target File:** `shot_41.mp4` • **Timeline:** `1:34.125 – 1:36.125` (`48f`)
* **Mode:** Start + End Frame (`kf_41_start_v2` + `kf_41_end_v2`, refreshed `1K`-gated) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_41_start_v2`):**
> `35mm eye-level waist-up Steadicam follow shot moving alongside @char_aryan and @char_zoya as they weave hand-in-hand through an intimate upscale lounge-club dancefloor (faces sharp >=20% frame height): seen in dynamic three-quarter front-oblique view with zero gaze toward the camera, @char_aryan (right, open black satin bomber jacket with gold sleeve embroidery, silver chains, tinted amber sunglasses) leads @char_zoya (left, sparkling purple sequined corset top, silver hoops, stacked silver bangles, wavy dark hair swinging) forward past blurred dark foreground silhouettes, sweeping cyan and electric magenta laser beams cutting across the smoky room.`

**Step 4 — End Frame (`kf_41_end_v2`) — Ingredients:** `kf_41_start_v2`, `@char_aryan`, `@char_zoya`
> `35mm eye-level waist-up Steadicam follow shot progressed smoothly forward two steps around the exact same duo and club haze of Start Frame kf_41_start_v2: @char_aryan and @char_zoya continue weaving forward hand-in-hand smiling naturally toward the dancefloor ahead with crisp canonical faces and zero gaze toward the camera.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Fluid handheld Steadicam tracking glide weaving briskly alongside the couple through dark foreground silhouettes at 120 BPM club speed: keeping their focus ahead into the glowing dancefloor rather than the lens, the man and the woman glide forward hand-in-hand grooving effortlessly to the beat as sweeping cyan and magenta lasers flash across the haze.`

---

### Shot #42 — Low-Angle Diagonal Arc Lip-Sync (*"Dil mein hai tere"*)
* **Target File:** `shot_42.mp4` • **Enable Google Flow Audio/Dialogue** (adapted from banked `#C1B-S3` design)
* **Timeline:** `1:36.125 – 1:38.125` (`48f`, syllable-sync via FFmpeg `setpts` + `-an`)
* **Mode:** Start Frame Only (`kf_42_start_v2`, refreshed `1K`-gated) • **Ingredients (Step 4):** `@char_zoya`

**Step 4 — Start Frame (`kf_42_start_v2`):**
> `50mm low-angle (12-degree upward) dynamic off-center chest-up medium close-up inside an intimate upscale lounge-club dancefloor bathed in rich cyan and magenta floor fog (face large and crisp >=30% frame height): placed off-center left against soaring diagonal cyan-magenta laser beams and the glowing LED ceiling grid overhead, @char_zoya (exact canonical face, wearing her sparkling purple sequined corset top, silver hoop earrings, and stacked silver bangles, wavy dark hair catching crisp electric cyan rim light) leans playfully mid-groove with lips slightly parted mid-song and one hand resting lightly near her collarbone, ~15 loosely spaced blurred silhouetted clubgoers behind her.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Energetic low-angle diagonal camera arc moving smoothly right-to-left around the dancer at upbeat 120 BPM club tempo: swaying her shoulders and tossing her wavy dark hair through glowing cyan haze, the woman sings with crisp, playful Hindi dance-pop vocal delivery, her lips clearly enunciating the 2-second lyric "Dil mein hai te-re" as sweeping cyan and magenta laser beams flash overhead, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #43A — `100mm` Macro Silver Chains & Sequins Bass Hit (3-Hit Bank)
* **Target File:** `shot_43.mp4` • **Timeline:** `1:38.125 – 1:39.125` (`24f`, banks 2 extra `24f` hits for Rap 2 / Final Chorus 3)
* **Mode:** Start Frame Only (`kf_43_start`) • **Ingredients (Step 4):** `@char_aryan`

**Step 4 — Start Frame (`kf_43_start`):**
> `100mm extreme macro close-up tight on @char_aryan's chest and collar inside a dark neon nightclub: razor-sharp shallow depth of field focused on polished layered silver chain necklaces glinting against his black t-shirt and open black satin bomber jacket collar with intricate gold embroidery, electric cyan and hot magenta club strobes reflecting crisply off the metallic links against dark hazy bokeh.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Punchy macro snap-push gliding tightly across the layered silver chain necklaces and gold bomber collar at heavy 120 BPM club tempo: the metallic chains swing and bounce rhythmically with every chest bass hit as vivid electric cyan and hot magenta strobes flare brightly across the dark background.`

---

### Shot #44 — Dirty Bar-Rail Cocktail Rack Lateral Slide
* **Target File:** `shot_44.mp4` • **Timeline:** `1:40.125 – 1:42.125` (`48f`)
* **Mode:** Start + End Frame (`kf_44_start_v2` + `kf_44_end_v2`, refreshed `1K`-gated) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_44_start_v2`):**
> `65mm eye-level tight waist/chest-up lateral tracking two-shot shooting past soft out-of-focus glowing electric cyan and hot magenta cocktails at the very bottom edge of a dark glossy bar rail (faces crisp >=24% frame height): in sharp midground focus, @char_aryan (right-center, open black satin bomber jacket with gold sleeve embroidery, silver chains, and tinted amber sunglasses) and @char_zoya (left-center, sparkling purple sequined corset top, silver hoops, and stacked silver bangles) dance playfully together facing each other mid-laugh with zero gaze at the camera, ~15 blurred silhouetted clubgoers under the cyan-magenta LED ceiling grid.`

**Step 4 — End Frame (`kf_44_end_v2`) — Ingredients:** `kf_44_start_v2`, `@char_aryan`, `@char_zoya`
> `65mm eye-level tight waist/chest-up lateral tracking two-shot slid smoothly 30 degrees right past the blurred glowing cocktails of Start Frame kf_44_start_v2: @char_aryan and @char_zoya continue dancing face-to-face laughing naturally with crisp, undistorted canonical faces and zero gaze at the camera.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Silky lateral slider glide drifting smoothly right past the blurred glowing cocktails in the foreground at upbeat 120 BPM club tempo: out across the hazy floor, the man and the woman groove effortlessly face-to-face laughing and swaying to the beat without looking at the camera as sweeping neon beams shimmer across the bar glass.`

---

### Shot #45 — Fast `90°` Circular Orbit — Duo Shoulder-Bump & High-Five
* **Target File:** `shot_45.mp4` • **Timeline:** `1:42.125 – 1:44.125` (`48f`)
* **Mode:** Start + End Frame (`kf_45_start` + `kf_45_end`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_45_start`):**
> `24mm slightly low-angle wide-medium two-shot inside an intimate upscale lounge-club dancefloor swirling with electric cyan and magenta floor mist: @char_aryan (left, open black satin bomber jacket with gold sleeve embroidery, silver chains, and tinted amber sunglasses) and @char_zoya (right, sparkling purple sequined corset top, black trousers, stacked silver bangles, wavy dark hair) groove energetically side-by-side winding up for a celebratory mid-dance high-five—both looking toward each other with infectious grins, zero gaze at the camera, about fifteen loosely spaced silhouettes dancing under the blazing LED ceiling grid.`

**Step 4 — End Frame (`kf_45_end`) — Ingredients:** `kf_45_start`, `@char_aryan`, `@char_zoya`
> `24mm slightly low-angle wide-medium two-shot orbited 90 degrees clockwise around the exact same dancefloor, fog, and club lighting of Start Frame kf_45_start: caught right at the joyful contact of their celebratory high-five and playful shoulder-bump, @char_aryan and @char_zoya laugh mid-groove looking at each other with zero gaze at the camera while cyan and magenta laser beams explode across the hazy room behind them.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Fast, exhilarating 90-degree orbital gimbal arc sweeping clockwise around the celebrating duo at steady 120 BPM club speed: keeping natural forward-facing motion, the man and the woman snap their raised palms together in a crisp beat-synced high-five and playful shoulder-bump while laughing together as blazing cyan and magenta beams spin around them.`

---

### Shot #46 — Elevated `40°` Strobe Crowd Surge
* **Target File:** `shot_46.mp4` • **Timeline:** `1:44.125 – 1:46.125` (`48f`)
* **Mode:** Start Frame Only (`kf_46_start`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_46_start`):**
> `24mm elevated 40-degree downward wide shot looking across an intimate upscale lounge-club dancefloor at full chorus peak: center floor beneath a blazing cyan-magenta LED ceiling grid, @char_aryan (in his open black satin bomber jacket with gold sleeve embroidery and tinted amber sunglasses) and @char_zoya (in her sparkling purple sequined corset top and wavy dark hair) dance with arms thrown high alongside about fifteen loosely spaced silhouetted clubgoers jumping in sync amidst thick swirling cyan and electric magenta fog.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Dynamic elevated crane swoop gliding smoothly forward and downward into the pulsing dancefloor at peak 120 BPM tempo: the man, the woman, and about fifteen surrounding silhouetted clubgoers jump and pump their hands together to the heavy chorus beat as blazing white, cyan, and magenta ceiling grids strobe brightly overhead.`

---

### Shot #47 — Bass-Dropout Strobe-Kill Transition into Rap Verse 2 (`1:46.125 – 1:48.125`)
* **Target File:** `shot_47.mp4` • **Timeline:** `1:46.125 – 1:48.125` (`48f`, landing on `1:47.50` drum fill into `1:48.125` *"Style tera killer..."*)
* **Mode:** Start + End Frame (`kf_47_start` + `kf_47_end`) • **Ingredients (Step 4):** `@char_aryan`

**Step 4 — Start Frame (`kf_47_start`):**
> `35mm eye-level medium shot inside an intimate upscale lounge-club as the bright party strobes snap down into moody dark shadow: @char_aryan (wearing his open black satin bomber jacket with intricate gold sleeve embroidery, black t-shirt, layered silver chains, and tinted amber sunglasses) steps forward from the fading cyan haze into a stark overhead warm amber-gold and electric cyan spotlight column, chin slightly dipped as one hand reaches smoothly up to adjust his bomber collar, about fifteen darkened silhouettes fading into deep background shadow.`

**Step 4 — End Frame (`kf_47_end`) — Ingredients:** `kf_47_start`, `@char_aryan`
> `35mm low-angle (12-degree upward) sharp medium close-up pushing smoothly closer from the exact dark club haze and stark amber-gold/cyan spotlight column of Start Frame kf_47_start: @char_aryan has stepped crisply into foreground prominence with his hand dropping off his collar, looking squarely forward with cool, razor-sharp rap confidence behind his tinted amber sunglasses right as the stark cyan rim light flares behind his shoulders.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Sleek, controlled gimbal push-in at exact 120 BPM tempo as bright club strobes cut to stark moody spotlighting: stepping smoothly forward out of the dark haze, the man adjusts his gold-embroidered jacket collar with effortless swagger and locks onto the camera with a cool closed-mouth smirk ready to drop his next verse.`
