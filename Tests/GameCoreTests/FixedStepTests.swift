import Testing

@testable import GameCore

struct FixedStepTests {
    @Test func oneDisplayFrameAtSimRateRunsOneStep() {
        var clock = FixedStep(hz: 60)
        for _ in 0..<600 { #expect(clock.advance(by: 1.0 / 60) == 1) }
    }

    @Test func proMotionRunsAStepEveryOtherFrame() {
        var clock = FixedStep(hz: 60)
        let steps = (0..<120).map { _ in clock.advance(by: 1.0 / 120) }
        #expect(steps.reduce(0, +) == 60)
        #expect(steps.allSatisfy { $0 <= 1 })
    }

    @Test func longPauseIsDroppedInsteadOfCatchingUp() {
        var clock = FixedStep(hz: 60, maxFrame: 0.25)
        #expect(clock.advance(by: 10) == 0)
        #expect(clock.advance(by: 1.0 / 60) == 1)
    }

    @Test func hitchUnderMaxFrameCatchesUp() {
        var clock = FixedStep(hz: 60, maxFrame: 0.25)
        #expect(clock.advance(by: 0.1) == 6)
    }

    @Test func negativeTimeIsIgnored() {
        var clock = FixedStep(hz: 60)
        #expect(clock.advance(by: -1) == 0)
        #expect(clock.alpha == 0)
    }

    @Test func alphaIsFractionTowardNextStep() {
        var clock = FixedStep(hz: 10)
        #expect(clock.advance(by: 0.05) == 0)
        #expect(abs(clock.alpha - 0.5) < 1e-9)
    }
}
