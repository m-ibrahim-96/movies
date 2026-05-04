import SwiftUI

struct GenreChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .foregroundStyle(isSelected ? .black : .white)
                .background(isSelected ? Color.yellow : Color.clear)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(isSelected ? Color.yellow : Color.gray, lineWidth: 1)
                )
        }
    }
}

#Preview {
    HStack {
        GenreChip(title: "Animation", isSelected: true, action: {})
        GenreChip(title: "Comedy", isSelected: false, action: {})
    }
    .padding()
    .background(.black)
}
