//
//  DRMFactory+Impl.swift
//  DRMKit
//
//  Created by junseoklee on 8/14/25.
//

import DRMInterface

public extension DRMFactory {
    static func make() -> DRMProvider { DRM() }
}
