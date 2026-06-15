//
//  UserApiView.swift
//  myApp
//
//  Created by Deepak Tech on 28/05/26.
//

import SwiftUI

struct User: Decodable, Hashable {     //decodable - convert JSOn into Swift Object
    let id: Int
    let name: String
    let email: String
}

struct UserApiView: View{
    
    @State private var users: [User] = []   //created state array, initially empty
    
    var body: some View{
        
        NavigationStack{
            
            List(users, id: \.self){ user in
                
                Text(user.name)
                    .font(.headline)
                
                Text(user.email)
                    .font(.caption)
                    .foregroundStyle(.gray)
                
            }
        }
        .navigationTitle("Users")
        .onAppear{                                  //onAppear -> runs when screeb appear
            fetchUsers()
        }
    }
    
    
    func fetchUsers(){
        
        guard let url = URL (string: "https://jsonplaceholder.typicode.com/users") else{    //API request
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data else{                                                    // Receive JSON
                return
            }
            do{
                let decodeUsers = try JSONDecoder().decode([User].self, from: data)        // Decode JSON
                DispatchQueue.main.async{
                    self.users = decodeUsers                                               // Convert to User array, then update Ui
                }
            } catch {
                print("Decoding Error:" , error)
            }
        }.resume()
    }
    
}

#Preview{
    UserApiView()
}





//what fetchUsers function does

//APi Request
//    |
//Receive Json
//    |
//Decode Json
//    |
//Convert to User array
//    |
//Update Ui
