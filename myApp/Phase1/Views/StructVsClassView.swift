//
//  StructVsClassView.swift
//  myApp
//
//  Created by Deepak Tech on 25/05/26.
//

import SwiftUI

// MARK: - Struct (Value Type)

struct UserStruct {
    
    var name: String
}

// MARK: - Class (Reference Type)

class UserClass {
    
    var name: String
    
    init(name: String) {
        self.name = name
    }
}

//  COUNTER
struct Counter{
    var count = 0
    
    mutating func increment(){
        count += 1
    }
}

// MARK: - View

struct StructVsClassView: View {
    
    var body: some View {
        
        VStack(spacing: 20) {
            
            // Struct Test
            
            Button("Test Struct") {
                
                var user1 = UserStruct(name: "Deepak")
                
                var user2 = user1
                
                user2.name = "Raj"
                
                print("STRUCT RESULT")
                print("User1:", user1.name)
                print("User2:", user2.name)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .foregroundColor(.white)
            .background(Color.red)
            .cornerRadius(10)
            .fontWeight(.bold)
            
            
            // Class Test
            
            Button("Test Class") {
                
                var user1 = UserClass(name: "Deepak")
                
                var user2 = user1
                
                user2.name = "Raj"
                
                print("CLASS RESULT")
                print("User1:", user1.name)
                print("User2:", user2.name)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .foregroundColor(.white)
            .background(Color.blue)
            .cornerRadius(10)
            .fontWeight(.bold)
            
            //Mutating
            
            Button("Test Mutating"){
                
                var counter = Counter()
                counter.increment()
                
                print("Counter:", counter.count)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .foregroundColor(.white)
            .background(Color .green)
            .cornerRadius(10)
            .fontWeight(.bold)
        }
        .padding()
    }
}

#Preview {
    StructVsClassView()
}
