
import SwiftUI

struct ContentView: View {
    
    @State private var FortCollinsPressed = false
    @State private var tempFort = 0
    @State private var message = ""
    @State private var iconName = ""
    @State private var tempColor = Color.white
    @State private var humitity = 0
    @State private var AroundYouPressed = false
    @State private var tempDen = 0
    @State private var tempLove = 0
   // @State private var intro = false
    
    var body: some View {
        VStack {
            VStack {
                Image(systemName: "cloud.rain.fill")
                
                    .imageScale(.large)
                    .foregroundStyle(.green)
                    .font(.system(size: 72))
                
                
                Text("Colorado Weather App!")
                    .font(.system(size: 34))
                    .foregroundStyle(.green)
                    .bold()
            }
            .background(Color.black.opacity(0.5))
            Button("FortCollins Weather") {
                tempFort = Int.random(in: -20...113)
                makeMessage()
                FortCollinsPressed.toggle()
                if tempFort < 85 {
                    humitity = Int.random(in: 0...100)
                }
                
                
                
                
            }
            .padding()
            .background(.orange)
            .cornerRadius(10)
            .foregroundStyle(.white)
            .fontWeight(.heavy)
            .font(.system(size: 30))
            Button("Weather Around You") {
                tempFort = Int.random(in: -20...113)
                makeMessage()
                tempDen = tempFort + Int.random(in: -30...30)
                makeMessage()
                tempLove = tempFort + Int.random(in: -20...20)
                AroundYouPressed.toggle()
                
                
                
            }
            .padding()
            .background(.yellow)
            .cornerRadius(10)
            .foregroundStyle(.white)
            .fontWeight(.heavy)
            .font(.system(size: 25))
            
            
            
            
            
        }
        
//        .onAppear() {
//            withAnimation(.spring(.bouncy, blendDamping: 1.0))
//            {
//                self.intro = true
//            }
//        }
            
        
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(LinearGradient(colors: [.blue, .teal, .teal,.blue], startPoint: .topLeading, endPoint: .bottom))
        .sheet(isPresented: $FortCollinsPressed)
        { [tempFort,message,humitity] in
            NavigationStack {
                ZStack{
                    Color(tempColor)
                    VStack {
                        
                        Text(rainOrSnow())
                            .font(.system(size: 40))
                            .fontWeight(.bold)
                            .fontDesign(.monospaced)
                            .multilineTextAlignment(.center)
                        Text("\(tempFort)°F")
                            .font(.system(size: 120))
                            .fontWeight(.heavy)
                            .fontDesign(.monospaced)
                        Text(message)
                            .font(.system(size: 30))
                        Image(systemName: iconName)
                            .font(.system(size: 60))
                            .multilineTextAlignment(.center)
                        
                        
                            
                    }
                    
                    
                    
                    .navigationTitle("Todays Weather")
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Dismiss")
                            {
                                FortCollinsPressed.toggle()
                            }
                        }
                        
                        
                    }
                }
            }
        }
        .sheet(isPresented: $AroundYouPressed)
        { [tempFort,tempDen,tempLove] in
            NavigationStack {
                ZStack{
                    Color(tempColor)
                    
                    HStack {
                        VStack {
                            Text("Fort Collins")
                                .font(.system(size: 20))
                                .fontWeight(.heavy)
                                .fontDesign(.monospaced)
                                .padding(12)
                                .multilineTextAlignment(.center)
                                .offset(y: -7)
                            Text("\(tempFort)")
                                .multilineTextAlignment(.center)
                                .font(.system(size: 50))
                                .fontWeight(.heavy)
                                .fontDesign(.monospaced)
                                .padding(12)
                                .offset(y: -12)
                        }
                        Divider()
                        VStack {
                            Text("Denver")
                                .font(.system(size: 20))
                                .fontWeight(.heavy)
                                .fontDesign(.monospaced)
                                .padding(12)
                            Text("\(tempDen)")
                                .font(.system(size: 50))
                                .fontWeight(.heavy)
                                .fontDesign(.monospaced)
                                .padding(12)
                        }
                        Divider()
                        VStack {
                            Text("LoveLand")
                                .font(.system(size: 20))
                                .fontWeight(.heavy)
                                .fontDesign(.monospaced)
                                .padding(12)
                            Text("\(tempLove)")
                                .font(.system(size: 50))
                                .fontWeight(.heavy)
                                .fontDesign(.monospaced)
                                .padding(12)
                        }
                    }
                    
                    
                    .navigationTitle("Todays Weather")
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Dismiss")
                            {
                                AroundYouPressed.toggle()
                            }
                        }
                        
                        
                    }
                }
            }
        }
        
        
    }
    
    
    func rainOrSnow() -> String {
//        if tempFort <= 40 && humitity < 50 {
//            return "cool and dry"
//        } else {
//            return "cool and chance of snow"
//        }
        if tempFort <= 40 && humitity > 50 {
            return "%\(humitity) chance of snow"
        }
        else if tempFort > 40 && humitity > 50 {
            return "%\(humitity) chance of rain"
        }
        else {
            return "It will not rain or snow today"
        }
    }
    
    
    func makeMessage() {
        if tempFort > 90 {
            message = "It is very hot out there!"
            iconName = "sun.max.trianglebadge.exclamationmark.fill"
            tempColor = Color.red
        }
        else if tempFort > 60 {
            message = "It is plesent today :)"
            iconName = "sun.max"
            tempColor = Color.yellow
        }
        else if tempFort > 32 {
            message = "It is a bit chilly out \n Bring a coat!"
            iconName = "wind.snow"
            tempColor = Color.teal
        }
        else if tempFort > 0 {
            message = "Brrr! It is chilly out there!"
            iconName = "snowflake"
            tempColor = Color.white
        }
        else {
            message = "It is freezing out there!"
            iconName = "figure.snowboarding"
            tempColor = Color.blue
        }
        
    }
}

#Preview {
    ContentView()
}
