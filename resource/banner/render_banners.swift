// App Store Connect Banner Renderer (v4 — Apple Art Safe Areas, opaque PNG without alpha)
// Note: v1, v2, v3 intermediate folders were removed after finalizing v4.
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

func sharpenImage(_ image: CGImage, sharpness: Double = 0.75, contrast: Double = 1.07) -> CGImage {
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
    ctx.setShadow(offset: CGSize(width: 0, height: -18), blur: 48, color: NSColor(white: 0, alpha: 0.55).cgColor)
    drawRoundedRect(ctx, rect: rect, radius: radius, fill: tint, stroke: border, lineWidth: 3)
    ctx.restoreGState()
}

// Apple App Store Connect ART SAFE AREAS (CG bottom-left origin):
// 1. Universal 16:9 (5244x2950):   x: 1921..3323 (w: 1402), y: 1324..2286 (h: 962)
// 2. Header 21:9 (3840x1646):      x: 1100..2740 (w: 1640), y: 494..1152  (h: 658)
// 3. Search Results 3:2 (3840x2560): x: 840..3000 (w: 2160), y: 768..1792  (h: 1024)

// ============================================================================
// 1. CENTSWEEP v3 (Aligned strictly inside Apple Art Safe Areas)
// ============================================================================
do {
    func drawCentSweepBackdrop(_ ctx: CGContext, width: CGFloat, height: CGFloat, glowCenter: CGPoint) {
        let bgGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
            nsColor(0x030907).cgColor,
            nsColor(0x07120e).cgColor,
            nsColor(0x0b1f17).cgColor
        ] as CFArray, locations: [0, 0.52, 1])!
        ctx.drawLinearGradient(bgGrad, start: CGPoint(x: 0, y: height), end: CGPoint(x: width, y: 0), options: [])

        let glowGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
            nsColor(0x57d99f, alpha: 0.22).cgColor,
            nsColor(0x57d99f, alpha: 0.06).cgColor,
            nsColor(0x07120e, alpha: 0.0).cgColor
        ] as CFArray, locations: [0, 0.45, 1])!
        ctx.drawRadialGradient(glowGrad, startCenter: glowCenter, startRadius: 50, endCenter: glowCenter, endRadius: width * 0.36, options: [])

        ctx.saveGState()
        ctx.setLineCap(.round)
        ctx.setStrokeColor(nsColor(0x57d99f, alpha: 0.28).cgColor)
        ctx.setLineWidth(9)
        ctx.setShadow(offset: .zero, blur: 44, color: nsColor(0x57d99f, alpha: 0.65).cgColor)
        ctx.move(to: CGPoint(x: -120, y: height * 0.24))
        ctx.addCurve(
            to: CGPoint(x: width + 120, y: height * 0.80),
            control1: CGPoint(x: width * 0.34, y: height * 0.34),
            control2: CGPoint(x: width * 0.66, y: height * 0.62)
        )
        ctx.strokePath()

        ctx.setShadow(offset: .zero, blur: 18, color: nsColor(0x57d99f, alpha: 0.35).cgColor)
        ctx.setStrokeColor(nsColor(0x57d99f, alpha: 0.12).cgColor)
        ctx.setLineWidth(4)
        ctx.move(to: CGPoint(x: -120, y: height * 0.30))
        ctx.addCurve(
            to: CGPoint(x: width + 120, y: height * 0.86),
            control1: CGPoint(x: width * 0.32, y: height * 0.40),
            control2: CGPoint(x: width * 0.68, y: height * 0.68)
        )
        ctx.strokePath()
        ctx.restoreGState()
    }

    func drawCentSweepWidget(_ ctx: CGContext, rect: CGRect) {
        drawGlassBadge(ctx, rect: rect, radius: rect.width * 0.10, tint: nsColor(0x0f211a, alpha: 0.88), border: nsColor(0x57d99f, alpha: 0.44))

        drawText(
            ctx,
            "APPLE ID BALANCE",
            at: CGPoint(x: rect.minX, y: rect.maxY - rect.height * 0.08),
            font: NSFont.systemFont(ofSize: rect.width * 0.032, weight: .semibold),
            color: nsColor(0xffffff, alpha: 0.58),
            align: .center,
            maxWidth: rect.width
        )

        let cCenter = CGPoint(x: rect.midX, y: rect.midY + rect.height * 0.015)
        let ringR = rect.width * 0.28
        ctx.saveGState()
        ctx.setLineWidth(rect.width * 0.038)
        ctx.setLineCap(.round)
        ctx.setStrokeColor(nsColor(0xffffff, alpha: 0.10).cgColor)
        ctx.addArc(center: cCenter, radius: ringR, startAngle: 0, endAngle: .pi * 2, clockwise: false)
        ctx.strokePath()

        ctx.setStrokeColor(nsColor(0x57d99f).cgColor)
        ctx.setShadow(offset: .zero, blur: 32, color: nsColor(0x57d99f, alpha: 0.72).cgColor)
        ctx.addArc(center: cCenter, radius: ringR, startAngle: .pi * 0.5, endAngle: -.pi * 0.34, clockwise: true)
        ctx.strokePath()
        ctx.restoreGState()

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
            fontSize: rect.width * 0.036,
            padX: rect.width * 0.045,
            padY: rect.height * 0.016,
            border: nsColor(0x57d99f, alpha: 0.30)
        )
    }

    func drawCentSweepTitle(_ ctx: CGContext, fontSize: CGFloat, at point: CGPoint, align: NSTextAlignment, maxWidth: CGFloat) {
        let csTitle = NSMutableAttributedString(string: "Cent", attributes: [
            .font: NSFont.systemFont(ofSize: fontSize, weight: .bold),
            .foregroundColor: NSColor.white
        ])
        csTitle.append(NSAttributedString(string: "Sweep", attributes: [
            .font: NSFont.systemFont(ofSize: fontSize, weight: .bold),
            .foregroundColor: nsColor(0x57d99f)
        ]))
        let style = NSMutableParagraphStyle()
        style.alignment = align
        csTitle.addAttribute(.paragraphStyle, value: style, range: NSRange(location: 0, length: csTitle.length))
        drawAttributedText(ctx, csTitle, at: point, maxWidth: maxWidth)
    }

    // 1A. Universal / Header 16:9 (5244x2950) -> Safe Area: x 1921..3323, y 1324..2286
    let h5Ctx = makeContext(width: 5244, height: 2950)
    drawCentSweepBackdrop(h5Ctx, width: 5244, height: 2950, glowCenter: CGPoint(x: 2622, y: 1750))
    drawCentSweepTitle(h5Ctx, fontSize: 132, at: CGPoint(x: 1921, y: 2265), align: .center, maxWidth: 1402)
    drawCentSweepWidget(h5Ctx, rect: CGRect(x: 2262, y: 1345, width: 720, height: 720))
    savePNG(h5Ctx, to: "\(repo)/resource/banner/CentSweep/v4/header-5244x2950.png")

    // 1B. Header 21:9 (3840x1646) -> Safe Area: x 1100..2740, y 494..1152
    let h21Ctx = makeContext(width: 3840, height: 1646)
    drawCentSweepBackdrop(h21Ctx, width: 3840, height: 1646, glowCenter: CGPoint(x: 2250, y: 823))
    drawCentSweepTitle(h21Ctx, fontSize: 145, at: CGPoint(x: 1120, y: 940), align: .left, maxWidth: 920)
    drawRoundedRect(h21Ctx, rect: CGRect(x: 1128, y: 735, width: 170, height: 10), radius: 5, fill: nsColor(0x57d99f))
    drawCentSweepWidget(h21Ctx, rect: CGRect(x: 2080, y: 510, width: 626, height: 626))
    savePNG(h21Ctx, to: "\(repo)/resource/banner/CentSweep/v4/header-3840x1646.png")

    // 1C. Search Results 3:2 (3840x2560 & 1920x1280) -> Safe Area: x 840..3000, y 768..1792
    let s32Ctx = makeContext(width: 3840, height: 2560)
    drawCentSweepBackdrop(s32Ctx, width: 3840, height: 2560, glowCenter: CGPoint(x: 2480, y: 1280))
    drawCentSweepTitle(s32Ctx, fontSize: 190, at: CGPoint(x: 860, y: 1430), align: .left, maxWidth: 1100)
    drawRoundedRect(s32Ctx, rect: CGRect(x: 870, y: 1150, width: 210, height: 12), radius: 6, fill: nsColor(0x57d99f))
    drawCentSweepWidget(s32Ctx, rect: CGRect(x: 2000, y: 790, width: 980, height: 980))
    savePNG(s32Ctx, to: "\(repo)/resource/banner/CentSweep/v4/search-results-3840x2560.png")
    saveResizedPNG(s32Ctx, width: 1920, height: 1280, to: "\(repo)/resource/banner/CentSweep/v4/search-results-1920x1280.png")

    // 1D. Search Results 16:9 (5244x2950) -> Safe Area: x 1921..3323, y 1324..2286 (same safe focal block as Universal)
    savePNG(h5Ctx, to: "\(repo)/resource/banner/CentSweep/v4/search-results-5244x2950.png")
}

// ============================================================================
// 2. NIGHTWELL v3 (Aligned strictly inside Apple Art Safe Areas)
// ============================================================================
do {
    let nwBase = loadCGImage("\(repo)/resource/banner/Nightwell/v1/header-5244x2950.jpg")
    let nwSharp = sharpenImage(nwBase, sharpness: 0.78, contrast: 1.07)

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
        drawGlassBadge(ctx, rect: rect, radius: rect.width * 0.095, tint: nsColor(0x061325, alpha: 0.94), border: nsColor(0x38bdf8, alpha: 0.44))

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
        ctx.setShadow(offset: .zero, blur: 26, color: nsColor(0x38bdf8, alpha: 0.65).cgColor)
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
            font: NSFont.systemFont(ofSize: rect.width * 0.028, weight: .semibold),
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
            fontSize: rect.width * 0.038,
            padX: rect.width * 0.045,
            padY: rect.height * 0.016,
            border: nsColor(0x38bdf8, alpha: 0.28)
        )
    }

    func drawNightwellTitle(_ ctx: CGContext, fontSize: CGFloat, at point: CGPoint, align: NSTextAlignment, maxWidth: CGFloat) {
        let titleAttr = NSMutableAttributedString(string: "Night", attributes: [
            .font: NSFont.systemFont(ofSize: fontSize, weight: .bold),
            .foregroundColor: NSColor.white
        ])
        titleAttr.append(NSAttributedString(string: "well", attributes: [
            .font: NSFont.systemFont(ofSize: fontSize, weight: .bold),
            .foregroundColor: nsColor(0x38bdf8)
        ]))
        let style = NSMutableParagraphStyle()
        style.alignment = align
        titleAttr.addAttribute(.paragraphStyle, value: style, range: NSRange(location: 0, length: titleAttr.length))
        ctx.saveGState()
        ctx.setShadow(offset: CGSize(width: 0, height: -5), blur: 24, color: nsColor(0x040b16, alpha: 0.85).cgColor)
        drawAttributedText(ctx, titleAttr, at: point, maxWidth: maxWidth)
        ctx.restoreGState()
    }

    // Helper to draw clean Nightwell twilight backdrop without any baked-in v1 widget
    func drawCleanNightwellBackdrop(_ ctx: CGContext, width: CGFloat, height: CGFloat, cropRect: CGRect) {
        drawAspectFill(ctx, image: nwSharp, in: cropRect)
        // Completely paint over the right-side baked v1 badge area with matching twilight sky + sunset glow + wave
        let cleanRight = CGRect(x: width * 0.58, y: 0, width: width * 0.42, height: height)
        ctx.saveGState()
        // Smooth horizontal mask starting from clean sky at 0.58 -> 0.65
        let skyGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
            nsColor(0x061325, alpha: 0.0).cgColor,
            nsColor(0x07152a, alpha: 0.98).cgColor,
            nsColor(0x081830, alpha: 1.0).cgColor
        ] as CFArray, locations: [0, 0.16, 1])!
        ctx.drawLinearGradient(skyGrad, start: CGPoint(x: cleanRight.minX, y: height * 0.5), end: CGPoint(x: width, y: height * 0.5), options: [])

        // Warm amber sunset horizon on bottom-right
        let sunsetGlow = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
            nsColor(0xf59e0b, alpha: 0.34).cgColor,
            nsColor(0xd97706, alpha: 0.14).cgColor,
            nsColor(0x07152a, alpha: 0.0).cgColor
        ] as CFArray, locations: [0, 0.45, 1])!
        ctx.drawRadialGradient(sunsetGlow, startCenter: CGPoint(x: width * 0.88, y: height * 0.24), startRadius: 40, endCenter: CGPoint(x: width * 0.88, y: height * 0.24), endRadius: width * 0.30, options: [])

        // Calm dark sea reflection at bottom-right
        let seaGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
            nsColor(0x040d1a, alpha: 0.95).cgColor,
            nsColor(0x061325, alpha: 0.0).cgColor
        ] as CFArray, locations: [0, 1])!
        ctx.drawLinearGradient(seaGrad, start: CGPoint(x: width * 0.8, y: 0), end: CGPoint(x: width * 0.8, y: height * 0.30), options: [])

        // Smooth cyan soundwave continuing across right side
        ctx.setLineCap(.round)
        ctx.setStrokeColor(nsColor(0x38bdf8, alpha: 0.24).cgColor)
        ctx.setLineWidth(height * 0.003)
        ctx.setShadow(offset: .zero, blur: 24, color: nsColor(0x38bdf8, alpha: 0.55).cgColor)
        ctx.move(to: CGPoint(x: width * 0.56, y: height * 0.48))
        ctx.addCurve(
            to: CGPoint(x: width + 80, y: height * 0.52),
            control1: CGPoint(x: width * 0.72, y: height * 0.58),
            control2: CGPoint(x: width * 0.86, y: height * 0.40)
        )
        ctx.strokePath()
        ctx.restoreGState()
    }

    // 2A. Universal 16:9 (5244x2950) -> Safe Area: x 1921..3323, y 1324..2286
    let h5Ctx = makeContext(width: 5244, height: 2950)
    drawCleanNightwellBackdrop(h5Ctx, width: 5244, height: 2950, cropRect: CGRect(x: 0, y: 0, width: 5244, height: 2950))
    let cGlow = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x050e1c, alpha: 0.45).cgColor,
        nsColor(0x050e1c, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 1])!
    h5Ctx.drawRadialGradient(cGlow, startCenter: CGPoint(x: 2622, y: 1800), startRadius: 200, endCenter: CGPoint(x: 2622, y: 1800), endRadius: 1100, options: [])
    drawSkyStars(h5Ctx, points: [
        (1480, 2460, 18, true, 0.85),
        (2140, 2580, 14, true, 0.75),
        (2980, 2480, 20, true, 0.90),
        (3760, 2540, 15, true, 0.78),
        (4560, 2440, 16, true, 0.74)
    ])
    drawNightwellTitle(h5Ctx, fontSize: 122, at: CGPoint(x: 1921, y: 2268), align: .center, maxWidth: 1402)
    drawSleepStatsWidget(h5Ctx, rect: CGRect(x: 2277, y: 1340, width: 690, height: 690))
    savePNG(h5Ctx, to: "\(repo)/resource/banner/Nightwell/v4/header-5244x2950.png")
    savePNG(h5Ctx, to: "\(repo)/resource/banner/Nightwell/v4/search-results-5244x2950.png")

    // 2B. Header 21:9 (3840x1646) -> Safe Area: x 1100..2740, y 494..1152
    let h21Ctx = makeContext(width: 3840, height: 1646)
    drawCleanNightwellBackdrop(h21Ctx, width: 3840, height: 1646, cropRect: CGRect(x: 0, y: -320, width: 3840, height: 2160))
    let lFade21 = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x050e1c, alpha: 0.78).cgColor,
        nsColor(0x050e1c, alpha: 0.55).cgColor,
        nsColor(0x050e1c, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.42, 0.72])!
    h21Ctx.drawLinearGradient(lFade21, start: CGPoint(x: 700, y: 823), end: CGPoint(x: 2400, y: 823), options: [])
    drawSkyStars(h21Ctx, points: [
        (1100, 1440, 14, true, 0.85),
        (2200, 1460, 16, true, 0.90),
        (2850, 1480, 13, true, 0.78)
    ])
    drawNightwellTitle(h21Ctx, fontSize: 150, at: CGPoint(x: 1120, y: 940), align: .left, maxWidth: 920)
    drawRoundedRect(h21Ctx, rect: CGRect(x: 1128, y: 735, width: 170, height: 10), radius: 5, fill: nsColor(0xf59e0b))
    drawSleepStatsWidget(h21Ctx, rect: CGRect(x: 2080, y: 510, width: 626, height: 626))
    savePNG(h21Ctx, to: "\(repo)/resource/banner/Nightwell/v4/header-3840x1646.png")

    // 2C. Search Results 3:2 (3840x2560 & 1920x1280) -> Safe Area: x 840..3000, y 768..1792
    let s32Ctx = makeContext(width: 3840, height: 2560)
    drawCleanNightwellBackdrop(s32Ctx, width: 3840, height: 2560, cropRect: CGRect(x: -440, y: -190, width: 4720, height: 2940))
    let lFade32 = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x050e1c, alpha: 0.92).cgColor,
        nsColor(0x050e1c, alpha: 0.78).cgColor,
        nsColor(0x050e1c, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.45, 0.75])!
    s32Ctx.drawLinearGradient(lFade32, start: CGPoint(x: 0, y: 1280), end: CGPoint(x: 2600, y: 1280), options: [])
    drawSkyStars(s32Ctx, points: [
        (1460, 2180, 16, true, 0.84),
        (2560, 2260, 18, true, 0.88),
        (3120, 2340, 6, false, 0.58),
        (1140, 2290, 13, true, 0.68)
    ])
    drawNightwellTitle(s32Ctx, fontSize: 195, at: CGPoint(x: 860, y: 1430), align: .left, maxWidth: 1100)
    drawRoundedRect(s32Ctx, rect: CGRect(x: 870, y: 1150, width: 210, height: 12), radius: 6, fill: nsColor(0xf59e0b))
    drawSleepStatsWidget(s32Ctx, rect: CGRect(x: 2000, y: 790, width: 980, height: 980))
    savePNG(s32Ctx, to: "\(repo)/resource/banner/Nightwell/v4/search-results-3840x2560.png")
    saveResizedPNG(s32Ctx, width: 1920, height: 1280, to: "\(repo)/resource/banner/Nightwell/v4/search-results-1920x1280.png")
}

// ============================================================================
// 3. FILTER STUDIO v2 (Aligned strictly inside Apple Art Safe Areas)
// ============================================================================
do {
    let fsHeadBase = loadCGImage("\(repo)/resource/banner/FilterStudio/v1/header-5244x2950.jpg")

    func drawFilterTitle(_ ctx: CGContext, fontSize: CGFloat, at point: CGPoint, align: NSTextAlignment, maxWidth: CGFloat) {
        let t = NSMutableAttributedString(string: "Filter ", attributes: [
            .font: NSFont.systemFont(ofSize: fontSize, weight: .bold),
            .foregroundColor: NSColor.white
        ])
        t.append(NSAttributedString(string: "Studio", attributes: [
            .font: NSFont.systemFont(ofSize: fontSize, weight: .bold),
            .foregroundColor: nsColor(0xF6D743)
        ]))
        let st = NSMutableParagraphStyle()
        st.alignment = align
        t.addAttribute(.paragraphStyle, value: st, range: NSRange(location: 0, length: t.length))
        drawAttributedText(ctx, t, at: point, maxWidth: maxWidth)
    }

    func drawFilterCarouselStrip(_ ctx: CGContext, in rect: CGRect) {
        // Draw the 3-card carousel cropped tightly around the cards so all 3 fit inside Safe Area
        ctx.saveGState()
        let path = CGPath(roundedRect: rect, cornerWidth: 28, cornerHeight: 28, transform: nil)
        ctx.addPath(path)
        ctx.clip()
        drawAspectFill(ctx, image: fsHeadBase, in: rect)
        ctx.restoreGState()
        // Soft edge fade on left/right of strip into #070A12
        let edgeL = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x070A12, alpha: 1).cgColor, nsColor(0x070A12, alpha: 0).cgColor] as CFArray, locations: [0, 1])!
        ctx.drawLinearGradient(edgeL, start: CGPoint(x: rect.minX, y: rect.midY), end: CGPoint(x: rect.minX + rect.width * 0.08, y: rect.midY), options: [])
        ctx.drawLinearGradient(edgeL, start: CGPoint(x: rect.maxX, y: rect.midY), end: CGPoint(x: rect.maxX - rect.width * 0.08, y: rect.midY), options: [])
        let edgeV = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x070A12, alpha: 1).cgColor, nsColor(0x070A12, alpha: 0).cgColor] as CFArray, locations: [0, 1])!
        ctx.drawLinearGradient(edgeV, start: CGPoint(x: rect.midX, y: rect.maxY), end: CGPoint(x: rect.midX, y: rect.maxY - rect.height * 0.10), options: [])
        ctx.drawLinearGradient(edgeV, start: CGPoint(x: rect.midX, y: rect.minY), end: CGPoint(x: rect.midX, y: rect.minY + rect.height * 0.08), options: [])
    }

    // 3A. Universal 16:9 (5244x2950) -> Safe Area: x 1921..3323, y 1324..2286
    let h5Ctx = makeContext(width: 5244, height: 2950)
    h5Ctx.setFillColor(nsColor(0x070A12).cgColor)
    h5Ctx.fill(CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawFilterCarouselStrip(h5Ctx, in: CGRect(x: 1921, y: 1290, width: 1402, height: 790))
    drawFilterTitle(h5Ctx, fontSize: 126, at: CGPoint(x: 1921, y: 2265), align: .center, maxWidth: 1402)
    savePNG(h5Ctx, to: "\(repo)/resource/banner/FilterStudio/v4/header-5244x2950.png")

    // Search Results 16:9 (5244x2950) -> Safe Area: x 1921..3323, y 1324..2286 with "Live Filters"
    let s5Ctx = makeContext(width: 5244, height: 2950)
    s5Ctx.setFillColor(nsColor(0x070A12).cgColor)
    s5Ctx.fill(CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawFilterCarouselStrip(s5Ctx, in: CGRect(x: 1921, y: 1290, width: 1402, height: 790))
    let fsSearchTitle = NSMutableAttributedString(string: "Live ", attributes: [
        .font: NSFont.systemFont(ofSize: 126, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    fsSearchTitle.append(NSAttributedString(string: "Filters", attributes: [
        .font: NSFont.systemFont(ofSize: 126, weight: .bold),
        .foregroundColor: nsColor(0xF6D743)
    ]))
    let fsSearchSt = NSMutableParagraphStyle()
    fsSearchSt.alignment = .center
    fsSearchTitle.addAttribute(.paragraphStyle, value: fsSearchSt, range: NSRange(location: 0, length: fsSearchTitle.length))
    drawAttributedText(s5Ctx, fsSearchTitle, at: CGPoint(x: 1921, y: 2265), maxWidth: 1402)
    savePNG(s5Ctx, to: "\(repo)/resource/banner/FilterStudio/v4/search-results-5244x2950.png")

    // 3B. Header 21:9 (3840x1646) -> Safe Area: x 1100..2740, y 494..1152
    let h21Ctx = makeContext(width: 3840, height: 1646)
    h21Ctx.setFillColor(nsColor(0x070A12).cgColor)
    h21Ctx.fill(CGRect(x: 0, y: 0, width: 3840, height: 1646))
    drawFilterCarouselStrip(h21Ctx, in: CGRect(x: 1320, y: 470, width: 1200, height: 675))
    let top21 = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x070A12, alpha: 1).cgColor, nsColor(0x070A12, alpha: 0.92).cgColor, nsColor(0x070A12, alpha: 0).cgColor] as CFArray, locations: [0, 0.4, 1])!
    h21Ctx.drawLinearGradient(top21, start: CGPoint(x: 1920, y: 1646), end: CGPoint(x: 1920, y: 980), options: [])
    drawFilterTitle(h21Ctx, fontSize: 96, at: CGPoint(x: 1100, y: 1138), align: .center, maxWidth: 1640)
    savePNG(h21Ctx, to: "\(repo)/resource/banner/FilterStudio/v4/header-3840x1646.png")

    // 3C. Search Results 3:2 (3840x2560 & 1920x1280) -> Safe Area: x 840..3000, y 768..1792
    let s32Ctx = makeContext(width: 3840, height: 2560)
    s32Ctx.setFillColor(nsColor(0x070A12).cgColor)
    s32Ctx.fill(CGRect(x: 0, y: 0, width: 3840, height: 2560))
    drawFilterCarouselStrip(s32Ctx, in: CGRect(x: 1580, y: 800, width: 1420, height: 940))
    let fade32 = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x070A12, alpha: 1).cgColor, nsColor(0x070A12, alpha: 0.94).cgColor, nsColor(0x070A12, alpha: 0).cgColor] as CFArray, locations: [0, 0.55, 1])!
    s32Ctx.drawLinearGradient(fade32, start: CGPoint(x: 840, y: 1280), end: CGPoint(x: 1920, y: 1280), options: [])
    drawText(s32Ctx, "Live", at: CGPoint(x: 860, y: 1520), font: NSFont.systemFont(ofSize: 185, weight: .bold), color: .white)
    drawText(s32Ctx, "Filters", at: CGPoint(x: 860, y: 1300), font: NSFont.systemFont(ofSize: 185, weight: .bold), color: nsColor(0xF6D743))
    drawRoundedRect(s32Ctx, rect: CGRect(x: 868, y: 1030, width: 180, height: 12), radius: 6, fill: nsColor(0x4C8DFF))
    savePNG(s32Ctx, to: "\(repo)/resource/banner/FilterStudio/v4/search-results-3840x2560.png")
    saveResizedPNG(s32Ctx, width: 1920, height: 1280, to: "\(repo)/resource/banner/FilterStudio/v4/search-results-1920x1280.png")
}

// ============================================================================
// 4. NOIR STUDIO v2 (Aligned strictly inside Apple Art Safe Areas)
// ============================================================================
do {
    let nrHeadBase = loadCGImage("\(repo)/resource/banner/NoirStudio/v1/header-5244x2950.jpg")

    func drawNoirTitle(_ ctx: CGContext, fontSize: CGFloat, at point: CGPoint, align: NSTextAlignment, maxWidth: CGFloat) {
        let t = NSMutableAttributedString(string: "Noir ", attributes: [
            .font: NSFont.systemFont(ofSize: fontSize, weight: .bold),
            .foregroundColor: NSColor.white
        ])
        t.append(NSAttributedString(string: "Studio", attributes: [
            .font: NSFont.systemFont(ofSize: fontSize, weight: .bold),
            .foregroundColor: nsColor(0xBB5756)
        ]))
        let st = NSMutableParagraphStyle()
        st.alignment = align
        t.addAttribute(.paragraphStyle, value: st, range: NSRange(location: 0, length: t.length))
        drawAttributedText(ctx, t, at: point, maxWidth: maxWidth)
    }

    func drawNoirCarouselStrip(_ ctx: CGContext, in rect: CGRect) {
        ctx.saveGState()
        let path = CGPath(roundedRect: rect, cornerWidth: 28, cornerHeight: 28, transform: nil)
        ctx.addPath(path)
        ctx.clip()
        drawAspectFill(ctx, image: nrHeadBase, in: rect)
        ctx.restoreGState()
        let edgeL = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x121316, alpha: 1).cgColor, nsColor(0x121316, alpha: 0).cgColor] as CFArray, locations: [0, 1])!
        ctx.drawLinearGradient(edgeL, start: CGPoint(x: rect.minX, y: rect.midY), end: CGPoint(x: rect.minX + rect.width * 0.08, y: rect.midY), options: [])
        ctx.drawLinearGradient(edgeL, start: CGPoint(x: rect.maxX, y: rect.midY), end: CGPoint(x: rect.maxX - rect.width * 0.08, y: rect.midY), options: [])
        let edgeV = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x121316, alpha: 1).cgColor, nsColor(0x121316, alpha: 0).cgColor] as CFArray, locations: [0, 1])!
        ctx.drawLinearGradient(edgeV, start: CGPoint(x: rect.midX, y: rect.maxY), end: CGPoint(x: rect.midX, y: rect.maxY - rect.height * 0.10), options: [])
        ctx.drawLinearGradient(edgeV, start: CGPoint(x: rect.midX, y: rect.minY), end: CGPoint(x: rect.midX, y: rect.minY + rect.height * 0.08), options: [])
    }

    // 4A. Universal 16:9 (5244x2950) -> Safe Area: x 1921..3323, y 1324..2286
    let h5Ctx = makeContext(width: 5244, height: 2950)
    h5Ctx.setFillColor(nsColor(0x121316).cgColor)
    h5Ctx.fill(CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawNoirCarouselStrip(h5Ctx, in: CGRect(x: 1921, y: 1290, width: 1402, height: 790))
    drawNoirTitle(h5Ctx, fontSize: 126, at: CGPoint(x: 1921, y: 2265), align: .center, maxWidth: 1402)
    savePNG(h5Ctx, to: "\(repo)/resource/banner/NoirStudio/v4/header-5244x2950.png")

    // Search Results 16:9 (5244x2950) -> Safe Area: x 1921..3323, y 1324..2286 with "Classic Noir"
    let s5Ctx = makeContext(width: 5244, height: 2950)
    s5Ctx.setFillColor(nsColor(0x121316).cgColor)
    s5Ctx.fill(CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawNoirCarouselStrip(s5Ctx, in: CGRect(x: 1921, y: 1290, width: 1402, height: 790))
    let nrSearchTitle = NSMutableAttributedString(string: "Classic ", attributes: [
        .font: NSFont.systemFont(ofSize: 126, weight: .bold),
        .foregroundColor: NSColor.white
    ])
    nrSearchTitle.append(NSAttributedString(string: "Noir", attributes: [
        .font: NSFont.systemFont(ofSize: 126, weight: .bold),
        .foregroundColor: nsColor(0xBB5756)
    ]))
    let nrSearchSt = NSMutableParagraphStyle()
    nrSearchSt.alignment = .center
    nrSearchTitle.addAttribute(.paragraphStyle, value: nrSearchSt, range: NSRange(location: 0, length: nrSearchTitle.length))
    drawAttributedText(s5Ctx, nrSearchTitle, at: CGPoint(x: 1921, y: 2265), maxWidth: 1402)
    savePNG(s5Ctx, to: "\(repo)/resource/banner/NoirStudio/v4/search-results-5244x2950.png")

    // 4B. Header 21:9 (3840x1646) -> Safe Area: x 1100..2740, y 494..1152
    let h21Ctx = makeContext(width: 3840, height: 1646)
    h21Ctx.setFillColor(nsColor(0x121316).cgColor)
    h21Ctx.fill(CGRect(x: 0, y: 0, width: 3840, height: 1646))
    drawNoirCarouselStrip(h21Ctx, in: CGRect(x: 1320, y: 470, width: 1200, height: 675))
    let top21 = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x121316, alpha: 1).cgColor, nsColor(0x121316, alpha: 0.92).cgColor, nsColor(0x121316, alpha: 0).cgColor] as CFArray, locations: [0, 0.4, 1])!
    h21Ctx.drawLinearGradient(top21, start: CGPoint(x: 1920, y: 1646), end: CGPoint(x: 1920, y: 980), options: [])
    drawNoirTitle(h21Ctx, fontSize: 96, at: CGPoint(x: 1100, y: 1138), align: .center, maxWidth: 1640)
    savePNG(h21Ctx, to: "\(repo)/resource/banner/NoirStudio/v4/header-3840x1646.png")

    // 4C. Search Results 3:2 (3840x2560 & 1920x1280) -> Safe Area: x 840..3000, y 768..1792
    let s32Ctx = makeContext(width: 3840, height: 2560)
    s32Ctx.setFillColor(nsColor(0x121316).cgColor)
    s32Ctx.fill(CGRect(x: 0, y: 0, width: 3840, height: 2560))
    drawNoirCarouselStrip(s32Ctx, in: CGRect(x: 1580, y: 800, width: 1420, height: 940))
    let fade32 = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x121316, alpha: 1).cgColor, nsColor(0x121316, alpha: 0.94).cgColor, nsColor(0x121316, alpha: 0).cgColor] as CFArray, locations: [0, 0.55, 1])!
    s32Ctx.drawLinearGradient(fade32, start: CGPoint(x: 840, y: 1280), end: CGPoint(x: 1920, y: 1280), options: [])
    drawText(s32Ctx, "Classic", at: CGPoint(x: 860, y: 1520), font: NSFont.systemFont(ofSize: 185, weight: .bold), color: .white)
    drawText(s32Ctx, "Noir", at: CGPoint(x: 860, y: 1300), font: NSFont.systemFont(ofSize: 185, weight: .bold), color: nsColor(0xBB5756))
    drawRoundedRect(s32Ctx, rect: CGRect(x: 868, y: 1030, width: 180, height: 12), radius: 6, fill: nsColor(0xBB5756))
    savePNG(s32Ctx, to: "\(repo)/resource/banner/NoirStudio/v4/search-results-3840x2560.png")
    saveResizedPNG(s32Ctx, width: 1920, height: 1280, to: "\(repo)/resource/banner/NoirStudio/v4/search-results-1920x1280.png")
}
