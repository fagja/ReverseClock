//
//  ReverseClockWidget.swift
//  ReverseClockWidget
//
//

import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date())
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        var entries: [SimpleEntry] = []
        let calendar = Calendar.current
        let currentDate = Date()

        // 今後30分分のエントリを30秒間隔で作成
        for offset in 0..<60 {
            let entryDate = calendar.date(byAdding: .second, value: offset * 30, to: currentDate)!
            let entry = SimpleEntry(date: entryDate)
            entries.append(entry)
        }

        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
}

struct ReverseClockWidgetEntryView : View {
    var entry: Provider.Entry
    let calendar = Calendar.current

    // 現在時刻の各コンポーネントを計算
    var hour: Int {
        let hour = calendar.component(.hour, from: entry.date)
        return hour > 12 ? hour - 12 : hour
    }
    var minute: Int { calendar.component(.minute, from: entry.date) }
    var second: Int { calendar.component(.second, from: entry.date) }

    var body: some View {
        ZStack {
            // 背景の円
            Circle()
                .fill(Color.white)
                .shadow(radius: 5)

            // 区切りの円
            Circle()
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                .frame(width: 130, height: 130)

            Circle()
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                .frame(width: 100, height: 100)

            Circle()
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                .frame(width: 70, height: 70)

            // 回転する文字盤
            ZStack {
                // 時間の文字盤（外側）
                ForEach(1...12, id: \.self) { hour in
                    Text("\(hour)")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.black)
                        .offset(y: -60)
                        .rotationEffect(.degrees(Double(hour) * 30))
                }
                .rotationEffect(.degrees(-Double(hour) * 30 - Double(minute) * 0.5))

                // 分の文字盤（中間）
                ForEach(0..<60, id: \.self) { minute in
                    if minute % 5 == 0 {
                        Text("\(minute)")
                            .font(.system(size: 8))
                            .foregroundColor(.black)
                            .offset(y: -45)
                            .rotationEffect(.degrees(Double(minute) * 6))
                    }
                }
                .rotationEffect(.degrees(-Double(minute) * 6 - Double(second) * 0.1))

                // 秒の文字盤（内側）
                ForEach(0..<60, id: \.self) { second in
                    if second % 5 == 0 {
                        Text("\(second)")
                            .font(.system(size: 6))
                            .foregroundColor(.red)
                            .offset(y: -30)
                            .rotationEffect(.degrees(Double(second) * 6))
                    }
                }
                .rotationEffect(.degrees(-Double(second) * 6))
            }

            // 固定された針
            Rectangle()
                .fill(Color.black)
                .frame(width: 2, height: 40)
                .offset(y: -20)

            Rectangle()
                .fill(Color.black)
                .frame(width: 1.5, height: 60)
                .offset(y: -30)

            Rectangle()
                .fill(Color.red)
                .frame(width: 1, height: 65)
                .offset(y: -32.5)

            // 中心点
            Circle()
                .fill(Color.gray)
                .frame(width: 6, height: 6)

            Circle()
                .fill(Color.black)
                .frame(width: 4, height: 4)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    }
}

@main
public struct ReverseClockWidget: Widget {
    public init() {}

    public var body: some WidgetConfiguration {
        StaticConfiguration(kind: "ReverseClockWidget", provider: Provider()) { entry in
            ReverseClockWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Reverse Clock")
        .description("A clock with rotating dials")
        .supportedFamilies([.systemSmall])
    }
}
