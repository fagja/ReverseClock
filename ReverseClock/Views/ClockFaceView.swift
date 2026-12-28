import SwiftUI

struct ClockFaceView: View {
    @StateObject private var viewModel = ClockViewModel()

    // アニメーション用のタイマー
    let timer = Timer.publish(every: 0.016666667, on: .main, in: .common).autoconnect() // 60FPS
    @State private var currentTimeInSeconds: Double = 0

    var body: some View {
        ZStack {
            // 背景の円
            Circle()
                .fill(Color.white)
                .shadow(radius: 10)

            // 区切りの円
            Circle()
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                .frame(width: 260, height: 260)

            Circle()
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                .frame(width: 200, height: 200)

            Circle()
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                .frame(width: 140, height: 140)

            // 回転する文字盤
            ZStack {
                // 時間の文字盤（外側）
                ForEach(1...12, id: \.self) { hour in
                    Text("\(hour)")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.black)
                        .offset(y: -120)
                        .rotationEffect(.degrees(Double(hour) * 30))
                }
                .rotationEffect(.degrees(-currentTimeInSeconds * 360 / 43200)) // 12時間で一周

                // 分の文字盤（中間）
                ForEach(0..<60, id: \.self) { minute in
                    Group {
                        if minute % 5 == 0 {
                            // 数字
                            Text("\(minute)")
                                .font(.system(size: 16))
                                .foregroundColor(.black)
                                .offset(y: -90)
                        } else {
                            // 小さいメモリ
                            Rectangle()
                                .fill(Color.black.opacity(0.3))
                                .frame(width: 1, height: 6)
                                .offset(y: -90)
                        }
                    }
                    .rotationEffect(.degrees(Double(minute) * 6))
                }
                .rotationEffect(.degrees(-currentTimeInSeconds * 360 / 3600)) // 1時間で一周

                // 秒の文字盤（内側）
                ForEach(0..<60, id: \.self) { second in
                    Group {
                        if second % 5 == 0 {
                            // 数字
                            Text("\(second)")
                                .font(.system(size: 12))
                                .foregroundColor(.red)
                                .offset(y: -60)
                        } else {
                            // 小さいメモリ
                            Rectangle()
                                .fill(Color.red.opacity(0.3))
                                .frame(width: 1, height: 4)
                                .offset(y: -60)
                        }
                    }
                    .rotationEffect(.degrees(Double(second) * 6))
                }
                .rotationEffect(.degrees(-currentTimeInSeconds * 360 / 60)) // 1分で一周
            }

            // 固定された針（常に12時を指す）
            VStack {
                // 時針（黒）
                Rectangle()
                    .fill(Color.black)
                    .frame(width: 4, height: 80)

                Spacer()
            }
            .frame(height: 300)

            VStack {
                // 分針（黒、時針より細い）
                Rectangle()
                    .fill(Color.black)
                    .frame(width: 3, height: 120)

                Spacer()
            }
            .frame(height: 300)

            VStack {
                // 秒針（赤）
                Rectangle()
                    .fill(Color.red)
                    .frame(width: 2, height: 130)

                Spacer()
            }
            .frame(height: 300)

            // 中心点
            Circle()
                .fill(Color.gray)
                .frame(width: 12, height: 12)

            Circle()
                .fill(Color.black)
                .frame(width: 8, height: 8)
        }
        .frame(width: 300, height: 300)
        .background(Color.black)
        .onReceive(timer) { _ in
            let calendar = Calendar.current
            let now = Date()
            let hour = calendar.component(.hour, from: now)
            let minute = calendar.component(.minute, from: now)
            let second = calendar.component(.second, from: now)
            let nanosecond = calendar.component(.nanosecond, from: now)

            currentTimeInSeconds = Double(hour * 3600 + minute * 60 + second) + Double(nanosecond) / 1_000_000_000
        }
    }
}
