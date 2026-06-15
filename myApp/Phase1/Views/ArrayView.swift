//
//  ArrayView.swift
//  myApp
//
//  Created by Deepak Tech on 26/05/26.
//
import SwiftUI

struct Subject: Hashable{
    let title: String
    let price: String
}

struct ArrayView: View{
    
    let subject = [
        Subject(title: "iOS Development", price: "₹499"),
        Subject(title: "SwiftUI", price: "₹699"),
        Subject(title: "Node.js", price: "₹999"),
        Subject(title: "Angular", price: "₹799")
    ]
    
    var body: some View{

        VStack(spacing:20){
            
            NavigationStack{
                
                List{
                    
                    ForEach(subject, id: \.self){ sub in
//                        VStack (alignment: .leading, spacing: 5){
                        NavigationLink{
                            SubjectDetailView(subject:sub)  //means selected row data to next screen
                            
                        }label:{
                            VStack (alignment: .leading, spacing: 5){
                            Text(sub.title)
                                .font(.headline)
                            
                            Text(sub.price)
                                .font(.caption2)
                                .foregroundStyle(.gray)
                            //
                            }
                        }
                    }
                }
            }.navigationTitle("Subjects")
        }
        
    }
}

#Preview{
    ArrayView()
}



//        Text("Arrays")
//        VStack{
//            Text(courses[0])
//            Text(courses[1])  //we cant write everytime manually ,
//            Text(courses[2])  // so we usr ForEach to loop automatic
//            Text(courses[3])
//        }
