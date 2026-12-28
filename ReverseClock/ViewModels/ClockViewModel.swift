import SwiftUI

class ClockViewModel: ObservableObject {
    @Published var currentTime: TimeModel = .current()
    private var timer: Timer?

    init() {
        startTimer()
    }

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.currentTime = .current()
        }
    }

    deinit {
        timer?.invalidate()
    }
}
