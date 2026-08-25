//
//  GenericStructs-2.1.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 2.1: Generic Structs
//  Design a generic Point<T> struct where T: FloatingPoint, representing a 2D point with x and y coordinates.
//  Add a method that calculates the Euclidean distance between two points.
//

import Foundation

public struct Point<T: FloatingPoint> {
    public var x: T
    public var y: T
    
    public init( x: T, y: T) {
        self.x = x
        self.y = y
    }
    
    // Calculates the Euclidean distance
    public func distance(_ point: Point<T>) -> T {
        let dx = x - point.x
        let dy = y - point.y
        return (dx * dx + dy * dy).squareRoot()
    }
}

// Demo execution struct for Problem 2.1
public struct GenericStructs_2_1 {
    public static func runDemo() {
        // Initializing Point instances
        let p1 = Point<Double>(x: 1.5, y: 9.0)
        let p2 = Point<Double>(x: 5.4, y: 4.8)
        
        let distance1 = p1.distance(p2)
        print("Distance between co-oridnates:", distance1)// Output : 5.73149195236284
        
        let p3 = Point<Float>(x: -1.5, y: -2.9)
        let p4 = Point<Float>(x: 4.5, y: 6.5)
        
        let distance2 = p3.distance(p4)
        print("Distance between co-ordinates:", distance2)// Output : 11.151681
    }
}
