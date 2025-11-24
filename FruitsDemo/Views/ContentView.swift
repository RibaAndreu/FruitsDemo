import SwiftUI

struct ContentView: View {
    @StateObject private var fruitStore = FruitStore()
    @State private var showingAddFruit = false
    @State private var newFruit = FruitStore.defaultFruit

    var body: some View {
        NavigationView {
            List {
                ForEach(fruitStore.fruits, id: \.self) { fruit in
                    NavigationLink(destination: DetailFruitView(fruit: fruit)) {
                        HStack {
                            Text(fruit.emoji.rawValue)
                            Text(fruit.name)
                        }
                    }
                }
                .onDelete(perform: deleteFruit)
            }
            .navigationTitle("Fruits")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        newFruit = FruitStore.defaultFruit
                        showingAddFruit = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddFruit) {
                AddFruitView(newFruit: $newFruit)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Save") {
                                addNewFruit()
                            }
                        }
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Cancel") {
                                showingAddFruit = false
                            }
                        }
                    }
            }
        }
    }

    private func addNewFruit() {
        let trimmedName = newFruit.name.trimmingCharacters(in: .whitespaces)
        guard !trimmedName.isEmpty else { return }

        if !fruitStore.fruits.contains(newFruit) {
            fruitStore.fruits.append(newFruit)
        }
        showingAddFruit = false
    }

    private func deleteFruit(at offsets: IndexSet) {
        fruitStore.fruits.remove(atOffsets: offsets)
    }
}
