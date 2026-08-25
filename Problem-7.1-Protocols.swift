//
//  GenericProtocol-7.1.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 7.1: Protocols with Associated Types
//  Define a protocol Displayable with an associated type Value and a method display(_ value: Value).
//

import Foundation

// Protocol with associatedtype Value
public protocol Displayable {
    associatedtype Value
    func display(_ value: Value)
}

// First example:
public struct StringDisplayer: Displayable {
    public init() {}
    
    public func display(_ value: String) {
        print("Text Value: \(value)")
    }
}

// Second example:
public struct NumberDisplayer: Displayable {
    public init() {}
    
    public func display(_ value: Int) {
        print("Number Value: \(value)")
    }
}

// Demo execution struct for Problem 7.1
public struct GenericProtocol_7_1 {
    public static func runDemo() {
        let stringDisplayer = StringDisplayer()
        stringDisplayer.display("Hello, my name is sanket!") // Output: Hello, my name is sanket!
        
        let numberDisplayer = NumberDisplayer()
        numberDisplayer.display(17) // Output: 17
    }
}
