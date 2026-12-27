import AppKit
// Draws the app icon: a plain printer without any brand, and a drawn print coming out of it. Usage: make-icon out.iconset
let dir = CommandLine.arguments[1]
try! FileManager.default.createDirectory(atPath: dir, withIntermediateDirectories: true)
let cs = CGColorSpace(name: CGColorSpace.sRGB)!
func rgb(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat, _ a: CGFloat = 1) -> CGColor { CGColor(srgbRed: r, green: g, blue: b, alpha: a) }

func draw(_ px: Int) -> Data {
    let s = CGFloat(px)
    let c = CGContext(data: nil, width: px, height: px, bitsPerComponent: 8, bytesPerRow: 0, space: cs, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    c.scaleBy(x: s, y: s)       // everything below is in parts of the icon's width, from the bottom left
    func round(_ r: CGRect, _ k: CGFloat) -> CGPath { CGPath(roundedRect: r, cornerWidth: k, cornerHeight: k, transform: nil) }
    func box(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat) -> CGRect { CGRect(x: x, y: y, width: w, height: h) }
    func fade(_ p: CGPath, _ top: CGColor, _ bottom: CGColor) {
        let b = p.boundingBox
        c.saveGState(); c.addPath(p); c.clip()
        c.drawLinearGradient(CGGradient(colorsSpace: cs, colors: [top, bottom] as CFArray, locations: nil)!, start: CGPoint(x: 0, y: b.maxY), end: CGPoint(x: 0, y: b.minY), options: [])
        c.restoreGState()
    }
    func shadowed(_ dy: CGFloat, _ blur: CGFloat, _ a: CGFloat, _ body: () -> Void) {
        c.saveGState(); c.setShadow(offset: CGSize(width: 0, height: -dy * s), blur: blur * s, color: rgb(0.02, 0.05, 0.22, a)); c.beginTransparencyLayer(auxiliaryInfo: nil); body(); c.endTransparencyLayer(); c.restoreGState()
    }
    // A print with a white border: evening sky, sun and hills.
    func print(_ r: CGRect, border b: CGFloat) {
        c.setFillColor(rgb(1, 1, 1)); c.addPath(round(r, 0.012)); c.fillPath()
        let p = r.insetBy(dx: b, dy: b), w = p.width, h = p.height
        func at(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: p.minX + x * w, y: p.minY + y * h) }
        c.saveGState(); c.clip(to: p)
        c.drawLinearGradient(CGGradient(colorsSpace: cs, colors: [rgb(0.42, 0.24, 0.66), rgb(0.96, 0.36, 0.46), rgb(1.0, 0.76, 0.36)] as CFArray, locations: [0, 0.48, 1])!, start: at(0, 1), end: at(0, 0.24), options: [])
        let sun = 0.125 * w; c.setFillColor(rgb(1, 0.95, 0.72)); c.fillEllipse(in: CGRect(x: at(0.66, 0).x - sun, y: at(0, 0.56).y - sun, width: 2 * sun, height: 2 * sun))
        func hill(_ k: CGColor, _ y0: CGFloat, _ pts: [(CGFloat, CGFloat, CGFloat, CGFloat, CGFloat, CGFloat)]) {
            c.move(to: at(0, 0)); c.addLine(to: at(0, y0)); for q in pts { c.addCurve(to: at(q.4, q.5), control1: at(q.0, q.1), control2: at(q.2, q.3)) }
            c.addLine(to: at(1, 0)); c.closePath(); c.setFillColor(k); c.fillPath()
        }
        hill(rgb(0.72, 0.22, 0.46), 0.42, [(0.12, 0.58, 0.22, 0.68, 0.34, 0.60), (0.50, 0.48, 0.58, 0.36, 0.72, 0.42), (0.82, 0.46, 0.92, 0.52, 1, 0.50)])
        hill(rgb(0.33, 0.13, 0.42), 0.26, [(0.18, 0.22, 0.30, 0.20, 0.46, 0.30), (0.62, 0.40, 0.76, 0.40, 1, 0.24)])
        c.restoreGState()
    }

    let tile = round(box(0.098, 0.098, 0.804, 0.804), 0.181)
    c.addPath(tile); c.clip()
    fade(tile, rgb(0.38, 0.72, 1.0), rgb(0.13, 0.36, 0.90))
    // Paper waiting at the back
    shadowed(0.006, 0.02, 0.25) { c.setFillColor(rgb(0.90, 0.95, 1.0)); c.addPath(round(box(0.330, 0.600, 0.340, 0.205), 0.018)); c.fillPath() }
    // The printer
    shadowed(0.016, 0.045, 0.45) { fade(round(box(0.205, 0.360, 0.590, 0.310), 0.062), rgb(1, 1, 1), rgb(0.84, 0.88, 0.95)) }
    c.setFillColor(rgb(0.72, 0.78, 0.88, 0.8)); c.fill(box(0.205, 0.560, 0.590, max(0.006, 1 / s)))
    c.setFillColor(rgb(0.13, 0.17, 0.30)); c.addPath(round(box(0.272, 0.432, 0.456, 0.050), 0.025)); c.fillPath()
    if px >= 32 {
        for (i, k) in [rgb(0.05, 0.70, 0.93), rgb(0.93, 0.18, 0.55), rgb(1.0, 0.80, 0.12), rgb(0.15, 0.17, 0.24)].enumerated() { c.setFillColor(k); c.fillEllipse(in: box(0.556 + CGFloat(i) * 0.048, 0.597, 0.034, 0.034)) }
    }
    // The print, coming out of the slot
    c.saveGState(); c.clip(to: box(0, 0, 1, 0.457))
    shadowed(0.012, 0.035, 0.45) { print(box(0.315, 0.170, 0.370, 0.330), border: 0.026) }
    c.clip(to: box(0.315, 0, 0.370, 1))     // the slot's shadow falls on the print only
    c.drawLinearGradient(CGGradient(colorsSpace: cs, colors: [rgb(0.05, 0.06, 0.2, 0.42), rgb(0.05, 0.06, 0.2, 0)] as CFArray, locations: nil)!, start: CGPoint(x: 0, y: 0.457), end: CGPoint(x: 0, y: 0.415), options: [])
    c.restoreGState()
    return NSBitmapImageRep(cgImage: c.makeImage()!).representation(using: .png, properties: [:])!
}
for n in [16, 32, 128, 256, 512] {
    try! draw(n).write(to: URL(fileURLWithPath: "\(dir)/icon_\(n)x\(n).png"))
    try! draw(n * 2).write(to: URL(fileURLWithPath: "\(dir)/icon_\(n)x\(n)@2x.png"))
}
