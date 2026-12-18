import SpriteKit
import SwiftUI

@main
struct GameApp: App {
    @State private var scene: GameScene = {
        let scene = GameScene(size: CGSize(width: 390, height: 844))
        scene.scaleMode = .resizeFill
        return scene
    }()

    var body: some Scene {
        WindowGroup {
            // 120 = ProMotion; other displays cap at their own rate. Info.plist unlocks >60 Hz on iPhone.
            SpriteView(scene: scene, preferredFramesPerSecond: 120, options: [.ignoresSiblingOrder])
                .ignoresSafeArea()
                .statusBarHidden()
                .persistentSystemOverlays(.hidden)
                .task { GameCenter.authenticate() }
        }
    }
}
