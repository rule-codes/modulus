extension Modulus {
    public enum Bulk {}
}

extension Modulus.Bulk: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, mass: 1, time: -2) }
}

extension Modulus.Bulk {
    public typealias Value<Scalar> = Tagged<Modulus.Bulk, Scalar>

    @inlinable
    public static func pascals<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
