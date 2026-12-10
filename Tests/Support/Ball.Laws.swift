public import Ball

extension Ball {
    @frozen
    public enum Laws {}
}

extension Ball.Laws where Point: Equatable {
    public static func identity(_ ball: Ball) -> Bool {
        ball.map { $0 } == ball
    }

    public static func composition<Middle, Result: Equatable>(
        _ ball: Ball,
        _ first: (Point) -> Middle,
        then second: (Middle) -> Result
    ) -> Bool {
        ball.map(first).map(second) == ball.map { second(first($0)) }
    }
}
