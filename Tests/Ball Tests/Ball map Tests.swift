import Ball
import Ball_Test_Support
import Testing

extension `Ball Tests` {
    @Suite struct `Ball map` {
        @Test func `Mapping the points keeps the rest`() throws {
            let ball = Ball(center: 1, radius: try Magnitude(validating: 2))
            let identity = Ball<Int, Int>.Laws.identity(ball)
            let composition = Ball<Int, Int>.Laws.composition(ball, { $0 + 1 }, then: { $0 * 2 })
            #expect(identity)
            #expect(composition)
        }
    }
}
