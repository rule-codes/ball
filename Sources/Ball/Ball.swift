public struct Ball<Point, Radius: Magnitude::Scalar> {
    public var center: Point
    public var radius: Magnitude<Radius>

    public init(center: Point, radius: Magnitude<Radius>) {
        self.center = center
        self.radius = radius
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

    @available(*, deprecated, message: "rewrite: contains($0, in: .interior, using: $1)")
    public func containsInterior<Failure: Swift::Error>(
        _ point: Point,
        using distance: (Point, Point) throws(Failure) -> Magnitude<Radius>
    ) throws(Failure) -> Bool {
        try contains(point, in: .interior, using: distance)
    }

    @available(*, deprecated, message: "rewrite: contains($0, in: .boundary, using: $1)")
    public func containsOnBoundary<Failure: Swift::Error>(
        _ point: Point,
        using distance: (Point, Point) throws(Failure) -> Magnitude<Radius>
    ) throws(Failure) -> Bool {
        try contains(point, in: .boundary, using: distance)
    }
}

extension Ball: Equatable where Point: Equatable {}
extension Ball: Hashable where Point: Hashable, Radius: Hashable {}
extension Ball: Sendable where Point: Sendable, Radius: Sendable {}

#if !hasFeature(Embedded)
    extension Ball: Encodable where Point: Encodable, Radius: Encodable {}
    extension Ball: Decodable where Point: Decodable, Radius: Decodable {}
#endif
