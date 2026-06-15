//
//  CourseAppView.swift
//  myApp
//
//  Created by Deepak Tech on 10/06/26.
//

import SwiftUI




struct CourseAppView: View{
    @State private var plans = [
        Plan(title: "SwiftUI", instructor: "Deepak", price: 499 , CourseLevel: "Beginner"),
        Plan(title: "iOS Development", instructor: "Raj", price: 999 , CourseLevel: "Moderate"),
        Plan(title: "Node.js", instructor: "Aman", price: 799 , CourseLevel: "Advanced"),
        Plan(title: "Angular", instructor: "Vishal", price: 699 , CourseLevel: "Advanced")
    ]
    
    var body: some View{
        
        NavigationStack{
            
            List(plans){ plan in
                
                NavigationLink{
                    
                    PlanDetailView(plan:plan)
                    
//                    Text("Plan Detail Screen")  //when tapped , swiftUi creates a newscreen whose content is "plan detail screen"
                } label: {
                    
                    VStack(alignment: .leading, spacing:4){
                        
                        Text(plan.title)
                            .font(.headline)
                        
                        Text(plan.instructor)
                            .font(.caption)
                            .foregroundStyle(.gray)
                        
                        Text("Rs.\(Int(plan.price))")
                            .font(.caption)
                        
                        Text(plan.CourseLevel)
                            .font(.caption)
                    }
                }
            }
        }
        .navigationTitle("Plans")
        
    }
        
}

#Preview{
    CourseAppView()
}
