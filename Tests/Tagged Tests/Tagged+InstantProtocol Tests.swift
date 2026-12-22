import Tagged
import Testing

private enum Host {}

private struct Moment: InstantProtocol {
    let elapsed: Duration

    func advanced(by duration: Duration) -> Self { Self(elapsed: elapsed + duration) }
    func duration(to other: Self) -> Duration { other.elapsed - elapsed }
    static func < (lhs: Self, rhs: Self) -> Bool { lhs.elapsed < rhs.elapsed }
}

private typealias Instant = Tagged<Host, Moment>

@Suite
struct `Tagged+InstantProtocol Tests` {
    private func far<I: InstantProtocol>(from start: I, by duration: I.Duration) -> I.Duration {
        start.duration(to: start.advanced(by: duration))
    }

    @Test
    func `advancing by a duration and measuring back gives that duration`() {
        let start = Instant(Moment(elapsed: .seconds(10)))
        #expect(far(from: start, by: .seconds(3)) == .seconds(3))
        #expect(far(from: start, by: .seconds(-3)) == .seconds(-3))
        #expect(start.advanced(by: .seconds(3)).underlying == start.underlying.advanced(by: .seconds(3)))
    }

    @Test
    func `addition and subtraction of a duration undo each other`() {
        let start = Instant(Moment(elapsed: .seconds(10)))
        let later = start + .seconds(2)
        #expect(later > start)
        #expect(later == .seconds(2) + start)
        #expect(later - .seconds(2) == start)
        #expect(later - start == .seconds(2))
        #expect(start - later == .seconds(-2))
    }

    @Test
    func `in-place addition and subtraction move the instant itself`() {
        let start = Instant(Moment(elapsed: .seconds(10)))
        var instant = start
        instant += .milliseconds(1500)
        #expect(instant - start == .milliseconds(1500))
        instant -= .milliseconds(500)
        #expect(instant - start == .seconds(1))
    }
}
