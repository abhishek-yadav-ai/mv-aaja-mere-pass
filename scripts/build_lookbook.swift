import Foundation
import AppKit
import CoreGraphics

struct LookbookPanel: Decodable {
    let shot_id: String
    let timeline: String
    let meta: String
    let caption: String
    let image_path: String
}

struct LookbookSpec: Decodable {
    let title: String
    let subtitle: String
    let columns: Int?
    let panels: [LookbookPanel]
}

guard CommandLine.arguments.count >= 3 else {
    fputs("Usage: swift build_lookbook.swift <spec.json> <output.jpg>\n", stderr)
    exit(1)
}

let specPath = CommandLine.arguments[1]
let outPath = CommandLine.arguments[2]

let specData = try Data(contentsOf: URL(fileURLWithPath: specPath))
let spec = try JSONDecoder().decode(LookbookSpec.self, from: specData)

let cols = max(1, spec.columns ?? 2)
let rows = Int(ceil(Double(spec.panels.count) / Double(cols)))

let canvasW = 2800
let outerPad = 48
let colGap = 36
let rowGap = 36
let titleBannerH = 112
let panelHeaderH = 48
let panelCaptionH = 74

let cardW = (canvasW - outerPad * 2 - colGap * (cols - 1)) / cols
let imgW = cardW
let imgH = Int(round(Double(imgW) * 9.0 / 16.0))
let cardH = panelHeaderH + imgH + panelCaptionH
let canvasH = outerPad + titleBannerH + rows * cardH + max(0, rows - 1) * rowGap + outerPad

func color(_ hex: UInt32, alpha: CGFloat = 1.0) -> NSColor {
    let r = CGFloat((hex >> 16) & 0xFF) / 255.0
    let g = CGFloat((hex >> 8) & 0xFF) / 255.0
    let b = CGFloat(hex & 0xFF) / 255.0
    return NSColor(calibratedRed: r, green: g, blue: b, alpha: alpha)
}

guard let rep = NSBitmapImageRep(
    bitmapDataPlanes: nil,
    pixelsWide: canvasW,
    pixelsHigh: canvasH,
    bitsPerSample: 8,
    samplesPerPixel: 4,
    hasAlpha: true,
    isPlanar: false,
    colorSpaceName: .deviceRGB,
    bytesPerRow: canvasW * 4,
    bitsPerPixel: 32
) else {
    fputs("Failed to allocate bitmap\n", stderr)
    exit(2)
}

NSGraphicsContext.saveGraphicsState()
let rawCtx = NSGraphicsContext(bitmapImageRep: rep)!
let cg = rawCtx.cgContext
cg.translateBy(x: 0, y: CGFloat(canvasH))
cg.scaleBy(x: 1, y: -1)
NSGraphicsContext.current = NSGraphicsContext(cgContext: cg, flipped: true)

// Canvas background
color(0x0F1218).setFill()
NSBezierPath(rect: NSRect(x: 0, y: 0, width: canvasW, height: canvasH)).fill()

func drawText(_ text: String, in rect: NSRect, font: NSFont, color textColor: NSColor, align: NSTextAlignment = .left) {
    let style = NSMutableParagraphStyle()
    style.alignment = align
    style.lineBreakMode = .byWordWrapping
    let attrs: [NSAttributedString.Key: Any] = [
        .font: font,
        .foregroundColor: textColor,
        .paragraphStyle: style
    ]
    NSAttributedString(string: text, attributes: attrs).draw(in: rect)
}

// Header banner
drawText(
    spec.title,
    in: NSRect(x: outerPad, y: outerPad, width: canvasW - outerPad * 2, height: 48),
    font: NSFont.systemFont(ofSize: 38, weight: .heavy),
    color: color(0xF7F9FC)
)
drawText(
    spec.subtitle,
    in: NSRect(x: outerPad, y: outerPad + 52, width: canvasW - outerPad * 2, height: 34),
    font: NSFont.systemFont(ofSize: 22, weight: .medium),
    color: color(0x9FB0C7)
)

for (idx, panel) in spec.panels.enumerated() {
    let c = idx % cols
    let r = idx / cols
    let x = outerPad + c * (cardW + colGap)
    let y = outerPad + titleBannerH + r * (cardH + rowGap)

    // Card background + comic frame border
    let cardRect = NSRect(x: x, y: y, width: cardW, height: cardH)
    color(0x181D27).setFill()
    NSBezierPath(roundedRect: cardRect, xRadius: 10, yRadius: 10).fill()

    // Header strip
    let badgeRect = NSRect(x: x + 12, y: y + 9, width: 112, height: 30)
    color(0xF59E0B).setFill()
    NSBezierPath(roundedRect: badgeRect, xRadius: 6, yRadius: 6).fill()
    drawText(
        panel.shot_id.uppercased(),
        in: NSRect(x: x + 12, y: y + 12, width: 112, height: 26),
        font: NSFont.monospacedSystemFont(ofSize: 18, weight: .bold),
        color: color(0x0F1218),
        align: .center
    )

    drawText(
        panel.timeline,
        in: NSRect(x: x + 138, y: y + 12, width: 420, height: 26),
        font: NSFont.monospacedSystemFont(ofSize: 18, weight: .semibold),
        color: color(0xE2E8F0)
    )
    drawText(
        panel.meta,
        in: NSRect(x: x + 560, y: y + 12, width: cardW - 576, height: 26),
        font: NSFont.systemFont(ofSize: 18, weight: .medium),
        color: color(0x93C5FD),
        align: .right
    )

    // Keyframe image
    let imgRect = NSRect(x: x, y: y + panelHeaderH, width: imgW, height: imgH)
    if let img = NSImage(contentsOfFile: panel.image_path) {
        img.draw(in: imgRect, from: .zero, operation: .copy, fraction: 1.0, respectFlipped: true, hints: [.interpolation: NSImageInterpolation.high])
    } else {
        color(0x331111).setFill()
        NSBezierPath(rect: imgRect).fill()
        drawText("MISSING: \(panel.image_path)", in: imgRect.insetBy(dx: 20, dy: 20), font: NSFont.systemFont(ofSize: 22, weight: .bold), color: .white)
    }

    // Caption strip
    drawText(
        panel.caption,
        in: NSRect(x: x + 16, y: y + panelHeaderH + imgH + 10, width: cardW - 32, height: panelCaptionH - 14),
        font: NSFont.systemFont(ofSize: 20, weight: .regular),
        color: color(0xE5E7EB)
    )

    // Crisp comic border
    color(0xE2E8F0, alpha: 0.75).setStroke()
    let border = NSBezierPath(roundedRect: cardRect.insetBy(dx: 1.5, dy: 1.5), xRadius: 10, yRadius: 10)
    border.lineWidth = 3.0
    border.stroke()
}

NSGraphicsContext.restoreGraphicsState()

guard let jpegData = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.92]) else {
    fputs("Failed to encode JPEG\n", stderr)
    exit(3)
}
try jpegData.write(to: URL(fileURLWithPath: outPath))
print("Wrote lookbook: \(outPath) (\(canvasW)x\(canvasH))")
