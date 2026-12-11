public import Quantity

extension Tagged::Tagged where Tag == Stress, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Strain.Value<Underlying>) -> Modulus.Young.Value<Underlying> {
        Modulus.Young.pascals(lhs.underlying / rhs.underlying)
    }
}
