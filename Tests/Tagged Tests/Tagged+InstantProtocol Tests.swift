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

    @Test
    func `subtracting the most negative duration moves the instant forward by its size`() {
        let start = Instant(Moment(elapsed: .seconds(-1)))
        let farthest = Duration(attoseconds: .min)
        let expected = Duration(attoseconds: .max) - .seconds(1) + Duration(attoseconds: 1)
        #expect((start - farthest).underlying.elapsed == expected)
        var instant = start
        instant -= farthest
        #expect(instant.underlying.elapsed == expected)
    }

    @Test
    func `subtracting a duration advances by that duration negated`() {
        let start = Instant(Moment(elapsed: .zero))
        let least: Int128 = .min + (1 << 64)
        let edges: [Int128] = [0, 1, -1, .max, .max - 1, least]
        let between = (0..<127).flatMap { (shift: Int) -> [Int128] in
            [.max >> shift, -(1 << shift), -((.max / 3) >> shift)]
        }
        for attoseconds in edges + between {
            let duration = Duration(attoseconds: attoseconds)
            #expect(start - duration == start.advanced(by: .zero - duration))
        }
        #expect((start - Duration(attoseconds: .min + 1)).underlying.elapsed == Duration(attoseconds: .max))
    }

    #if os(macOS) || os(Linux) || os(Windows)
        @Test
        func `subtraction reaches the last instant and stops the process past it`() async {
            let last = Instant(Moment(elapsed: Duration(attoseconds: .max)))
            let before = Instant(Moment(elapsed: Duration(attoseconds: .max - 1)))
            #expect(before - Duration(attoseconds: -1) == last)
            await #expect(processExitsWith: .failure) {
                _ = Instant(Moment(elapsed: Duration(attoseconds: .max))) - Duration(attoseconds: -1)
            }
        }
    #endif
}
