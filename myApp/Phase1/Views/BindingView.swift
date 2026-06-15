//
//  BindingView.swift
//  myApp
//
//  Created by Deepak Tech on 27/05/26.
//

import SwiftUI

struct BindingView: View {
    
    @State private var isOn = false  //parents owns data
    
    var body: some View{
        ZStack{
            (isOn ? Color.white : Color.black)  //to set background color, if true - white, if false - black
                .ignoresSafeArea()
            
            VStack(spacing: 20){
                Text(isOn ? "light ON" : "Light OFF")
                    .font(.largeTitle)
                    .foregroundStyle(isOn ? .black : .white )  //this will change text color, if true - text is black  & if false - text is white
                
                ToggleButtonView(isOn: $isOn)  //$isOn - creates binding connection btw parent @ child
                                                //isOn - actual bool Value
                                               //$isOn - Binding reference (not actual value)
            }
            .padding()
        }
    }
    
}


//now parent isON and child isOn shared state
struct ToggleButtonView: View {
    
    @Binding var isOn: Bool // it will receives binding connections
    //means - child accesses parent data/this value belongs to parent view
                             // Child does NOT own State. it only read and update parent state
    var body: some View{
        VStack{
            Button (isOn ? "Turn OFF" : "Turn ON"){
                isOn.toggle()  //once we tap on button , then this code execute, and it make false value to true , and true value to false.
                //swift detects (@state value changed) or if it convert false to true -> "Swift automatically re-runs body" , and whole UI rebuilds, then button background color, text color,view text color all will change accordingly
                //toggle -> reverse bool value
             
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(isOn ? Color.green : Color.red)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
    }
}

#Preview{
    BindingView()
}
