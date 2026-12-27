/// Every iPhone, iPad, iPod touch and Apple Watch that DeviceDetector knows. The raw value is the model's name.
///
/// The models released in the last four years are supported: their heights are measured. The older
/// ones are deprecated. DeviceDetector still recognizes them and gives the heights of the supported
/// model with the closest screen size.
///
/// A new model needs a case here and in ``supported``, its identifiers in `Device.plist` and a
/// measurement in `DeviceLayoutTable.swift`.
public enum DeviceModel: String, CaseIterable, Sendable {
    // MARK: Supported
    case iPhone18Pro = "iPhone 18 Pro"
    case iPhone18ProMax = "iPhone 18 Pro Max"
    case iPhoneDuo = "iPhone Duo"
    case iPhone17Pro = "iPhone 17 Pro"
    case iPhone17ProMax = "iPhone 17 Pro Max"
    case iPhone17 = "iPhone 17"
    case iPhoneAir = "iPhone Air"
    case iPhone17E = "iPhone 17e"
    case iPhone16Pro = "iPhone 16 Pro"
    case iPhone16ProMax = "iPhone 16 Pro Max"
    case iPhone16 = "iPhone 16"
    case iPhone16Plus = "iPhone 16 Plus"
    case iPhone16E = "iPhone 16e"
    case iPhone15Pro = "iPhone 15 Pro"
    case iPhone15ProMax = "iPhone 15 Pro Max"
    case iPhone15 = "iPhone 15"
    case iPhone15Plus = "iPhone 15 Plus"
    case iPadMiniA20Pro = "iPad mini (A20 Pro)"
    case iPadMini7 = "iPad mini (7th generation)"
    case iPadPro11inchM5 = "iPad Pro 11-inch (M5)"
    case iPadPro13inchM5 = "iPad Pro 13-inch (M5)"
    case iPadPro11inchM4 = "iPad Pro (11-inch)(5th generation)"
    case iPadPro13inchM4 = "iPad Pro (13-inch)"
    case iPadAir11inchM4 = "iPad Air 11-inch (M4)"
    case iPadAir13inchM4 = "iPad Air 13-inch (M4)"
    case iPadAir11inchM3 = "iPad Air 11-inch (M3)"
    case iPadAir13inchM3 = "iPad Air 13-inch (M3)"
    case iPadAir11inchM2 = "iPad Air 11-inch (M2)"
    case iPadAir13inchM2 = "iPad Air 13-inch (M2)"
    case iPad11 = "iPad (11th generation)"
    case appleWatchSeries12_46mm = "Apple Watch Series 12 (46mm)"
    case appleWatchSeries12_42mm = "Apple Watch Series 12 (42mm)"
    case appleWatchUltra4 = "Apple Watch Ultra 4 (49mm)"
    case appleWatchSeries11_46mm = "Apple Watch Series 11 (46mm)"
    case appleWatchSeries11_42mm = "Apple Watch Series 11 (42mm)"
    case appleWatchUltra3 = "Apple Watch Ultra 3 (49mm)"
    case appleWatchSE3_44mm = "Apple Watch SE 3 (44mm)"
    case appleWatchSE3_40mm = "Apple Watch SE 3 (40mm)"
    case appleWatchSeries10_46mm = "Apple Watch Series 10 (46mm)"
    case appleWatchSeries10_42mm = "Apple Watch Series 10 (42mm)"
    case appleWatchSeries9_45mm = "Apple Watch Series 9 (45mm)"
    case appleWatchSeries9_41mm = "Apple Watch Series 9 (41mm)"
    case appleWatchUltra2 = "Apple Watch Ultra 2 (49mm)"

    // MARK: Deprecated
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone6S = "iPhone 6S"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone6SPlus = "iPhone 6S Plus"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhoneSE1 = "iPhone SE (1st generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone7 = "iPhone 7"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone7Plus = "iPhone 7 Plus"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone8 = "iPhone 8"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone8Plus = "iPhone 8 Plus"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhoneX = "iPhone X"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhoneXS = "iPhone XS"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhoneXSMax = "iPhone XS Max"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhoneXR = "iPhone XR"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone11 = "iPhone 11"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone11Pro = "iPhone 11 Pro"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone11ProMax = "iPhone 11 Pro Max"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhoneSE2 = "iPhone SE (2nd generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone12Mini = "iPhone 12 mini"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone12 = "iPhone 12"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone12Pro = "iPhone 12 Pro"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone12ProMax = "iPhone 12 Pro Max"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone13Pro = "iPhone 13 Pro"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone13ProMax = "iPhone 13 Pro Max"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone13Mini = "iPhone 13 mini"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone13 = "iPhone 13"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhoneSE3 = "iPhone SE (3rd generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone14 = "iPhone 14"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone14Plus = "iPhone 14 Plus"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone14Pro = "iPhone 14 Pro"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPhone14ProMax = "iPhone 14 Pro Max"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadMini4 = "iPad mini 4"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadAir2 = "iPad Air 2"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro9_7inch = "iPad Pro (9.7-inch)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro12_9inch1 = "iPad Pro (12.9-inch)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPad5 = "iPad (5th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro12_9inch2 = "iPad Pro (12.9-inch)(2nd generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro10_5inch = "iPad Pro (10.5-inch)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPad6 = "iPad (6th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPad7 = "iPad (7th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro11inch1 = "iPad Pro (11-inch)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro12_9inch3 = "iPad Pro (12.9-inch)(3rd generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro11inch2 = "iPad Pro (11-inch)(2nd generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro12_9inch4 = "iPad Pro (12.9-inch)(4th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadMini5 = "iPad mini (5th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadAir3 = "iPad Air (3rd generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPad8 = "iPad (8th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPad9 = "iPad (9th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadAir4 = "iPad Air (4th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro11inch3 = "iPad Pro (11-inch)(3rd generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro12_9inch5 = "iPad Pro (12.9-inch)(5th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadAir5 = "iPad Air (5th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPad10 = "iPad (10th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadMini6 = "iPad mini (6th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro11inch4 = "iPad Pro (11-inch)(4th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPadPro12_9inch6 = "iPad Pro (12.9-inch)(6th generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case iPodTouch7 = "iPod touch (7th generation)"

    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchUltra1 = "Apple Watch Ultra (49mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries8_45mm = "Apple Watch Series 8 (45mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries8_41mm = "Apple Watch Series 8 (41mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSE2_44mm = "Apple Watch SE (44mm) (2nd generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSE2_40mm = "Apple Watch SE (40mm) (2nd generation)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries7_45mm = "Apple Watch Series 7 (45mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries7_41mm = "Apple Watch Series 7 (41mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries6_44mm = "Apple Watch Series 6 (44mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries6_40mm = "Apple Watch Series 6 (40mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSE1_44mm = "Apple Watch SE (44mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSE1_40mm = "Apple Watch SE (40mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries5_44mm = "Apple Watch Series 5 (44mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries5_40mm = "Apple Watch Series 5 (40mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries4_44mm = "Apple Watch Series 4 (44mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries4_40mm = "Apple Watch Series 4 (40mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries3_42mm = "Apple Watch Series 3 (42mm)"
    @available(*, deprecated, message: "Released more than four years ago, so its heights are not measured")
    case appleWatchSeries3_38mm = "Apple Watch Series 3 (38mm)"

    /// The models released in the last four years, whose heights are measured.
    public static let supported: [DeviceModel] = [
        .iPhone18Pro, .iPhone18ProMax, .iPhoneDuo, .iPhone17Pro, .iPhone17ProMax, .iPhone17,
        .iPhoneAir, .iPhone17E, .iPhone16Pro, .iPhone16ProMax, .iPhone16, .iPhone16Plus,
        .iPhone16E,
        .iPhone15Pro, .iPhone15ProMax, .iPhone15, .iPhone15Plus,
        .iPadMiniA20Pro, .iPadMini7, .iPadPro11inchM5, .iPadPro13inchM5,
        .iPadPro11inchM4, .iPadPro13inchM4, .iPadAir11inchM4, .iPadAir13inchM4, .iPadAir11inchM3,
        .iPadAir13inchM3, .iPadAir11inchM2, .iPadAir13inchM2, .iPad11,
        .appleWatchSeries12_46mm, .appleWatchSeries12_42mm, .appleWatchUltra4,
        .appleWatchSeries11_46mm, .appleWatchSeries11_42mm, .appleWatchUltra3,
        .appleWatchSE3_44mm, .appleWatchSE3_40mm, .appleWatchSeries10_46mm,
        .appleWatchSeries10_42mm, .appleWatchSeries9_45mm, .appleWatchSeries9_41mm,
        .appleWatchUltra2,
    ]

    /// Every model, the deprecated ones included.
    public static let allCases = supported + older.compactMap { DeviceModel(rawValue: $0.name) }

    /// The device, or the group of devices, that the model belongs to.
    public var device: DeviceOptionSet {
        switch self {
        case .iPhone18Pro: return .iPhone18Pro
        case .iPhone18ProMax: return .iPhone18ProMax
        case .iPhoneDuo: return .iPhoneDuo
        case .iPhone17Pro: return .iPhone17Pro
        case .iPhone17ProMax: return .iPhone17ProMax
        case .iPhone17: return .iPhone17
        case .iPhoneAir: return .iPhoneAir
        case .iPhone17E: return .iPhone17E
        case .iPhone16Pro: return .iPhone16Pro
        case .iPhone16ProMax: return .iPhone16ProMax
        case .iPhone16: return .iPhone16
        case .iPhone16Plus: return .iPhone16Plus
        case .iPhone16E: return .iPhone16E
        case .iPhone15Pro: return .iPhone15Pro
        case .iPhone15ProMax: return .iPhone15ProMax
        case .iPhone15: return .iPhone15
        case .iPhone15Plus: return .iPhone15Plus
        case .iPadMiniA20Pro, .iPadMini7: return .iPadMini
        case .iPadPro11inchM5, .iPadPro11inchM4: return .iPadPro11inch
        case .iPadPro13inchM5, .iPadPro13inchM4: return .iPadPro13inch
        case .iPadAir11inchM4, .iPadAir13inchM4, .iPadAir11inchM3, .iPadAir13inchM3,
            .iPadAir11inchM2, .iPadAir13inchM2: return .iPadAir
        case .iPad11: return .iPad11
        case .appleWatchSeries12_46mm, .appleWatchSeries12_42mm: return .appleWatchSeries12
        case .appleWatchUltra4, .appleWatchUltra3, .appleWatchUltra2: return .appleWatchUltra
        case .appleWatchSeries11_46mm, .appleWatchSeries11_42mm: return .appleWatchSeries11
        case .appleWatchSE3_44mm, .appleWatchSE3_40mm: return .appleWatchSE
        case .appleWatchSeries10_46mm, .appleWatchSeries10_42mm: return .appleWatchSeries10
        case .appleWatchSeries9_45mm, .appleWatchSeries9_41mm: return .appleWatchSeries9
        default: return olderModel?.device ?? .unrecognized
        }
    }
}
