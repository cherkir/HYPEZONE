
import SwiftUI

struct ContentView: View {
    @State private var xp = 1250
    @State private var level = 7
    @State private var completed = false
    @State private var tab = 0

    let purple = Color(red: 0.68, green: 0.38, blue: 1)

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(red: 0.12, green: 0.04, blue: 0.20)],
                startPoint: .top,
                endPoint: .bottom
            ).ignoresSafeArea()

            VStack(spacing: 20) {
                HStack {
                    VStack(alignment: .leading) {
                        Text("HYPEZONE")
                            .font(.system(size: 27, weight: .black))
                        Text("ТВОЙ ХАЙП. ТВОИ ПРАВИЛА.")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(.gray)
                    }
                    Spacer()
                    Image(systemName: "bolt.fill")
                        .font(.largeTitle)
                        .foregroundStyle(purple)
                }

                if tab == 0 {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 18) {
                            Text("ТВОЙ УРОВЕНЬ ХАЙПА")
                                .font(.title2.bold())

                            HStack {
                                stat("XP", "\(xp)")
                                stat("LEVEL", "\(level)")
                            }

                            VStack(alignment: .leading, spacing: 12) {
                                Text("🔥 ЗАДАНИЕ ДНЯ")
                                    .font(.headline)
                                Text("Выйди из автопилота")
                                    .font(.title2.bold())
                                Text("Сделай сегодня что-нибудь непривычное.")
                                    .foregroundStyle(.gray)

                                Button {
                                    if !completed {
                                        xp += 100
                                        completed = true
                                        level = xp / 250 + 1
                                    }
                                } label: {
                                    Text(completed ? "ВЫПОЛНЕНО ✓" : "ЗАБРАТЬ 100 XP")
                                        .fontWeight(.black)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(purple)
                                        .foregroundStyle(.white)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                }
                                .disabled(completed)
                            }
                            .padding()
                            .background(.white.opacity(0.07))
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        }
                    }
                } else if tab == 1 {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("ЧЕЛЛЕНДЖИ")
                            .font(.largeTitle.bold())
                        Text("Выполняй задания и получай XP.")
                        Text("🔥 Первый шаг — 100 XP")
                        Text("⚡ Найди свой стиль — 150 XP")
                        Text("👑 Стань легендой — 250 XP")
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("НАГРАДЫ")
                            .font(.largeTitle.bold())
                        Text("🏆 Первый хайп")
                        Text("🔥 Уровень \(level)")
                        Text("💎 \(xp) накопленных XP")
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                Spacer(minLength: 0)

                HStack {
                    tabButton("house.fill", "ГЛАВНАЯ", 0)
                    tabButton("flame.fill", "ЗАДАНИЯ", 1)
                    tabButton("trophy.fill", "НАГРАДЫ", 2)
                }
            }
            .padding()
            .foregroundStyle(.white)
        }
    }

    func stat(_ name: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(name).foregroundStyle(.gray)
            Text(value).font(.system(size: 28, weight: .black))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.white.opacity(0.07))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    func tabButton(_ icon: String, _ name: String, _ index: Int) -> some View {
        Button {
            tab = index
        } label: {
            VStack {
                Image(systemName: icon)
                Text(name).font(.system(size: 9, weight: .bold))
            }
            .foregroundStyle(tab == index ? purple : .gray)
            .frame(maxWidth: .infinity)
        }
    }
}
