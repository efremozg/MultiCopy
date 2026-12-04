import XCTest
@testable import MultiCopy

final class PasteDeliveryTests: XCTestCase {
    func decision(active: Int32? = 42, current: Bool = true, alive: Bool = true,
                  inTime: Bool = true, held: Bool = false) -> PasteDeliveryPolicy.Decision {
        PasteDeliveryPolicy.decide(sessionIsCurrent: current, targetIsAlive: alive,
            beforeDeadline: inTime, activePID: active, targetPID: 42, ownPID: 99, modifiersHeld: held)
    }
    func testRepeatedDeliveryToTwoFieldsInSameApplicationIsAllowed() {
        XCTAssertEqual(decision(), .deliver)
        XCTAssertEqual(decision(), .deliver)
    }
    func testSwitchingToAnotherApplicationCancelsDelivery() {
        XCTAssertEqual(decision(active: 77), .cancel)
        XCTAssertEqual(decision(active: nil), .cancel)
    }
    func testActivationAndHeldShortcutModifiersDelayDelivery() {
        XCTAssertEqual(decision(active: 99), .wait)
        XCTAssertEqual(decision(held: true), .wait)
        XCTAssertEqual(decision(), .deliver)
    }
    func testWaitingCannotContinueForeverOrDeliverAfterReopeningPopup() {
        XCTAssertEqual(decision(inTime: false, held: true), .cancel)
        XCTAssertEqual(decision(current: false), .cancel)
        XCTAssertEqual(decision(alive: false), .cancel)
    }
}
