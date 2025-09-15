//
//  ContentView.swift
//  MemorizeAssignment
//
//  Created by rojin on 15.09.2025.
//

import SwiftUI

struct ButtonType: Identifiable {
    let id = UUID()
    let title: String
    let image: String
    let icons: [String]
    let color: Color
}



struct ContentView: View {
    let buttonType:[ButtonType] = [
        ButtonType(title: "Vehicles", image: "car.rear", icons: ["🚗","🚘","🚖","🚗","🚘","🚖","🚗","🚘","🚖","🚖","🚗","🚘","🚖"],color: .red),
        ButtonType(title: "Fruit", image: "progress.indicator", icons:  ["🍎","🍊","🍋","🥑","🍎","🍊","🍋","🥑","🍎","🍊","🍋","🥑","🍎","🍊","🍋","🥑"],color: .blue),
        ButtonType(title: "Animal", image: "powersleep", icons: ["🐶","🐱","🐭","🐶","🐱","🐭","🐶","🐱","🐭","🐶","🐱","🐭","🐶","🐱","🐭","🐶","🐱","🐭"],color: .green),
    ]

    @State private var selectedCardIndex: Int
    init() {
        selectedCardIndex = 0
    }
    var body: some View {
        VStack{
            Text("Memorize!").font(.title)
            ScrollView{
                cards
            }
            Spacer()
            ButtonView
        }.padding()
    }

    var cards : some View{
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 60,))]){
            ForEach(0..<buttonType[selectedCardIndex].icons.count,id:\.self){index in
                CardView(content:buttonType[selectedCardIndex].icons[index])
                    .aspectRatio(2/3, contentMode: .fit).foregroundStyle(buttonType[selectedCardIndex].color)
            }
        }

    }
    var ButtonView:some View{
        return HStack(spacing: 50){
             ForEach(0..<buttonType.count,id:\.self){index in
                buttonAdjuster(by: index, symbol: buttonType[index].image, title: buttonType[index].title)
            }

        }
    }
    func buttonAdjuster(by offset:Int,symbol:String,title:String)-> some View{
        Button(action: {
            selectedCardIndex=offset
        }, label: {
            VStack{
                Image(systemName: symbol).imageScale(.large)
                Text(title)
            }
        })
    }


}
struct CardView:View {
   @State var isFaceUp: Bool = true
    let content: String

    var body: some View {
        ZStack{
            let base=RoundedRectangle( cornerRadius: 12)
            Group{
                base.foregroundStyle(.white)
                base.strokeBorder(lineWidth: 3)
                Text(content).font(.largeTitle)
            }.opacity(isFaceUp ? 1 : 0)
            base.fill().opacity(isFaceUp ? 0 : 1)
        }.onTapGesture {
            isFaceUp.toggle()
        }
    }
}

#Preview {
    ContentView()
}
