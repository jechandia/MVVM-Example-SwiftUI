import SwiftUI

struct UserRowView: View {
    let user: User

    var body: some View {
        HStack(spacing: 12) {
            avatar
            VStack(alignment: .leading, spacing: 2) {
                Text(user.name).font(.headline)
                Text("@\(user.username)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 4)
    }

    private var avatar: some View {
        Text(initials)
            .font(.headline)
            .frame(width: 40, height: 40)
            .background(Color.accentColor.opacity(0.2), in: Circle())
            .foregroundStyle(.primary)
    }

    private var initials: String {
        user.name
            .split(separator: " ")
            .prefix(2)
            .compactMap { $0.first }
            .map(String.init)
            .joined()
    }
}

#Preview {
    UserRowView(user: .preview).padding()
}
