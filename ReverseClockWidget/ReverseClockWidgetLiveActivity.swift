//
//  ReverseClockWidgetLiveActivity.swift
//  ReverseClockWidget
//
//

import ActivityKit
import WidgetKit
import SwiftUI

struct ReverseClockWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct ReverseClockWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: ReverseClockWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension ReverseClockWidgetAttributes {
    fileprivate static var preview: ReverseClockWidgetAttributes {
        ReverseClockWidgetAttributes(name: "World")
    }
}

extension ReverseClockWidgetAttributes.ContentState {
    fileprivate static var smiley: ReverseClockWidgetAttributes.ContentState {
        ReverseClockWidgetAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: ReverseClockWidgetAttributes.ContentState {
         ReverseClockWidgetAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: ReverseClockWidgetAttributes.preview) {
   ReverseClockWidgetLiveActivity()
} contentStates: {
    ReverseClockWidgetAttributes.ContentState.smiley
    ReverseClockWidgetAttributes.ContentState.starEyes
}
