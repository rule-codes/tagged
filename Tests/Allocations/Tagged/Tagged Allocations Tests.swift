#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Synchronization
    import Tagged
    import Testing

    extension Allocations {
        enum Label {}

        struct Item: Identifiable {
            let id: Swift.Int
        }

        static let number = Tagged<Label, Swift.Int>(7)
        static let list = Tagged<Label, [Swift.Int]>([1, 2, 3])
        static let item = Tagged<Label, Item>(_unchecked: Item(id: 7))
        static let instant = Tagged<Label, ContinuousClock.Instant>(_unchecked: ContinuousClock.now)
        static let duration = Swift.Duration.seconds(1)

        static let text = "7"

        @Test
        func `Tagged.subscript(_:)`() {
            Self.record("Tagged.subscript(_:)", expected: 0) { Benchmark.consume(Self.list[1]) }
        }

        @Test
        func `Tagged.encodeAtomicRepresentation(_:)`() {
            Self.record("Tagged.encodeAtomicRepresentation(_:)", expected: 0) {
                Benchmark.consume(Tagged<Label, Swift.Int>.encodeAtomicRepresentation(Self.number))
            }
        }

        @Test
        func `Tagged.decodeAtomicRepresentation(_:)`() {
            let representation = Tagged<Label, Swift.Int>.encodeAtomicRepresentation(Self.number)
            Self.record("Tagged.decodeAtomicRepresentation(_:)", expected: 0) {
                Benchmark.consume(Tagged<Label, Swift.Int>.decodeAtomicRepresentation(representation))
            }
        }

        @Test
        func `Tagged.id`() {
            Self.record("Tagged.id", expected: 0) { Benchmark.consume(Self.item.id) }
        }

        @Test
        func `Tagged.+(_:_:)`() {
            Self.record("Tagged.+(_:_:)", expected: 0) {
                Benchmark.consume(Self.instant + Self.duration)
                Benchmark.consume(Self.duration + Self.instant)
            }
        }

        @Test
        func `Tagged.+=(_:_:)`() {
            Self.record("Tagged.+=(_:_:)", expected: 0) {
                var instant = Self.instant
                instant += Self.duration
                Benchmark.consume(instant)
            }
        }

        @Test
        func `Tagged.-(_:_:)`() {
            Self.record("Tagged.-(_:_:)", expected: 0) {
                Benchmark.consume(Self.instant - Self.duration)
                Benchmark.consume(Self.instant - Self.instant)
            }
        }

        @Test
        func `Tagged.-=(_:_:)`() {
            Self.record("Tagged.-=(_:_:)", expected: 0) {
                var instant = Self.instant
                instant -= Self.duration
                Benchmark.consume(instant)
            }
        }

        @Test
        func `Tagged.advanced(by:)`() {
            Self.record("Tagged.advanced(by:)", expected: 0) {
                Benchmark.consume(Self.instant.advanced(by: Self.duration))
            }
        }

        @Test
        func `Tagged.duration(to:)`() {
            Self.record("Tagged.duration(to:)", expected: 0) {
                Benchmark.consume(Self.instant.duration(to: Self.instant))
            }
        }

        @Test
        func `Tagged.encode(to:)`() {
            Self.record("Tagged.encode(to:)", expected: 0) { do { try Self.number.encode(to: Sink()) } catch {} }
        }

        @Test
        func `Tagged.init(from:)`() {
            Self.record("Tagged.init(from:)", expected: 0) {
                do { Benchmark.consume(try Tagged<Label, Swift.Int>(from: Source(value: 7))) } catch {}
            }
        }

        @Test
        func `Tagged.init(_:)`() {
            Self.record("Tagged.init(_:)", expected: 0) { Benchmark.consume(Tagged<Label, Swift.Int>(Self.text)) }
        }

        @Test
        func `Tagged.codingKey`() {
            Self.record("Tagged.codingKey", expected: 1) { Benchmark.consume(Self.number.codingKey) }
        }

        @Test
        func `Tagged.init(codingKey:)`() {
            let key = Swift.Int(7).codingKey
            Self.record("Tagged.init(codingKey:)", expected: 0) {
                Benchmark.consume(Tagged<Label, Swift.Int>(codingKey: key))
            }
        }

        @Test
        func `Tagged.init(arrayLiteral:)`() {
            Self.record("Tagged.init(arrayLiteral:)", expected: 0) {
                let list: Tagged<Label, [Swift.Int]> = [Self.number.underlying, 2, 3]
                Benchmark.consume(list)
            }
        }

        @Test
        func `Tagged.init(dictionaryLiteral:)`() {
            Self.record("Tagged.init(dictionaryLiteral:)", expected: 1) {
                let table: Tagged<Label, [Swift.Int: Swift.Int]> = [Self.number.underlying: 1, 2: 3]
                Benchmark.consume(table)
            }
        }

        @Test
        func `an initializer and a choice of one value make no allocation`() {
            Self.record("Tagged.init(_unchecked:)", expected: 0) {
                Benchmark.consume(Tagged<Label, Swift.Int>(_unchecked: Self.text.utf8.count))
            }
            Self.record("Tagged.max(_:_:)", expected: 0) {
                Benchmark.consume(Tagged<Label, Swift.Int>.max(Self.number, Self.number))
            }
            Self.record("Tagged.min(_:_:)", expected: 0) {
                Benchmark.consume(Tagged<Label, Swift.Int>.min(Self.number, Self.number))
            }
        }

        @Test
        func `a map and a new tag make no allocation`() {
            Self.record("Tagged.map(_:transform:)", expected: 0) {
                Benchmark.consume(Tagged<Label, Swift.Int>.map(Self.number, transform: { $0 }))
            }
            Self.record("Tagged.map(_:)", expected: 0) {
                Benchmark.consume(Self.number.map { $0 })
            }
            Self.record("Tagged.retag(_:to:)", expected: 0) {
                Benchmark.consume(Tagged<Label, Swift.Int>.retag(Self.number, to: Item.self))
            }
            Self.record("Tagged.retag(_:)", expected: 0) {
                Benchmark.consume(Self.number.retag(Item.self))
            }
        }
    }
#endif
