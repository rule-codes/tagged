public import Carrier
import Tagged

extension Swift::Array: Carrier.`Protocol` {

    public typealias Underlying = Swift.Array<Element>
}

extension Swift::ContiguousArray: Carrier.`Protocol` {

    public typealias Underlying = Swift.ContiguousArray<Element>
}

extension Swift::Dictionary: Carrier.`Protocol` {

    public typealias Underlying = Swift.Dictionary<Key, Value>
}

extension Swift::Set: Carrier.`Protocol` {

    public typealias Underlying = Swift.Set<Element>
}
