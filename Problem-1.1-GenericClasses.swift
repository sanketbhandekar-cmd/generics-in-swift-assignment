//
//  GenericClasses-1.1.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 1.1: Generic Classes
//  Implement a generic Pair class that can hold two values of any types.
//

public class Pair<First, Second> {
    public var first: First
    public var second: Second
    
    public init(_ first: First, _ second: Second) {
        self.first = first
        self.second = second
    }

    // Retrieve both values
    public func getPair() -> (First, Second) {
        return (first, second)
    }

    // Set both values
    public func setPair(_ first: First, _ second: Second) {
        self.first = first
        self.second = second
    }
}

// Demo execution struct for Problem 1.1
public struct GenericClasses_1_1 {
    public static func runDemo() {
        // Initializing pair1 with (Int, String) and pair2 with (Double, Bool)
        let pair1 = Pair(17, "sanket")
        let pair2 = Pair(9.89278, true)

        print(pair1.getPair()) // Output: (17, "sanket")
        print(pair2.getPair()) // Output: (9.89278, true)

        // Setting new values for pair1 and pair2
        pair1.setPair(20, "new value updated")
        pair2.setPair(2.32321, false)

        print(pair1.getPair()) // Output: (20, "new value updated")
        print(pair2.getPair()) // Output: (2.32321, false)
    }
}

