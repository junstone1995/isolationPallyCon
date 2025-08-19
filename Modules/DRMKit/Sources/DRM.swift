//
//  DRM.swift
//  isolationPallycon
//
//  Created by junseoklee on 8/14/25.
//

import Foundation

import DRMInterface
#if canImport(PallyConFPSSDK)
import PallyConFPSSDK
#endif

public final class DRM: DRMProvider {
    public init() {}
    public func setup() {
        // 실제 PallyCon 초기화/세션 준비 로직
        // 예) PallyConManager.shared.initialize(...)
        print("DRMKit.setup() - real")
    }

    public func play(drmToken: String) {
        // 실제 FairPlay 처리/라이선스 요청 로직
        print("DRMKit.play() - token: \(drmToken)")
    }
}
