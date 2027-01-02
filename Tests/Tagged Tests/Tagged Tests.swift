import Carrier
import Tagged
import Testing

private enum Tag1 {}
private enum Tag2 {}
private enum Tag3 {}

private struct Resource: ~Copyable, Carrier.`Protocol` {
    var id: Int
}

extension Resource {
    typealias Underlying = Self
}

private struct Ranked: Comparable {
    let rank: Int
    let name: String

    static func == (lhs: Self, rhs: Self) -> Bool { lhs.rank == rhs.rank }

    static func < (lhs: Self, rhs: Self) -> Bool { lhs.rank < rhs.rank }
}

private struct Scoped: ~Copyable, ~Escapable {
    var id: Int

    @_lifetime(immortal)
    init(id: Int) { self.id = id }
}

enum `Tagged Tests` {}

extension `Tagged Tests` {
    @Suite
    struct `Tagged values preserve their domains through construction and transformation` {
    }
}

extension `Tagged Tests`.`Tagged values preserve their domains through construction and transformation` {
    @Suite struct `Tagged operations preserve underlying values layout and comparisons` {}

    @Suite struct `Tagged mappings and ordering obey identity composition and boundary laws` {}

    @Suite struct `Tagged transformations preserve capabilities and compose consistently` {}

    @Suite struct `Repeated retagging preserves the original value` {}
}

extension `Tagged Tests`.`Tagged values preserve their domains through construction and transformation`.`Tagged operations preserve underlying values layout and comparisons` {

    @Test
    func `init stores underlying value`() {
        let tagged: Tagged<Tag1, Int> = 42
        #expect(tagged.underlying == 42)
    }

    @Test
    func `Integer literals construct tagged integer values`() {
        let tagged: Tagged<Tag1, Int> = 99
        #expect(tagged.underlying == 99)
    }

    @Test
    func `String literals construct tagged string values`() {
        let tagged: Tagged<Tag1, String> = "hello"
        #expect(tagged.underlying == "hello")
    }

    @Test
    func `Boolean literals construct tagged Boolean values`() {
        let tagged: Tagged<Tag1, Bool> = true
        #expect(tagged.underlying == true)
    }

    @Test
    func `Floating point literals construct tagged floating point values`() {
        let tagged: Tagged<Tag1, Double> = 3.14
        #expect(tagged.underlying == 3.14)
    }

    @Test
    func `Tagged Int has same MemoryLayout as Int`() {
        #expect(MemoryLayout<Tagged<Tag1, Int>>.size == MemoryLayout<Int>.size)
        #expect(MemoryLayout<Tagged<Tag1, Int>>.stride == MemoryLayout<Int>.stride)
        #expect(MemoryLayout<Tagged<Tag1, Int>>.alignment == MemoryLayout<Int>.alignment)
    }

    @Test
    func `Tagged UInt8 has same MemoryLayout as UInt8`() {
        #expect(MemoryLayout<Tagged<Tag1, UInt8>>.size == MemoryLayout<UInt8>.size)
        #expect(MemoryLayout<Tagged<Tag1, UInt8>>.stride == MemoryLayout<UInt8>.stride)
        #expect(MemoryLayout<Tagged<Tag1, UInt8>>.alignment == MemoryLayout<UInt8>.alignment)
    }

    @Test
    func `Tagged Double has same MemoryLayout as Double`() {
        #expect(MemoryLayout<Tagged<Tag1, Double>>.size == MemoryLayout<Double>.size)
        #expect(MemoryLayout<Tagged<Tag1, Double>>.stride == MemoryLayout<Double>.stride)
        #expect(MemoryLayout<Tagged<Tag1, Double>>.alignment == MemoryLayout<Double>.alignment)
    }

    @Test
    func `Tagged Bool has same MemoryLayout as Bool`() {
        #expect(MemoryLayout<Tagged<Tag1, Bool>>.size == MemoryLayout<Bool>.size)
        #expect(MemoryLayout<Tagged<Tag1, Bool>>.stride == MemoryLayout<Bool>.stride)
        #expect(MemoryLayout<Tagged<Tag1, Bool>>.alignment == MemoryLayout<Bool>.alignment)
    }

    @Test
    func `Tagged UInt64 has same MemoryLayout as UInt64`() {
        #expect(MemoryLayout<Tagged<Tag1, UInt64>>.size == MemoryLayout<UInt64>.size)
        #expect(MemoryLayout<Tagged<Tag1, UInt64>>.stride == MemoryLayout<UInt64>.stride)
        #expect(MemoryLayout<Tagged<Tag1, UInt64>>.alignment == MemoryLayout<UInt64>.alignment)
    }

    @Test
    func `different tags produce identical layout`() {
        #expect(MemoryLayout<Tagged<Tag1, Int>>.size == MemoryLayout<Tagged<Tag2, Int>>.size)
        #expect(MemoryLayout<Tagged<Tag1, Int>>.stride == MemoryLayout<Tagged<Tag2, Int>>.stride)
        #expect(
            MemoryLayout<Tagged<Tag1, Int>>.alignment == MemoryLayout<Tagged<Tag2, Int>>.alignment
        )
    }

    @Test
    func `underlying read returns stored value`() {
        let tagged: Tagged<Tag1, Int> = 7
        #expect(tagged.underlying == 7)
    }

    @Test
    func `a change through underlying changes the tagged value`() {
        var tagged: Tagged<Tag1, Int> = 10
        tagged.underlying += 5
        #expect(tagged.underlying == 15)
    }

    @Test
    func `equal underlying values are equal`() {
        let a: Tagged<Tag1, Int> = 42
        let b: Tagged<Tag1, Int> = 42
        #expect(a == b)
    }

    @Test
    func `different underlying values are not equal`() {
        let a: Tagged<Tag1, Int> = 1
        let b: Tagged<Tag1, Int> = 2
        #expect(a != b)
    }

    @Test
    func `equal values hash equally`() {
        let a: Tagged<Tag1, Int> = 42
        let b: Tagged<Tag1, Int> = 42
        #expect(a.hashValue == b.hashValue)
    }

    @Test
    func `less than compares underlying values`() {
        let a: Tagged<Tag1, Int> = 1
        let b: Tagged<Tag1, Int> = 2
        #expect(a < b)
        #expect(!(b < a))
    }

    @Test
    func `max returns greater value`() {
        let a: Tagged<Tag1, Int> = 10
        let b: Tagged<Tag1, Int> = 20
        #expect(Tagged<Tag1, Int>.max(a, b) == b)
    }

    @Test
    func `min returns lesser value`() {
        let a: Tagged<Tag1, Int> = 10
        let b: Tagged<Tag1, Int> = 20
        #expect(Tagged<Tag1, Int>.min(a, b) == a)
        #expect(Tagged<Tag1, Int>.min(b, a) == a)
    }

    @Test
    func `map transforms underlying value preserving tag`() {
        let tagged: Tagged<Tag1, Int> = 5
        let result = tagged.map { $0 * 2 }
        #expect(result == 10)
    }

    @Test
    func `map changes underlying value type`() {
        let tagged: Tagged<Tag1, Int> = 42
        let result: Tagged<Tag1, String> = tagged.map { String($0) }
        #expect(result.underlying == "42")
    }

    @Test
    func `retag changes tag preserving underlying value`() {
        let tagged: Tagged<Tag1, Int> = 42
        let retagged: Tagged<Tag2, Int> = tagged.retag()
        #expect(retagged.underlying == 42)
    }

    @Test
    func `description forwards to underlying value`() {
        let tagged: Tagged<Tag1, Int> = 42
        #expect(tagged.description == "42")
    }

    @Test
    func `string description forwards to underlying value`() {
        let tagged: Tagged<Tag1, String> = "hello"
        #expect(tagged.description == "hello")
    }

}

extension `Tagged Tests`.`Tagged values preserve their domains through construction and transformation`.`Tagged mappings and ordering obey identity composition and boundary laws` {

    @Test
    func `less than is irreflexive`() {
        let a: Tagged<Tag1, Int> = 5
        #expect(!(a < a))
    }

    @Test
    func `less than is asymmetric`() {
        let a: Tagged<Tag1, Int> = 1
        let b: Tagged<Tag1, Int> = 2
        #expect(a < b)
        #expect(!(b < a))
    }

    @Test
    func `less than is transitive`() {
        let a: Tagged<Tag1, Int> = 1
        let b: Tagged<Tag1, Int> = 2
        let c: Tagged<Tag1, Int> = 3
        #expect(a < b)
        #expect(b < c)
        #expect(a < c)
    }

    @Test
    func `equality implies not less than in either direction`() {
        let a: Tagged<Tag1, Int> = 5
        let b: Tagged<Tag1, Int> = 5
        #expect(a == b)
        #expect(!(a < b))
        #expect(!(b < a))
    }

    @Test
    func `max and min of equal values return the one the standard library returns`() {
        let first = Ranked(rank: 5, name: "first")
        let second = Ranked(rank: 5, name: "second")
        let a = Tagged<Tag1, Ranked>(_unchecked: first)
        let b = Tagged<Tag1, Ranked>(_unchecked: second)
        #expect(a == b)
        #expect(Tagged<Tag1, Ranked>.max(a, b).underlying.name == Swift.max(first, second).name)
        #expect(Tagged<Tag1, Ranked>.min(a, b).underlying.name == Swift.min(first, second).name)
    }

    @Test
    func `map with throwing transform propagates error`() {
        enum Failure: Swift.Error { case expected }
        let tagged: Tagged<Tag1, Int> = 42
        #expect(throws: Failure.self) {
            try tagged.map { _ throws(Failure) -> String in throw .expected }
        }
    }

    @Test
    func `map identity law — map(id) equals id`() {
        let tagged: Tagged<Tag1, Int> = 99
        let result = tagged.map { $0 }
        #expect(result == tagged)
    }

    @Test
    func `map composition law — map(f∘g) equals map(f)∘map(g)`() {
        let tagged: Tagged<Tag1, Int> = 7
        let f: (Int) -> Int = { $0 + 10 }
        let g: (Int) -> Int = { $0 * 3 }

        let composed = tagged.map { f(g($0)) }
        let chained = tagged.map(g).map(f)
        #expect(composed == chained)
    }

    @Test
    func `retag round-trip preserves value`() {
        let original: Tagged<Tag1, Int> = 42
        let retagged: Tagged<Tag2, Int> = original.retag()
        let restored: Tagged<Tag1, Int> = retagged.retag()
        #expect(restored == original)
    }

    @Test
    func `retag is associative across three tags`() {
        let a: Tagged<Tag1, Int> = 42
        let b: Tagged<Tag2, Int> = a.retag()
        let c: Tagged<Tag3, Int> = b.retag()
        let direct: Tagged<Tag3, Int> = a.retag()
        #expect(c.underlying == direct.underlying)
    }

    @Test
    func `Tagged values preserve a zero underlying value`() {
        let tagged: Tagged<Tag1, Int> = 0
        #expect(tagged.underlying == 0)
        #expect(tagged == 0)
    }

    @Test
    func `Tagged values preserve a negative underlying value`() {
        let tagged: Tagged<Tag1, Int> = -42
        #expect(tagged.underlying == -42)
    }

    @Test
    func `Tagged values preserve an empty underlying string`() {
        let tagged: Tagged<Tag1, String> = ""
        #expect(tagged.underlying.isEmpty)
        #expect(tagged.description.isEmpty)
    }
}

extension `Tagged Tests`.`Tagged values preserve their domains through construction and transformation`.`Tagged transformations preserve capabilities and compose consistently` {

    @Test
    func `Mapping before retagging preserves the transformed value`() {
        let tagged: Tagged<Tag1, Int> = 5
        let result: Tagged<Tag2, String> = tagged.map { String($0) }.retag()
        #expect(result.underlying == "5")
    }

    @Test
    func `Retagging before mapping preserves the transformed value`() {
        let tagged: Tagged<Tag1, Int> = 5
        let result: Tagged<Tag2, String> = tagged.retag(Tag2.self).map { String($0) }
        #expect(result.underlying == "5")
    }

    @Test
    func `map-retag order does not affect result`() {
        let tagged: Tagged<Tag1, Int> = 5
        let mapFirst: Tagged<Tag2, String> = tagged.map { String($0) }.retag()
        let retagFirst: Tagged<Tag2, String> = tagged.retag(Tag2.self).map { String($0) }
        #expect(mapFirst.underlying == retagFirst.underlying)
    }

    @Test
    func `different tags with same underlying are independent`() {
        var a: Tagged<Tag1, Int> = 42
        let b: Tagged<Tag2, Int> = 42
        a.underlying = 99
        #expect(a.underlying == 99)
        #expect(b.underlying == 42)
    }

    @Test
    func `Sorting tagged values follows the underlying order`() {
        let values: [Tagged<Tag1, Int>] = [3, 1, 4, 1, 5, 9, 2, 6]
        let sorted = values.sorted()
        #expect(sorted == [1, 1, 2, 3, 4, 5, 6, 9])
    }

    @Test
    func `Sets deduplicate tagged values with equal underlying values`() {
        let a: Tagged<Tag1, Int> = 1
        let b: Tagged<Tag1, Int> = 2
        let c: Tagged<Tag1, Int> = 1
        let set: Set<Tagged<Tag1, Int>> = [a, b, c]
        #expect(set.count == 2)
    }

    @Test
    func `Tagged construction preserves access to a noncopyable underlying value`() {
        let tagged = Tagged<Tag1, Resource>(_unchecked: Resource(id: 99))
        #expect(tagged.underlying.id == 99)
    }

    @Test
    func `Tagged mapping consumes a noncopyable underlying value`() {
        let tagged = Tagged<Tag1, Resource>(_unchecked: Resource(id: 7))
        let mapped: Tagged<Tag1, Int> = tagged.map { $0.id }
        #expect(mapped.underlying == 7)
    }

    @Test
    func `Retagging preserves a noncopyable underlying value`() {
        let tagged = Tagged<Tag1, Resource>(_unchecked: Resource(id: 42))
        let retagged: Tagged<Tag2, Resource> = tagged.retag()
        #expect(retagged.underlying.id == 42)
    }

    @Test
    func `a noncopyable underlying value is changed in place`() {
        var tagged = Tagged<Tag1, Resource>(_unchecked: Resource(id: 1))
        tagged.underlying.id = 99
        #expect(tagged.underlying.id == 99)
    }

    @Test
    func `an append through underlying keeps the buffer of a tagged array`() {
        var elements: [Int] = [1]
        elements.reserveCapacity(8)
        var tagged = Tagged<Tag1, [Int]>(_unchecked: elements)
        elements = []
        let before = tagged.underlying.span.withUnsafeBufferPointer { UInt(bitPattern: $0.baseAddress) }
        tagged.underlying.append(2)
        let after = tagged.underlying.span.withUnsafeBufferPointer { UInt(bitPattern: $0.baseAddress) }
        #expect(before == after)
        #expect(tagged.underlying == [1, 2])
    }

    @Test
    func `a tagged span is given a new tag and sent as its span is`() {
        func isSendable<T: Sendable & ~Escapable>(_: borrowing T) -> Bool { true }
        let elements = [1, 2, 3]
        let tagged = Tagged<Tag1, Span<Int>>(_unchecked: elements.span)
        let retagged: Tagged<Tag2, Span<Int>> = tagged.retag()
        let isSent = isSendable(retagged)
        #expect(isSent)
        #expect(retagged.underlying[2] == 3)
        #expect(tagged.underlying.count == retagged.underlying.count)
    }

    @Test
    func `a value that can neither be copied nor escape is given a new tag`() {
        var retagged = Tagged<Tag1, Scoped>(_unchecked: Scoped(id: 4)).retag(Tag2.self)
        retagged.underlying.id += 1
        let id = retagged.underlying.id
        #expect(id == 5)
    }

    @Test
    func `MemoryLayout of noncopyable Tagged matches underlying value`() {
        struct Resource: ~Copyable {
            let id: Int
            let priority: Int
        }
        #expect(MemoryLayout<Tagged<Tag1, Resource>>.size == MemoryLayout<Resource>.size)
        #expect(MemoryLayout<Tagged<Tag1, Resource>>.stride == MemoryLayout<Resource>.stride)
        #expect(MemoryLayout<Tagged<Tag1, Resource>>.alignment == MemoryLayout<Resource>.alignment)
    }

    #if !os(Windows)
        @Test
        func `Consuming a tagged value permits extraction of its noncopyable underlying value`() {

            func extract(_ t: consuming Tagged<Tag1, Resource>) -> Resource {
                t.underlying
            }
            let tagged = Tagged<Tag1, Resource>(_unchecked: Resource(id: 7))
            let extracted = extract(tagged)
            #expect(extracted.id == 7)
        }
    #endif

    @Test
    func `Tagged is Sendable when Underlying is Sendable`() {
        func _requireSendable<T: Sendable>(_: T.Type) {}
        _requireSendable(Tagged<Tag1, Int>.self)
        _requireSendable(Tagged<Tag1, String>.self)
        #expect(Bool(true))
    }

    @Test
    func `Tagged is BitwiseCopyable when Underlying is BitwiseCopyable`() {
        func _requireBitwiseCopyable<T: BitwiseCopyable>(_: T.Type) {}
        _requireBitwiseCopyable(Tagged<Tag1, Int>.self)
        _requireBitwiseCopyable(Tagged<Tag1, UInt64>.self)
        _requireBitwiseCopyable(Tagged<Tag1, Double>.self)
        _requireBitwiseCopyable(Tagged<Tag1, Bool>.self)
        #expect(Bool(true))
    }

    @Test
    func `Tagged is Codable when Underlying is Codable`() {
        func _requireCodable<T: Codable>(_: T.Type) {}
        _requireCodable(Tagged<Tag1, Int>.self)
        _requireCodable(Tagged<Tag1, String>.self)
        #expect(Bool(true))
    }

    @Test
    func `Tagged is Escapable when Underlying is Escapable & ~Copyable`() {

        func _requireEscapable<T: Escapable & ~Copyable>(_: T.Type) {}
        _requireEscapable(Tagged<Tag1, Resource>.self)
        #expect(Bool(true))
    }

    @Test
    func `Tagged admits ~Escapable Underlying in MemoryLayout`() {

        struct Scoped: ~Copyable, ~Escapable { let raw: Int }
        #expect(MemoryLayout<Tagged<Tag1, Scoped>>.size == MemoryLayout<Scoped>.size)
        #expect(MemoryLayout<Tagged<Tag1, Scoped>>.stride == MemoryLayout<Scoped>.stride)
        #expect(MemoryLayout<Tagged<Tag1, Scoped>>.alignment == MemoryLayout<Scoped>.alignment)
    }

}

extension `Tagged Tests`.`Tagged values preserve their domains through construction and transformation`.`Repeated retagging preserves the original value` {

    @Test
    func `retag round-trip identity holds across batched operations`() {

        var sum: Int = 0
        for i in (0..<1_000) {
            let tagged: Tagged<Tag1, Int> = .init(_unchecked: i)
            let retagged: Tagged<Tag2, Int> = tagged.retag()
            let restored: Tagged<Tag1, Int> = retagged.retag()
            sum &+= restored.underlying
        }
        #expect(sum == (0..<1_000).reduce(0, &+))
    }
}
