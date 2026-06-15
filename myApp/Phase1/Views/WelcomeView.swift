//
//  WelcomeView.swift
//  myApp
//
//  Created by Deepak Tech on 01/05/26.
//

import SwiftUI

struct WelcomeView: View{
    var body : some View{
        
        VStack{  //place elements one below another, Vertical Stack
            
            Spacer()  //pushes content, take all avilable empty space
                        //usecase - 1) center the content 2) spacing btw elements
            
            VStack(spacing:20){  //this will control padding/margin between elements
                
                
                Text("My App")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Welcome to IOS Journey")
                    .font(.subheadline)
                
                NavigationLink("Get Started"){
//                    print("Button Clicked")  //clickable button
                    LoginView()
                }
                    .padding()         // adds space inside or around view  //use  - when UI feels too tight
                    .frame(maxWidth:.infinity)   //expend view to take full width
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(radius: 5)
            
            Spacer()
        }
        
        
        .padding()
        .frame(maxWidth:.infinity , maxHeight:.infinity)  //view takes full screen
        .background(Color.blue.opacity(0.1))
        
    }
    
}

#Preview{
    WelcomeView()
}
