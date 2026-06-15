//
//  CustomTextField.swift
//  myApp
//
//  Created by Deepak Tech on 14/05/26.
//

import SwiftUI

struct CustomTextField: View{
    
    let icon:String
    let placeholder: String
    let isSecure: Bool
    
    @Binding var text: String
    
    var body: some View{
        HStack{
            Image(systemName: icon)
                .foregroundStyle(.red)
            
//            TextField(placeholder, text: $text)
            if isSecure{
                SecureField(placeholder, text: $text)
            }else{
                TextField(placeholder, text: $text)
            }
        }
        .padding(.horizontal)
        .frame(height: 50)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(10)
        .overlay(
           RoundedRectangle(cornerRadius: 10)
            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            .allowsHitTesting(false)
        )
    }
}


#Preview{
    CustomTextField(
        icon:"envelope",
        placeholder:"Enter Email",
        isSecure:false,
        text: .constant("") //.constant gives fake binding
    )
}
