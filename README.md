# ReverseClock

[Open the web demo](https://fagja.github.io/ReverseClock/)

**Both the SwiftUI and web versions in this repository are demos.** The app I delivered to the client is not included.

What if the hand stayed still and the numbers moved? Read the time along the red line at twelve o'clock, from the outside in. The outer ring shows hours, the middle ring minutes, and the inner ring seconds.

[![Animated illustration of three numbered dials rotating beneath one fixed red hand](docs/dials.svg)](https://fagja.github.io/ReverseClock/)

## From a commission to two demos

An individual client commissioned a clock app in Swift. I interviewed the client, defined the requirements, and revised the app in response to feedback before delivery. These two public demos show how the rotating dial concept works on different platforms.

## How the demos work

- **[SwiftUI](ReverseClock/Views/ClockFaceView.swift)** draws the rings with stacked views and rotates them using local time. Open `ReverseClock.xcodeproj` in Xcode to explore the app.
- **[Web](web/)** uses CSS transforms and JavaScript's `requestAnimationFrame`. Open [web/index.html](web/index.html) locally in a browser. No packages or build step are required.

Each dial turns counterclockwise. A full rotation takes 12 hours, 60 minutes, or 60 seconds. The illustration above shows the motion at a sample time. The [live version](https://fagja.github.io/ReverseClock/) follows your device's clock.
