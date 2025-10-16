import SwiftUI
import CoreData

struct ContentView: View {
    @State private var name = ""
    @State private var lastName = ""
    @Environment(\.managedObjectContext) private var viewContext
    
    var body: some View {
        
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [.orange, .purple, .blue]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            ScrollView(.vertical){
                VStack {
                    Image("img")
                    Text("Krychkovska Sofiia")
                        .font(.largeTitle)
                        .foregroundColor(.orange)
                    
                    HStack {
                        Text("Ім'я: ")
                            .font(.headline)
                            .foregroundColor(.white)
                        TextField("Вкажіть ім'я", text: $name)
                            .padding()
                            .background(.white)
                            .cornerRadius(10)
                            .frame(width: 200, height: 40)
                            .offset(x:25, y:0)
                    }
                    .padding(.bottom, 20)
                    
                    HStack {
                        Text("Прізвище: ")
                            .font(.headline)
                            .foregroundColor(.white)
                        TextField("Вкажіть Прізвище", text: $lastName)
                            .padding()
                            .background(.white)
                            .cornerRadius(10)
                            .frame(width: 200, height: 40)
                            .offset(x:0, y:0)
                        
                    }
                    .padding(.bottom, 20)
                    
                    Button(action: saveData) {
                        Text("Зберегти")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.orange)
                            .cornerRadius(10)
                    }
                }
                .padding()
            }
        }}
    
    private func saveData() {
        if name.isEmpty || lastName.isEmpty {
            print("Будь ласка, заповніть обидва поля.")
            return
        }
        else
        {
            print("Ім'я: \(name), Прізвище: \(lastName) збережено!")
            name = ""
            lastName = ""
        }
    }
}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
