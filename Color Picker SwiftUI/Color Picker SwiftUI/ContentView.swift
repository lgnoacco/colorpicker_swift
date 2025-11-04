import SwiftUI

struct ColorMixerView: View {

    @State private var redValue: String = "255"
    @State private var greenValue: String = "100"
    @State private var blueValue: String = "50"
    @State private var opacityValue: Double = 1.0
    @State private var backgroundColor: Color = .orange

    var body: some View {
        VStack(spacing: 20) {
            RoundedRectangle(cornerRadius: 20)
                .fill(backgroundColor)
                .frame(height: 150)
                .shadow(radius: 10)
                .padding(.horizontal)

            VStack(alignment: .leading, spacing: 15) {
                HStack {
                    Text("Red (0-255):")
                    TextField("Red", text: $redValue)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.numberPad)
                        .onChange(of: redValue) { _ in updateColor() }
                }

                HStack {
                    Text("Green (0-255):")
                    TextField("Green", text: $greenValue)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.numberPad)
                        .onChange(of: greenValue) { _ in updateColor() }
                }

                HStack {
                    Text("Blue (0-255):")
                    TextField("Blue", text: $blueValue)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.numberPad)
                        .onChange(of: blueValue) { _ in updateColor() }
                }

                VStack(alignment: .leading) {
                    Text("Opacity: \(opacityValue, specifier: "%.2f")")
                    Slider(value: $opacityValue, in: 0...1)
                        .onChange(of: opacityValue) { _ in updateColor() }
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal)

   
            Button("Gerar Cor Aleatória") {
                generateRandomColor()
            }
            .padding()
            .background(Color.purple)
            .foregroundColor(.white)
            .cornerRadius(10)

            Spacer()
        }
        .padding(.top, 40)
        .onAppear(perform: updateColor)
        .navigationTitle("Misturador de Cores")
    }

    private func updateColor() {
        let red = min(max(Double(redValue) ?? 0, 0), 255) / 255.0
        let green = min(max(Double(greenValue) ?? 0, 0), 255) / 255.0
        let blue = min(max(Double(blueValue) ?? 0, 0), 255) / 255.0

        let newColor = Color(red: red, green: green, blue: blue, opacity: opacityValue)
        backgroundColor = newColor
    }
   
 
    private func generateRandomColor() {
    
        let randomRed = Int.random(in: 0...255)
        let randomGreen = Int.random(in: 0...255)
        let randomBlue = Int.random(in: 0...255)
       
        
        redValue = String(randomRed)
        greenValue = String(randomGreen)
        blueValue = String(randomBlue)
    
        
 
        updateColor()
    }
}

struct ColorMixerView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ColorMixerView()
        }
    }
}
