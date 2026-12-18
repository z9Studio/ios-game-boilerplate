import Foundation

/// Fixed-timestep clock. The simulation always advances in equal steps, whatever the display does
/// (60 or 120 Hz, dropped frames), so gameplay is deterministic. The renderer blends the last two
/// simulation states with `alpha` to stay smooth between steps.
public struct FixedStep: Sendable {
    public let step: TimeInterval
    public let maxFrame: TimeInterval
    private var accumulator: TimeInterval = 0

    public init(hz: Double = 60, maxFrame: TimeInterval = 0.25) {
        precondition(hz > 0 && maxFrame > 0)
        step = 1 / hz
        self.maxFrame = maxFrame
    }

    /// Feeds one frame's elapsed time and returns how many simulation steps to run now.
    public mutating func advance(by elapsed: TimeInterval) -> Int {
        // A frame longer than maxFrame is a pause (backgrounded app, debugger): drop it, so the game
        // resumes where it stopped instead of jumping ahead with a burst of catch-up steps.
        guard elapsed > 0, elapsed <= maxFrame else { return 0 }
        accumulator += elapsed
        // Small epsilon: 1/60 s of frame time must give exactly one 1/60 s step despite float rounding.
        let steps = Int(accumulator / step + 1e-9)
        accumulator = max(accumulator - Double(steps) * step, 0)
        return steps
    }

    /// How far (0..<1) the clock is between the last simulation step and the next.
    public var alpha: Double { min(accumulator / step, 1) }
}
