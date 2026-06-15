//
//  PlanDetailView.swift
//  myApp
//
//  Created by Deepak Tech on 11/06/26.
//


import SwiftUI

struct PlanDetailView: View{
    
    let plan: Plan    //Plan--> model && plan----> variable
    
    var body: some View{
        
        VStack(spacing:25){
            
            Text(plan.title)
                .font(.largeTitle)
                .fontWeight(.bold)
            
            VStack(alignment: .leading, spacing:12){
                Text("Instructor: \(plan.instructor)")
                
                Text("price: Rs.\(Int(plan.price))")

                Text("Instructor: \(plan.CourseLevel)")
                    
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(12)
            
            Spacer()
        }
        .padding()
        .navigationTitle("Plan Details")
    }
}

#Preview{
    PlanDetailView(
        plan: Plan(
            title: "SwiftUI",
            instructor: "Deepak",
            price: 499,
            CourseLevel:"Advanced"
        )
    )
}
