#!/usr/bin/env bash
set -euo pipefail

SRC="/Users/ayadav/dev/mv-aaja-mere-pass/Neon_Bawaal_Official_AI_Music_Video_720p.mp4"
OUT_DIR="/Users/ayadav/dev/mv-aaja-mere-pass/shorts"
TMP_DIR="/Users/ayadav/.gemini/antigravity/brain/01093c69-632c-49cc-8f0e-b6899da69d9b/scratch/shorts_tmp"

rm -rf "$TMP_DIR"
mkdir -p "$OUT_DIR" "$TMP_DIR"

RENDER_BIN="$TMP_DIR/render_caption"
cat > "$TMP_DIR/render_caption.swift" << 'SWIFT_EOF'
import Foundation
import AppKit
import CoreGraphics

// Usage: render_caption <out.png> <top_hook> <lyric_line1> <lyric_line2> <cta_text> <accent_hex>
let args = CommandLine.arguments
if args.count < 7 {
    fputs("Usage: render_caption out.png top lyric1 lyric2 cta accent\n", stderr)
    exit(1)
}
let outPath = args[1]
let topHook = args[2]
let lyric1 = args[3]
let lyric2 = args[4]
let ctaText = args[5]
let accentHex = args[6]

let width = 720
let height = 1280

func colorFromHex(_ hex: String, alpha: CGFloat = 1.0) -> NSColor {
    let clean = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
    var val: UInt64 = 0
    Scanner(string: clean).scanHexInt64(&val)
    let r = CGFloat((val >> 16) & 0xFF) / 255.0
    let g = CGFloat((val >> 8) & 0xFF) / 255.0
    let b = CGFloat(val & 0xFF) / 255.0
    return NSColor(calibratedRed: r, green: g, blue: b, alpha: alpha)
}

guard let rep = NSBitmapImageRep(
    bitmapDataPlanes: nil,
    pixelsWide: width,
    pixelsHigh: height,
    bitsPerSample: 8,
    samplesPerPixel: 4,
    hasAlpha: true,
    isPlanar: false,
    colorSpaceName: .deviceRGB,
    bytesPerRow: width * 4,
    bitsPerPixel: 32
) else {
    exit(2)
}

NSGraphicsContext.saveGraphicsState()
let rawCtx = NSGraphicsContext(bitmapImageRep: rep)!
let cg = rawCtx.cgContext
cg.translateBy(x: 0, y: CGFloat(height))
cg.scaleBy(x: 1, y: -1)
let ctx = NSGraphicsContext(cgContext: cg, flipped: true)
NSGraphicsContext.current = ctx
cg.clear(CGRect(x: 0, y: 0, width: width, height: height))

let accent = colorFromHex(accentHex, alpha: 1.0)

func drawCenteredText(
    _ text: String,
    centerY: CGFloat,
    fontSize: CGFloat,
    fillColor: NSColor,
    strokeColor: NSColor = NSColor(calibratedWhite: 0.0, alpha: 0.92),
    strokeWidth: CGFloat = -6.0,
    maxWidth: CGFloat = 620
) {
    if text.isEmpty { return }
    let font = NSFont(name: "AvenirNext-Heavy", size: fontSize)
        ?? NSFont.systemFont(ofSize: fontSize, weight: .heavy)
    let para = NSMutableParagraphStyle()
    para.alignment = .center

    let shadow = NSShadow()
    shadow.shadowColor = NSColor(calibratedWhite: 0.0, alpha: 0.85)
    shadow.shadowOffset = NSSize(width: 0, height: -3)
    shadow.shadowBlurRadius = 8

    let attrs: [NSAttributedString.Key: Any] = [
        .font: font,
        .foregroundColor: fillColor,
        .strokeColor: strokeColor,
        .strokeWidth: strokeWidth,
        .paragraphStyle: para,
        .shadow: shadow
    ]
    let str = NSAttributedString(string: text, attributes: attrs)
    let bounds = str.boundingRect(with: NSSize(width: maxWidth, height: 300), options: [.usesLineFragmentOrigin])
    let drawRect = CGRect(
        x: (CGFloat(width) - maxWidth) / 2.0,
        y: centerY - bounds.height / 2.0,
        width: maxWidth,
        height: bounds.height + 12
    )
    str.draw(in: drawRect)
}

// 1. Top Hook Pill (safe zone y ~ 195)
if !topHook.isEmpty {
    let font = NSFont(name: "AvenirNext-Bold", size: 28)
        ?? NSFont.systemFont(ofSize: 28, weight: .bold)
    let attrs: [NSAttributedString.Key: Any] = [
        .font: font,
        .foregroundColor: NSColor.white
    ]
    let str = NSAttributedString(string: topHook, attributes: attrs)
    let sz = str.size()
    let padX: CGFloat = 26
    let padY: CGFloat = 12
    let boxW = min(sz.width + padX * 2, 630)
    let boxH = sz.height + padY * 2
    let boxX = (CGFloat(width) - boxW) / 2.0
    let boxY: CGFloat = 178

    let path = NSBezierPath(roundedRect: NSRect(x: boxX, y: boxY, width: boxW, height: boxH), xRadius: boxH / 2, yRadius: boxH / 2)
    NSColor(calibratedRed: 0.04, green: 0.03, blue: 0.09, alpha: 0.78).setFill()
    path.fill()
    accent.withAlphaComponent(0.9).setStroke()
    path.lineWidth = 2.5
    path.stroke()

    let textRect = CGRect(x: boxX + (boxW - sz.width) / 2.0, y: boxY + padY - 1, width: sz.width + 4, height: sz.height + 4)
    str.draw(in: textRect)
}

// 2. Kinetic Lyric Lines (safe zone y ~ 825 - 915, clear of right icons & bottom UI)
if !lyric1.isEmpty && !lyric2.isEmpty {
    drawCenteredText(lyric1, centerY: 828, fontSize: 44, fillColor: NSColor.white, maxWidth: 590)
    drawCenteredText(lyric2, centerY: 888, fontSize: 48, fillColor: accent, maxWidth: 590)
} else if !lyric1.isEmpty {
    drawCenteredText(lyric1, centerY: 860, fontSize: 52, fillColor: NSColor.white, maxWidth: 590)
}

// 3. Bottom CTA Pill pointing to Related Video (safe zone y ~ 955)
if !ctaText.isEmpty {
    let font = NSFont(name: "AvenirNext-Heavy", size: 25)
        ?? NSFont.systemFont(ofSize: 25, weight: .heavy)
    let attrs: [NSAttributedString.Key: Any] = [
        .font: font,
        .foregroundColor: NSColor(calibratedRed: 0.05, green: 0.04, blue: 0.08, alpha: 1.0)
    ]
    let str = NSAttributedString(string: ctaText, attributes: attrs)
    let sz = str.size()
    let padX: CGFloat = 22
    let padY: CGFloat = 9
    let boxW = sz.width + padX * 2
    let boxH = sz.height + padY * 2
    let boxX = (CGFloat(width) - boxW) / 2.0
    let boxY: CGFloat = 948

    let path = NSBezierPath(roundedRect: NSRect(x: boxX, y: boxY, width: boxW, height: boxH), xRadius: boxH / 2, yRadius: boxH / 2)
    accent.withAlphaComponent(0.95).setFill()
    path.fill()

    let textRect = CGRect(x: boxX + padX, y: boxY + padY - 1, width: sz.width + 4, height: sz.height + 4)
    str.draw(in: textRect)
}

NSGraphicsContext.restoreGraphicsState()

if let pngData = rep.representation(using: .png, properties: [:]) {
    try? pngData.write(to: URL(fileURLWithPath: outPath))
}
SWIFT_EOF

swiftc -O "$TMP_DIR/render_caption.swift" -o "$RENDER_BIN"

build_short() {
  local name="$1"
  local start_f="$2"
  local total_f="$3"
  local cuts_spec="$4"
  local overlays_spec="$5"

  local concat_list="$TMP_DIR/${name}_concat.txt"
  > "$concat_list"

  local cur_f="$start_f"
  local idx=0
  IFS=';' read -ra CUTS <<< "$cuts_spec"
  for item in "${CUTS[@]}"; do
    IFS=':' read -r dur_f crop_x <<< "$item"
    local t_start
    t_start=$(python3 -c "print(f'{${cur_f}/24.0:.6f}')")
    local seg_out="$TMP_DIR/${name}_${idx}.mp4"
    ffmpeg -y -hide_banner -loglevel error \
      -ss "$t_start" -i "$SRC" \
      -frames:v "$dur_f" \
      -vf "crop=405:720:${crop_x}:0,scale=720:1280:flags=lanczos" \
      -r 24 -c:v libx264 -crf 17 -preset fast -pix_fmt yuv420p -an \
      "$seg_out"
    echo "file '$seg_out'" >> "$concat_list"
    cur_f=$((cur_f + dur_f))
    idx=$((idx + 1))
  done

  local raw_vid="$TMP_DIR/${name}_raw.mp4"
  ffmpeg -y -hide_banner -loglevel error -f concat -safe 0 -i "$concat_list" -c copy "$raw_vid"

  local a_start dur_s fade_out_st
  a_start=$(python3 -c "print(f'{${start_f}/24.0:.6f}')")
  dur_s=$(python3 -c "print(f'{${total_f}/24.0:.6f}')")
  fade_out_st=$(python3 -c "print(f'{${total_f}/24.0 - 0.12:.6f}')")

  local cap_vid="$raw_vid"
  if [[ -n "$overlays_spec" ]]; then
    local ff_inputs=(-i "$raw_vid")
    local filter_complex=""
    local prev_label="[0:v]"
    local o_idx=1
    IFS=';' read -ra OVERLAYS <<< "$overlays_spec"
    for ov in "${OVERLAYS[@]}"; do
      IFS='|' read -r t_s t_e top_hook lyr1 lyr2 cta hex <<< "$ov"
      local png_path="$TMP_DIR/${name}_ov_${o_idx}.png"
      "$RENDER_BIN" "$png_path" "$top_hook" "$lyr1" "$lyr2" "$cta" "$hex"
      ff_inputs+=(-loop 1 -t "$dur_s" -i "$png_path")
      local next_label="[v${o_idx}]"
      filter_complex+="${prev_label}[${o_idx}:v]overlay=0:0:enable='between(t,${t_s},${t_e})'${next_label};"
      prev_label="$next_label"
      o_idx=$((o_idx + 1))
    done
    filter_complex="${filter_complex%;}"
    cap_vid="$TMP_DIR/${name}_captioned.mp4"
    ffmpeg -y -hide_banner -loglevel error \
      "${ff_inputs[@]}" \
      -filter_complex "$filter_complex" \
      -map "$prev_label" \
      -r 24 -c:v libx264 -crf 17 -preset fast -pix_fmt yuv420p -an \
      "$cap_vid"
  fi

  local final_out="$OUT_DIR/${name}.mp4"
  ffmpeg -y -hide_banner -loglevel error \
    -i "$cap_vid" \
    -ss "$a_start" -t "$dur_s" -i "$SRC" \
    -map 0:v:0 -map 1:a:0 \
    -c:v copy \
    -af "afade=t=in:st=0:d=0.04,afade=t=out:st=${fade_out_st}:d=0.12" \
    -c:a aac -b:a 256k -movflags +faststart -shortest \
    "$final_out"
  echo "Built $final_out"
}

# Short 1: Chorus 1B — Aaja Mere Paas (0:32.125 - 0:48.125 | 384f / 16.00s)
build_short "Short1_Aaja_Mere_Paas_Neon_Bawaal_9x16" 771 384 \
  "48:670;48:437;36:500;48:437;36:437;36:615;36:360;48:437;48:437" \
  "0.00|1.98|120 BPM AI HINDI CLUB DROP|AAJA MERE PAAS|||FFD447;2.00|3.98|120 BPM AI HINDI CLUB DROP|DOORI NA TU RAKH|||00F0FF;4.00|5.48|ARYAN & ZOYA  •  NEON BAWAAL|DIL MEIN HAI TERE|||FF4FD8;5.50|7.48|ARYAN & ZOYA  •  NEON BAWAAL|MERA HI HAQ|||FFD447;7.50|8.98|ARYAN & ZOYA  •  NEON BAWAAL|NACH LE TU...|||00F0FF;9.00|11.98|ARYAN & ZOYA  •  NEON BAWAAL|MERE SAATH MEIN AB|||FF4FD8;12.00|13.98|NEON BAWAAL  •  a3Y|BEAT PE HUM DONO|||FFD447;14.00|16.00|NEON BAWAAL  •  a3Y|MILTE HAIN JAB||FULL 2:55 MV ↓|00F0FF"

# Short 2: Bridge & Title Drop — Is Club Mein Hamara Hi Bawaal Hai (2:02.125 - 2:18.125 | 384f / 16.00s)
build_short "Short2_Is_Club_Mein_Bawaal_9x16" 2931 384 \
  "48:240;48:490;48:510;48:437;24:437;24:437;48:437;48:510;48:437" \
  "0.00|3.43|WAIT FOR THE DROP AT 0:12|AB TO BAS TERA...|||FFD447;3.45|7.73|WAIT FOR THE DROP AT 0:12|HI KHAYAAL HAI...|||00F0FF;7.75|11.93|CLUB KA BAWAAL DROP|IS CLUB MEIN HAMARA|...HI...||FF4FD8;11.95|14.18|CLUB KA BAWAAL DROP|...BAWAAL HAI!|||FFD447;14.20|16.00|NEON BAWAAL  •  a3Y|NEON BAWAAL||FULL 2:55 MV ↓|00F0FF"

# Short 3: Dance Break + Outro Cold Tag (2:34.125 - 2:53.125 | 456f / 19.00s)
build_short "Short3_Hum_Dono_Huh_Neon_Bawaal_9x16" 3699 456 \
  "24:437;24:437;24:220;24:437;48:437;24:460;168:437;48:437;72:437" \
  "0.00|3.98|WAIT FOR THE ENDING AT 0:15|HEY! HEY!|HEY! HEY!||FFD447;4.00|7.98|WAIT FOR THE ENDING AT 0:15|ROOFTOP FINALE|HEY! HEY!||00F0FF;8.00|11.98|ARYAN & ZOYA  •  NEON BAWAAL|BEAT PE HUM DONO|MILTE HAIN JAB||FF4FD8;12.00|15.03|WAIT FOR IT...|AAJA MERE PAAS|DOORI NA TU RAKH||FFD447;15.05|16.33|WAIT FOR IT...|\"HUM DONO.\"||FULL 2:55 MV ↓|FFD447;16.35|19.00|ARYAN & ZOYA|\"HUH?\"||FULL 2:55 MV ↓|FF4FD8"

# Short 4: Rap Verse 2 Marble Bar -> Bridge Title Drop (1:48.125 - 2:18.125 | 720f / 30.00s)
build_short "Short4_Style_Killer_To_Bawaal_9x16" 2595 720 \
  "48:640;48:437;48:220;48:400;48:380;24:437;24:437;48:560;48:240;48:490;48:510;48:437;24:437;24:437;48:437;48:510;48:437" \
  "0.00|1.98|HINDI CLUB RAP  •  120 BPM|STYLE TERA KILLER|MOVE TERI TIGHT||FFD447;2.00|3.98|HINDI CLUB RAP  •  120 BPM|SAATH MEIN TERE|FEELIN' ALL-RIGHT||00F0FF;4.00|5.98|HINDI CLUB RAP  •  120 BPM|BOL NA MUJHSE|WHY SO SHY?||FF4FD8;6.00|7.98|HINDI CLUB RAP  •  120 BPM|DEKH MERI AANKHON MEIN|LET'S GO HIGH||FFD447;8.00|9.98|ARYAN & ZOYA  •  a3Y|BABY, VIBE HAI SET|DRIP HAI SET||FF4FD8;10.00|11.98|ARYAN & ZOYA  •  a3Y|HA! HEY!|DRIP HAI SET...||00F0FF;12.00|13.98|ARYAN & ZOYA  •  a3Y|TERE BINA LIFE|MERI EMPTY NET||FFD447;14.00|17.43|NOW WAIT FOR THE TITLE DROP|AB TO BAS TERA...|||FFD447;17.45|21.73|NOW WAIT FOR THE TITLE DROP|HI KHAYAAL HAI...|||00F0FF;21.75|25.93|CLUB KA BAWAAL DROP|IS CLUB MEIN HAMARA|...HI...||FF4FD8;25.95|28.18|CLUB KA BAWAAL DROP|...BAWAAL HAI!|||FFD447;28.20|30.00|NEON BAWAAL  •  a3Y|NEON BAWAAL||FULL 2:55 MV ↓|00F0FF"

rm -rf "$TMP_DIR"
ls -lh "$OUT_DIR"
