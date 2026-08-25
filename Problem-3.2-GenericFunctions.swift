//
//  GenericFunctions-3.2.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 3.2: Generic Functions
//  Write a generic function mergeSort that sorts an array of any comparable type using the merge sort algorithm.
//

import Foundation

// Generic mergeSort function for any Comparable type T
public func mergeSort<T: Comparable>(_ array: [T]) -> [T] {
    guard array.count > 1 else { return array }
    
    let middle = array.count / 2
    let left = mergeSort(Array(array[..<middle]))
    let right = mergeSort(Array(array[middle...]))
    
    return merge(left, right)
}

// Helper function to merge two sorted arrays
private func merge<T: Comparable>(_ left: [T], _ right: [T]) -> [T] {
    var leftIndex = 0
    var rightIndex = 0
    var result: [T] = []
    
    result.reserveCapacity(left.count + right.count)
    
    while leftIndex < left.count && rightIndex < right.count {
        if left[leftIndex] < right[rightIndex] {
            result.append(left[leftIndex])
            leftIndex += 1
        } else {
            result.append(right[rightIndex])
            rightIndex += 1
        }
    }
    
    if leftIndex < left.count {
        result.append(contentsOf: left[leftIndex...])
    }
    
    if rightIndex < right.count {
        result.append(contentsOf: right[rightIndex...])
    }
    
    return result
}

// Demo execution struct for Problem 3.2
public struct GenericFunctions_3_2 {
    public static func runDemo() {
        let unsortedInts = [38, 27, 43, 3, 9, 82, 10]
        let sortedInts = mergeSort(unsortedInts)
        print("Unsorted Ints:", unsortedInts)
        print("Sorted Ints:  ", sortedInts) // Output: [3, 9, 10, 27, 38, 43, 82]
        
        let unsortedStrings = ["gadchiroli", "nagpur", "pune", "chandrapur", "warora", "mumbai"]
        let sortedStrings = mergeSort(unsortedStrings)
        print("\nUnsorted Strings:", unsortedStrings)
        print("Sorted Strings:  ", sortedStrings) // Output: ["chandrapur", "gadchiroli", "mumbai", "nagpur", "pune", "warora"]
    }
}
