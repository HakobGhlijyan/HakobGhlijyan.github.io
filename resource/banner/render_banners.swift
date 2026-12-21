import Foundation
import AppKit
import CoreGraphics

let repo = FileManager.default.currentDirectoryPath

func ensureDir(_ path: String) {
    try? FileManager.default.createDirectory(atPath: path, withIntermediateDirectories: true)
}

func loadCGImage(_ path: String) -> CGImage {
    guard let img = NSImage(contentsOfFile: path),
          let cg = img.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
        fatalError("Failed to load image: \(path)")
    }
    return cg
}

func saveJPEG(_ ctx: CGContext, to path: String) {
    ensureDir((path as NSString).deletingLastPathComponent)
    guard let cg = ctx.makeImage() else { fatalError("makeImage failed") }
    let rep = NSBitmapImageRep(cgImage: cg)
    guard let data = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.92]) else {
        fatalError("JPEG encoding failed")
    }
    try! data.write(to: URL(fileURLWithPath: path))
    print("Saved \(path) (\(cg.width)x\(cg.height))")
}

func makeContext(width: Int, height: Int) -> CGContext {
    let cs = CGColorSpaceCreateDeviceRGB()
    let ctx = CGContext(
        data: nil,
        width: width,
        height: height,
        bitsPerComponent: 8,
        bytesPerRow: width * 4,
        space: cs,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    )!
    ctx.interpolationQuality = .high
    return ctx
}

func nsColor(_ hex: UInt32, alpha: CGFloat = 1.0) -> NSColor {
    let r = CGFloat((hex >> 16) & 0xFF) / 255.0
    let g = CGFloat((hex >> 8) & 0xFF) / 255.0
    let b = CGFloat(hex & 0xFF) / 255.0
    return NSColor(calibratedRed: r, green: g, blue: b, alpha: alpha)
}

func drawAspectFill(_ ctx: CGContext, image: CGImage, in rect: CGRect) {
    let iw = CGFloat(image.width), ih = CGFloat(image.height)
    let scale = max(rect.width / iw, rect.height / ih)
    let dw = iw * scale, dh = ih * scale
    let dx = rect.midX - dw / 2.0
    let dy = rect.midY - dh / 2.0
    ctx.saveGState()
    ctx.clip(to: rect)
    ctx.draw(image, in: CGRect(x: dx, y: dy, width: dw, height: dh))
    ctx.restoreGState()
}

func drawRoundedRect(_ ctx: CGContext, rect: CGRect, radius: CGFloat, fill: NSColor? = nil, stroke: NSColor? = nil, lineWidth: CGFloat = 2) {
    let path = CGPath(roundedRect: rect, cornerWidth: radius, cornerHeight: radius, transform: nil)
    ctx.saveGState()
    ctx.addPath(path)
    if let fill = fill {
        ctx.setFillColor(fill.cgColor)
        if stroke != nil {
            ctx.fillPath()
            ctx.addPath(path)
        } else {
            ctx.fillPath()
        }
    }
    if let stroke = stroke {
        ctx.setStrokeColor(stroke.cgColor)
        ctx.setLineWidth(lineWidth)
        ctx.strokePath()
    }
    ctx.restoreGState()
}

func drawText(_ ctx: CGContext, _ str: String, at point: CGPoint, font: NSFont, color: NSColor, align: NSTextAlignment = .left, maxWidth: CGFloat = 2600) {
    ctx.saveGState()
    let nsCtx = NSGraphicsContext(cgContext: ctx, flipped: false)
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = nsCtx
    let style = NSMutableParagraphStyle()
    style.alignment = align
    style.lineHeightMultiple = 1.05
    let attrs: [NSAttributedString.Key: Any] = [
        .font: font,
        .foregroundColor: color,
        .paragraphStyle: style
    ]
    let attrStr = NSAttributedString(string: str, attributes: attrs)
    let size = attrStr.boundingRect(with: CGSize(width: maxWidth, height: 1500), options: [.usesLineFragmentOrigin, .usesFontLeading])
    let drawRect = CGRect(x: point.x, y: point.y - size.height, width: maxWidth, height: size.height + 20)
    attrStr.draw(in: drawRect)
    NSGraphicsContext.restoreGraphicsState()
    ctx.restoreGState()
}

func drawAttributedText(_ ctx: CGContext, _ attrStr: NSAttributedString, at point: CGPoint, maxWidth: CGFloat = 2600) {
    ctx.saveGState()
    let nsCtx = NSGraphicsContext(cgContext: ctx, flipped: false)
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = nsCtx
    let size = attrStr.boundingRect(with: CGSize(width: maxWidth, height: 1500), options: [.usesLineFragmentOrigin, .usesFontLeading])
    let drawRect = CGRect(x: point.x, y: point.y - size.height, width: maxWidth, height: size.height + 20)
    attrStr.draw(in: drawRect)
    NSGraphicsContext.restoreGraphicsState()
    ctx.restoreGState()
}

func drawPill(_ ctx: CGContext, text: String, centerX: CGFloat, bottomY: CGFloat, bg: NSColor, fg: NSColor, fontSize: CGFloat, padX: CGFloat, padY: CGFloat, border: NSColor? = nil) {
    let font = NSFont.systemFont(ofSize: fontSize, weight: .bold)
    let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: fg]
    let sz = (text as NSString).size(withAttributes: attrs)
    let pw = sz.width + padX * 2
    let ph = sz.height + padY * 2
    let rect = CGRect(x: centerX - pw / 2, y: bottomY, width: pw, height: ph)
    drawRoundedRect(ctx, rect: rect, radius: ph / 2, fill: bg, stroke: border, lineWidth: 2)
    ctx.saveGState()
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: false)
    (text as NSString).draw(at: CGPoint(x: rect.minX + padX, y: rect.minY + padY - 1), withAttributes: attrs)
    NSGraphicsContext.restoreGraphicsState()
    ctx.restoreGState()
}

func drawGlassBadge(_ ctx: CGContext, rect: CGRect, radius: CGFloat, tint: NSColor, border: NSColor) {
    ctx.saveGState()
    ctx.setShadow(offset: CGSize(width: 0, height: -20), blur: 55, color: NSColor(white: 0, alpha: 0.55).cgColor)
    drawRoundedRect(ctx, rect: rect, radius: radius, fill: tint, stroke: border, lineWidth: 3)
    ctx.restoreGState()
}

// ============================================================================
// 1. CENTSWEEP v2 (Clean Vector Emerald + Glowing Dual Wave + 0.00 Balance Widget)
// ============================================================================
do {
    func drawCentSweepBackdrop(_ ctx: CGContext, width: CGFloat, height: CGFloat, glowCenter: CGPoint) {
        let bgGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
            nsColor(0x030907).cgColor,
            nsColor(0x07120e).cgColor,
            nsColor(0x0b1f17).cgColor
        ] as CFArray, locations: [0, 0.52, 1])!
        ctx.drawLinearGradient(bgGrad, start: CGPoint(x: 0, y: height), end: CGPoint(x: width, y: 0), options: [])

        // Soft emerald radial aura behind focal widget
        let glowGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
            nsColor(0x57d99f, alpha: 0.20).cgColor,
            nsColor(0x57d99f, alpha: 0.06).cgColor,
            nsColor(0x07120e, alpha: 0.0).cgColor
        ] as CFArray, locations: [0, 0.45, 1])!
        ctx.drawRadialGradient(glowGrad, startCenter: glowCenter, startRadius: 60, endCenter: glowCenter, endRadius: width * 0.42, options: [])

        // Smooth dual sweeping mint curves across canvas (no muddy bottom artifact)
        ctx.saveGState()
        ctx.setLineCap(.round)
        ctx.setStrokeColor(nsColor(0x57d99f, alpha: 0.28).cgColor)
        ctx.setLineWidth(10)
        ctx.setShadow(offset: .zero, blur: 48, color: nsColor(0x57d99f, alpha: 0.65).cgColor)
        ctx.move(to: CGPoint(x: -120, y: height * 0.16))
        ctx.addCurve(
            to: CGPoint(x: width + 120, y: height * 0.78),
            control1: CGPoint(x: width * 0.34, y: height * 0.26),
            control2: CGPoint(x: width * 0.66, y: height * 0.58)
        )
        ctx.strokePath()

        ctx.setShadow(offset: .zero, blur: 20, color: nsColor(0x57d99f, alpha: 0.35).cgColor)
        ctx.setStrokeColor(nsColor(0x57d99f, alpha: 0.12).cgColor)
        ctx.setLineWidth(4)
        ctx.move(to: CGPoint(x: -120, y: height * 0.22))
        ctx.addCurve(
            to: CGPoint(x: width + 120, y: height * 0.85),
            control1: CGPoint(x: width * 0.32, y: height * 0.33),
            control2: CGPoint(x: width * 0.68, y: height * 0.65)
        )
        ctx.strokePath()
        ctx.restoreGState()
    }

    func drawCentSweepWidget(_ ctx: CGContext, rect: CGRect) {
        drawGlassBadge(ctx, rect: rect, radius: rect.width * 0.09, tint: nsColor(0x0f211a, alpha: 0.86), border: nsColor(0x57d99f, alpha: 0.42))

        // Top subtle label inside widget
        drawText(
            ctx,
            "APPLE ID BALANCE",
            at: CGPoint(x: rect.minX, y: rect.maxY - rect.height * 0.075),
            font: NSFont.systemFont(ofSize: rect.width * 0.028, weight: .semibold),
            color: nsColor(0xffffff, alpha: 0.55),
            align: .center,
            maxWidth: rect.width
        )

        let cCenter = CGPoint(x: rect.midX, y: rect.midY + rect.height * 0.02)
        let ringR = rect.width * 0.285
        ctx.saveGState()
        ctx.setLineWidth(rect.width * 0.036)
        ctx.setLineCap(.round)
        ctx.setStrokeColor(nsColor(0xffffff, alpha: 0.10).cgColor)
        ctx.addArc(center: cCenter, radius: ringR, startAngle: 0, endAngle: .pi * 2, clockwise: false)
        ctx.strokePath()

        ctx.setStrokeColor(nsColor(0x57d99f).cgColor)
        ctx.setShadow(offset: .zero, blur: 36, color: nsColor(0x57d99f, alpha: 0.7).cgColor)
        ctx.addArc(center: cCenter, radius: ringR, startAngle: .pi * 0.5, endAngle: -.pi * 0.34, clockwise: true)
        ctx.strokePath()
        ctx.restoreGState()

        // Crisp 0.00 centered inside ring
        let zeroSize = rect.width * 0.165
        drawText(
            ctx,
            "0.00",
            at: CGPoint(x: rect.minX, y: cCenter.y + zeroSize * 0.56),
            font: NSFont.monospacedDigitSystemFont(ofSize: zeroSize, weight: .bold),
            color: nsColor(0x57d99f),
            align: .center,
            maxWidth: rect.width
        )

        drawPill(
            ctx,
            text: "ZERO BALANCE",
            centerX: rect.midX,
            bottomY: rect.minY + rect.height * 0.075,
            bg: nsColor(0x57d99f, alpha: 0.16),
            fg: nsColor(0x57d99f),
            fontSize: rect.width * 0.034,
            padX: rect.width * 0.042,
            padY: rect.height * 0.016,
            border: nsColor(0x57d99f, alpha: 0.3)
        )
    }

    // Header v2: 5244x2950 (centered in 3840x1646 safe zone)
    let hCtx = makeContext(width: 5244, height: 2950)
    drawCentSweepBackdrop(hCtx, width: 5244, height: 2950, glowCenter: CGPoint(x: 2622, y: 1475))

    // Subtle flanking glass cards in safe zone showing balance sweep concept without clutter
    let leftCard = CGRect(x: 960, y: 1085, width: 760, height: 780)
    drawGlassBadge(hCtx, rect: leftCard, radius: 70, tint: nsColor(0x0c1b15, alpha: 0.55), border: nsColor(0x57d99f, alpha: 0.16))
    drawText(hCtx, "LEFTOVER", at: CGPoint(x: leftCard.minX, y: leftCard.maxY - 95), font: NSFont.systemFont(ofSize: 38, weight: .semibold), color: nsColor(0xffffff, alpha: 0.45), align: .center, maxWidth: leftCard.width)
    drawText(hCtx, "0.47", at: CGPoint(x: leftCard.minX, y: leftCard.midY + 95), font: NSFont.monospacedDigitSystemFont(ofSize: 145, weight: .bold), color: nsColor(0xffffff, alpha: 0.55), align: .center, maxWidth: leftCard.width)
    drawPill(hCtx, text: "BEFORE", centerX: leftCard.midX, bottomY: leftCard.minY + 90, bg: nsColor(0xffffff, alpha: 0.06), fg: nsColor(0xffffff, alpha: 0.5), fontSize: 32, padX: 34, padY: 14)

    let rightCard = CGRect(x: 3524, y: 1085, width: 760, height: 780)
    drawGlassBadge(hCtx, rect: rightCard, radius: 70, tint: nsColor(0x0c1b15, alpha: 0.55), border: nsColor(0x57d99f, alpha: 0.22))
    drawText(hCtx, "READY", at: CGPoint(x: rightCard.minX, y: rightCard.maxY - 95), font: NSFont.systemFont(ofSize: 38, weight: .semibold), color: nsColor(0x57d99f, alpha: 0.75), align: .center, maxWidth: rightCard.width)
    drawText(hCtx, "REGION", at: CGPoint(x: rightCard.minX, y: rightCard.midY + 60), font: NSFont.systemFont(ofSize: 78, weight: .bold), color: .white, align: .center, maxWidth: rightCard.width)
    drawPill(hCtx, text: "SWITCH", centerX: rightCard.midX, bottomY: rightCard.minY + 90, bg: nsColor(0x57d99f, alpha: 0.14), fg: nsColor(0x57d99f), fontSize: 32, padX: 34, padY: 14)

    // Center hero widget
    drawCentSweepWidget(hCtx, rect: CGRect(x: 1922, y: 775, width: 1400, height: 1400))
    saveJPEG(hCtx, to: "\(repo)/resource/banner/CentSweep/v2/header-5244x2950.jpg")

    // Search Results v2: 3840x2560 ("CentSweep" on left + hero widget on right)
    let sCtx = makeContext(width: 3840, height: 2560)
    drawCentSweepBackdrop(sCtx, width: 3840, height: 2560, glowCenter: CGPoint(x: 2740, y: 1280))

    drawText(sCtx, "Cent", at: CGPoint(x: 340, y: 1620), font: NSFont.systemFont(ofSize: 280, weight: .bold), color: .white)
    drawText(sCtx, "Sweep", at: CGPoint(x: 340, y: 1300), font: NSFont.systemFont(ofSize: 280, weight: .bold), color: nsColor(0x57d99f))
    drawRoundedRect(sCtx, rect: CGRect(x: 350, y: 920, width: 260, height: 14), radius: 7, fill: nsColor(0x57d99f))

    drawCentSweepWidget(sCtx, rect: CGRect(x: 1980, y: 540, width: 1480, height: 1480))
    saveJPEG(sCtx, to: "\(repo)/resource/banner/CentSweep/v2/search-results-3840x2560.jpg")
}

// ============================================================================
// 2. NIGHTWELL v2 (Twilight + Subtle Stars + Sleep Stats Widget + "Nightwell")
// ============================================================================
do {
    let nwBase = loadCGImage("\(repo)/resource/banner/Nightwell/v1/header-5244x2950.jpg")

    func drawSparkleStar(_ ctx: CGContext, center: CGPoint, radius: CGFloat, alpha: CGFloat) {
        ctx.saveGState()
        ctx.setFillColor(nsColor(0xe0f2fe, alpha: alpha).cgColor)
        ctx.setShadow(offset: .zero, blur: radius * 0.9, color: nsColor(0x38bdf8, alpha: alpha * 0.7).cgColor)
        let path = CGMutablePath()
        let inner = radius * 0.22
        path.move(to: CGPoint(x: center.x, y: center.y + radius))
        path.addQuadCurve(to: CGPoint(x: center.x + radius, y: center.y), control: CGPoint(x: center.x + inner, y: center.y + inner))
        path.addQuadCurve(to: CGPoint(x: center.x, y: center.y - radius), control: CGPoint(x: center.x + inner, y: center.y - inner))
        path.addQuadCurve(to: CGPoint(x: center.x - radius, y: center.y), control: CGPoint(x: center.x - inner, y: center.y - inner))
        path.addQuadCurve(to: CGPoint(x: center.x, y: center.y + radius), control: CGPoint(x: center.x - inner, y: center.y + inner))
        path.closeSubpath()
        ctx.addPath(path)
        ctx.fillPath()
        ctx.restoreGState()
    }

    func drawSkyStars(_ ctx: CGContext, points: [(CGFloat, CGFloat, CGFloat, Bool, CGFloat)]) {
        for (x, y, r, sparkle, a) in points {
            if sparkle {
                drawSparkleStar(ctx, center: CGPoint(x: x, y: y), radius: r, alpha: a)
            } else {
                ctx.saveGState()
                ctx.setFillColor(nsColor(0xe0f2fe, alpha: a).cgColor)
                ctx.setShadow(offset: .zero, blur: r * 2.5, color: nsColor(0x38bdf8, alpha: a * 0.6).cgColor)
                ctx.fillEllipse(in: CGRect(x: x - r, y: y - r, width: r * 2, height: r * 2))
                ctx.restoreGState()
            }
        }
    }

    func drawSleepStatsWidget(_ ctx: CGContext, rect: CGRect) {
        // High opacity tint cleanly covers any underlying badge from v1 base
        drawGlassBadge(ctx, rect: rect, radius: rect.width * 0.085, tint: nsColor(0x061325, alpha: 0.94), border: nsColor(0x38bdf8, alpha: 0.42))

        let cCenter = CGPoint(x: rect.midX, y: rect.midY + rect.height * 0.045)
        let rOuter = rect.width * 0.34
        let rInner = rect.width * 0.255

        ctx.saveGState()
        ctx.setLineCap(.round)
        ctx.setLineWidth(rect.width * 0.036)
        ctx.setStrokeColor(nsColor(0xffffff, alpha: 0.09).cgColor)
        ctx.addArc(center: cCenter, radius: rOuter, startAngle: 0, endAngle: .pi * 2, clockwise: false)
        ctx.strokePath()

        ctx.setStrokeColor(nsColor(0x38bdf8).cgColor)
        ctx.setShadow(offset: .zero, blur: 28, color: nsColor(0x38bdf8, alpha: 0.65).cgColor)
        ctx.addArc(center: cCenter, radius: rOuter, startAngle: .pi * 0.5, endAngle: -.pi * 0.85, clockwise: true)
        ctx.strokePath()

        ctx.setShadow(offset: .zero, blur: 0, color: nil)
        ctx.setStrokeColor(nsColor(0xffffff, alpha: 0.07).cgColor)
        ctx.addArc(center: cCenter, radius: rInner, startAngle: 0, endAngle: .pi * 2, clockwise: false)
        ctx.strokePath()

        ctx.setStrokeColor(nsColor(0xf59e0b, alpha: 0.95).cgColor)
        ctx.addArc(center: cCenter, radius: rInner, startAngle: .pi * 0.5, endAngle: -.pi * 0.45, clockwise: true)
        ctx.strokePath()
        ctx.restoreGState()

        // Sleep duration stat centered in rings
        let statSize = rect.width * 0.11
        drawText(
            ctx,
            "7h 42m",
            at: CGPoint(x: rect.minX, y: cCenter.y + statSize * 0.58),
            font: NSFont.monospacedDigitSystemFont(ofSize: statSize, weight: .bold),
            color: .white,
            align: .center,
            maxWidth: rect.width
        )
        drawText(
            ctx,
            "DEEP · REM",
            at: CGPoint(x: rect.minX, y: cCenter.y - statSize * 0.52),
            font: NSFont.systemFont(ofSize: rect.width * 0.026, weight: .semibold),
            color: nsColor(0x38bdf8, alpha: 0.85),
            align: .center,
            maxWidth: rect.width
        )

        drawPill(
            ctx,
            text: "SLEEP CYCLES",
            centerX: rect.midX,
            bottomY: rect.minY + rect.height * 0.072,
            bg: nsColor(0x38bdf8, alpha: 0.16),
            fg: nsColor(0x38bdf8),
            fontSize: rect.width * 0.036,
            padX: rect.width * 0.045,
            padY: rect.height * 0.016,
            border: nsColor(0x38bdf8, alpha: 0.28)
        )
    }

    // Header v2: 5244x2950
    let hCtx = makeContext(width: 5244, height: 2950)
    drawAspectFill(hCtx, image: nwBase, in: CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawSkyStars(hCtx, points: [
        (1480, 2460, 18, true, 0.82),
        (1820, 2180, 6, false, 0.55),
        (2140, 2580, 14, true, 0.72),
        (2980, 2480, 20, true, 0.88),
        (3240, 2180, 5, false, 0.50),
        (3760, 2540, 15, true, 0.75),
        (4180, 2240, 6, false, 0.55),
        (4560, 2440, 16, true, 0.70),
        (1650, 2660, 5, false, 0.45),
        (3480, 2640, 5, false, 0.45)
    ])
    drawSleepStatsWidget(hCtx, rect: CGRect(x: 3240, y: 780, width: 1200, height: 1200))
    saveJPEG(hCtx, to: "\(repo)/resource/banner/Nightwell/v2/header-5244x2950.jpg")

    // Search Results v2: 3840x2560
    let sCtx = makeContext(width: 3840, height: 2560)
    drawAspectFill(sCtx, image: nwBase, in: CGRect(x: -660, y: -190, width: 4720, height: 2940))

    let lFade = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x050e1c, alpha: 0.96).cgColor,
        nsColor(0x050e1c, alpha: 0.86).cgColor,
        nsColor(0x050e1c, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.28, 0.54])!
    sCtx.drawLinearGradient(lFade, start: CGPoint(x: 0, y: 1280), end: CGPoint(x: 2400, y: 1280), options: [])

    drawSkyStars(sCtx, points: [
        (1460, 2180, 16, true, 0.80),
        (1780, 2320, 5, false, 0.52),
        (2560, 2260, 18, true, 0.85),
        (3120, 2340, 6, false, 0.55),
        (3420, 2160, 14, true, 0.72),
        (820, 2140, 5, false, 0.42),
        (1140, 2290, 13, true, 0.65)
    ])

    // App name "Nightwell" on left (Night white + well cyan)
    let titleAttr = NSMutableAttributedString(string: "Night", attributes: [
        .font: NSFont.systemFont(ofSize: 270, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    titleAttr.append(NSAttributedString(string: "well", attributes: [
        .font: NSFont.systemFont(ofSize: 270, weight: .bold),
        .foregroundColor: nsColor(0x38bdf8)
    ]))
    drawAttributedText(sCtx, titleAttr, at: CGPoint(x: 260, y: 1470), maxWidth: 1600)
    drawRoundedRect(sCtx, rect: CGRect(x: 270, y: 1090, width: 240, height: 14), radius: 7, fill: nsColor(0xf59e0b))

    // Right widget cleanly covers old v1 badge
    drawSleepStatsWidget(sCtx, rect: CGRect(x: 2040, y: 540, width: 1440, height: 1440))
    saveJPEG(sCtx, to: "\(repo)/resource/banner/Nightwell/v2/search-results-3840x2560.jpg")
}
