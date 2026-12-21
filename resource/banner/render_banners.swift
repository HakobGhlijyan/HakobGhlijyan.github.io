import Foundation
import AppKit
import CoreGraphics
import CoreImage

let repo = FileManager.default.currentDirectoryPath
let art  = "\(repo)/resource/banner/sources"

func loadCGImage(_ path: String) -> CGImage {
    guard let img = NSImage(contentsOfFile: path),
          let cg = img.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
        fatalError("Failed to load image: \(path)")
    }
    return cg
}

func saveJPEG(_ ctx: CGContext, to path: String) {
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

func drawAspectFill(_ ctx: CGContext, image: CGImage, in rect: CGRect, flipHoriz: Bool = false) {
    let iw = CGFloat(image.width), ih = CGFloat(image.height)
    let scale = max(rect.width / iw, rect.height / ih)
    let dw = iw * scale, dh = ih * scale
    let dx = rect.midX - dw / 2.0
    let dy = rect.midY - dh / 2.0
    ctx.saveGState()
    ctx.clip(to: rect)
    if flipHoriz {
        ctx.translateBy(x: rect.midX, y: 0)
        ctx.scaleBy(x: -1, y: 1)
        ctx.translateBy(x: -rect.midX, y: 0)
    }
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

func drawText(_ ctx: CGContext, _ str: String, at point: CGPoint, font: NSFont, color: NSColor, align: NSTextAlignment = .left, maxWidth: CGFloat = 2000) {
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

func drawPill(_ ctx: CGContext, text: String, centerX: CGFloat, bottomY: CGFloat, bg: NSColor, fg: NSColor, fontSize: CGFloat, padX: CGFloat, padY: CGFloat) {
    let font = NSFont.systemFont(ofSize: fontSize, weight: .bold)
    let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: fg]
    let sz = (text as NSString).size(withAttributes: attrs)
    let pw = sz.width + padX * 2
    let ph = sz.height + padY * 2
    let rect = CGRect(x: centerX - pw / 2, y: bottomY, width: pw, height: ph)
    drawRoundedRect(ctx, rect: rect, radius: ph / 2, fill: bg)
    ctx.saveGState()
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: false)
    (text as NSString).draw(at: CGPoint(x: rect.minX + padX, y: rect.minY + padY - 1), withAttributes: attrs)
    NSGraphicsContext.restoreGraphicsState()
    ctx.restoreGState()
}

func applyCIFilter(_ image: CGImage, name: String, params: [String: Any] = [:]) -> CGImage {
    let ciCtx = CIContext()
    var ciImg = CIImage(cgImage: image)
    if let f = CIFilter(name: name) {
        f.setValue(ciImg, forKey: kCIInputImageKey)
        for (k, v) in params { f.setValue(v, forKey: k) }
        if let out = f.outputImage { ciImg = out }
    }
    return ciCtx.createCGImage(ciImg, from: ciImg.extent)!
}

func drawGlassBadge(_ ctx: CGContext, rect: CGRect, radius: CGFloat, tint: NSColor, border: NSColor) {
    ctx.saveGState()
    ctx.setShadow(offset: CGSize(width: 0, height: -18), blur: 50, color: NSColor(white: 0, alpha: 0.45).cgColor)
    drawRoundedRect(ctx, rect: rect, radius: radius, fill: tint, stroke: border, lineWidth: 3)
    ctx.restoreGState()
}

// ============================================================================
// 1. CENTSWEEP (Unified Dark Emerald + Frosted Glass 0.00 Ring Widget)
// ============================================================================
do {
    let csHeader = loadCGImage("\(art)/centsweep_header_final_1797870402067.jpg")
    // Header 5244x2950: already crisp & exact concept
    let hCtx = makeContext(width: 5244, height: 2950)
    drawAspectFill(hCtx, image: csHeader, in: CGRect(x: 0, y: 0, width: 5244, height: 2950))
    saveJPEG(hCtx, to: "\(repo)/resource/banner/CentSweep/header-5244x2950.jpg")

    // Search Results 3840x2560: Same emerald wave backdrop + left headline + right glass 0.00 widget
    let sCtx = makeContext(width: 3840, height: 2560)
    // Draw emerald wave background cleanly scaled, then shift focal widget right
    // Use left/background tone gradient + wave crop from csHeader
    let bgGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x050d0a).cgColor,
        nsColor(0x07110d).cgColor,
        nsColor(0x0d2219).cgColor
    ] as CFArray, locations: [0, 0.5, 1])!
    sCtx.drawLinearGradient(bgGrad, start: CGPoint(x: 0, y: 2560), end: CGPoint(x: 3840, y: 0), options: [])

    // Subtle emerald glow wave without the center widget ghosting
    let glowGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x57d99f, alpha: 0.16).cgColor,
        nsColor(0x57d99f, alpha: 0.04).cgColor,
        nsColor(0x07110d, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.45, 1])!
    sCtx.drawRadialGradient(glowGrad, startCenter: CGPoint(x: 2720, y: 1280), startRadius: 80, endCenter: CGPoint(x: 2720, y: 1280), endRadius: 1450, options: [])

    // Clean sweeping mint arc across the background
    sCtx.saveGState()
    sCtx.setStrokeColor(nsColor(0x57d99f, alpha: 0.25).cgColor)
    sCtx.setLineWidth(10)
    sCtx.setShadow(offset: .zero, blur: 40, color: nsColor(0x57d99f, alpha: 0.5).cgColor)
    sCtx.move(to: CGPoint(x: -100, y: 380))
    sCtx.addCurve(to: CGPoint(x: 3940, y: 1860), control1: CGPoint(x: 1300, y: 650), control2: CGPoint(x: 2600, y: 1350))
    sCtx.strokePath()
    sCtx.restoreGState()

    // Left typography (in safe zone)
    drawText(sCtx, "Zero", at: CGPoint(x: 380, y: 1620), font: NSFont.systemFont(ofSize: 290, weight: .bold), color: .white)
    drawText(sCtx, "Balance", at: CGPoint(x: 380, y: 1290), font: NSFont.systemFont(ofSize: 290, weight: .bold), color: nsColor(0x57d99f))
    drawRoundedRect(sCtx, rect: CGRect(x: 390, y: 920, width: 240, height: 14), radius: 7, fill: nsColor(0x57d99f))

    // Right frosted-glass 0.00 ring widget (cropped cleanly from header center & framed)
    let wRect = CGRect(x: 1980, y: 540, width: 1480, height: 1480)
    drawGlassBadge(sCtx, rect: wRect, radius: 130, tint: nsColor(0x13261e, alpha: 0.78), border: nsColor(0x57d99f, alpha: 0.38))

    // Draw vector ring + 0.00 inside glass widget for razor-sharp quality
    let cCenter = CGPoint(x: wRect.midX, y: wRect.midY + 60)
    let ringR: CGFloat = 430
    sCtx.saveGState()
    sCtx.setLineWidth(54)
    sCtx.setLineCap(.round)
    sCtx.setStrokeColor(nsColor(0xffffff, alpha: 0.12).cgColor)
    sCtx.addArc(center: cCenter, radius: ringR, startAngle: 0, endAngle: .pi * 2, clockwise: false)
    sCtx.strokePath()

    sCtx.setStrokeColor(nsColor(0x57d99f).cgColor)
    sCtx.setShadow(offset: .zero, blur: 36, color: nsColor(0x57d99f, alpha: 0.65).cgColor)
    sCtx.addArc(center: cCenter, radius: ringR, startAngle: .pi * 0.5, endAngle: -.pi * 0.32, clockwise: true)
    sCtx.strokePath()
    sCtx.restoreGState()

    drawText(sCtx, "0.00", at: CGPoint(x: wRect.minX, y: cCenter.y + 115), font: NSFont.monospacedDigitSystemFont(ofSize: 230, weight: .bold), color: nsColor(0x57d99f), align: .center, maxWidth: wRect.width)
    drawPill(sCtx, text: "CLEAN", centerX: wRect.midX, bottomY: wRect.minY + 120, bg: nsColor(0x57d99f, alpha: 0.18), fg: nsColor(0x57d99f), fontSize: 54, padX: 56, padY: 22)

    saveJPEG(sCtx, to: "\(repo)/resource/banner/CentSweep/search-results-3840x2560.jpg")
}

// ============================================================================
// 2. NIGHTWELL (Unified Twilight Window + Sunset + Moon + Waves + Sleep Cycle Ring)
// ============================================================================
do {
    let nwHeader = loadCGImage("\(art)/nightwell_header_final_1797870409737.jpg")

    func drawSleepBadge(_ ctx: CGContext, rect: CGRect, title: String?) {
        drawGlassBadge(ctx, rect: rect, radius: 96, tint: nsColor(0x061325, alpha: 0.72), border: nsColor(0x38bdf8, alpha: 0.35))
        let cCenter = CGPoint(x: rect.midX, y: rect.midY + (title != nil ? 55 : 0))
        let rOuter = rect.width * 0.34
        let rInner = rect.width * 0.25

        ctx.saveGState()
        ctx.setLineCap(.round)
        // Outer track & arc (Deep Sleep)
        ctx.setLineWidth(rect.width * 0.042)
        ctx.setStrokeColor(nsColor(0xffffff, alpha: 0.1).cgColor)
        ctx.addArc(center: cCenter, radius: rOuter, startAngle: 0, endAngle: .pi * 2, clockwise: false)
        ctx.strokePath()

        ctx.setStrokeColor(nsColor(0x38bdf8).cgColor)
        ctx.setShadow(offset: .zero, blur: 28, color: nsColor(0x38bdf8, alpha: 0.6).cgColor)
        ctx.addArc(center: cCenter, radius: rOuter, startAngle: .pi * 0.5, endAngle: -.pi * 0.85, clockwise: true)
        ctx.strokePath()

        // Inner track & arc (REM / Recovery)
        ctx.setShadow(offset: .zero, blur: 0, color: nil)
        ctx.setStrokeColor(nsColor(0xffffff, alpha: 0.08).cgColor)
        ctx.addArc(center: cCenter, radius: rInner, startAngle: 0, endAngle: .pi * 2, clockwise: false)
        ctx.strokePath()

        ctx.setStrokeColor(nsColor(0xf59e0b, alpha: 0.92).cgColor)
        ctx.addArc(center: cCenter, radius: rInner, startAngle: .pi * 0.5, endAngle: -.pi * 0.45, clockwise: true)
        ctx.strokePath()
        ctx.restoreGState()

        if let t = title {
            drawPill(ctx, text: t, centerX: rect.midX, bottomY: rect.minY + rect.height * 0.08, bg: nsColor(0x38bdf8, alpha: 0.16), fg: nsColor(0x38bdf8), fontSize: rect.width * 0.044, padX: rect.width * 0.05, padY: rect.width * 0.018)
        }
    }

    // Header 5244x2950: Twilight scene + integrated sleep cycle badge on right-center safe zone
    let hCtx = makeContext(width: 5244, height: 2950)
    drawAspectFill(hCtx, image: nwHeader, in: CGRect(x: 0, y: 0, width: 5244, height: 2950))
    drawSleepBadge(hCtx, rect: CGRect(x: 3280, y: 820, width: 1120, height: 1120), title: "SLEEP CYCLES")
    saveJPEG(hCtx, to: "\(repo)/resource/banner/Nightwell/header-5244x2950.jpg")

    // Search Results 3840x2560: Same twilight scene + Deeper Rest left + Sleep Cycles badge right
    let sCtx = makeContext(width: 3840, height: 2560)
    drawAspectFill(sCtx, image: nwHeader, in: CGRect(x: 0, y: 0, width: 3840, height: 2560))
    let leftShade = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
        nsColor(0x061325, alpha: 0.88).cgColor,
        nsColor(0x061325, alpha: 0.55).cgColor,
        nsColor(0x061325, alpha: 0.0).cgColor
    ] as CFArray, locations: [0, 0.36, 0.65])!
    sCtx.drawLinearGradient(leftShade, start: CGPoint(x: 0, y: 1280), end: CGPoint(x: 2600, y: 1280), options: [])

    drawText(sCtx, "Deeper", at: CGPoint(x: 360, y: 1620), font: NSFont.systemFont(ofSize: 280, weight: .bold), color: .white)
    drawText(sCtx, "Rest", at: CGPoint(x: 360, y: 1300), font: NSFont.systemFont(ofSize: 280, weight: .bold), color: nsColor(0x38bdf8))
    drawRoundedRect(sCtx, rect: CGRect(x: 370, y: 930, width: 220, height: 14), radius: 7, fill: nsColor(0xf59e0b))

    drawSleepBadge(sCtx, rect: CGRect(x: 2120, y: 580, width: 1320, height: 1320), title: "SLEEP CYCLES")
    saveJPEG(sCtx, to: "\(repo)/resource/banner/Nightwell/search-results-3840x2560.jpg")
}

// ============================================================================
// 3. FILTER STUDIO (Unified iPad-style 3-Frame Filter Carousel on #070A12)
// ============================================================================
do {
    // Use clean right/left region or architectural photo with NO diagonal split line for pure filter look
    let rawSrc = loadCGImage("\(art)/filter_studio_header_b_1797870003679.jpg")
    let fw = CGFloat(rawSrc.width), fh = CGFloat(rawSrc.height)
    // Right half of mountain lake has zero split line — clean full photograph!
    let cleanLake = rawSrc.cropping(to: CGRect(x: fw * 0.54, y: 0, width: fw * 0.46, height: fh))!
    let rawLook    = applyCIFilter(cleanLake, name: "CIColorControls", params: [kCIInputSaturationKey: 0.65, kCIInputContrastKey: 0.90])
    let cinemaLook = applyCIFilter(cleanLake, name: "CIColorControls", params: [kCIInputSaturationKey: 1.32, kCIInputContrastKey: 1.15, kCIInputBrightnessKey: 0.03])
    let noirLook   = applyCIFilter(cleanLake, name: "CIPhotoEffectNoir")

    func drawFilterCarousel(_ ctx: CGContext, area: CGRect, cardW: CGFloat, cardH: CGFloat, gap: CGFloat, pillFont: CGFloat) {
        let midX = area.midX
        let midY = area.midY

        let leftRect   = CGRect(x: midX - cardW/2 - gap - cardW, y: midY - cardH/2, width: cardW, height: cardH)
        let centerRect = CGRect(x: midX - cardW/2,               y: midY - cardH/2, width: cardW, height: cardH)
        let rightRect  = CGRect(x: midX + cardW/2 + gap,         y: midY - cardH/2, width: cardW, height: cardH)

        // Side cards (slightly dimmed, neutral border)
        for (r, img, lbl) in [(leftRect, rawLook, "ORIGINAL"), (rightRect, noirLook, "NOIR")] {
            ctx.saveGState()
            let path = CGPath(roundedRect: r, cornerWidth: 42, cornerHeight: 42, transform: nil)
            ctx.addPath(path)
            ctx.clip()
            drawAspectFill(ctx, image: img, in: r)
            ctx.setFillColor(nsColor(0x070A12, alpha: 0.28).cgColor)
            ctx.fill(r)
            ctx.restoreGState()
            drawRoundedRect(ctx, rect: r, radius: 42, stroke: nsColor(0xffffff, alpha: 0.16), lineWidth: 3)
            drawPill(ctx, text: lbl, centerX: r.midX, bottomY: r.minY + 34, bg: nsColor(0x070A12, alpha: 0.78), fg: nsColor(0xffffff, alpha: 0.85), fontSize: pillFont * 0.88, padX: 28, padY: 12)
        }

        // Center active card (with FilterStudio signature #F6D743 golden frame & pill)
        ctx.saveGState()
        ctx.setShadow(offset: CGSize(width: 0, height: -20), blur: 60, color: nsColor(0x000000, alpha: 0.75).cgColor)
        drawRoundedRect(ctx, rect: centerRect, radius: 46, fill: nsColor(0x070A12))
        ctx.restoreGState()

        ctx.saveGState()
        let cPath = CGPath(roundedRect: centerRect, cornerWidth: 46, cornerHeight: 46, transform: nil)
        ctx.addPath(cPath)
        ctx.clip()
        drawAspectFill(ctx, image: cinemaLook, in: centerRect)
        ctx.restoreGState()

        drawRoundedRect(ctx, rect: centerRect, radius: 46, stroke: nsColor(0xF6D743), lineWidth: 6)
        drawPill(ctx, text: "CINEMA", centerX: centerRect.midX, bottomY: centerRect.minY + 38, bg: nsColor(0xF6D743), fg: nsColor(0x070A12), fontSize: pillFont, padX: 38, padY: 14)
    }

    // Header 5244x2950
    let hCtx = makeContext(width: 5244, height: 2950)
    let bg = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x05070D).cgColor, nsColor(0x0d1527).cgColor, nsColor(0x070A12).cgColor] as CFArray, locations: [0, 0.5, 1])!
    hCtx.drawLinearGradient(bg, start: CGPoint(x: 0, y: 2950), end: CGPoint(x: 5244, y: 0), options: [])
    drawFilterCarousel(hCtx, area: CGRect(x: 0, y: 0, width: 5244, height: 2950), cardW: 1960, cardH: 1780, gap: 110, pillFont: 42)
    saveJPEG(hCtx, to: "\(repo)/resource/banner/FilterStudio/header-5244x2950.jpg")

    // Search Results 3840x2560 (same #070A12 + carousel on right + Live Filters on left)
    let sCtx = makeContext(width: 3840, height: 2560)
    sCtx.drawLinearGradient(bg, start: CGPoint(x: 0, y: 2560), end: CGPoint(x: 3840, y: 0), options: [])
    drawFilterCarousel(sCtx, area: CGRect(x: 1580, y: 180, width: 2040, height: 2200), cardW: 900, cardH: 1460, gap: 60, pillFont: 32)

    let lFade = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x070A12, alpha: 0.98).cgColor, nsColor(0x070A12, alpha: 0.92).cgColor, nsColor(0x070A12, alpha: 0.0).cgColor] as CFArray, locations: [0, 0.36, 0.56])!
    sCtx.drawLinearGradient(lFade, start: CGPoint(x: 0, y: 1280), end: CGPoint(x: 2600, y: 1280), options: [])

    drawText(sCtx, "Live", at: CGPoint(x: 280, y: 1620), font: NSFont.systemFont(ofSize: 240, weight: .bold), color: .white)
    drawText(sCtx, "Filters", at: CGPoint(x: 280, y: 1330), font: NSFont.systemFont(ofSize: 240, weight: .bold), color: nsColor(0xF6D743))
    drawRoundedRect(sCtx, rect: CGRect(x: 290, y: 980, width: 220, height: 14), radius: 7, fill: nsColor(0x4C8DFF))
    saveJPEG(sCtx, to: "\(repo)/resource/banner/FilterStudio/search-results-3840x2560.jpg")
}

// ============================================================================
// 4. NOIR STUDIO (Unified Charcoal #121316 + #BB5756 Monochrome Carousel + Split)
// ============================================================================
do {
    let noirRef = loadCGImage("\(art)/noir_studio_search_results_a_1797870429860.jpg")
    // Crop the right architectural split square from noirRef (approx right 54% of the image)
    let rw = CGFloat(noirRef.width), rh = CGFloat(noirRef.height)
    let cropRect = CGRect(x: rw * 0.455, y: rh * 0.125, width: rw * 0.465, height: rh * 0.75)
    let archPhoto = noirRef.cropping(to: cropRect)!
    // Pure B&W right section without crimson split line for side cards
    let cleanMonoCrop = noirRef.cropping(to: CGRect(x: rw * 0.61, y: rh * 0.125, width: rw * 0.31, height: rh * 0.75))!
    let pureBW    = applyCIFilter(cleanMonoCrop, name: "CISepiaTone", params: [kCIInputIntensityKey: 0.35])
    let monoHigh  = applyCIFilter(cleanMonoCrop, name: "CIPhotoEffectMono")

    func drawNoirCarousel(_ ctx: CGContext, area: CGRect, cardW: CGFloat, cardH: CGFloat, gap: CGFloat, pillFont: CGFloat) {
        let midX = area.midX
        let midY = area.midY

        let leftRect   = CGRect(x: midX - cardW/2 - gap - cardW, y: midY - cardH/2, width: cardW, height: cardH)
        let centerRect = CGRect(x: midX - cardW/2,               y: midY - cardH/2, width: cardW, height: cardH)
        let rightRect  = CGRect(x: midX + cardW/2 + gap,         y: midY - cardH/2, width: cardW, height: cardH)

        // Side cards
        for (r, img, lbl) in [(leftRect, monoHigh, "MONO"), (rightRect, pureBW, "VINTAGE")] {
            ctx.saveGState()
            let path = CGPath(roundedRect: r, cornerWidth: 40, cornerHeight: 40, transform: nil)
            ctx.addPath(path)
            ctx.clip()
            drawAspectFill(ctx, image: img, in: r)
            ctx.setFillColor(nsColor(0x121316, alpha: 0.30).cgColor)
            ctx.fill(r)
            ctx.restoreGState()
            drawRoundedRect(ctx, rect: r, radius: 40, stroke: nsColor(0xffffff, alpha: 0.14), lineWidth: 3)
            drawPill(ctx, text: lbl, centerX: r.midX, bottomY: r.minY + 34, bg: nsColor(0x121316, alpha: 0.80), fg: nsColor(0xffffff, alpha: 0.85), fontSize: pillFont * 0.88, padX: 28, padY: 12)
        }

        // Center card: signature Color -> B&W split with #BB5756 crimson divider & frame
        ctx.saveGState()
        ctx.setShadow(offset: CGSize(width: 0, height: -20), blur: 60, color: nsColor(0x000000, alpha: 0.8).cgColor)
        drawRoundedRect(ctx, rect: centerRect, radius: 44, fill: nsColor(0x121316))
        ctx.restoreGState()

        ctx.saveGState()
        let cPath = CGPath(roundedRect: centerRect, cornerWidth: 44, cornerHeight: 44, transform: nil)
        ctx.addPath(cPath)
        ctx.clip()
        drawAspectFill(ctx, image: archPhoto, in: centerRect)
        ctx.restoreGState()

        drawRoundedRect(ctx, rect: centerRect, radius: 44, stroke: nsColor(0xBB5756), lineWidth: 6)
        drawPill(ctx, text: "NOIR", centerX: centerRect.midX, bottomY: centerRect.minY + 38, bg: nsColor(0xBB5756), fg: .white, fontSize: pillFont, padX: 44, padY: 14)
    }

    // Header 5244x2950
    let hCtx = makeContext(width: 5244, height: 2950)
    let bg = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x0d0e10).cgColor, nsColor(0x1a1b1f).cgColor, nsColor(0x121316).cgColor] as CFArray, locations: [0, 0.5, 1])!
    hCtx.drawLinearGradient(bg, start: CGPoint(x: 0, y: 2950), end: CGPoint(x: 5244, y: 0), options: [])
    drawNoirCarousel(hCtx, area: CGRect(x: 0, y: 0, width: 5244, height: 2950), cardW: 1840, cardH: 1820, gap: 110, pillFont: 42)
    saveJPEG(hCtx, to: "\(repo)/resource/banner/NoirStudio/header-5244x2950.jpg")

    // Search Results 3840x2560
    let sCtx = makeContext(width: 3840, height: 2560)
    sCtx.drawLinearGradient(bg, start: CGPoint(x: 0, y: 2560), end: CGPoint(x: 3840, y: 0), options: [])
    drawNoirCarousel(sCtx, area: CGRect(x: 1620, y: 180, width: 2000, height: 2200), cardW: 900, cardH: 1460, gap: 60, pillFont: 32)

    let lFade = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [nsColor(0x121316, alpha: 0.99).cgColor, nsColor(0x121316, alpha: 0.94).cgColor, nsColor(0x121316, alpha: 0.0).cgColor] as CFArray, locations: [0, 0.38, 0.58])!
    sCtx.drawLinearGradient(lFade, start: CGPoint(x: 0, y: 1280), end: CGPoint(x: 2600, y: 1280), options: [])

    drawText(sCtx, "Pure", at: CGPoint(x: 200, y: 1580), font: NSFont.systemFont(ofSize: 210, weight: .bold), color: .white)
    drawText(sCtx, "Monochrome", at: CGPoint(x: 200, y: 1350), font: NSFont.systemFont(ofSize: 135, weight: .bold), color: .white)
    drawRoundedRect(sCtx, rect: CGRect(x: 210, y: 1050, width: 380, height: 14), radius: 7, fill: nsColor(0xBB5756))
    saveJPEG(sCtx, to: "\(repo)/resource/banner/NoirStudio/search-results-3840x2560.jpg")
}
