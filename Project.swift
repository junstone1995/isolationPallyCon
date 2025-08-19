import ProjectDescription

let configurations: [Configuration] = [
    .debug(
        name: "dev",
        xcconfig: .relativeToRoot("Configurations/Dev.xcconfig")
    ),
    .debug(
        name: "stg",
        xcconfig: .relativeToRoot("Configurations/Stg.xcconfig")
    ),
    .release(
        name: "release",
        xcconfig: .relativeToRoot("Configurations/Release.xcconfig")
    ),
]

let settings = Settings.settings(
    base: [:], // 공통 빌드 설정이 필요하면 여기에 (최소 OS는 xcconfig에서 관리)
    configurations: configurations,
    defaultSettings: .recommended
)

let project = Project(
    name: "isolationPallycon",
    settings: settings,
    targets: [
        // 0) 공통 인터페이스 모듈 (앱은 여기에만 의존)
        .target(
            name: "DRMInterface",
            destinations: [.iPhone, .iPad],
            product: .framework,
            bundleId: "dev.tuist.DRMInterface",
            infoPlist: .default,
            sources: ["Modules/DRMInterface/Sources/**"],
            resources: [],
            dependencies: []
        ),
        // 1) 실제 구현 (PallyCon 포함) — 디바이스용
        .target(
            name: "DRMKit",
            destinations: [.iPhone, .iPad],
            product: .framework,
            bundleId: "dev.tuist.DRMKit",
            infoPlist: .default,
            sources: ["Modules/DRMKit/Sources/**"],
            resources: [],
            dependencies: [
                .target(name: "DRMInterface"),
                .framework(path: "ThirdParty/PallyConFPSSDK.framework")
            ],
            settings: .settings(base: [
                "PRODUCT_NAME": "DRMRuntime",
                "PRODUCT_MODULE_NAME": "DRMRuntime",
                "SWIFT_MODULE_NAME": "DRMRuntime",
                "DEFINES_MODULE": "YES"
             ])
        ),
        // 2) 대체 구현 (PallyCon 제외) — 시뮬레이터용
        .target(
            name: "DRMStubKit",
            destinations: [.iPhone, .iPad],
            product: .framework,
            bundleId: "dev.tuist.DRMStubKit",
            infoPlist: .default,
            sources: ["Modules/DRMStubKit/Sources/**"],
            resources: [],
            dependencies: [
                .target(name: "DRMInterface")
            ],
            settings: .settings(base: [
                "PRODUCT_NAME": "DRMRuntime",
                "PRODUCT_MODULE_NAME": "DRMRuntime",
                "SWIFT_MODULE_NAME": "DRMRuntime",
                "DEFINES_MODULE": "YES"
             ])
        ),
        // 3) 디바이스용 앱 타깃 (실제 DRM)
        .target(
            name: "isolationPallycon-Device",
            destinations: [.iPhone, .iPad],
            product: .app,
            bundleId: "dev.tuist.isolationPallycon",
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                    "BASE_URL": "https://$(BASE_URL)"
                ]
            ),
            sources: ["isolationPallycon/Sources/**"],
            resources: ["isolationPallycon/Resources/**"],
            dependencies: [
                .external(name: "Alamofire"),
                .external(name: "NidThirdPartyLogin"),
                .target(name: "DRMKit")
            ]
        ),
        // 4) 시뮬레이터용 앱 타깃 (Stub DRM)
        .target(
            name: "isolationPallycon-Sim",
            destinations: [.iPhone, .iPad],
            product: .app,
            bundleId: "dev.tuist.isolationPallycon.sim",
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                    "BASE_URL": "https://$(BASE_URL)"
                ]
            ),
            sources: ["isolationPallycon/Sources/**"],
            resources: ["isolationPallycon/Resources/**"],
            dependencies: [
                .external(name: "Alamofire"),
                .external(name: "NidThirdPartyLogin"),
                .target(name: "DRMStubKit")
            ]
        ),
        // 5) 테스트 타깃 (시뮬레이터 앱에 붙임 — 필요시 Device용으로 바꿔도 됨)
        .target(
            name: "isolationPallyconTests",
            destinations: [.iPhone, .iPad],
            product: .unitTests,
            bundleId: "dev.tuist.isolationPallyconTests",
            infoPlist: .default,
            sources: ["isolationPallycon/Tests/**"],
            resources: [],
            dependencies: [
                .target(name: "isolationPallycon-Sim")
            ]
        ),
    ],
    // (선택) 스킴 생성 — 스킴 선택 편하게
    schemes: [
        .scheme(
               name: "isolationPallycon-Device",
               shared: true,
               buildAction: .buildAction(
                   targets: [.target("isolationPallycon-Device")]
               ),
               runAction: .runAction(
                   configuration: .configuration("dev"),
                   executable: .target("isolationPallycon-Device")
               ),
               archiveAction: .archiveAction(
                   configuration: .configuration("release")
               )
           ),
           .scheme(
               name: "isolationPallycon-Sim",
               shared: true,
               buildAction: .buildAction(
                   targets: [.target("isolationPallycon-Sim")]
               ),
               runAction: .runAction(
                   configuration: .configuration("dev"),
                   executable: .target("isolationPallycon-Sim")
               )
           )
    ]
)
