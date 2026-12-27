#if canImport(Synchronization)
    import Synchronization
    import Tagged
    import Testing

    private enum Host {}

    private enum Level: Int, AtomicRepresentable {
        case low, high
    }

    @Suite
    struct `Tagged+AtomicRepresentable Tests` {
        @Test
        func `an exchange gives back the value before and leaves the new one`() {
            let atomic = Atomic<Tagged<Host, Int>>(7)
            #expect(atomic.exchange(-9, ordering: .relaxed) == 7)
            #expect(atomic.load(ordering: .relaxed) == -9)
        }

        @Test
        func `a value beneath comes back from its atomic representation`() {
            let level = Tagged<Host, Level>(.high)
            let representation = Tagged<Host, Level>.encodeAtomicRepresentation(level)
            #expect(Tagged<Host, Level>.decodeAtomicRepresentation(representation) == level)
        }

        #if os(macOS) || os(Linux) || os(Windows)
            @Test
            func `a representation that no value beneath encodes to stops the process`() async {
                await #expect(processExitsWith: .failure) {
                    let representation = Int.encodeAtomicRepresentation(2)
                    _ = Tagged<Host, Level>.decodeAtomicRepresentation(representation)
                }
            }
        #endif
    }
#endif
