import Ball
import Testing

extension `Ball Tests` {
    @Suite struct `Ball laws` {
        private func distance(_ a: Int, _ b: Int) throws -> Magnitude<Int> {
            try Magnitude(validating: abs(a - b))
        }

        @Test func `Every contained point is in exactly one of the interior or the boundary`() throws {
            let ball = Ball(center: 0, radius: try Magnitude(validating: 3))
            for point in -6...6 {
                let contained = try ball.contains(point, using: distance)
                let interior = try ball.contains(point, in: .interior, using: distance)
                let boundary = try ball.contains(point, in: .boundary, using: distance)
                #expect(contained == (interior != boundary))
                #expect(!(interior && boundary))
                #expect(contained == (abs(point) <= 3))
            }
        }

        @Test func `Each query calls the metric with the center first and the point second`() throws {
            let ball = Ball(center: 5, radius: try Magnitude(validating: 1))
            var calls: [[Int]] = []
            let metric = { (a: Int, b: Int) throws -> Magnitude<Int> in
                calls.append([a, b])
                return try Magnitude(validating: abs(a - b))
            }
            _ = try ball.contains(7, using: metric)
            _ = try ball.contains(7, in: .interior, using: metric)
            _ = try ball.contains(7, in: .boundary, using: metric)
            #expect(calls == [[5, 7], [5, 7], [5, 7]])
        }

        @Test func `The metric's result is compared with the radius with no tolerance`() throws {
            let ball = Ball(center: 0.0, radius: try Magnitude(validating: 1.0))
            let beyond = { (_: Double, _: Double) throws -> Magnitude<Double> in
                try Magnitude(validating: 1.0.nextUp)
            }
            let exact = { (_: Double, _: Double) throws -> Magnitude<Double> in
                try Magnitude(validating: 1.0)
            }
            #expect(try !ball.contains(0, using: beyond))
            #expect(try !ball.contains(0, in: .boundary, using: beyond))
            #expect(try ball.contains(0, in: .boundary, using: exact))
            #expect(try !ball.contains(0, in: .interior, using: exact))
        }

        @Test func `Two queries with different metrics can disagree about the same ball`() throws {
            let ball = Ball(center: 0, radius: try Magnitude(validating: 1))
            let doubled = { (a: Int, b: Int) throws -> Magnitude<Int> in
                try Magnitude(validating: 2 * abs(a - b))
            }
            #expect(try ball.contains(1, using: distance))
            #expect(try !ball.contains(1, using: doubled))
        }

        @Test func `A metric that breaks the axioms is used as given`() throws {
            let ball = Ball(center: 0, radius: try Magnitude(validating: 1))
            let lopsided = { (a: Int, b: Int) throws -> Magnitude<Int> in
                try Magnitude(validating: a < b ? 0 : 10)
            }
            #expect(try ball.contains(1, using: lopsided))
            #expect(try !Ball(center: 1, radius: ball.radius).contains(0, using: lopsided))
        }
    }
}
