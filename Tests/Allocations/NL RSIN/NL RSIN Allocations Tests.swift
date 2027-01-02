#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Finite
    import NL_RSIN
    import Testing

    extension Allocations {
        @Test
        func `NL.RSIN.init(_:)`() {
            Self.record("NL.RSIN.init(_:)", expected: 0) {
                do throws(NL.RSIN.Error) {
                    Benchmark.consume(try NL.RSIN("111222333"))
                } catch {}
            }
        }

        @Test
        func `NL.RSIN.description`() throws {
            let rsin = try NL.RSIN("111222333")
            Self.record("NL.RSIN.description", expected: 0) { Benchmark.consume(rsin.description) }
        }

        @Test
        func `NL.RSIN.Eleven.isSatisfied(by:)`() {
            let digits = [1, 1, 1, 2, 2, 2, 3, 3, 3].compactMap { Finite.Ordinal<10>(exactly: $0) }
            Self.record("NL.RSIN.Eleven.isSatisfied(by:)", expected: 0) {
                Benchmark.consume(NL.RSIN.Eleven.isSatisfied(by: digits))
            }
        }
    }
#endif
