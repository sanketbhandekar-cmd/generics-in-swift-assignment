//
//  GenericFunctions-3.1.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 3.1: Generic Functions
//  Write a generic function printArray that takes an array of any type and prints each element.
//

import Foundation

// Extension on Array to print each element of any type
extension Array {
    public func printArray() {
        for element in self {
            print(element)
        }
    }
}

// Standalone generic function that accepts an array of any type
public func printArray<T>(_ array: [T]) {
    array.printArray()
}

// Demo execution struct for Problem 3.1
public struct GenericFunctions_3_1 {
    public static func runDemo() {
        let numbers = [1, 2, 3, 4, 5]
        let names = ["sanket", "rsl", "pune", "nagpur", "mumbai"]
        
        print("Printing Int array using Array extension:")
        numbers.printArray()
        
        print("\nPrinting String array using standalone function:")
        printArray(names)
    }
}
