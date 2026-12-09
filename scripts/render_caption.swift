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
