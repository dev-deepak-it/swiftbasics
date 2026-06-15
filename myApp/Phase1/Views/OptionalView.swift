//
//  OptionalView.swift
//  myApp
//
//  Created by Deepak Tech on 25/05/26.
//

import SwiftUI

struct OptionalView:View{
    
    var body: some View{

        VStack{
            //        Text ("Optionals")
                    Button("Test Optional"){

                        
                        
                        var username: String?
                        
                        username = "Deepak"
                        print(username , "<-- this is Optional String")
                        
                        
                        if let safeUsername = username{
                            print("Username:", safeUsername  , "<-- this is Optional Binding")
                        }
                        
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)
                    .background(Color .red)
                    .cornerRadius(10)
                    .fontWeight(.bold)
                    
            //        test nil
                    
                    Button("Test Nil value"){
                        
                        var username2: String?
                        
                        username2 = nil
                        
                        
                        if let safeUsername2 = username2{
                            print("Username:", safeUsername2  , "<-- this is Optional Binding")
                        }else{
                            print("No Username found (nil value)")
                        }
                        
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)
                    .background(Color .blue)
                    .cornerRadius(10)
                    .fontWeight(.bold)
                    
                    //Force Unwrapping
                    
                    Button("Test Force Unwrapping"){
                        
                        var username3: String?
                        
                        username3 = "Deepak Dev"
                        
                        print(username3! , "<-- force Unwrapping by using (!)")
                        
                        
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.red)
                    .background(Color .yellow)
                    .cornerRadius(10)
                    .fontWeight(.bold)
                    
                   
        }
        .padding()
    }
    
}

#Preview{
    OptionalView()
}
