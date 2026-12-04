import Foundation

/// Delivery is allowed only while the captured application still owns focus.
/// Waiting is bounded, and a new popup session invalidates the old delivery.
enum PasteDeliveryPolicy {
    enum Decision: Equatable { case cancel, wait, deliver }

    static func decide(sessionIsCurrent: Bool, targetIsAlive: Bool, beforeDeadline: Bool,
                       activePID: Int32?, targetPID: Int32, ownPID: Int32,
                       modifiersHeld: Bool) -> Decision {
        guard sessionIsCurrent, targetIsAlive, beforeDeadline else { return .cancel }
        guard activePID == targetPID || activePID == ownPID else { return .cancel }
        return activePID == targetPID && !modifiersHeld ? .deliver : .wait
    }
}
