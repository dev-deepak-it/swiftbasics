//
//  LoginView.swift
//  myApp
//
//  Created by Deepak Tech on 01/05/26.
//

import SwiftUI

struct LoginView : View{
    
    @StateObject var viewModel = LoginViewModel()
//    @StateObject - > it tells swift Ui, "Keep this object alive and Observe it"

    @State var errorMessage = ""
    @State private var navigateToHome = false

    
    
    private func validateEmail(_ value: String) {
        if value.isEmpty{
            errorMessage = ""
        }else if !viewModel.isEmailValid{
            errorMessage = "Invalid Email id"
        }else{
            errorMessage = ""
        }
    }
    
    
    
    var body: some View{
        
        VStack{
            Spacer()
            
            VStack (spacing:20){
                
                //Title
                Text("Login")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.red)
                
                //Email Field
                HStack{
                    
                    CustomTextField(
                        icon:"envelope",
                        placeholder: "Enter Email",
                        isSecure:false,
                        //                        text: $email
                        text: $viewModel.email
                    )
                }
                CustomTextField(
                    icon:"lock",
                    placeholder: "ENTER PASSWORD",
                    isSecure: true,
//                    text:$password
                    text: $viewModel.password
                )
                
                //error message
                if !errorMessage.isEmpty{
                 Text(errorMessage)
                  .foregroundColor(.red)
                   .font(.caption)
                }

                Button("Login") {
                    print(viewModel.email, viewModel.password)
                    navigateToHome = true
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(10)
                .fontWeight(.bold)
                .opacity(viewModel.isLoginDisabled ? 0.5 : 1)
                .disabled(viewModel.isLoginDisabled)
                
                
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.white)
            .cornerRadius(10)
            .shadow(radius: 5)
            
            Spacer()
            
            
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.gray.opacity(0.4))
        .navigationDestination(isPresented: $navigateToHome) {
            HomeView()
        }
        
    }
}


#Preview{
    LoginView()
}






//    @State var email = ""  //store value
//    @State var password = ""

//    private var isEmailValid: Bool {
//        viewModel.email.contains("@") &&
//        viewModel.email.contains(".")
//    }
//
//
//    private var isLoginDisabled: Bool {
//        viewModel.email.isEmpty ||
//        viewModel.password.isEmpty ||
//
//        !isEmailValid
//    }

//                    Image(systemName: "envelope")
//                        .foregroundColor(.red)
//
//                    TextField("Enter Email", text: $email)  //$email = connects Ui to that value
//                        .autocapitalization(.none)
//                        .keyboardType(.emailAddress)
//                        .onChange(of: email) { _, newValue in
//                            print(newValue)
//                            validateEmail(newValue)
//                        }
////                .padding(.horizontal)
//                .frame(height:50)
////                .background(Color.gray.opacity(0.1))
//                .cornerRadius(10)
//                .overlay(
//                    RoundedRectangle(cornerRadius:10)
//                        .stroke(Color.gray.opacity(0.3), lineWidth:1)
//                        .allowsHitTesting(false)
//
//


//password FIeld
//                HStack{
//                    Image(systemName: "lock")
//                        .foregroundColor(.red)
//                    SecureField("Enter Password", text: $password)
//                }
//                .padding(.horizontal)
//                .frame(height:50)
//                .background(Color.gray.opacity(0.1))
//                .cornerRadius(10)
//                .overlay( //sits on the top
//                    RoundedRectangle(cornerRadius:10)
//                        .stroke(Color.gray.opacity(0.3), lineWidth:1)
//                        .allowsHitTesting(false) //this overlaysits on the top of textfield, it controls whether a view can receive touch event (tap, typing,gesture)
//                ))
