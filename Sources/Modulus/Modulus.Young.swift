extension Modulus {
    public enum Young {}
}

extension Modulus.Young: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, mass: 1, time: -2) }
}

extension Modulus.Young {
    public typealias Value<Scalar> = Tagged<Modulus.Young, Scalar>

    @inlinable
    public static func pascals<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
