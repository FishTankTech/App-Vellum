// MenuBarIcon.swift

import Cocoa

/// Vellum's status item mark, traced from menubar-icon.png.
enum MenuBarIcon {
    static func make() -> NSImage {
        let canvas = NSSize(width: 18, height: 18)

        // flipped: true — coordinates below are PNG pixels, origin top left.
        let image = NSImage(size: canvas, flipped: true) { rect in
            let path = NSBezierPath()
            path.move(to: NSPoint(x: 250.75, y: 265))
            path.line(to: NSPoint(x: 514.5, y: 797))
            path.line(to: NSPoint(x: 773.75, y: 265.25))
            path.line(to: NSPoint(x: 671.2, y: 265.25))
            // Rounded corner above the notch
            path.curve(to: NSPoint(x: 637.41, y: 285.72),
                       controlPoint1: NSPoint(x: 657.23, y: 265.25),
                       controlPoint2: NSPoint(x: 645.04, y: 270.34))
            path.line(to: NSPoint(x: 583.25, y: 395))
            path.line(to: NSPoint(x: 645.5, y: 395.75))
            path.line(to: NSPoint(x: 544, y: 600.75))
            path.line(to: NSPoint(x: 378.5, y: 265.5))
            path.close()

            // Scale the mark to fit the canvas and center it.
            let bounds = path.bounds
            let scale = min(rect.width / bounds.width, rect.height / bounds.height)
            var transform = AffineTransform.identity
            transform.translate(x: rect.midX, y: rect.midY)
            transform.scale(scale)
            transform.translate(x: -bounds.midX, y: -bounds.midY)
            path.transform(using: transform)

            NSColor.black.setFill()
            path.fill()
            return true
        }

        image.isTemplate = true
        image.accessibilityDescription = "Vellum"
        return image
    }
}