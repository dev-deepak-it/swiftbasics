//
//  CourseListView.swift
//  myApp
//
//  Created by Deepak Tech on 16/05/26.
//


//NOTE* - "List" handles scrolling, "ForEach" handles looping
//like - List-> container, ForEach -> loop engine

import SwiftUI

struct CourseListView: View{

    let courses = [
        
        Course(
            title: "iOS Development",
            instructor: "Deepak",
            price: 499
        ),
        
        Course(
            title: "Angular Mastery",
            instructor: "Raj",
            price: 699
        ),
        
        Course(
            title: "React Native",
            instructor: "Vishal",
            price: 899
        )
    ]
    
    
    var body: some View{
//        Text("Total Course : \(courses.count)")
        List{
            
            ForEach(courses){course in
                HStack{
                    Image(systemName: "play.circle.fill")
                        .foregroundColor(.red)
                        .font(.title2)
                    
                    VStack(alignment: .leading, spacing: 5){
                        Text(course.title)
                            .font(.headline)
                        
                        Text(course.instructor)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        
                        Text("Rs.\(Int(course.price))")
                            .font(.caption)
                            .foregroundColor(.green)
                    }
                }
                .padding(.vertical, 8)
                
            }
        }
        .navigationTitle("Courses")
        
    }
}

#Preview{
    NavigationStack{  //without navigationStack ->  navigationtitle will not appear, because navigationTitle() only works inside NavigationStack
        CourseListView()
    }
}

//navigationstack provides,
//-Navigation Stack
//-titles
//- back button
//- navigation system







//List (course, id: \.self){ course in
//    //id: \.self)---- tells swiftUi that every string is unique---means -> use the value itself as unique ID
//    //   \.self --> use the item itself
////            Text(course)
////                .font(.headline)
//    
//    HStack{
//        Image(systemName: "play.circle.fill")
//            .foregroundColor(.blue)
//             .font(.title2)
//        VStack{
//            Text(course)
//             .font(.headline)
//            
//            Text("Start Learning Today")
//                .font(.caption)
//                .foregroundColor(.gray)
//        }
//    }
//    .padding(.vertical, 8)
//    
//    
//    
//}
//.navigationTitle("Courses")
