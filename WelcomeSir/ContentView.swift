import SwiftUI

struct ContentView: View {
    @State private var hasSubmitted = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "hand.wave.fill")
                .font(.system(size: 64))
                .foregroundStyle(.blue)

            Text("My First App")
                .font(.largeTitle.bold())

            Text("Welcome to the application")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Button {
                hasSubmitted = true
            } label: {
                Text("Submit")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(.blue, in: RoundedRectangle(cornerRadius: 14))
            }
            .accessibilityIdentifier("submitButton")

            if hasSubmitted {
                Text("Welcome Sir!")
                    .font(.title.bold())
                    .foregroundStyle(.green)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                    .accessibilityIdentifier("welcomeMessage")
            }

            Spacer()
        }
        .padding(28)
        .animation(.easeInOut(duration: 0.25), value: hasSubmitted)
    }
}

#Preview {
    ContentView()
}
