//
//  DeviceDetector.swift
//  DeviceDetector
//
//  Created by BaekSungwook on 5/14/22.
//  Copyright © 2022 BaekSungwook. All rights reserved.
//
import Foundation
#if canImport(UIKit) && !os(watchOS)
import UIKit
#endif

public final class DeviceDetector {
    public static let current = DeviceDetector()
    public let device: DeviceOptionSet
    public let deviceName: String
    public let isiPad: Bool
    public let isiPhone: Bool
    public let hasSafeArea: Bool
    private let deviceDict: [String: String]
    private init(identifier: String? = nil) {
        if let appleDevices = Bundle.module.url(forResource: "Device", withExtension: "plist"),
           let data = try? Data(contentsOf: appleDevices),
           let dict = try? PropertyListDecoder().decode([String: String].self, from: data) {
            deviceDict = dict
        }
        else {
            deviceDict = [:]
        }
        #if canImport(UIKit) && !os(watchOS)
        deviceName = UIDevice.current.deviceName(id: identifier, dict: deviceDict) ?? ""
        device = UIDevice.current.device(name: deviceName)
        #else
        deviceName = DeviceParser.deviceName(id: identifier, dict: deviceDict) ?? ""
        device = DeviceParser.device(name: deviceName)
        #endif
        isiPad = device.isSubset(of: .iPadSet)
        isiPhone = device.isSubset(of: .iPhoneSet)
        if isiPhone, device.isSubset(of: .iPhoneSafeAreaSet) {
            hasSafeArea = true
        }
        else {
            hasSafeArea = false
        }
    }
    
    public convenience init?(id identifier: String) {
        self.init(identifier: identifier)
    }
}
