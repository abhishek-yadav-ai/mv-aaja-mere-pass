# Club Ka Bwaal — Bridge & Title Drop (`2:02.125 – 2:18.125`) Production Prompts & Trim Sheet

* **Tempo & Grid:** `120.00 BPM` • `24 fps` (`1 beat` = `0.50s` / `12f` | `2 beats` = `1.00s` / `24f` | `4 beats` = `2.00s` / `48f` | `6 beats` = `3.00s` / `72f`)
* **Total Bridge Runtime:** `16.000s` (`8 bars` / `32 beats` = **`384 frames`** @ `24 fps`, stitched onto `act1_6_rough_cut.mp4` `2931f` → **`3315 frames`** / `138.125s` = `2:18.125`)
* **Verified Bar-to-Lyric Audio Map (`Club_Ka_Bwaal.mp3`, `2:02.125 – 2:18.125`):**
  * **Bar 62 (`2:02.125 – 2:04.125`, `48f`):** *"Ab to bas te-ra..."* (melodic male lead vocal over stripped-back groove)
  * **Bar 63 (`2:04.125 – 2:06.125`, `48f`):** Dramatic beat pause + *"Yeah..."* adlib (`2:04.125–2:05.35`) → *"...hi..."* pickup (`2:05.50–2:06.125`)
  * **Bar 64 (`2:06.125 – 2:08.125`, `48f`):** *"...kha-yaal hai..."* (soaring sustained male melody)
  * **Bar 65 (`2:08.125 – 2:10.125`, `48f`):** Beat breath (`2:08.125–2:09.00`) → filtered kick swell (`2:09.00–2:09.75`) → *"Is..."* pickup (`2:09.80–2:10.125`)
  * **Bar 66 (`2:10.125 – 2:12.125`, `48f`):** **[FULL DRUM & SYNTH IMPACT]** *"...club mein ha-ma-ra..."* (male lead + female harmony lift)
  * **Bar 67 (`2:12.125 – 2:14.125`, `48f`):** *"...hi..."* (anthemic harmonic sustain into title drop)
  * **Bar 68 (`2:14.125 – 2:16.125`, `48f`):** **[TITLE DROP]** *"...bwaal hai!"* (explosive hook peak)
  * **Bar 69 (`2:16.125 – 2:18.125`, `48f`):** Bass dropout (`2:16.125–2:16.65`) → vocal chop + rapid snare roll (`2:16.65–2:18.125`) launching into Final Chorus 3 (`2:18.125`)
* **Environment & Lighting Arc (Anti-Repetition):** Continues smoothly out of Rap 2 (`#54` VIP velvet booth) through a **Private Smoked-Glass Mezzanine Balcony** (deep sapphire-indigo + honey-amber rail light), a **Backlit Alabaster & Smoked-Bronze Landing** (ruby-crimson + warm gold), a **Ribbed Dark Architectural Wall** (split gold + deep cobalt chiaroscuro), and a **Crimson Threshold Archway** (`16mm` floor mist) before Aryan & Zoya make their motivated re-entry onto the main floor in banked **`shot_c1b_4_15ad0386.mp4` (`72f`)**, then surge through a **Crimson & Stark White Spotlight Halo**, a **Gold & Ruby Prism Stage Backdrop** for the *"bwaal hai!"* title drop, and **`@loc_void_lasers` Stark White & Gold Strobe Void** into Final Chorus 3.
* **Native Singing Lip-Sync (3 Hero Cuts):** Shots `#55`, `#57`, and `#61` enable Google Flow audio (`Settings` → `"Return silent videos toggle"` OFF), use `"lips slightly parted mid-song"` in Step 4, include phonetic Hindi spacing + `"clean borderless cinema frame with no subtitles, no captions, and no on-screen text"` in Step 5, and are syllable-synced via FFmpeg `setpts` time-warping (with Flow audio muted `-an`).
* **Continuity & Pipeline Rules:** `@loc_club_crowded` omitted throughout; **Aryan keeps his tinted amber sunglasses ON** across all shots; **zero `@` tags** in all Step 5 prompts; **zero character body turns**; **zero consecutive centered MCU camera stares**; rename Step 4 keyframes to `kf_<shot_id>_start` / `kf_<shot_id>_end` and Step 5 videos to `shot_<shot_id>`. Inspect **every `0`-credit keyframe at full `1K` resolution** for strict `@char_aryan` / `@char_zoya` likeness and face sharpness before generating any `360p` video.

---

## Master Beat Grid & Trim Sheet (`384 Frames` Exact)

| Shot | Timeline | Bar / Beats | Frames | Lyric / Audio Cue | Lip-Sync? | Flow Mode / Source | Environment, Lighting & Camera Grammar |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **#55** | `2:02.125 – 2:04.125` | Bar 62 (4b) | `48f` | *"Ab to bas te-ra..."* | **YES (Vocal #1)** | **NEW Start Only** (`kf_55_start`) | **VIP Smoked-Glass Mezzanine Balcony** — `50mm` oblique left-third glide in deep sapphire-indigo & honey-amber rail light as Aryan leans by the smoked-glass railing singing softly |
| **#56** | `2:04.125 – 2:06.125` | Bar 63 (4b) | `48f` | *[Breath pause]* *"Yeah... hi..."* | No | **NEW Start + End** (`kf_56_start`/`end`) | **Alabaster & Smoked-Bronze Lounge Landing** — `35mm` `60°` sweeping arc in ruby-crimson & warm gold chiaroscuro as Zoya glides past brushing hair off her shoulder (`zero camera stare`) |
| **#57** | `2:06.125 – 2:08.125` | Bar 64 (4b) | `48f` | *"...kha-yaal hai..."* | **YES (Vocal #2)** | **NEW Start Only** (`kf_57_start`) | **Ribbed Architectural Wall Chiaroscuro** — `85mm` 3/4 off-center right-third close-medium in split warm gold & deep cobalt shadow as Aryan sustains the melodic line |
| **#58** | `2:08.125 – 2:09.125` | Bar 65 b1–2 (2b) | `24f` | *[Beat breath & kick swell]* | No | **NEW Start Only** (`kf_58_start`) | **Crimson-Backlit Club Threshold** — `16mm` extreme low-angle floor-level close-up on Aryan's boots & Zoya's trousers striding through glowing crimson floor mist toward twin white beams |
| **#59** | `2:09.125 – 2:12.125` | Bar 65 b3–4 + Bar 66 (6b) | `72f` | *"Is... club mein ha-ma-ra..."* | No | **Banked `shot_c1b_4_15ad0386.mp4`** (`00:00:00.00 @ 1.0×`, `0` cr) | **Motivated Main-Floor Re-Entry** — Full `72f` (`3.00s`) calm, confident duo walk forward side-by-side out into the club mist right as the full beat slams at `2:10.125` |
| **#60** | `2:12.125 – 2:14.125` | Bar 67 (4b) | `48f` | *"...hi..."* *(harmonic swell)* | No | **NEW Start + End** (`kf_60_start`/`end`) | **Crimson & Stark White Spotlight Halo** — `24mm` sweeping `90°` dynamic orbital whip-arc around the duo (no LED ceiling grid) as energy surges toward the title drop |
| **#61** | `2:14.125 – 2:16.125` | Bar 68 (4b) | `48f` | **[TITLE DROP]** *"...bwaal hai!"* | **YES (Vocal #3)** | **NEW Start Only** (`kf_61_start`) | **Gold & Ruby-Crimson Prism Stage Backdrop** — `35mm` low-angle (`15°` up) energetic hero two-shot push-in: Aryan belts *"bwaal hai!"* while Zoya cheers beside him in fiery gold backlight |
| **#62** | `2:16.125 – 2:18.125` | Bar 69 (4b) | `48f` | **[DROPOUT + SNARE ROLL]** → Final Chorus 3 | No | **NEW Start + End** (`kf_62_start`/`end`) | **`@loc_void_lasers` Stark White & Gold Strobe Void** — `50mm` → `18mm` explosive reverse-dolly pullback reveal as twin strobe & laser bursts surge into `2:18.125` |

*(Frame Check: `48 + 48 + 48 + 24 + 72 + 48 + 48 + 48 = 384 frames` / `16.000s` exact. Total New Flow Credits: `7` videos × `3` cr = `21` credits.)*

---

## Shot Prompts (Step 4 Keyframes & Step 5 Animations)

### Shot #55 — VIP Mezzanine Balcony *"Ab to bas tera"* (Lip-Sync #1)
* **Target File:** `shot_55.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `2:02.125 – 2:04.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 62 (*"Ab to bas te-ra..."*)
* **Mode:** Start Frame Only (`kf_55_start`) • **Ingredients (Step 4):** `@char_aryan`

**Step 4 — Start Frame (`kf_55_start`):**
> `50mm eye-level oblique medium close-up on an elevated dark smoked-glass VIP mezzanine balcony overlooking an out-of-focus darkened lounge below, bathed in deep sapphire-indigo shadow and a warm honey-amber architectural light strip along the dark brass railing (no cyan-magenta ceiling grid): framed in the left third angled three-quarters toward the right rather than centered straight at the camera, @char_aryan (wearing his open black satin bomber jacket with intricate gold sleeve embroidery, black t-shirt, layered silver chain necklaces, and tinted amber sunglasses) rests one forearm lightly on the smoked-glass balustrade with an earnest, charismatic expression and lips slightly parted mid-song, warm honey-amber rim light tracing his jawline, sunglasses, and gold sleeve embroidery against soft bokeh lights below.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Silky, unhurried lateral gimbal glide drifting smoothly left-to-right past the smoked-glass mezzanine railing at smooth 120 BPM melodic-bridge tempo: keeping a natural three-quarter posture angled subtly across the frame rather than staring flatly into the lens, the man nods gently with heartfelt confidence and sings with smooth, expressive Hindi pop-club vocal delivery, his lips clearly enunciating "Ab to bas te-ra" as soft sapphire haze and warm amber bokeh drift behind him, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #56 — Backlit Alabaster & Smoked-Bronze Landing (`60°` Arc on Zoya)
* **Target File:** `shot_56.mp4`
* **Timeline:** `2:04.125 – 2:06.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 63 (*[Beat breath + "Yeah... hi..."]*)
* **Mode:** Start + End Frame (`kf_56_start` + `kf_56_end`) • **Ingredients (Step 4):** `@char_zoya`

**Step 4 — Start Frame (`kf_56_start`):**
> `35mm eye-level oblique medium shot inside an upscale backlit alabaster and smoked-bronze lounge stair landing illuminated by rich ruby-crimson and warm gold chiaroscuro glow with deep shadow falloff (no dancefloor ceiling grid): framed in the right third in a graceful forward-facing 3/4 stance, @char_zoya (wearing her sparkling purple sequined corset top, black high-waisted trousers, silver hoop earrings, and stacked silver bangles, wavy dark hair glowing with warm ruby-gold rim light) glides smoothly forward along the bronze balustrade, lifting one bangle-clad hand softly to brush wavy hair back off her shoulder while smiling warmly toward off-camera left with zero gaze at the camera.`

**Step 4 — End Frame (`kf_56_end`) — Ingredients:** `kf_56_start`, `@char_zoya`
> `35mm eye-level oblique medium shot arced 60 degrees smoothly counterclockwise and slightly closer around the exact same backlit alabaster and smoked-bronze lounge stair landing and ruby-crimson warm gold chiaroscuro lighting of Start Frame kf_56_start: @char_zoya now sits framed slightly closer toward center-right with her forward-facing posture unbroken, her hand lowering smoothly from her wavy hair as her radiant closed-mouth smile turns lightly toward off-camera left in warm anticipation with zero gaze toward the camera.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Silky 60-degree curved Steadicam arc gliding smoothly counterclockwise around the backlit alabaster and bronze stair landing at relaxed 120 BPM bridge tempo: keeping smooth forward-facing posture with zero body turn and zero eye contact with the camera, the woman steps gracefully forward, brushes her wavy hair lightly off her shoulder with her silver-bangled hand, and smiles warmly toward off-screen left as ruby-crimson and warm gold reflections drift softly in parallax.`

---

### Shot #57 — Ribbed Chiaroscuro Wall *"Khayal hai"* (Lip-Sync #2)
* **Target File:** `shot_57.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `2:06.125 – 2:08.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 64 (*"...kha-yaal hai..."*)
* **Mode:** Start Frame Only (`kf_57_start`) • **Ingredients (Step 4):** `@char_aryan`

**Step 4 — Start Frame (`kf_57_start`):**
> `85mm telephoto off-center medium close-up set against a sleek, dark fluted architectural bronze-and-steel wall bathed in high-contrast split lighting—a crisp warm golden key light carving one side of the face and a cool deep cobalt-blue rim light tracing the opposite edge against deep velvety shadow (no dancefloor ceiling grid): framed in the right third angled slightly toward the left negative space rather than staring dead-on, @char_aryan (wearing his open black satin bomber jacket with gold sleeve embroidery, black t-shirt, layered silver chain necklaces, and tinted amber sunglasses) tilts his chin slightly upward with soulful charisma and lips slightly parted mid-song, warm gold gleaming off his amber lenses and layered silver chains.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Smooth, controlled telephoto push-glide easing subtly closer from right-to-left through thin atmospheric haze at soulful 120 BPM bridge tempo: holding an engaging off-axis three-quarter angle with natural, confident head motion, the man sustains a soaring melodic Hindi pop vocal phrase with smooth, expressive delivery, his lips clearly enunciating "kha-yaal hai" as warm golden light and cool cobalt edge reflections shimmer across the dark fluted wall behind him, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #58 — `16mm` Crimson Threshold Boots Cutaway (`24f` Kick Swell)
* **Target File:** `shot_58.mp4`
* **Timeline:** `2:08.125 – 2:09.125` (`1.00s` — 2 Beats / `24f`)
* **Cue:** Bar 65 b1–2 (*[1-second beat breath & filtered kick swell]*)
* **Mode:** Start Frame Only (`kf_58_start`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_58_start`):**
> `16mm extreme low-angle floor-level close-up at a dramatic dark architectural club threshold archway: heavy crimson floor mist swirls across gleaming obsidian floor tiles while twin stark white spotlights flare behind dark silhouetted doorway pillars; stepping purposefully forward side-by-side into frame from the lower edge, only the lower legs and stride of @char_aryan (black tailored club trousers and sleek dark leather boots) and @char_zoya (black high-waisted trousers and sleek black heeled boots) are visible moving toward the glowing foreground as the gold embroidery cuff of Aryan's jacket catches crimson rim light.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Punchy low-angle floor-skimming reverse glide sliding rapidly backward across the gleaming obsidian floor tiles at sharp 120 BPM build-up tempo: two pairs of sleek dark boots stride decisively forward side-by-side through billowing crimson floor mist as twin stark white threshold spotlights flare brilliantly behind their silhouettes.`

---

### Shot #59 — Motivated Main-Floor Re-Entry (Banked `shot_c1b_4_15ad0386.mp4` — `0` Credits)
* **Source File:** `shot_c1b_4_15ad0386.mp4` (`00:00:00.00 @ 1.0×` → **`72 frames`** / `3.000s` exact)
* **Timeline:** `2:09.125 – 2:12.125` (`3.00s` — 6 Beats / `72f`)
* **Cue:** Bar 65 b3–4 + Bar 66 (*"Is... club mein ha-ma-ra..."* — full drum/synth impact hits at `2:10.125`)
* **Visual Role:** Calm, commanding duo stride forward side-by-side emerging out onto the main club floor just as the full bridge beat drops.

---

### Shot #60 — Crimson & Stark White Spotlight Halo (`90°` Whip-Arc Build)
* **Target File:** `shot_60.mp4`
* **Timeline:** `2:12.125 – 2:14.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 67 (*"...hi..."* — anthemic harmonic sustain building to title drop)
* **Mode:** Start + End Frame (`kf_60_start` + `kf_60_end`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_60_start`):**
> `24mm dynamic low-angle wide-medium two-shot inside a stark, dramatic dark club arena lit exclusively by a blazing halo of diagonal white spotlights and fiery ruby-crimson rim beams cutting through thin haze with no LED ceiling grid: caught mid-groove in energetic forward-facing motion near center-left, @char_aryan (in his open black satin bomber jacket with gold sleeve embroidery, silver chains, and tinted amber sunglasses) raises one hand rhythmically at chest level with an electric smirk while @char_zoya right beside him (in her sparkling purple sequined corset top, black trousers, silver hoops, and stacked silver bangles) sways dynamically with wavy dark hair flaring in stark white backlight, ~15 loosely spaced dark silhouettes visible in the distant perimeter.`

**Step 4 — End Frame (`kf_60_end`) — Ingredients:** `kf_60_start`, `@char_aryan`, `@char_zoya`
> `24mm dynamic low-angle wide-medium two-shot swept 90 degrees smoothly clockwise around the exact same duo and fiery crimson-and-white spotlight halo lighting of Start Frame kf_60_start (no LED ceiling grid): framed closer from the dynamic right-side 3/4 angle with natural forward-facing posture preserved, @char_zoya now sparkles on the near-left laughing vibrantly toward @char_aryan on the near-right as both surge smoothly forward into the white-and-crimson spotlight beams with zero body twists and zero flat camera stare.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Sweeping 90-degree high-energy orbital gimbal whip-arc curving swiftly clockwise through blazing white and ruby-crimson spotlight beams at surging 120 BPM club tempo: keeping clean forward-facing posture with zero body turns, the man lifts his hand cleanly to the rising beat while the woman grooves joyfully beside him with hair and sequins flashing in stark white rim light, dark silhouettes streaking past in dramatic parallax.`

---

### Shot #61 — Gold & Ruby Prism Title Drop *"Bwaal hai!"* (Lip-Sync #3 Hero)
* **Target File:** `shot_61.mp4` • **Enable Google Flow Audio/Dialogue**
* **Timeline:** `2:14.125 – 2:16.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 68 (**TITLE DROP:** *"...bwaal hai!"*)
* **Mode:** Start Frame Only (`kf_61_start`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`

**Step 4 — Start Frame (`kf_61_start`):**
> `35mm low-angle (15-degree upward) explosive hero two-shot inside a dramatic dark club stage framed against towering blurred golden light columns and fiery ruby-crimson prism streaks with zero LED ceiling grid: commanding the left-center foreground with electric swagger, @char_aryan (wearing his open black satin bomber jacket with gold sleeve embroidery, black t-shirt, layered silver chain necklaces, and tinted amber sunglasses) leans dynamically forward with one hand gesturing triumphantly and lips slightly parted mid-song; tight beside him on the right-center, @char_zoya (in her sparkling purple sequined corset top, silver hoop earrings, and stacked silver bangles) cheers joyfully with one bangled arm raised high and a dazzling, triumphant smile as warm golden hero backlight crowns them both.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Punchy, triumphant low-angle Steadicam push-in surging smoothly forward into the glowing golden and ruby-crimson prism stage lights at explosive 120 BPM anthem tempo: gesturing boldly toward the lens with commanding stage presence while the woman beside him cheers and pumps her silver-bangled fist in celebration, the man belts out the hook's title climax with huge charisma, his lips clearly enunciating "bwaal hai!" as fiery gold and crimson light flares behind them, clean borderless cinema frame with no subtitles, no captions, and no on-screen text.`

---

### Shot #62 — `@loc_void_lasers` Snare-Roll Burst Pullback into Final Chorus 3
* **Target File:** `shot_62.mp4`
* **Timeline:** `2:16.125 – 2:18.125` (`2.00s` — 4 Beats / `48f`)
* **Cue:** Bar 69 (**Bass Dropout `2:16.125–2:16.65` + Snare Roll Riser `2:16.65–2:18.125`** → Final Chorus 3 `2:18.125`)
* **Mode:** Start + End Frame (`kf_62_start` + `kf_62_end`) • **Ingredients (Step 4):** `@char_aryan`, `@char_zoya`, `@loc_void_lasers`

**Step 4 — Start Frame (`kf_62_start`):**
> `50mm eye-level crisp two-shot inside @loc_void_lasers bathed in razor-sharp stark white and warm electric-gold laser planes slicing cleanly across pure black haze: standing close side-by-side at center frame, @char_aryan (wearing his open black satin bomber jacket with gold sleeve embroidery, silver chains, and tinted amber sunglasses) holds a cool, fierce smirk snapping his fingers upward at chest height while @char_zoya (wearing her sparkling purple sequined corset top, silver hoops, and stacked silver bangles) locks into a sharp beat-ready stance beside him with both eyes fierce and radiant under stark white laser rim light.`

**Step 4 — End Frame (`kf_62_end`) — Ingredients:** `kf_62_start`, `@char_aryan`, `@char_zoya`, `@loc_void_lasers`
> `18mm ultra-wide low-angle dramatic reverse-pullback reveal inside @loc_void_lasers erupting around the exact same duo of Start Frame kf_62_start: the camera has pulled swiftly far backward as a massive cathedral of crisp white and electric-gold laser beams bursts wide above @char_aryan and @char_zoya standing triumphantly centered in the haze, while ~15 loosely spaced silhouetted clubgoers throw their hands up in the dark perimeter ready for the drop.`

**Step 5 — Video Animation Prompt (Zero `@` Tags):**
> `Accelerating reverse-dolly burst pullback ripping rapidly backward from medium close-up to ultra-wide laser void at electrifying 120 BPM snare-roll tempo: the man snaps his fingers and throws his shoulders into the beat drop stance while the woman beside him lifts her chin in fierce celebration as twin sheets of stark white and electric-gold laser beams erupt wide overhead and silhouetted clubgoers throw their arms up in the dark perimeter.`
