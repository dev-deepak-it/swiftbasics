//
//  HomeView.swift
//  myApp
//
//  Created by Deepak Tech on 02/05/26.
//

import SwiftUI

struct HomeView:View {
    
    var body: some View{
        
            VStack{
                Text("Welcome to Home Screen")
                    .font(.title)
                    .fontWeight(.bold)
                
                
                NavigationLink("CourseListView"){
                    CourseListView()
                }
                    .padding()
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                        .background(Color.blue)
                        .cornerRadius(10)
                        .fontWeight(.bold)
                
                NavigationLink("Struct View"){
                    StructVsClassView()
                }
                    .padding()
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                        .background(Color.red)
                        .cornerRadius(10)
                        .fontWeight(.bold)
                
                NavigationLink("Optional View"){
                    OptionalView()
                }
                    .padding()
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.red)
                        .background(Color.yellow)
                        .cornerRadius(10)
                        .fontWeight(.bold)
                
                NavigationLink("Array View"){
                    ArrayView()
                }
                    .padding()
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                        .background(Color.green)
                        .cornerRadius(10)
                        .fontWeight(.bold)
                
                NavigationLink("Binding View"){
                    BindingView()
                }
                    .padding()
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                        .background(Color.orange)
                        .cornerRadius(10)
                        .fontWeight(.bold)
                
                
                NavigationLink("Mini Project"){
                    CourseAppView()
                }
                    .padding()
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                        .background(Color.pink)
                        .cornerRadius(10)
                        .fontWeight(.bold)
            }
           
            .frame(maxWidth:.infinity, maxHeight:.infinity)
//            .background(Color.green.opacity(0.2))
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)

        }
        }
#Preview {
    NavigationStack{
        HomeView()
    }
}


