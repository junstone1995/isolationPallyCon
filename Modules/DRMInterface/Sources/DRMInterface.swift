//
//  DRM.swift
//  isolationPallycon
//
//  Created by junseoklee on 8/14/25.
//

import Foundation

public protocol DRMProvider {
    func setup()
    func play(drmToken: String)
}

public enum DRMFactory { }
