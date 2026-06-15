//
//  Course.swift
//  myApp
//
//  Created by Deepak Tech on 23/05/26.
//
import Foundation

struct Course: Identifiable{      // identifiable - > every course object has unique identity
    let id = UUID()               // why need identity - swift must track - 1) which row changed
                                                                    //    - 2) which row removed
    let title: String                                               //    - 3) which row inserted
    let instructor: String                  // without idenity , swift gets confused
    let price: Double      //store Decimal Number
}

//let id = UUID()
// UUID() - > Universally Qnique Identifier

