#if (os(macOS) || os(Linux)) && !DEBUG
    import Ball
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Ball counted by hand`() throws {
            let radius = try Magnitude<Swift.Double>(validating: 2)
            let ball = Ball<Swift.Double, Swift.Double>(center: 1, radius: radius)
            let distance: (Swift.Double, Swift.Double) throws(Magnitude<Swift.Double>.Error) -> Magnitude<Swift.Double> = { a, b throws(Magnitude<Swift.Double>.Error) in
                try Magnitude(validating: (a - b).magnitude)
            }
            Self.record("Ball.init(center:radius:)", expected: 0) {
                Benchmark.consume(Ball<Swift.Double, Swift.Double>(center: 1, radius: radius))
                do { Benchmark.consume(try Ball<Swift.Double, Swift.Double>(center: 1, radius: radius.value)) } catch {}
            }
            Self.record("Ball.contains(_:using:)", expected: 0) {
                do { Benchmark.consume(try ball.contains(2, using: distance)) } catch {}
            }
            Self.record("Ball.contains(_:in:using:)", expected: 0) {
                do { Benchmark.consume(try ball.contains(2, in: .interior, using: distance)) } catch {}
                do { Benchmark.consume(try ball.contains(3, in: .boundary, using: distance)) } catch {}
            }
            Self.record("Ball.map(_:)", expected: 0) { Benchmark.consume(ball.map { $0 * 2 }) }
        }
    }
#endif
