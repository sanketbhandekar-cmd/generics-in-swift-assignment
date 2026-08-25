//
//  GenericTypeConstraint-5.2.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 5.2: Type Constraints
//  Write a generic function that computes the dot product of two arrays. Constrain the type parameter to Numeric.
//  The function should crash cleanly (with precondition) if the arrays are different lengths.
//

import Foundation

// Standalone generic function to calculate dot product of two arrays of Numeric types
public func dotProduct<T: Numeric>(_ a: [T], _ b: [T]) -> T {
    precondition(a.count == b.count, "Arrays must have equal lengths to compute dot product.")
    
    var result: T = 0
    for i in 0..<a.count {
        result += a[i] * b[i]
    }
    return result
}

// Extension on Array when Element conforms to Numeric
extension Array where Element: Numeric {
    public func dotProduct(with other: [Element]) -> Element {
        precondition(self.count == other.count, "Arrays must have equal lengths to compute dot product.")
        
        var result: Element = 0
        for i in 0..<self.count {
            result += self[i] * other[i]
        }
        return result
    }
}

// Demo execution struct for Problem 5.2
public struct GenericTypeConstraint_5_2 {
    public static func runDemo() {
        let array1 = [1, 2, 3, 4]
        let array2 = [5, 6, 7, 8]
        
        // Calculation: (1*5) + (2*6) + (3*7) + (4*8) = 5 + 12 + 21 + 32 = 70
        let intDotProduct = dotProduct(array1, array2)
        print("Dot product of Int arrays:", intDotProduct) // Output: 70
        
        let doubleArray1 = [1.5, 2.5]
        let doubleArray2 = [4.0, 2.0]
        
        // Calculation: (1.5*4.0) + (2.5*2.0) = 6.0 + 5.0 = 11.0
        let doubleDotProduct = doubleArray1.dotProduct(with: doubleArray2)
        print("Dot product of Double arrays (using extension):", doubleDotProduct) // Output: 11.0
    }
}
