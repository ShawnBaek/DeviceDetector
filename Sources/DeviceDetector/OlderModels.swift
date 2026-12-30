#if canImport(CoreGraphics)
import CoreGraphics
#else
import Foundation
#endif

extension DeviceModel {
    typealias Older = (name: String, device: DeviceOptionSet, width: CGFloat, height: CGFloat)

    /// The deprecated models by name, with the portrait size of the screen in points.
    static let older: [Older] = [
        ("iPhone 6S", DeviceOptionSet.Older.iPhone6S, 375, 667),
        ("iPhone 6S Plus", DeviceOptionSet.Older.iPhone6SPlus, 414, 736),
        ("iPhone SE (1st generation)", DeviceOptionSet.Older.iPhoneSE1, 320, 568),
        ("iPhone 7", DeviceOptionSet.Older.iPhone7, 375, 667),
        ("iPhone 7 Plus", DeviceOptionSet.Older.iPhone7Plus, 414, 736),
        ("iPhone 8", DeviceOptionSet.Older.iPhone8, 375, 667),
        ("iPhone 8 Plus", DeviceOptionSet.Older.iPhone8Plus, 414, 736),
        ("iPhone X", DeviceOptionSet.Older.iPhoneX, 375, 812),
        ("iPhone XS", DeviceOptionSet.Older.iPhoneXS, 375, 812),
        ("iPhone XS Max", DeviceOptionSet.Older.iPhoneXSMax, 414, 896),
        ("iPhone XR", DeviceOptionSet.Older.iPhoneXR, 414, 896),
        ("iPhone 11", DeviceOptionSet.Older.iPhone11, 414, 896),
        ("iPhone 11 Pro", DeviceOptionSet.Older.iPhonePro, 375, 812),
        ("iPhone 11 Pro Max", DeviceOptionSet.Older.iPhoneProMax, 414, 896),
        ("iPhone SE (2nd generation)", DeviceOptionSet.Older.iPhoneSE2, 375, 667),
        ("iPhone 12 mini", DeviceOptionSet.Older.iPhoneMini, 375, 812),
        ("iPhone 12", DeviceOptionSet.Older.iPhone12, 390, 844),
        ("iPhone 12 Pro", DeviceOptionSet.Older.iPhonePro, 390, 844),
        ("iPhone 12 Pro Max", DeviceOptionSet.Older.iPhoneProMax, 428, 926),
        ("iPhone 13 Pro", DeviceOptionSet.Older.iPhonePro, 390, 844),
        ("iPhone 13 Pro Max", DeviceOptionSet.Older.iPhoneProMax, 428, 926),
        ("iPhone 13 mini", DeviceOptionSet.Older.iPhoneMini, 375, 812),
        ("iPhone 13", DeviceOptionSet.Older.iPhone13, 390, 844),
        ("iPhone SE (3rd generation)", DeviceOptionSet.Older.iPhoneSE3, 375, 667),
        ("iPhone 14", DeviceOptionSet.Older.iPhone14, 390, 844),
        ("iPhone 14 Plus", DeviceOptionSet.Older.iPhone14Plus, 428, 926),
        ("iPhone 14 Pro", DeviceOptionSet.Older.iPhone14Pro, 393, 852),
        ("iPhone 14 Pro Max", DeviceOptionSet.Older.iPhone14ProMax, 430, 932),
        ("iPad mini 4", DeviceOptionSet.iPadMini, 768, 1024),
        ("iPad Air 2", DeviceOptionSet.iPadAir, 768, 1024),
        ("iPad Pro (9.7-inch)", DeviceOptionSet.Older.iPadPro9_7inch, 768, 1024),
        ("iPad Pro (12.9-inch)", DeviceOptionSet.Older.iPadPro12_9inch, 1024, 1366),
        ("iPad (5th generation)", DeviceOptionSet.Older.iPad5, 768, 1024),
        ("iPad Pro (12.9-inch)(2nd generation)", DeviceOptionSet.Older.iPadPro12_9inch, 1024, 1366),
        ("iPad Pro (10.5-inch)", DeviceOptionSet.Older.iPadPro10_5inch, 834, 1112),
        ("iPad (6th generation)", DeviceOptionSet.Older.iPad6, 768, 1024),
        ("iPad (7th generation)", DeviceOptionSet.Older.iPad7, 810, 1080),
        ("iPad Pro (11-inch)", DeviceOptionSet.iPadPro11inch, 834, 1194),
        ("iPad Pro (12.9-inch)(3rd generation)", DeviceOptionSet.Older.iPadPro12_9inch, 1024, 1366),
        ("iPad Pro (11-inch)(2nd generation)", DeviceOptionSet.iPadPro11inch, 834, 1194),
        ("iPad Pro (12.9-inch)(4th generation)", DeviceOptionSet.Older.iPadPro12_9inch, 1024, 1366),
        ("iPad mini (5th generation)", DeviceOptionSet.iPadMini, 768, 1024),
        ("iPad Air (3rd generation)", DeviceOptionSet.iPadAir, 834, 1112),
        ("iPad (8th generation)", DeviceOptionSet.Older.iPad8, 810, 1080),
        ("iPad (9th generation)", DeviceOptionSet.Older.iPad9, 810, 1080),
        ("iPad Air (4th generation)", DeviceOptionSet.iPadAir, 820, 1180),
        ("iPad Pro (11-inch)(3rd generation)", DeviceOptionSet.iPadPro11inch, 834, 1194),
        ("iPad Pro (12.9-inch)(5th generation)", DeviceOptionSet.Older.iPadPro12_9inch, 1024, 1366),
        ("iPad Air (5th generation)", DeviceOptionSet.iPadAir, 820, 1180),
        ("iPad (10th generation)", DeviceOptionSet.Older.iPad10, 820, 1180),
        ("iPad mini (6th generation)", DeviceOptionSet.iPadMini, 744, 1133),
        ("iPad Pro (11-inch)(4th generation)", DeviceOptionSet.iPadPro11inch, 834, 1194),
        ("iPad Pro (12.9-inch)(6th generation)", DeviceOptionSet.Older.iPadPro12_9inch, 1024, 1366),
        ("iPod touch (7th generation)", DeviceOptionSet.Older.iPod, 320, 568),
        ("Apple Watch Ultra (49mm)", DeviceOptionSet.appleWatchUltra, 205, 251),
        ("Apple Watch Series 8 (45mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 198, 242),
        ("Apple Watch Series 8 (41mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 176, 215),
        ("Apple Watch SE (44mm) (2nd generation)", DeviceOptionSet.appleWatchSE, 184, 224),
        ("Apple Watch SE (40mm) (2nd generation)", DeviceOptionSet.appleWatchSE, 162, 197),
        ("Apple Watch Series 7 (45mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 198, 242),
        ("Apple Watch Series 7 (41mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 176, 215),
        ("Apple Watch Series 6 (44mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 184, 224),
        ("Apple Watch Series 6 (40mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 162, 197),
        ("Apple Watch SE (44mm)", DeviceOptionSet.appleWatchSE, 184, 224),
        ("Apple Watch SE (40mm)", DeviceOptionSet.appleWatchSE, 162, 197),
        ("Apple Watch Series 5 (44mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 184, 224),
        ("Apple Watch Series 5 (40mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 162, 197),
        ("Apple Watch Series 4 (44mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 184, 224),
        ("Apple Watch Series 4 (40mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 162, 197),
        ("Apple Watch Series 3 (42mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 156, 195),
        ("Apple Watch Series 3 (38mm)", DeviceOptionSet.Older.appleWatchSeries8OrEarlier, 136, 170),
    ]

    var olderModel: Older? {
        Self.older.first { $0.name == rawValue }
    }
}
