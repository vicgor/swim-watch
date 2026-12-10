import Foundation

/// Raw IMU sample at the 25–50 Hz working rate.
public struct MotionSample: Codable, Sendable, Equatable {
    public var timestamp: TimeInterval
    public var userAcceleration: SIMD3<Double>
    public var rotationRate: SIMD3<Double>

    public init(timestamp: TimeInterval, userAcceleration: SIMD3<Double>, rotationRate: SIMD3<Double>) {
        self.timestamp = timestamp
        self.userAcceleration = userAcceleration
        self.rotationRate = rotationRate
    }
}

/// Hides the rule-based detector now and a Core ML model later.
public protocol MotionProcessing: Sendable {
    func process(_ samples: [MotionSample]) -> [TimeInterval]
}
