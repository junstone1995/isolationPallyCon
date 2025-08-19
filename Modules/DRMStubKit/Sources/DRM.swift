//
//  DRM.swift
//  isolationPallycon
//
//  Created by junseoklee on 8/14/25.
//

import Foundation
import DRMInterface

public final class DRM: DRMProvider {
    public init() {}
    public func setup() {
        // 시뮬레이터 대체 로직
        print("DRMStubKit.setup() - simulator mock")
    }

    public func play(drmToken: String) {
        // 대체 동작 (로그/얼럿 등)
        print("DRMStubKit.play() - simulator mock, token: \(drmToken)")
    }
}
