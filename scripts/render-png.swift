// Renders every SVG in assets/ to PNG at several sizes, using macOS's built-in
// SVG renderer (AppKit). Output: assets/png/<group>/<name>-<longest-edge>.png
// Usage: swift scripts/render-png.swift   (run from the repo root, macOS only)
import AppKit

let fm = FileManager.default
let root = URL(fileURLWithPath: fm.currentDirectoryPath)
let assets = root.appendingPathComponent("assets")
let out = assets.appendingPathComponent("png")
let groups = ["logos", "marks", "app-icons"]
let tiers = [128, 512, 1024, 2048]          // longest edge, in pixels
let srgb = CGColorSpace(name: CGColorSpace.sRGB)!

func render(_ svg: URL, longest: Int, to dest: URL) throws {
    guard let img = NSImage(contentsOf: svg) else { throw NSError(domain: "load \(svg.path)", code: 1) }
    let s = img.size
    let scale = CGFloat(longest) / max(s.width, s.height)
    let w = Int((s.width * scale).rounded()), h = Int((s.height * scale).rounded())
    let ctx = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0,
                        space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    ctx.interpolationQuality = .high
    ctx.setShouldAntialias(true)
    NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: false)
    img.draw(in: NSRect(x: 0, y: 0, width: w, height: h))
    NSGraphicsContext.current = nil
    let rep = NSBitmapImageRep(cgImage: ctx.makeImage()!)
    let data = rep.representation(using: .png, properties: [:])!
    try data.write(to: dest)
}

for g in groups {
    let dir = assets.appendingPathComponent(g)
    let dst = out.appendingPathComponent(g)
    try fm.createDirectory(at: dst, withIntermediateDirectories: true)
    let svgs = try fm.contentsOfDirectory(at: dir, includingPropertiesForKeys: nil)
        .filter { $0.pathExtension == "svg" }.sorted { $0.path < $1.path }
    for svg in svgs {
        let name = svg.deletingPathExtension().lastPathComponent
        // Favicons are pixel-hinted for their native size: render 1x, 2x, 4x, 8x of it.
        var sizes = tiers
        if name.hasPrefix("favicon-"), let n = Int(name.dropFirst(8)) { sizes = [n, n * 2, n * 4, n * 8] }
        for px in sizes {
            let dest = dst.appendingPathComponent("\(name)-\(px).png")
            try render(svg, longest: px, to: dest)
            print("assets/png/\(g)/\(dest.lastPathComponent)")
        }
    }
}
