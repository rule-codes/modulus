extension Modulus {
    public enum Shear {}
}

extension Modulus.Shear: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, mass: 1, time: -2) }
}

extension Modulus.Shear {
    public typealias Value<Scalar> = Tagged<Modulus.Shear, Scalar>

    @inlinable
    public static func pascals<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
