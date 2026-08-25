//
//  TypeConstraints-5.1.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 5.1: Type Constraints
//  Write a generic function that finds the maximum value in an array.
//  Constrain the type parameter to Comparable so it works for any comparable type (Int, Double, String, custom types).
//

import Foundation

// Standalone generic function to find max value in an array
public func findMax<T: Comparable>(_ array: [T]) -> T? {
    guard let first = array.first else { return nil }
    var maxValue = first
    for element in array.dropFirst() {
        if element > maxValue {
            maxValue = element
        }
    }
    return maxValue
}

// Extension on Array when Element conforms to Comparable
extension Array where Element: Comparable {
    public func findMax() -> Element? {
        guard let first = self.first else { return nil }
        var maxValue = first
        for element in self.dropFirst() {
            if element > maxValue {
                maxValue = element
            }
        }
        return maxValue
    }
}

// Custom type conforming to Comparable
public struct Person: Comparable, CustomStringConvertible {
    public let name: String
    public let age: Int
    
    public init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
    
    public static func < (lhs: Person, rhs: Person) -> Bool {
        return lhs.age < rhs.age
    }
    
    public var description: String {
        return "\(name) (\(age) yrs)"
    }
}

// Demo execution struct for Problem 5.1
public struct TypeConstraints_5_1 {
    public static func runDemo() {
        let ints = [10, 45, 23, 89, 12]
        let doubles = [3.14, 2.71, 9.81, 1.41]
        let strings = ["lion", "hen", "pine-apple"]
        let people = [
            Person(name: "sanket", age: 25),
            Person(name: "mangesh", age: 40),
            Person(name: "vishal", age: 30)
        ]
        
        // Using Standalone Generic Function
        print("Max Int:", findMax(ints) ?? "nil") // Output: 89
        print("Max Double:", findMax(doubles) ?? "nil") // Output: 9.81
        print("Max String:", findMax(strings) ?? "nil") // Output: pine-apple
        print("Max Person:", findMax(people) ?? "nil") // Output: mangesh (40 yrs)
        
        // Using Array Extension
        print("Max Int:", ints.findMax() ?? "nil") // Output: 89
        print("Max Person:", people.findMax() ?? "nil") // Output: mangesh (40 yrs)
    }
}
