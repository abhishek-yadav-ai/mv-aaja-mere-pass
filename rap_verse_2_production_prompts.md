# Club Ka Bwaal — Rap Verse 2 (`1:48.125 – 2:02.125`) Production Prompts & Trim Sheet

* **Tempo & Grid:** `120.00 BPM` • `24 fps` (`1 beat` = `0.50s` / `12f` | `2 beats` = `1.00s` / `24f` | `4 beats` = `2.00s` / `48f` | `6 beats` = `3.00s` / `72f`)
* **Total Rap Verse 2 Runtime:** `14.000s` (`7 bars` / `28 beats` = **`336 frames`** @ `24 fps`, stitched onto `act1_5_rough_cut.mp4` `2595f` → **`2931 frames`** / `122.125s`)
* **Environment & Lighting Break (Anti-Repetition):** Completely breaks out of the cyan-magenta LED ceiling grid dancefloor loop. Moves through **`@loc_marble_bar`** (warm backlit amber liquor shelves, polished dark marble counter), a **VIP velvet booth & smoked brass mirror** in warm amber-gold chiaroscuro, and a **sleek dark glass corridor** with warm gold floor strips—bridged with two `24f` banked hits (`shot_43` macro silver chains + `shot_32b` `@loc_void_lasers`).
* **Native Rap Lip-Sync (5 Hero Cuts):** Shots `#48`, `#50`, `#51`, `#52`, and `#54` enable Google Flow audio (`Settings` → `"Return silent videos toggle"` OFF), use `"lips slightly parted mid-rap"` in Step 4, include phonetic syllables + `"clean borderless cinema frame with no subtitles, no captions, and no on-screen text"` in Step 5, and are syllable-synced via FFmpeg `setpts` time-warping (with Flow audio muted `-an`).
* **Continuity & Pipeline Rules:** `@loc_club_crowded` omitted throughout; **Aryan keeps his tinted amber sunglasses ON** across all shots; **zero `@` tags** in all Step 5 prompts; **zero character body turns**; **zero consecutive centered MCU camera stares**; rename Step 4 keyframes to `kf_<shot_id>_start` / `kf_<shot_id>_end` and Step 5 videos to `shot_<shot_id>`. Inspect **every `0`-credit keyframe at full `1K` resolution** for strict `@char_aryan` / `@char_zoya` likeness and face sharpness before generating any `360p` video.

---

## Master Beat Grid & Trim Sheet (`336 Frames` Exact)

| Shot | Timeline | Bar / Beats | Frames | Lyric / Audio Cue | Lip-Sync? | Flow Mode / Source | Environment, Lighting & Camera Grammar |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **#48** | `1:48.125 – 1:50.125` | Bar 55 (4b) | `48f` | *"Style te-ra kil-ler, move te-ri tight"* | **YES (Rap #1)** | **NEW Start Only** (`kf_48_start`) | **`@loc_marble_bar` Warm Amber Chiaroscuro** — `35mm` dirty-foreground lateral slide past amber cocktail glasses as Aryan leans casually on the marble bar edge rapping |
| **#49** | `1:50.125 – 1:52.125` | Bar 56 (4b) | `48f` | *"Saath mein te-re, feel-in' all-right"* | No | **NEW Start + End** (`kf_49_start`/`end`) | **VIP Velvet Booth & Smoked Mirror** — `50mm` oblique `40°` glide: Zoya seated in warm gold/crimson chiaroscuro raises an amber coupe glass laughing toward Aryan (`zero camera-stare`) |
| **#50** | `1:52.125 – 1:54.125` | Bar 57 (4b) | `48f` | *"Bol na mujh-se, why so shy?"* | **YES (Rap #2)** | **NEW Start Only** (`kf_50_start`) | **`@loc_marble_bar` Off-Center `85mm` Telephoto Drift** — Aryan in left third against glowing amber bottle bokeh, teasing smirk & palm-up gesture |
| **#51** | `1:54.125 – 1:56.125` | Bar 58 (4b) | `48f` | *"Dekh me-ri aan-khon mein, let's go high"* *(beat dip `1:55.38`)* | **YES (Rap #3)** | **NEW Start Only** (`kf_51_start`) | **Neon Glass Corridor** — `28mm` low-angle reverse-dolly walk-and-rap in warm gold floor strips + subtle emerald/cyan edge glow; two-finger sunglasses gesture as Zoya walks half a step behind |
| **#52** | `1:56.125 – 1:58.125` | Bar 59 (4b) | `48f` | **[BASS SLAM]** *"Ba-by, vibe hai set, drip hai set"* | **YES (Rap #4)** | **NEW Start Only** (`kf_52_start`) | **`@loc_marble_bar` Dutch-Tilt Duo Groove** — `24mm` curved gimbal push: Aryan pops bomber collar rapping left-center while Zoya leans against the marble counter grooving & adjusting silver bangles |
| **#53A** | `1:58.125 – 1:59.125` | Bar 60 b1–2 (2b) | `24f` | *"Ha! Hey!"* *(adlib accent)* | No | **Banked `shot_43_30b89d5f.mp4`** (`00:00:02.00 @ 1.0×`, `0` cr) | `100mm` macro layered silver chain necklaces & gold bomber collar bass bounce (Window 2 of 3) |
| **#53B** | `1:59.125 – 2:00.125` | Bar 60 b3–4 (2b) | `24f` | *"Drip hai set..."* | No | **Banked `shot_32b_e72ac59b.mp4`** (`00:00:02.00 @ 1.0×`, `0` cr) | Aryan `@loc_void_lasers` Dutch-tilt laser pulse (Window 3 of 3) |
| **#54** | `2:00.125 – 2:02.125` | Bar 61 (4b) | `48f` | **[DRUMS PULL BACK]** *"Te-re bi-na life me-ri emp-ty net"* → Bridge (`2:02.125`) | **YES (Rap #5)** | **NEW Start Only** (`kf_54_start`) | **VIP Velvet Booth Chiaroscuro Pullback** — `35mm` smooth reverse pullback angled 3/4 on Aryan rapping softly toward Zoya on the banquette as warm booth lights dim into Bridge |

*(Frame Check: `48 + 48 + 48 + 48 + 48 + 24 + 24 + 48 = 336 frames` / `14.000s` exact. Total New Flow Credits: `6` videos × `3` cr = `18` credits.)*

---

## Shot Prompts (Step 4 Keyframes & Step 5 Animations)

### Shot #48 — `@loc_marble_bar` Lateral Slide Rap Entry (Rap Lip-Sync #1)
* **Target File:** `shot_48.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `1:48.125 – 1:50.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 55 (*"Style te-ra kil-ler, move te-ri tight"*)
* **Mode:** Start Frame Only (`kf_48_start`) • **Ingredients (Step 4):** `@char_aryan`, `@loc_marble_bar`

**Step 4 — Start Frame (`kf_48_start`):**
> `35mm eye-level off-center medium shot inside @loc_marble_bar bathed in rich warm amber-gold backlit bar shelves and deep chiaroscuro shadow: out-of-focus amber crystal decanters and sleek cocktail glasses line the polished dark marble counter in the lower-left foreground for depth, while framed in the right third of the image @char_aryan (wearing his open black satin bomber jacket with intricate gold sleeve embroidery, black t-shirt, layered silver chain necklaces, and tinted amber sunglasses) leans casually with one forearm resting near the marble bar edge, head angled subtly toward the lens with cool swagger and lips slightly parted mid-rap, warm golden backlight rimming his hair and gold embroidery against softly blurred upscale bar bottles.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Smooth, slick eye-level lateral camera slide gliding right-to-left past the blurred amber cocktail glasses on the marble bar counter at upbeat 120 BPM hip-hop tempo: leaning casually on the glossy counter beneath warm amber-gold chiaroscuro rim light, the man nods sharply on the downbeat, flicks one hand stylishly to the rhythm, and raps with crisp 2-second delivery, his lips clearly enunciating "Style te-ra kil-ler, move te-ri tight" as warm golden reflections shimmer across the dark bar shelves behind him, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #49 — VIP Velvet Booth & Smoked Mirror Champagne Toast
* **Target File:** `shot_49.mp4` • **Timeline:** `1:50.125 – 1:52.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 56 (*"Saath mein te-re, feel-in' all-right"*)
* **Mode:** Start + End Frame (`kf_49_start` + `kf_49_end`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_49_start`):**
> `50mm eye-level oblique medium two-shot inside a dim, luxurious VIP velvet lounge booth trimmed with warm smoked brass mirrors and rich amber-gold chiaroscuro sconces with deep shadow falloff (no dancefloor ceiling grid): seated gracefully on a plush dark burgundy-black velvet banquette on the right third, @char_zoya (wearing her sparkling purple sequined corset top, black high-waisted trousers, silver hoop earrings, and stacked silver bangles, wavy dark hair glowing with warm golden rim light) holds a delicate amber coupe cocktail glass lifted lightly in one hand, laughing with a playful closed-mouth grin toward @char_aryan on the left midground (in his open black satin bomber jacket with gold sleeve embroidery, silver chains, and tinted amber sunglasses) who stands leaning slightly over the booth table smiling warmly back at her, neither looking at the camera.`

**Step 4 — End Frame (`kf_49_end`) — Ingredients:** `kf_49_start`, `@char_aryan`, `@char_zoya`
> `50mm eye-level oblique medium two-shot glided 40 degrees smoothly clockwise and closer around the exact same VIP velvet lounge booth, smoked brass mirror reflections, and warm amber-gold chiaroscuro lighting of Start Frame kf_49_start: @char_zoya now sits framed slightly closer on the right raising her amber coupe glass playfully higher with an infectious closed-mouth smile while @char_aryan leans smoothly closer beside the velvet banquette on the left with a relaxed, charmed closed-mouth smirk, both locked in warm chemistry with zero gaze toward the camera.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Silky 40-degree oblique gimbal glide curving smoothly clockwise into the warm amber-lit VIP velvet booth at natural 120 BPM groove speed: keeping natural forward-facing posture with zero body turns, the woman sways playfully to the beat and raises her coupe glass toward the man in a subtle celebratory toast while he leans closer beside the velvet banquette with a relaxed smirk, warm golden mirror reflections drifting softly in parallax.`

---

### Shot #50 — `@loc_marble_bar` Off-Center Telephoto Tease (Rap Lip-Sync #2)
* **Target File:** `shot_50.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `1:52.125 – 1:54.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 57 (*"Bol na mujh-se, why so shy?"*)
* **Mode:** Start Frame Only (`kf_50_start`) • **Ingredients (Step 4):** `@char_aryan`, `@loc_marble_bar`

**Step 4 — Start Frame (`kf_50_start`):**
> `85mm telephoto off-center medium close-up inside @loc_marble_bar lit with moody warm amber-gold chiaroscuro and deep shadow: framed crisply in the left third of the image, @char_aryan (wearing his open black satin bomber jacket with intricate gold sleeve embroidery, black t-shirt, layered silver chain necklaces, and tinted amber sunglasses) tilts his head slightly forward to peer playfully over the top rim of his amber sunglasses with one eyebrow raised and lips slightly parted mid-rap, one hand lifted subtly palm-up near chest height, while warm golden backlit liquor shelf bokeh fills the darkened negative space on the right.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Smooth, controlled lateral telephoto drift easing gently left-to-right through the warm amber-lit bar haze at upbeat 120 BPM hip-hop tempo: peering teasingly over the rim of his amber sunglasses with effortless swagger and a subtle palm-up beat gesture, the man delivers a crisp 2-second rap line straight toward the lens, his lips clearly enunciating "Bol na mujh-se, why so shy?" as rich golden bottle bokeh shimmers softly behind him, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #51 — Neon Glass Corridor Walk-and-Rap (Rap Lip-Sync #3)
* **Target File:** `shot_51.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `1:54.125 – 1:56.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 58 (*"Dekh me-ri aan-khon mein, let's go high"* — snare/beat dip at `1:55.38`)
* **Mode:** Start Frame Only (`kf_51_start`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_51_start`):**
> `28mm slightly low-angle (10-degree upward) dynamic tracking shot inside a sleek, moody modern glass-and-dark-stone nightclub corridor illuminated by warm amber-gold architectural floor strips and a crisp vertical emerald-teal neon edge accent (zero dancefloor ceiling grid): striding smoothly forward down the center-left of the reflective corridor, @char_aryan (wearing his open black satin bomber jacket with gold sleeve embroidery, black t-shirt, layered silver chains, and tinted amber sunglasses) raises two fingers lightly toward the temple of his amber sunglasses with lips slightly parted mid-rap; half a step behind him on the right in shallow depth blur, @char_zoya (in her sparkling purple sequined corset top, black trousers, and stacked silver bangles, wavy dark hair catching warm gold rim light) walks alongside him smiling playfully.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Slick low-angle reverse-dolly Steadicam glide pulling smoothly backward down the reflective dark glass corridor at steady 120 BPM hip-hop tempo: striding confidently forward as the woman walks smoothly half a step behind him, the man taps two fingers lightly near the frame of his amber sunglasses and raps directly into the lens with crisp 2-second delivery, his lips clearly enunciating "Dekh me-ri aan-khon mein, let's go high" as warm amber floor reflections and sleek glass highlights slide past, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #52 — `@loc_marble_bar` Bass-Slam Duo Groove (Rap Lip-Sync #4)
* **Target File:** `shot_52.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `1:56.125 – 1:58.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 59 (**Bass Slam:** *"Ba-by, vibe hai set, drip hai set"*)
* **Mode:** Start Frame Only (`kf_52_start`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`, `@loc_marble_bar`

**Step 4 — Start Frame (`kf_52_start`):**
> `24mm wide-medium shot with a dynamic 12-degree Dutch tilt inside @loc_marble_bar erupting with crisp warm gold and white-amber rim light against deep shadow: framed left-center beside the gleaming dark marble bar rail, @char_aryan (wearing his open black satin bomber jacket with gold sleeve embroidery, black t-shirt, layered silver chain necklaces, and tinted amber sunglasses) pops his jacket collar smoothly with one hand and leans in with fierce rap confidence and lips slightly parted mid-rap; on the right third leaning stylishly with one hip against the marble counter, @char_zoya (in her sparkling purple sequined corset top, black trousers, silver hoops, and stacked silver bangles) grooves energetically to the beat looking toward Aryan with a fierce, amused smirk as she adjusts her silver bangles.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Punchy curved Dutch-tilt gimbal push sweeping smoothly right-to-left along the gleaming marble bar rail at explosive 120 BPM hip-hop tempo: popping his gold-embroidered jacket collar and flicking his wrist on the heavy bass hit, the man raps with charismatic 2-second swagger, his lips clearly enunciating "Ba-by, vibe hai set, drip hai set" while the woman beside him grooves rhythmically against the counter shaking her silver bangles, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #53A & #53B — Banked Adlib Accents (`0` Flow Credits)
* **Shot #53A (`1:58.125 – 1:59.125`, `24f`):** `shot_43_30b89d5f.mp4` (`00:00:02.00 @ 1.0×`, `24f`) — `100mm` macro layered silver chain necklaces & gold bomber collar bass bounce on *"Ha! Hey!"*.
* **Shot #53B (`1:59.125 – 2:00.125`, `24f`):** `shot_32b_e72ac59b.mp4` (`00:00:02.00 @ 1.0×`, `24f`) — Aryan `@loc_void_lasers` Dutch-tilt laser pulse on *"Drip hai set..."* (Window 3 of 3).

---

### Shot #54 — VIP Booth Strip-Back Pullback into Bridge (Rap Lip-Sync #5)
* **Target File:** `shot_54.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `2:00.125 – 2:02.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 61 (**Drums Pull Back:** *"Te-re bi-na life me-ri emp-ty net"* → Bridge `2:02.125` *"Ab to bas tera..."*)
* **Mode:** Start Frame Only (`kf_54_start`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_54_start`):**
> `35mm eye-level intimate 3/4-angled medium two-shot inside the dim, atmospheric VIP velvet lounge booth bathed in soft warm amber-gold chiaroscuro and deep indigo shadow: standing close beside the velvet banquette on the left-center angled slightly toward @char_zoya rather than straight at the camera, @char_aryan (wearing his open black satin bomber jacket with gold sleeve embroidery, black t-shirt, layered silver chains, and tinted amber sunglasses) leans subtly down toward her with relaxed intensity and lips slightly parted mid-rap, while @char_zoya (on the right third in her sparkling purple sequined corset top, silver hoops, and stacked silver bangles, wavy dark hair softly lit in warm amber rim light) watches him quietly with a soft, captivated closed-mouth smile as the background lights dim.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Smooth, cinematic reverse-dolly pullback easing slowly backward out of the warm amber chiaroscuro VIP booth as ambient lights dim gently at relaxed 120 BPM tempo: angled three-quarters toward the woman rather than staring flatly into the lens, the man delivers his stripped-back closing line smoothly with sincere, understated swagger, his lips clearly enunciating "Te-re bi-na life me-ri emp-ty net" while the woman holds a warm, captivated smile beside him, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`
