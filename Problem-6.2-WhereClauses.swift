//
//  GenericWhereClause-6.2.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 6.2: Type Constraints via where Clauses
//  Write a generic binary search function that returns the index of a target value in a sorted array, or nil if not found.
//  Use a where clause to constrain the element type to Comparable.
//

import Foundation

// Standalone generic binary search function using a where clause.
public func binarySearch<T>(_ array: [T], target: T) -> Int? where T: Comparable {
    var lo = 0
    var hi = array.count - 1
    
    while lo <= hi {
        let mid = lo + (hi - lo) / 2
        if array[mid] == target {
            return mid
        } else if array[mid] < target {
            lo = mid + 1
        } else {
            hi = mid - 1
        }
    }
    return nil
}

// Extension on Array using a where clause.
extension Array {
    public func binarySearch(for target: Element) -> Int? where Element: Comparable {
        var lo = 0
        var hi = self.count - 1
        
        while lo <= hi {
            let mid = lo + (hi - lo) / 2
            if self[mid] == target {
                return mid
            } else if self[mid] < target {
                lo = mid + 1
            } else {
                hi = mid - 1
            }
        }
        return nil
    }
}

// Demo execution struct for Problem 6.2
public struct GenericWhereClause_6_2 {
    public static func runDemo() {
        let sortedInts = [10, 20, 30, 40, 50, 60, 70]
        let sortedNames = ["chetan", "mangesh", "sanket", "vinay", "vishal"]
        
        // Using Standalone Binary Search Function
        print("Index of 40 in Ints:", binarySearch(sortedInts, target: 40) ?? "nil") // Output: 3
        print("Index of 90 in Ints:", binarySearch(sortedInts, target: 90) ?? "nil") // Output: nil
        
        // Using Array Extension
        print("Index of 'sanket' in Names:", sortedNames.binarySearch(for: "sanket") ?? "nil") // Output: 2
        print("Index of 'swapnil' in Names:", sortedNames.binarySearch(for: "swapnil") ?? "nil") // Output: nil
    }
}
