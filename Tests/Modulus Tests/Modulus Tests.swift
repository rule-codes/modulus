import Modulus
import Quantity_Test_Support
import Testing

enum `Modulus Tests` {}

extension `Modulus Tests` {
    @Suite struct `Modulus holds kinds of quantity` {
        @Test func `Young is in pascals, of dimension length: -1, mass: 1, time: -2`() {
            #expect(Modulus.Young.dimension == Quantity.Dimension(length: -1, mass: 1, time: -2))
            #expect(Modulus.Young.pascals(2.5).underlying == 2.5)
        }

        @Test func `Shear is in pascals, of dimension length: -1, mass: 1, time: -2`() {
            #expect(Modulus.Shear.dimension == Quantity.Dimension(length: -1, mass: 1, time: -2))
            #expect(Modulus.Shear.pascals(2.5).underlying == 2.5)
        }

        @Test func `Bulk is in pascals, of dimension length: -1, mass: 1, time: -2`() {
            #expect(Modulus.Bulk.dimension == Quantity.Dimension(length: -1, mass: 1, time: -2))
            #expect(Modulus.Bulk.pascals(2.5).underlying == 2.5)
        }
    }

    @Suite struct `Young's modulus is a stress over a strain` {
        @Test func `Its dimension balances`() throws {
            #expect(try Modulus.Young.dimension == Stress.dimension / Strain.dimension)
        }

        @Test func `A stress over a strain, and back`() {
            let young = Stress.amount(6.0) / Strain.amount(2.0)
            #expect(young == Modulus.Young.pascals(3.0))
            #expect(young * Strain.amount(2.0) == Stress.amount(6.0))
        }
    }

    @Suite struct `Amounts of one kind add, scale and compare as quantity gives every kind` {
        @Test func `Young, shear and bulk amounts keep the quantity laws`() {
            for (lhs, rhs) in [(2.5, 4.0), (-1.5, 0.0), (1e9, -3e8)] {
                #expect(Quantity.Laws.addition(Modulus.Young.self, lhs, rhs))
                #expect(Quantity.Laws.addition(Modulus.Shear.self, lhs, rhs))
                #expect(Quantity.Laws.addition(Modulus.Bulk.self, lhs, rhs))
                #expect(Quantity.Laws.scaling(Modulus.Young.self, lhs, by: rhs))
                #expect(Quantity.Laws.scaling(Modulus.Shear.self, lhs, by: rhs))
                #expect(Quantity.Laws.scaling(Modulus.Bulk.self, lhs, by: rhs))
            }
            #expect(Quantity.Laws.dimension(Modulus.Young.self))
            #expect(Quantity.Laws.dimension(Modulus.Shear.self))
            #expect(Quantity.Laws.dimension(Modulus.Bulk.self))
        }

        @Test func `Amounts of one kind compare by their pascals`() {
            #expect(Modulus.Young.pascals(2.0) < Modulus.Young.pascals(3.0))
            #expect(Modulus.Shear.pascals(2.0) < Modulus.Shear.pascals(3.0))
            #expect(Modulus.Bulk.pascals(3.0) > Modulus.Bulk.pascals(2.0))
            #expect(Modulus.Bulk.pascals(2.0) == Modulus.Bulk.pascals(2.0))
        }
    }
}
