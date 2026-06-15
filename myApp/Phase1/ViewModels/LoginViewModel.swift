//
//  LoginViewModel.swift
//  myApp
//
//  Created by Deepak Tech on 23/05/26.
//

import Foundation
import Combine  //@Published & ObservableObject come from
//combine = apple's reactive framework
//user for - observing changes,reacting to updates, automatic Ui refresh

class LoginViewModel: ObservableObject{    //ObservableObject -> this object can notify Ui when data changes

    
    @Published var email = ""
    @Published var password = ""   //@Published - > whenever value changes, update UI automatically
    
    var isEmailValid: Bool{
        email.contains("@") &&
        email.contains(".")
    }
    
    var isLoginDisabled: Bool{
        email.isEmpty ||
        password.isEmpty ||
        !isEmailValid
    }
}


