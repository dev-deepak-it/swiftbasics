//
//  Plan.swift
//  myApp
//
//  Created by Deepak Tech on 10/06/26.
//


import Foundation

struct Plan: Identifiable{
    
    let id = UUID()
    let title: String
    let instructor: String
    let price: Double
    let CourseLevel:String
}
