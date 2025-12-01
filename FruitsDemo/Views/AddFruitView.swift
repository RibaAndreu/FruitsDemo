import SwiftUI

struct AddFruitView: View {
    @Binding var sVisible: Bool
    @Binding var sAction: SheetAct
    @Binding var newFruit: Fruit

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Name")) {
                    TextField("Name", text: $newFruit.name)
                }
                Section(header: Text("Description")) {
                    TextEditor(text: $newFruit.description)
                }
                Section(header: Text("Emoji")) {
                    EmojiPicker(emoji: $newFruit.emoji)
                }
            }
            .navigationTitle("Add Fruit")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        sAction = .cancel
                        sVisible = false
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        sAction = .add
                        sVisible = false
                    }
                }
            }
        }
    }
}
