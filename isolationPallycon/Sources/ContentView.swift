import SwiftUI

import DRMInterface
import DRMRuntime

public struct ContentView: View {
    public init() {}

    public var body: some View {
        Text(Bundle.main.object(forInfoDictionaryKey: "BASE_URL") as? String ?? "")
            .padding()
            .onAppear {
                boot()
            }
    }
}

func boot() {
    let drm = DRMFactory.make()
    drm.setup()
    drm.play(drmToken: "sample-token")
    print("실행")
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
