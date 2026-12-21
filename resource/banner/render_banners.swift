import Foundation
import AppKit
import CoreGraphics
import CoreImage
import ImageIO
import UniformTypeIdentifiers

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

func savePNG(_ ctx: CGContext, to path: String) {
    ensureDir((path as NSString).deletingLastPathComponent)
    guard let srcCG = ctx.makeImage() else { fatalError("makeImage failed") }
    // Re-render into an opaque RGBX context (no alpha channel) so App Store Connect accepts it cleanly.
    let w = srcCG.width, h = srcCG.height
    let cs = CGColorSpaceCreateDeviceRGB()
    let rgbCtx = CGContext(
        data: nil,
        width: w,
        height: h,
        bitsPerComponent: 8,
        bytesPerRow: w * 4,
        space: cs,
        bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue
    )!
    rgbCtx.draw(srcCG, in: CGRect(x: 0, y: 0, width: w, height: h))
    guard let opaqueCG = rgbCtx.makeImage() else { fatalError("opaqueCG failed") }

    let url = URL(fileURLWithPath: path) as CFURL
    guard let dest = CGImageDestinationCreateWithURL(url, UTType.png.identifier as CFString, 1, nil) else {
        fatalError("CGImageDestinationCreateWithURL failed: \(path)")
    }
    CGImageDestinationAddImage(dest, opaqueCG, nil)
    if !CGImageDestinationFinalize(dest) {
        fatalError("CGImageDestinationFinalize failed: \(path)")
    }
    print("Saved PNG \(path) (\(w)x\(h))")
}

func saveResizedPNG(_ ctx: CGContext, width: Int, height: Int, to path: String) {
    guard let cg = ctx.makeImage() else { fatalError("makeImage failed") }
    let rCtx = makeContext(width: width, height: height)
    rCtx.draw(cg, in: CGRect(x: 0, y: 0, width: width, height: height))
    savePNG(rCtx, to: path)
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

func sharpenImage(_ image: CGImage, sharpness: Double = 0.7, contrast: Double = 1.07) -> CGImage {
    let ciCtx = CIContext()
    var ciImg = CIImage(cgImage: image)
    if let sharpe = CIFilter(name: "CISharpenLuminance") {
        sharpe.setValue(ciImg, forKey: kCIInputImageKey)
        sharpe.setValue(sharpness, forKey: kCIInputSharpnessKey)
        if let out = sharpe.outputImage { ciImg = out }
    }
    if let ctrl = CIFilter(name: "CIColorControls") {
        ctrl.setValue(ciImg, forKey: kCIInputImageKey)
        ctrl.setValue(contrast, forKey: kCIInputContrastKey)
        ctrl.setValue(1.04, forKey: kCIInputSaturationKey)
        if let out = ctrl.outputImage { ciImg = out }
    }
    return ciCtx.createCGImage(ciImg, from: ciImg.extent)!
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
    savePNG(hCtx, to: "\(repo)/resource/banner/CentSweep/v2/header-5244x2950.png")

    // Header v3: 5244x2950 (adds CentSweep title cleanly inside 3840x1646 safe zone)
    let h3Ctx = makeContext(width: 5244, height: 2950)
    drawCentSweepBackdrop(h3Ctx, width: 5244, height: 2950, glowCenter: CGPoint(x: 2622, y: 1380))

    let csTitle = NSMutableAttributedString(string: "Cent", attributes: [
        .font: NSFont.systemFont(ofSize: 155, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    csTitle.append(NSAttributedString(string: "Sweep", attributes: [
        .font: NSFont.systemFont(ofSize: 155, weight: .bold),
        .foregroundColor: nsColor(0x57d99f)
    ]))
    let csStyle = NSMutableParagraphStyle()
    csStyle.alignment = .center
    csTitle.addAttribute(.paragraphStyle, value: csStyle, range: NSRange(location: 0, length: csTitle.length))
    drawAttributedText(h3Ctx, csTitle, at: CGPoint(x: 0, y: 2245), maxWidth: 5244)

    let l3Card = CGRect(x: 960, y: 970, width: 760, height: 780)
    drawGlassBadge(h3Ctx, rect: l3Card, radius: 70, tint: nsColor(0x0c1b15, alpha: 0.55), border: nsColor(0x57d99f, alpha: 0.16))
    drawText(h3Ctx, "LEFTOVER", at: CGPoint(x: l3Card.minX, y: l3Card.maxY - 95), font: NSFont.systemFont(ofSize: 38, weight: .semibold), color: nsColor(0xffffff, alpha: 0.45), align: .center, maxWidth: l3Card.width)
    drawText(h3Ctx, "0.47", at: CGPoint(x: l3Card.minX, y: l3Card.midY + 95), font: NSFont.monospacedDigitSystemFont(ofSize: 145, weight: .bold), color: nsColor(0xffffff, alpha: 0.55), align: .center, maxWidth: l3Card.width)
    drawPill(h3Ctx, text: "BEFORE", centerX: l3Card.midX, bottomY: l3Card.minY + 90, bg: nsColor(0xffffff, alpha: 0.06), fg: nsColor(0xffffff, alpha: 0.5), fontSize: 32, padX: 34, padY: 14)

    let r3Card = CGRect(x: 3524, y: 970, width: 760, height: 780)
    drawGlassBadge(h3Ctx, rect: r3Card, radius: 70, tint: nsColor(0x0c1b15, alpha: 0.55), border: nsColor(0x57d99f, alpha: 0.22))
    drawText(h3Ctx, "READY", at: CGPoint(x: r3Card.minX, y: r3Card.maxY - 95), font: NSFont.systemFont(ofSize: 38, weight: .semibold), color: nsColor(0x57d99f, alpha: 0.75), align: .center, maxWidth: r3Card.width)
    drawText(h3Ctx, "REGION", at: CGPoint(x: r3Card.minX, y: r3Card.midY + 60), font: NSFont.systemFont(ofSize: 78, weight: .bold), color: .white, align: .center, maxWidth: r3Card.width)
    drawPill(h3Ctx, text: "SWITCH", centerX: r3Card.midX, bottomY: r3Card.minY + 90, bg: nsColor(0x57d99f, alpha: 0.14), fg: nsColor(0x57d99f), fontSize: 32, padX: 34, padY: 14)

    drawCentSweepWidget(h3Ctx, rect: CGRect(x: 1962, y: 710, width: 1320, height: 1320))
    savePNG(h3Ctx, to: "\(repo)/resource/banner/CentSweep/v3/header-5244x2950.png")

    // Header v3 (21:9): 3840x1646
    let h3WideCtx = makeContext(width: 3840, height: 1646)
    drawCentSweepBackdrop(h3WideCtx, width: 3840, height: 1646, glowCenter: CGPoint(x: 1920, y: 760))
    let csWideTitle = NSMutableAttributedString(string: "Cent", attributes: [
        .font: NSFont.systemFont(ofSize: 120, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    csWideTitle.append(NSAttributedString(string: "Sweep", attributes: [
        .font: NSFont.systemFont(ofSize: 120, weight: .bold),
        .foregroundColor: nsColor(0x57d99f)
    ]))
    csWideTitle.addAttribute(.paragraphStyle, value: csStyle, range: NSRange(location: 0, length: csWideTitle.length))
    drawAttributedText(h3WideCtx, csWideTitle, at: CGPoint(x: 0, y: 1515), maxWidth: 3840)

    let l3Wide = CGRect(x: 560, y: 310, width: 620, height: 640)
    drawGlassBadge(h3WideCtx, rect: l3Wide, radius: 56, tint: nsColor(0x0c1b15, alpha: 0.55), border: nsColor(0x57d99f, alpha: 0.16))
    drawText(h3WideCtx, "LEFTOVER", at: CGPoint(x: l3Wide.minX, y: l3Wide.maxY - 78), font: NSFont.systemFont(ofSize: 32, weight: .semibold), color: nsColor(0xffffff, alpha: 0.45), align: .center, maxWidth: l3Wide.width)
    drawText(h3WideCtx, "0.47", at: CGPoint(x: l3Wide.minX, y: l3Wide.midY + 78), font: NSFont.monospacedDigitSystemFont(ofSize: 120, weight: .bold), color: nsColor(0xffffff, alpha: 0.55), align: .center, maxWidth: l3Wide.width)
    drawPill(h3WideCtx, text: "BEFORE", centerX: l3Wide.midX, bottomY: l3Wide.minY + 72, bg: nsColor(0xffffff, alpha: 0.06), fg: nsColor(0xffffff, alpha: 0.5), fontSize: 28, padX: 30, padY: 12)

    let r3Wide = CGRect(x: 2660, y: 310, width: 620, height: 640)
    drawGlassBadge(h3WideCtx, rect: r3Wide, radius: 56, tint: nsColor(0x0c1b15, alpha: 0.55), border: nsColor(0x57d99f, alpha: 0.22))
    drawText(h3WideCtx, "READY", at: CGPoint(x: r3Wide.minX, y: r3Wide.maxY - 78), font: NSFont.systemFont(ofSize: 32, weight: .semibold), color: nsColor(0x57d99f, alpha: 0.75), align: .center, maxWidth: r3Wide.width)
    drawText(h3WideCtx, "REGION", at: CGPoint(x: r3Wide.minX, y: r3Wide.midY + 50), font: NSFont.systemFont(ofSize: 64, weight: .bold), color: .white, align: .center, maxWidth: r3Wide.width)
    drawPill(h3WideCtx, text: "SWITCH", centerX: r3Wide.midX, bottomY: r3Wide.minY + 72, bg: nsColor(0x57d99f, alpha: 0.14), fg: nsColor(0x57d99f), fontSize: 28, padX: 30, padY: 12)

    drawCentSweepWidget(h3WideCtx, rect: CGRect(x: 1380, y: 120, width: 1080, height: 1080))
    savePNG(h3WideCtx, to: "\(repo)/resource/banner/CentSweep/v3/header-3840x1646.png")

    // Search Results v2: 3840x2560 ("CentSweep" on left + hero widget on right)
    let sCtx = makeContext(width: 3840, height: 2560)
    drawCentSweepBackdrop(sCtx, width: 3840, height: 2560, glowCenter: CGPoint(x: 2740, y: 1280))

    drawText(sCtx, "Cent", at: CGPoint(x: 340, y: 1620), font: NSFont.systemFont(ofSize: 280, weight: .bold), color: .white)
    drawText(sCtx, "Sweep", at: CGPoint(x: 340, y: 1300), font: NSFont.systemFont(ofSize: 280, weight: .bold), color: nsColor(0x57d99f))
    drawRoundedRect(sCtx, rect: CGRect(x: 350, y: 920, width: 260, height: 14), radius: 7, fill: nsColor(0x57d99f))

    drawCentSweepWidget(sCtx, rect: CGRect(x: 1980, y: 540, width: 1480, height: 1480))
    savePNG(sCtx, to: "\(repo)/resource/banner/CentSweep/v2/search-results-3840x2560.png")
    savePNG(sCtx, to: "\(repo)/resource/banner/CentSweep/v3/search-results-3840x2560.png")
    saveResizedPNG(sCtx, width: 1920, height: 1280, to: "\(repo)/resource/banner/CentSweep/v3/search-results-1920x1280.png")

    // Search Results v3 (16:9): 5244x2950
    let s3WideCtx = makeContext(width: 5244, height: 2950)
    drawCentSweepBackdrop(s3WideCtx, width: 5244, height: 2950, glowCenter: CGPoint(x: 3680, y: 1475))
    drawText(s3WideCtx, "Cent", at: CGPoint(x: 680, y: 1860), font: NSFont.systemFont(ofSize: 320, weight: .bold), color: .white)
    drawText(s3WideCtx, "Sweep", at: CGPoint(x: 680, y: 1490), font: NSFont.systemFont(ofSize: 320, weight: .bold), color: nsColor(0x57d99f))
    drawRoundedRect(s3WideCtx, rect: CGRect(x: 690, y: 1060, width: 300, height: 16), radius: 8, fill: nsColor(0x57d99f))
    drawCentSweepWidget(s3WideCtx, rect: CGRect(x: 2780, y: 635, width: 1680, height: 1680))
    savePNG(s3WideCtx, to: "\(repo)/resource/banner/CentSweep/v3/search-results-5244x2950.png")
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
    savePNG(hCtx, to: "\(repo)/resource/banner/Nightwell/v2/header-5244x2950.png")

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
    savePNG(sCtx, to: "\(repo)/resource/banner/Nightwell/v2/search-results-3840x2560.png")

    // ========================================================================
    // NIGHTWELL v3 (Crisper/Sharper Backdrop & Moon + "Nightwell" in Header)
    // ========================================================================
    let nwSharp = sharpenImage(nwBase, sharpness: 0.78, contrast: 1.07)

    // Header v3: 5244x2950
    let h3Ctx = makeContext(width: 5244, height: 2950)
    drawAspectFill(h3Ctx, image: nwSharp, in: CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawSkyStars(h3Ctx, points: [
        (1480, 2460, 18, true, 0.85),
        (1820, 2180, 6, false, 0.58),
        (2140, 2580, 14, true, 0.75),
        (2980, 2480, 20, true, 0.90),
        (3240, 2180, 5, false, 0.52),
        (3760, 2540, 15, true, 0.78),
        (4180, 2240, 6, false, 0.58),
        (4560, 2440, 16, true, 0.74),
        (1650, 2660, 5, false, 0.48),
        (3480, 2640, 5, false, 0.48)
    ])

    let nwHeadTitle = NSMutableAttributedString(string: "Night", attributes: [
        .font: NSFont.systemFont(ofSize: 185, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    nwHeadTitle.append(NSAttributedString(string: "well", attributes: [
        .font: NSFont.systemFont(ofSize: 185, weight: .bold),
        .foregroundColor: nsColor(0x38bdf8)
    ]))
    h3Ctx.saveGState()
    h3Ctx.setShadow(offset: CGSize(width: 0, height: -6), blur: 28, color: nsColor(0x040b16, alpha: 0.85).cgColor)
    drawAttributedText(h3Ctx, nwHeadTitle, at: CGPoint(x: 1240, y: 1680), maxWidth: 1500)
    h3Ctx.restoreGState()
    drawRoundedRect(h3Ctx, rect: CGRect(x: 1250, y: 1410, width: 220, height: 12), radius: 6, fill: nsColor(0xf59e0b))

    drawSleepStatsWidget(h3Ctx, rect: CGRect(x: 3240, y: 780, width: 1200, height: 1200))
    savePNG(h3Ctx, to: "\(repo)/resource/banner/Nightwell/v3/header-5244x2950.png")

    // Header v3 (21:9): 3840x1646
    let h3WideCtx = makeContext(width: 3840, height: 1646)
    drawAspectFill(h3WideCtx, image: nwSharp, in: CGRect(x: 0, y: -260, width: 3840, height: 2160))
    drawSkyStars(h3WideCtx, points: [
        (1100, 1440, 14, true, 0.85),
        (1340, 1260, 5, false, 0.58),
        (2200, 1460, 16, true, 0.90),
        (2850, 1480, 13, true, 0.78),
        (3320, 1380, 14, true, 0.74)
    ])
    h3WideCtx.saveGState()
    h3WideCtx.setShadow(offset: CGSize(width: 0, height: -5), blur: 24, color: nsColor(0x040b16, alpha: 0.85).cgColor)
    let nwWideTitle = NSMutableAttributedString(string: "Night", attributes: [
        .font: NSFont.systemFont(ofSize: 155, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    nwWideTitle.append(NSAttributedString(string: "well", attributes: [
        .font: NSFont.systemFont(ofSize: 155, weight: .bold),
        .foregroundColor: nsColor(0x38bdf8)
    ]))
    drawAttributedText(h3WideCtx, nwWideTitle, at: CGPoint(x: 920, y: 970), maxWidth: 1200)
    h3WideCtx.restoreGState()
    drawRoundedRect(h3WideCtx, rect: CGRect(x: 928, y: 740, width: 185, height: 10), radius: 5, fill: nsColor(0xf59e0b))
    drawSleepStatsWidget(h3WideCtx, rect: CGRect(x: 2400, y: 310, width: 980, height: 980))
    savePNG(h3WideCtx, to: "\(repo)/resource/banner/Nightwell/v3/header-3840x1646.png")

    // Search Results v3: 3840x2560 + 1920x1280 + 5244x2950
    let s3Ctx = makeContext(width: 3840, height: 2560)
    drawAspectFill(s3Ctx, image: nwSharp, in: CGRect(x: -660, y: -190, width: 4720, height: 2940))
    s3Ctx.drawLinearGradient(lFade, start: CGPoint(x: 0, y: 1280), end: CGPoint(x: 2400, y: 1280), options: [])
    drawSkyStars(s3Ctx, points: [
        (1460, 2180, 16, true, 0.84),
        (1780, 2320, 5, false, 0.55),
        (2560, 2260, 18, true, 0.88),
        (3120, 2340, 6, false, 0.58),
        (3420, 2160, 14, true, 0.76),
        (820, 2140, 5, false, 0.45),
        (1140, 2290, 13, true, 0.68)
    ])
    drawAttributedText(s3Ctx, titleAttr, at: CGPoint(x: 260, y: 1470), maxWidth: 1600)
    drawRoundedRect(s3Ctx, rect: CGRect(x: 270, y: 1090, width: 240, height: 14), radius: 7, fill: nsColor(0xf59e0b))
    drawSleepStatsWidget(s3Ctx, rect: CGRect(x: 2040, y: 540, width: 1440, height: 1440))
    savePNG(s3Ctx, to: "\(repo)/resource/banner/Nightwell/v3/search-results-3840x2560.png")
    saveResizedPNG(s3Ctx, width: 1920, height: 1280, to: "\(repo)/resource/banner/Nightwell/v3/search-results-1920x1280.png")

    let s3WideCtx = makeContext(width: 5244, height: 2950)
    drawAspectFill(s3WideCtx, image: nwSharp, in: CGRect(x: 0, y: 0, width: 5244, height: 2950))
    let lFadeWide = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x050e1c, alpha: 0.96).cgColor,
        nsColor(0x050e1c, alpha: 0.86).cgColor,
        nsColor(0x050e1c, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.28, 0.56])!
    s3WideCtx.drawLinearGradient(lFadeWide, start: CGPoint(x: 0, y: 1475), end: CGPoint(x: 3200, y: 1475), options: [])
    drawSkyStars(s3WideCtx, points: [
        (1480, 2460, 18, true, 0.85),
        (2140, 2580, 14, true, 0.75),
        (2980, 2480, 20, true, 0.90),
        (3760, 2540, 15, true, 0.78),
        (4560, 2440, 16, true, 0.74)
    ])
    let nwSearchWideTitle = NSMutableAttributedString(string: "Night", attributes: [
        .font: NSFont.systemFont(ofSize: 310, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    nwSearchWideTitle.append(NSAttributedString(string: "well", attributes: [
        .font: NSFont.systemFont(ofSize: 310, weight: .bold),
        .foregroundColor: nsColor(0x38bdf8)
    ]))
    drawAttributedText(s3WideCtx, nwSearchWideTitle, at: CGPoint(x: 560, y: 1690), maxWidth: 2000)
    drawRoundedRect(s3WideCtx, rect: CGRect(x: 572, y: 1260, width: 280, height: 16), radius: 8, fill: nsColor(0xf59e0b))
    drawSleepStatsWidget(s3WideCtx, rect: CGRect(x: 2820, y: 635, width: 1680, height: 1680))
    savePNG(s3WideCtx, to: "\(repo)/resource/banner/Nightwell/v3/search-results-5244x2950.png")
}

// ============================================================================
// 3. FILTER STUDIO v2 (Header with "Filter Studio" Title + v1 Search Results)
// ============================================================================
do {
    let fsHeadBase = loadCGImage("\(repo)/resource/banner/FilterStudio/v1/header-5244x2950.jpg")
    let fsSearchBase = loadCGImage("\(repo)/resource/banner/FilterStudio/v1/search-results-3840x2560.jpg")

    let hCtx = makeContext(width: 5244, height: 2950)
    hCtx.setFillColor(nsColor(0x070A12).cgColor)
    hCtx.fill(CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawAspectFill(hCtx, image: fsHeadBase, in: CGRect(x: 0, y: -320, width: 5244, height: 2950))

    let topGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x070A12, alpha: 1.0).cgColor,
        nsColor(0x070A12, alpha: 0.94).cgColor,
        nsColor(0x070A12, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.45, 1])!
    hCtx.drawLinearGradient(topGrad, start: CGPoint(x: 2622, y: 2950), end: CGPoint(x: 2622, y: 2040), options: [])

    let fsTitle = NSMutableAttributedString(string: "Filter ", attributes: [
        .font: NSFont.systemFont(ofSize: 138, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    fsTitle.append(NSAttributedString(string: "Studio", attributes: [
        .font: NSFont.systemFont(ofSize: 138, weight: .bold),
        .foregroundColor: nsColor(0xF6D743)
    ]))
    let fsStyle = NSMutableParagraphStyle()
    fsStyle.alignment = .center
    fsTitle.addAttribute(.paragraphStyle, value: fsStyle, range: NSRange(location: 0, length: fsTitle.length))
    drawAttributedText(hCtx, fsTitle, at: CGPoint(x: 0, y: 2245), maxWidth: 5244)
    savePNG(hCtx, to: "\(repo)/resource/banner/FilterStudio/v2/header-5244x2950.png")

    // Header v2 (21:9): 3840x1646
    let hWideCtx = makeContext(width: 3840, height: 1646)
    hWideCtx.setFillColor(nsColor(0x070A12).cgColor)
    hWideCtx.fill(CGRect(x: 0, y: 0, width: 3840, height: 1646))
    drawAspectFill(hWideCtx, image: fsHeadBase, in: CGRect(x: 292, y: -290, width: 3256, height: 1832))
    let fsSideL = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x070A12, alpha: 1).cgColor, nsColor(0x070A12, alpha: 0).cgColor] as CFArray, locations: [0, 1])!
    hWideCtx.drawLinearGradient(fsSideL, start: CGPoint(x: 292, y: 823), end: CGPoint(x: 540, y: 823), options: [])
    hWideCtx.drawLinearGradient(fsSideL, start: CGPoint(x: 3548, y: 823), end: CGPoint(x: 3300, y: 823), options: [])
    let fsTopWide = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x070A12, alpha: 1.0).cgColor,
        nsColor(0x070A12, alpha: 0.94).cgColor,
        nsColor(0x070A12, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.45, 1])!
    hWideCtx.drawLinearGradient(fsTopWide, start: CGPoint(x: 1920, y: 1646), end: CGPoint(x: 1920, y: 1120), options: [])
    let fsWideTitle = NSMutableAttributedString(string: "Filter ", attributes: [
        .font: NSFont.systemFont(ofSize: 110, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    fsWideTitle.append(NSAttributedString(string: "Studio", attributes: [
        .font: NSFont.systemFont(ofSize: 110, weight: .bold),
        .foregroundColor: nsColor(0xF6D743)
    ]))
    fsWideTitle.addAttribute(.paragraphStyle, value: fsStyle, range: NSRange(location: 0, length: fsWideTitle.length))
    drawAttributedText(hWideCtx, fsWideTitle, at: CGPoint(x: 0, y: 1470), maxWidth: 3840)
    savePNG(hWideCtx, to: "\(repo)/resource/banner/FilterStudio/v2/header-3840x1646.png")

    let sCtx = makeContext(width: 3840, height: 2560)
    drawAspectFill(sCtx, image: fsSearchBase, in: CGRect(x: 0, y: 0, width: 3840, height: 2560))
    savePNG(sCtx, to: "\(repo)/resource/banner/FilterStudio/v2/search-results-3840x2560.png")
    saveResizedPNG(sCtx, width: 1920, height: 1280, to: "\(repo)/resource/banner/FilterStudio/v2/search-results-1920x1280.png")

    let sWideCtx = makeContext(width: 5244, height: 2950)
    sWideCtx.setFillColor(nsColor(0x070A12).cgColor)
    sWideCtx.fill(CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawAspectFill(sWideCtx, image: fsSearchBase, in: CGRect(x: 410, y: 0, width: 4424, height: 2950))
    let fsSWideL = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x070A12, alpha: 1).cgColor, nsColor(0x070A12, alpha: 0).cgColor] as CFArray, locations: [0, 1])!
    sWideCtx.drawLinearGradient(fsSWideL, start: CGPoint(x: 410, y: 1475), end: CGPoint(x: 720, y: 1475), options: [])
    sWideCtx.drawLinearGradient(fsSWideL, start: CGPoint(x: 4834, y: 1475), end: CGPoint(x: 4520, y: 1475), options: [])
    savePNG(sWideCtx, to: "\(repo)/resource/banner/FilterStudio/v2/search-results-5244x2950.png")
}

// ============================================================================
// 4. NOIR STUDIO v2 (Header with "Noir Studio" + "Classic Noir" Search Results)
// ============================================================================
do {
    let nrHeadBase = loadCGImage("\(repo)/resource/banner/NoirStudio/v1/header-5244x2950.jpg")
    let nrSearchBase = loadCGImage("\(repo)/resource/banner/NoirStudio/v1/search-results-3840x2560.jpg")

    let hCtx = makeContext(width: 5244, height: 2950)
    hCtx.setFillColor(nsColor(0x121316).cgColor)
    hCtx.fill(CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawAspectFill(hCtx, image: nrHeadBase, in: CGRect(x: 0, y: -320, width: 5244, height: 2950))

    let topGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x121316, alpha: 1.0).cgColor,
        nsColor(0x121316, alpha: 0.94).cgColor,
        nsColor(0x121316, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.45, 1])!
    hCtx.drawLinearGradient(topGrad, start: CGPoint(x: 2622, y: 2950), end: CGPoint(x: 2622, y: 2040), options: [])

    let nrTitle = NSMutableAttributedString(string: "Noir ", attributes: [
        .font: NSFont.systemFont(ofSize: 138, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    nrTitle.append(NSAttributedString(string: "Studio", attributes: [
        .font: NSFont.systemFont(ofSize: 138, weight: .bold),
        .foregroundColor: nsColor(0xBB5756)
    ]))
    let nrStyle = NSMutableParagraphStyle()
    nrStyle.alignment = .center
    nrTitle.addAttribute(.paragraphStyle, value: nrStyle, range: NSRange(location: 0, length: nrTitle.length))
    drawAttributedText(hCtx, nrTitle, at: CGPoint(x: 0, y: 2245), maxWidth: 5244)
    savePNG(hCtx, to: "\(repo)/resource/banner/NoirStudio/v2/header-5244x2950.png")

    // Header v2 (21:9): 3840x1646
    let hWideCtx = makeContext(width: 3840, height: 1646)
    hWideCtx.setFillColor(nsColor(0x121316).cgColor)
    hWideCtx.fill(CGRect(x: 0, y: 0, width: 3840, height: 1646))
    drawAspectFill(hWideCtx, image: nrHeadBase, in: CGRect(x: 292, y: -290, width: 3256, height: 1832))
    let nrSideL = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x121316, alpha: 1).cgColor, nsColor(0x121316, alpha: 0).cgColor] as CFArray, locations: [0, 1])!
    hWideCtx.drawLinearGradient(nrSideL, start: CGPoint(x: 292, y: 823), end: CGPoint(x: 540, y: 823), options: [])
    hWideCtx.drawLinearGradient(nrSideL, start: CGPoint(x: 3548, y: 823), end: CGPoint(x: 3300, y: 823), options: [])
    let nrTopWide = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x121316, alpha: 1.0).cgColor,
        nsColor(0x121316, alpha: 0.94).cgColor,
        nsColor(0x121316, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.45, 1])!
    hWideCtx.drawLinearGradient(nrTopWide, start: CGPoint(x: 1920, y: 1646), end: CGPoint(x: 1920, y: 1120), options: [])
    let nrWideTitle = NSMutableAttributedString(string: "Noir ", attributes: [
        .font: NSFont.systemFont(ofSize: 110, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    nrWideTitle.append(NSAttributedString(string: "Studio", attributes: [
        .font: NSFont.systemFont(ofSize: 110, weight: .bold),
        .foregroundColor: nsColor(0xBB5756)
    ]))
    nrWideTitle.addAttribute(.paragraphStyle, value: nrStyle, range: NSRange(location: 0, length: nrWideTitle.length))
    drawAttributedText(hWideCtx, nrWideTitle, at: CGPoint(x: 0, y: 1470), maxWidth: 3840)
    savePNG(hWideCtx, to: "\(repo)/resource/banner/NoirStudio/v2/header-3840x1646.png")

    // Search Results v2: replace "Pure Monochrome" with "Classic Noir"
    let sCtx = makeContext(width: 3840, height: 2560)
    drawAspectFill(sCtx, image: nrSearchBase, in: CGRect(x: 0, y: 0, width: 3840, height: 2560))

    let maskGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x121316, alpha: 1.0).cgColor,
        nsColor(0x121316, alpha: 1.0).cgColor,
        nsColor(0x121316, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.90, 1.0])!
    sCtx.drawLinearGradient(maskGrad, start: CGPoint(x: 0, y: 1280), end: CGPoint(x: 1185, y: 1280), options: [])

    drawText(sCtx, "Classic", at: CGPoint(x: 240, y: 1620), font: NSFont.systemFont(ofSize: 235, weight: .bold), color: .white)
    drawText(sCtx, "Noir", at: CGPoint(x: 240, y: 1340), font: NSFont.systemFont(ofSize: 235, weight: .bold), color: nsColor(0xBB5756))
    drawRoundedRect(sCtx, rect: CGRect(x: 250, y: 980, width: 260, height: 14), radius: 7, fill: nsColor(0xBB5756))
    savePNG(sCtx, to: "\(repo)/resource/banner/NoirStudio/v2/search-results-3840x2560.png")
    saveResizedPNG(sCtx, width: 1920, height: 1280, to: "\(repo)/resource/banner/NoirStudio/v2/search-results-1920x1280.png")

    if let sCG = sCtx.makeImage() {
        let sWideCtx = makeContext(width: 5244, height: 2950)
        sWideCtx.setFillColor(nsColor(0x121316).cgColor)
        sWideCtx.fill(CGRect(x: 0, y: 0, width: 5244, height: 2950))
        drawAspectFill(sWideCtx, image: sCG, in: CGRect(x: 410, y: 0, width: 4424, height: 2950))
        let nrSWideL = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x121316, alpha: 1).cgColor, nsColor(0x121316, alpha: 0).cgColor] as CFArray, locations: [0, 1])!
        sWideCtx.drawLinearGradient(nrSWideL, start: CGPoint(x: 410, y: 1475), end: CGPoint(x: 720, y: 1475), options: [])
        sWideCtx.drawLinearGradient(nrSWideL, start: CGPoint(x: 4834, y: 1475), end: CGPoint(x: 4520, y: 1475), options: [])
        savePNG(sWideCtx, to: "\(repo)/resource/banner/NoirStudio/v2/search-results-5244x2950.png")
    }
}
