import GameCore
import SpriteKit

final class GameScene: SKScene {
    private var clock = FixedStep(hz: 60)
    private var lastUpdate: TimeInterval?
    private let player = SKShapeNode(circleOfRadius: 24)
    private var angle = 0.0
    private var previousAngle = 0.0

    override func didMove(to view: SKView) {
        backgroundColor = .black
        anchorPoint = CGPoint(x: 0.5, y: 0.5)
        player.fillColor = .systemTeal
        player.strokeColor = .clear
        addChild(player)
    }

    override func update(_ currentTime: TimeInterval) {
        let elapsed = lastUpdate.map { currentTime - $0 } ?? 0
        lastUpdate = currentTime

        // Simulation: fixed 60 Hz steps. Replace with your game's state update.
        for _ in 0..<clock.advance(by: elapsed) {
            previousAngle = angle
            angle += clock.step * .pi
        }

        // Rendering: blend the last two states, so 120 Hz displays move smoothly between steps.
        let shown = previousAngle + (angle - previousAngle) * clock.alpha
        player.position = CGPoint(x: cos(shown) * 120, y: sin(shown) * 120)
    }
}
