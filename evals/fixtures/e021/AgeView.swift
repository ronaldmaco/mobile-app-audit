import SwiftUI

struct AgeView: View {
    @Binding var birthYear: Int
    @State private var year = 1995
    @State private var tooYoung = false

    var body: some View {
        VStack(spacing: 16) {
            Text("What year were you born?").font(.title2)
            Text("You need to be 13 or older to use the gallery.")
            Picker("Year", selection: $year) {
                ForEach(1940...2026, id: \.self) { Text(String($0)) }
            }
            Button("Continue") {
                if Age.years(from: year) < 13 { tooYoung = true } else { birthYear = year }
            }
        }
        .alert("Sorry, you are too young for the gallery", isPresented: $tooYoung) {
            Button("Change year") { tooYoung = false }
        }
    }
}
