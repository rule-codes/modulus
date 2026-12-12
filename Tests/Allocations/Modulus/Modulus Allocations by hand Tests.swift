#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Modulus
    import Testing

    extension Allocations {
        @Test
        func `A bulk modulus in pascals`() {
            Self.record("Modulus.Bulk.pascals(_:)", expected: 0) { Benchmark.consume(Modulus.Bulk.pascals(2.0)) }
        }

        @Test
        func `A shear modulus in pascals`() {
            Self.record("Modulus.Shear.pascals(_:)", expected: 0) { Benchmark.consume(Modulus.Shear.pascals(2.0)) }
        }

        @Test
        func `A Young modulus in pascals`() {
            Self.record("Modulus.Young.pascals(_:)", expected: 0) { Benchmark.consume(Modulus.Young.pascals(2.0)) }
        }

        @Test
        func `A Young modulus times a strain is a stress`() {
            let modulus = Modulus.Young.pascals(2.0)
            let strain = Strain.amount(0.5)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(modulus * strain) }
        }

        @Test
        func `A stress over a strain is a Young modulus`() {
            let stress = Stress.amount(1.0)
            let strain = Strain.amount(0.5)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(stress / strain) }
        }
    }
#endif
