@frozen public struct Ball<Point, Radius: Magnitude.Scalar> {
    public var center: Point
    public var radius: Magnitude<Radius>

    public init(center: Point, radius: Magnitude<Radius>) {
        self.center = center
        self.radius = radius
    }
}

extension Ball {
    @_disfavoredOverload
    public init(center: Point, radius: Radius) throws(Magnitude<Radius>.Error) {
        self.init(center: center, radius: try Magnitude(validating: radius))
    }
}

extension Ball {
    public func contains<Failure: Swift::Error>(
        _ point: Point,
        using distance: (Point, Point) throws(Failure) -> Magnitude<Radius>
    ) throws(Failure) -> Bool {
        try distance(center, point).value <= radius.value
    }

    public func contains<Failure: Swift::Error>(
        _ point: Point,
        in region: Region,
        using distance: (Point, Point) throws(Failure) -> Magnitude<Radius>
    ) throws(Failure) -> Bool {
        let length = try distance(center, point).value
        switch region {
        case .interior:
            return length < radius.value

        case .boundary:
            return length == radius.value
        }
    }
}

extension Ball {
    public func map<Result, Failure: Swift::Error>(
        _ transform: (Point) throws(Failure) -> Result
    ) throws(Failure) -> Ball<Result, Radius> {
        Ball<Result, Radius>(center: try transform(center), radius: radius)
    }
}

extension Ball: Equatable where Point: Equatable {}
extension Ball: Hashable where Point: Hashable, Radius: Hashable {}
extension Ball: Sendable where Point: Sendable, Radius: Sendable {}

#if !hasFeature(Embedded)
    extension Ball: Encodable where Point: Encodable, Radius: Encodable {}
    extension Ball: Decodable where Point: Decodable, Radius: Decodable {}
#endif
