#if canImport(Synchronization)
    import Synchronization
    import Tagged
    import Testing

    private enum Host {}

    @Suite
    struct `Tagged+AtomicRepresentable Tests` {
        @Test
        func `an exchange gives back the value before and leaves the new one`() {
            let atomic = Atomic<Tagged<Host, Int>>(7)
            #expect(atomic.exchange(-9, ordering: .relaxed) == 7)
            #expect(atomic.load(ordering: .relaxed) == -9)
        }
    }
#endif
