import Foundation

struct TestFailure: Error, CustomStringConvertible {
    let message: String

    var description: String {
        message
    }
}

func expect(_ condition: @autoclosure () -> Bool, _ message: String) throws {
    guard condition() else {
        throw TestFailure(message: message)
    }
}

@main
struct RTUAppTestRunner {
    @MainActor
    static func main() throws {
        try CycleTrackingTests.runAll()
        try CycleSharingTests.runAll()
        try SharedCycleSummaryViewTests.runAll()
        print("All RTUApp tests passed")
    }
}
