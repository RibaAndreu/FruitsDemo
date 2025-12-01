import SwiftUI

enum SheetAct {
    case cancel
    case add
}

struct ContentView: View {
    @EnvironmentObject var fruitStore: FruitStore
    
    @State private var sheetIsVisible = false
    @State private var sheetAction: SheetAct = .cancel
    
    @State private var newFruit = Fruit(name: "", emoji: .apple, description: "")
    
    var body: some View {
        NavigationView {
            List {
                ForEach(fruitStore.fruits) { fruit in
                    NavigationLink(destination: DetailFruitView(fruit: fruit)) {
                        FruitRowView(fruit: fruit)
                    }
                }
                .onDelete(perform: fruitStore.remove)
            }
            .navigationBarTitle("Fruits")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("+") {
                        newFruit = Fruit(name: "", emoji: .apple, description: "")
                        sheetIsVisible = true
                    }
                }
            }
            .sheet(isPresented: $sheetIsVisible, onDismiss: onSheetDismiss) {
                AddFruitView(
                    sVisible: $sheetIsVisible,
                    sAction: $sheetAction,
                    newFruit: $newFruit
                )
                .environmentObject(fruitStore)
            }
        }
    }
    
    func onSheetDismiss() {
        if sheetAction == .add {
            if fruitStore.exist(newFruit) {
                print("Fruta ya existente")
            } else {
                fruitStore.add(newFruit)
            }
        }
        
        newFruit = Fruit(name: "", emoji: .apple, description: "")
        sheetAction = .cancel
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView().environmentObject(FruitStore())
    }
}
