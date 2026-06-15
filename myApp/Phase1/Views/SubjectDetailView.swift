//
//  SubjectDetailView.swift
//  myApp
//
//  Created by Deepak Tech on 26/05/26.
//

import SwiftUI

struct SubjectDetailView: View{
    
    let subject: Subject
    
    var body: some View{
        
        Text("Subject Details")
        Button("print subject")
        {
            print(subject)
        }
    }
}


#Preview{
    SubjectDetailView(
        subject: Subject(
            title: "Swift Ui",
            price: "699"
    )
    )
}
