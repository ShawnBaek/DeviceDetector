//
//  DeviceOptionSet.swift
//  
//
//  Created by Sungwook Baek on 2022/05/14.
//

import Foundation

//https://www.theiphonewiki.com/wiki/Models

public struct DeviceOptionSet: OptionSet, Sendable {
    #if arch(arm64_32) || arch(arm) || arch(i386) || arch(wasm32)
    /// `Int` has only 32 bits on older Apple Watch models, 32-bit Android and Wasm.
    public typealias RawValue = Int64
    #else
    public typealias RawValue = Int
    #endif

    public let rawValue: RawValue
    public static let unrecognized   = DeviceOptionSet(rawValue: 1 << 0)
    
    //MARK: iPhone
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone6S = Older.iPhone6S
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone6SPlus = Older.iPhone6SPlus
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone7 = Older.iPhone7
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone7Plus = Older.iPhone7Plus
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone8 = Older.iPhone8
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone8Plus = Older.iPhone8Plus
    
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhoneX = Older.iPhoneX
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhoneXS = Older.iPhoneXS
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhoneXR = Older.iPhoneXR
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhoneXSMax = Older.iPhoneXSMax
    
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone11 = Older.iPhone11
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone12 = Older.iPhone12
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone13 = Older.iPhone13
    
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhoneSE1 = Older.iPhoneSE1
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhoneSE2 = Older.iPhoneSE2
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhoneSE3 = Older.iPhoneSE3
    
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhoneMini = Older.iPhoneMini
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhonePro = Older.iPhonePro
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhoneProMax = Older.iPhoneProMax
    
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone14 = Older.iPhone14
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone14Plus = Older.iPhone14Plus
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone14Pro = Older.iPhone14Pro
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPhone14ProMax = Older.iPhone14ProMax
    
    public static let iPhone15 = DeviceOptionSet(rawValue: 1 << 24)
    public static let iPhone15Plus = DeviceOptionSet(rawValue: 1 << 25)
    public static let iPhone15Pro = DeviceOptionSet(rawValue: 1 << 26)
    public static let iPhone15ProMax = DeviceOptionSet(rawValue: 1 << 27)
    
    public static let iPhone16 = DeviceOptionSet(rawValue: 1 << 28)
    public static let iPhone16Plus = DeviceOptionSet(rawValue: 1 << 29)
    public static let iPhone16Pro = DeviceOptionSet(rawValue: 1 << 30)
    public static let iPhone16ProMax = DeviceOptionSet(rawValue: 1 << 31)
    public static let iPhone16E = DeviceOptionSet(rawValue: 1 << 32)
    
    public static let iPhone17 = DeviceOptionSet(rawValue: 1 << 33)
    public static let iPhone17Pro = DeviceOptionSet(rawValue: 1 << 34)
    public static let iPhone17ProMax = DeviceOptionSet(rawValue: 1 << 35)
    public static let iPhoneAir = DeviceOptionSet(rawValue: 1 << 36)
    public static let iPhone17E = DeviceOptionSet(rawValue: 1 << 37)
    
    public static let iPhone18Pro = DeviceOptionSet(rawValue: 1 << 38)
    public static let iPhone18ProMax = DeviceOptionSet(rawValue: 1 << 39)
    public static let iPhoneDuo = DeviceOptionSet(rawValue: 1 << 40)
    
    public static let iPhoneSESet: DeviceOptionSet = [Older.iPhoneSE1, Older.iPhoneSE2, Older.iPhoneSE3]
    public static let iPhonePlusSet: DeviceOptionSet = [Older.iPhone6SPlus, Older.iPhone7Plus, Older.iPhone8Plus]
    public static let iPhone4_7inchSet: DeviceOptionSet = [Older.iPhoneSE2, Older.iPhoneSE3, Older.iPhone6S, Older.iPhone7, Older.iPhone8]
    public static let iPhone4inchSet: DeviceOptionSet = [Older.iPhoneSE1]
    public static let iPhoneSet: DeviceOptionSet = [
        .iPhoneSESet, .iPhonePlusSet, .iPhone4_7inchSet, .iPhone4inchSet,
        Older.iPhoneX, Older.iPhoneXS, Older.iPhoneXR, Older.iPhoneXSMax,
        Older.iPhone11, Older.iPhone12, Older.iPhone13, Older.iPhoneMini, Older.iPhonePro, Older.iPhoneProMax,
        Older.iPhone14, Older.iPhone14Plus, Older.iPhone14Pro, Older.iPhone14ProMax,
        .iPhone15, .iPhone15Plus, .iPhone15Pro, .iPhone15ProMax,
        .iPhone16, .iPhone16Plus, .iPhone16Pro, .iPhone16ProMax, .iPhone16E,
        .iPhone17, .iPhone17Pro, .iPhone17ProMax, .iPhoneAir, .iPhone17E,
        .iPhone18Pro, .iPhone18ProMax, .iPhoneDuo
    ]
    public static let iPhoneSafeAreaSet: DeviceOptionSet = iPhoneSet.subtracting(iPhone4inchSet).subtracting(iPhone4_7inchSet).subtracting(iPhonePlusSet)
    
    //MARK: iPad
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPad5 = Older.iPad5
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPad6 = Older.iPad6
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPad7 = Older.iPad7
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPad8 = Older.iPad8
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPad9 = Older.iPad9
    
    public static let iPadMini  = DeviceOptionSet(rawValue: 1 << 55)
    public static let iPadAir = DeviceOptionSet(rawValue: 1 << 56)
    
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPadPro9_7inch = Older.iPadPro9_7inch
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPadPro10_5inch = Older.iPadPro10_5inch
    public static let iPadPro11inch   = DeviceOptionSet(rawValue: 1 << 59)
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPadPro12_9inch = Older.iPadPro12_9inch
    public static let iPadPro13inch    = DeviceOptionSet(rawValue: 1 << 61)
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPad10 = Older.iPad10
    public static let iPad11           = DeviceOptionSet(rawValue: 1 << 63)

    public static let iPadProSet: DeviceOptionSet = [Older.iPadPro9_7inch, Older.iPadPro10_5inch, .iPadPro11inch, Older.iPadPro12_9inch, .iPadPro13inch]
    public static let iPadSet: DeviceOptionSet = [Older.iPad5, Older.iPad6, Older.iPad7, Older.iPad8, Older.iPad9, Older.iPad10, .iPad11, .iPadAir, .iPadMini, .iPadProSet]
    
    //MARK: iPod
    @available(*, deprecated, message: "Released more than four years ago")
    public static let iPod = Older.iPod
    
    //MARK: Apple Watch
    public static let appleWatchSeries9 = DeviceOptionSet(rawValue: 1 << 41)
    public static let appleWatchSeries10 = DeviceOptionSet(rawValue: 1 << 42)
    public static let appleWatchSeries11 = DeviceOptionSet(rawValue: 1 << 43)
    public static let appleWatchSeries12 = DeviceOptionSet(rawValue: 1 << 44)
    public static let appleWatchUltra = DeviceOptionSet(rawValue: 1 << 45)
    public static let appleWatchSE = DeviceOptionSet(rawValue: 1 << 46)
    public static let appleWatchSet: DeviceOptionSet = [
        .appleWatchSeries9, .appleWatchSeries10, .appleWatchSeries11, .appleWatchSeries12,
        .appleWatchUltra, .appleWatchSE, Older.appleWatchSeries8OrEarlier
    ]

    public init(rawValue: RawValue) {
        self.rawValue = rawValue
    }

    /// The devices released more than four years ago. The library uses these names, because the
    /// public ones are deprecated.
    enum Older {
        static let appleWatchSeries8OrEarlier = DeviceOptionSet(rawValue: 1 << 47)
        static let iPhone6S = DeviceOptionSet(rawValue: 1 << 1)
        static let iPhone6SPlus = DeviceOptionSet(rawValue: 1 << 2)
        static let iPhone7 = DeviceOptionSet(rawValue: 1 << 3)
        static let iPhone7Plus = DeviceOptionSet(rawValue: 1 << 4)
        static let iPhone8 = DeviceOptionSet(rawValue: 1 << 5)
        static let iPhone8Plus = DeviceOptionSet(rawValue: 1 << 6)
        static let iPhoneX = DeviceOptionSet(rawValue: 1 << 7)
        static let iPhoneXS = DeviceOptionSet(rawValue: 1 << 8)
        static let iPhoneXR = DeviceOptionSet(rawValue: 1 << 9)
        static let iPhoneXSMax = DeviceOptionSet(rawValue: 1 << 10)
        static let iPhone11 = DeviceOptionSet(rawValue: 1 << 11)
        static let iPhone12 = DeviceOptionSet(rawValue: 1 << 12)
        static let iPhone13 = DeviceOptionSet(rawValue: 1 << 13)
        static let iPhoneSE1 = DeviceOptionSet(rawValue: 1 << 14)
        static let iPhoneSE2 = DeviceOptionSet(rawValue: 1 << 15)
        static let iPhoneSE3 = DeviceOptionSet(rawValue: 1 << 16)
        static let iPhoneMini = DeviceOptionSet(rawValue: 1 << 17)
        static let iPhonePro = DeviceOptionSet(rawValue: 1 << 18)
        static let iPhoneProMax = DeviceOptionSet(rawValue: 1 << 19)
        static let iPhone14 = DeviceOptionSet(rawValue: 1 << 20)
        static let iPhone14Plus = DeviceOptionSet(rawValue: 1 << 21)
        static let iPhone14Pro = DeviceOptionSet(rawValue: 1 << 22)
        static let iPhone14ProMax = DeviceOptionSet(rawValue: 1 << 23)
        static let iPad5 = DeviceOptionSet(rawValue: 1 << 50)
        static let iPad6 = DeviceOptionSet(rawValue: 1 << 51)
        static let iPad7 = DeviceOptionSet(rawValue: 1 << 52)
        static let iPad8 = DeviceOptionSet(rawValue: 1 << 53)
        static let iPad9 = DeviceOptionSet(rawValue: 1 << 54)
        static let iPadPro9_7inch = DeviceOptionSet(rawValue: 1 << 57)
        static let iPadPro10_5inch = DeviceOptionSet(rawValue: 1 << 58)
        static let iPadPro12_9inch = DeviceOptionSet(rawValue: 1 << 60)
        static let iPad10 = DeviceOptionSet(rawValue: 1 << 62)
        static let iPod = DeviceOptionSet(rawValue: 1 << 49)
    }
}
