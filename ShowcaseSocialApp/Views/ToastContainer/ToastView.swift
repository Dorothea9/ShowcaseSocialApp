import SwiftUI

struct ToastView: View {
    let message: ToastMessage
    let onDismiss: () async -> Void

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(message.title)
                    .font(.buttonSecondary)
                    .foregroundColor(message.type.textColor)

                if let messageText = message.message {
                    Text(messageText)
                        .font(.helperText)
                        .foregroundColor(message.type.secondaryTextColor)
                }
            }

            Spacer()

            Button {
                Task {
                    await onDismiss()
                }
            } label: {
                Image(systemName: "xmark")
            }
            .circularButton(style: .circularLight(size: .small, isOnLightBackground: true))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(message.type.backgroundColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(message.type.borderColor, lineWidth: 1)
                )
        )
        .coffeeShadow()
    }
}
