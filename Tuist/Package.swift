// swift-tools-version: 6.0
import PackageDescription

#if TUIST
import struct ProjectDescription.PackageSettings

let packageSettings = PackageSettings(
    // (옵션) 제품 타입 강제
    productTypes: [
        // "Alamofire": .framework,
        "NidThirdPartyLogin": .framework
    ],
    // ⚠️ 여기서 패키지 프로젝트에도 우리와 같은 구성 이름을 추가
    baseSettings: .settings(
        configurations: [
            .debug(name: "dev"),
            .debug(name: "stg"),
            .release(name: "release")
        ]
    )
)
#endif

let package = Package(
    name: "isolationPallycon",
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git",
                 from: "5.10.0"),
        .package(url: "https://github.com/naver/naveridlogin-sdk-ios-swift", exact: "5.0.1")
                 ]
)
