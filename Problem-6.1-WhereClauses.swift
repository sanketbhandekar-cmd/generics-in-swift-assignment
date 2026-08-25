//
//  GenericWhereClause-6.1.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 6.1: Type Constraints via where Clauses
//  Write a generic function that checks whether an array contains a specific element.
//  Use a where clause to constrain the element type to Equatable.
//

import Foundation

// Standalone generic function using a where clause.
public func arrayContains<T>(_ array: [T], element: T) -> Bool where T: Equatable {
    for item in array {
        if item == element {
            return true
        }
    }
    return false
}

// Extension on Array using a where clause.
extension Array {
    public func customContains(_ element: Element) -> Bool where Element: Equatable {
        for item in self {
            if item == element {
                return true
            }
        }
        return false
    }
}

// Demo execution struct for Problem 6.1
public struct GenericWhereClause_6_1 {
    public static func runDemo() {
        let numbers = [10, 20, 30, 40, 50]
        let cities = ["Mumbai", "Pune", "Nagpur"]
        
        // Using Standalone Generic Function with where clause
        print("Contains 30?:", arrayContains(numbers, element: 30)) // Output: true
        print("Contains 90?:", arrayContains(numbers, element: 90)) // Output: false
        print("Contains 'Pune'?:", arrayContains(cities, element: "Pune")) // Output: true
        
        // Using Array Extension with where clause
        print("Contains 30?:", numbers.customContains(30)) // Output: true
        print("Contains 'Delhi'?:", cities.customContains("Delhi")) // Output: false
    }
}
