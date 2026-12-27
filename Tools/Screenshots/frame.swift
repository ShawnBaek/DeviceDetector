// Puts a screenshot from `simctl io screenshot` in the frame that the Simulator app draws around it.
// The frame and the shape of the screen are the files that Xcode installs. For an iPhone with a scale of 3.
//
//   swift frame.swift "iPhone 18 Pro" screenshot.png framed.png
import AppKit

let arguments = CommandLine.arguments
let type = "/Library/Developer/CoreSimulator/Profiles/DeviceTypes/\(arguments[1]).simdevicetype/Contents/Resources/"

func dictionary(_ path: String) -> [String: Any] {
    let data = FileManager.default.contents(atPath: path)!
    if path.hasSuffix("json") { return try! JSONSerialization.jsonObject(with: data) as! [String: Any] }
    return try! PropertyListSerialization.propertyList(from: data, format: nil) as! [String: Any]
}

let profile = dictionary(type + "profile.plist")
let chromeName = (profile["chromeIdentifier"] as! String).components(separatedBy: ".").last!
let chromeFolder = "/Library/Developer/DeviceKit/Chrome/\(chromeName).devicechrome/Contents/Resources/"
let chrome = dictionary(chromeFolder + "chrome.json")
let images = chrome["images"] as! [String: Any]

func number(_ value: Any?) -> CGFloat { CGFloat((value as! NSNumber).doubleValue) }
func pdf(_ path: String) -> CGPDFPage { CGPDFDocument(URL(fileURLWithPath: path) as CFURL)!.page(at: 1)! }
func part(_ key: String) -> CGPDFPage { pdf(chromeFolder + (images[key] as! String) + ".pdf") }
func size(_ page: CGPDFPage) -> CGSize { page.getBoxRect(.mediaBox).size }

let screenshot = NSImage(contentsOfFile: arguments[2])!.cgImage(forProposedRect: nil, context: nil, hints: nil)!
let scale: CGFloat = 3
let screen = CGSize(width: CGFloat(screenshot.width) / scale, height: CGFloat(screenshot.height) / scale)

// The width of the frame around the screen.
let border = (size(part("composite")).width - screen.width) / 2
let margin: CGFloat = 12  // Room for the buttons.
let outside = CGRect(x: margin, y: margin, width: screen.width + 2 * border, height: screen.height + 2 * border)
let canvas = CGSize(width: outside.maxX + margin, height: outside.maxY + margin)

let context = CGContext(data: nil, width: Int(canvas.width * scale), height: Int(canvas.height * scale),
                        bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!,
                        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
context.scaleBy(x: scale, y: scale)
context.interpolationQuality = .high

/// Draws a page into a rectangle measured from the top left.
func draw(_ page: CGPDFPage, in rect: CGRect) {
    let box = page.getBoxRect(.mediaBox)
    context.saveGState()
    context.translateBy(x: rect.minX, y: canvas.height - rect.maxY)
    context.scaleBy(x: rect.width / box.width, y: rect.height / box.height)
    context.translateBy(x: -box.minX, y: -box.minY)
    context.drawPDFPage(page)
    context.restoreGState()
}

// The buttons are behind the frame.
let padding = images["padding"] as! [String: Any]
for input in chrome["inputs"] as? [[String: Any]] ?? [] {
    let button = pdf(chromeFolder + (input["image"] as! String) + ".pdf"), buttonSize = size(button)
    let offset = (input["offsets"] as! [String: [String: Any]])["normal"]!
    let x = number(offset["x"]), y = number(offset["y"])
    let isLeft = input["anchor"] as! String == "left"
    let center = CGPoint(x: (isLeft ? outside.minX - number(padding["width"]) : outside.maxX + number(padding["width"])) + x,
                         y: outside.minY + y)
    draw(button, in: CGRect(x: center.x - buttonSize.width / 2, y: center.y - buttonSize.height / 2,
                            width: buttonSize.width, height: buttonSize.height))
}

draw(part("composite"), in: outside)

// The screen, cut to its shape.
let position = CGRect(x: outside.minX + border, y: outside.minY + border, width: screen.width, height: screen.height)
let shape = CGContext(data: nil, width: screenshot.width, height: screenshot.height, bitsPerComponent: 8, bytesPerRow: 0,
                      space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
let mask = pdf(type + (profile["framebufferMask"] as! String) + ".pdf"), maskSize = size(mask)
shape.scaleBy(x: CGFloat(screenshot.width) / maskSize.width, y: CGFloat(screenshot.height) / maskSize.height)
shape.drawPDFPage(mask)
shape.setBlendMode(.sourceIn)
shape.draw(screenshot, in: CGRect(origin: .zero, size: maskSize))
context.draw(shape.makeImage()!, in: CGRect(x: position.minX, y: canvas.height - position.maxY, width: screen.width, height: screen.height))

try! NSBitmapImageRep(cgImage: context.makeImage()!).representation(using: .png, properties: [:])!
    .write(to: URL(fileURLWithPath: arguments[3]))
