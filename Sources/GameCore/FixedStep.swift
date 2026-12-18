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
        // Clamp: after a pause or a hitch, skip time instead of running a burst of catch-up steps.
        accumulator += min(max(elapsed, 0), maxFrame)
        // Small epsilon: 1/60 s of frame time must give exactly one 1/60 s step despite float rounding.
        let steps = Int(accumulator / step + 1e-9)
        accumulator = max(accumulator - Double(steps) * step, 0)
        return steps
    }

    /// How far (0..<1) the clock is between the last simulation step and the next.
    public var alpha: Double { min(accumulator / step, 1) }
}
