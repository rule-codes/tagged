public import Carrier

extension Swift::Array: Carrier.`Protocol` {

    public typealias Underlying = [Element]
}

extension Swift::ContiguousArray: Carrier.`Protocol` {

    public typealias Underlying = ContiguousArray<Element>
}

extension Swift::Dictionary: Carrier.`Protocol` {

    public typealias Underlying = [Key: Value]
}

extension Swift::Set: Carrier.`Protocol` {

    public typealias Underlying = Set<Element>
}
