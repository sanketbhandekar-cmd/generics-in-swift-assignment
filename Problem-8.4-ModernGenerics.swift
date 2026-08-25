//
//  GenericModernGenerics-8.4.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 8.4: Modern Swift Generics (Primary Associated Types)
//  Take your Container protocol from question 7.2 and mark Item as a primary associated type.
//  Then write a function sum(_ c: some Container<Int>) -> Int, with no where clause.
//

import Foundation

// Function using primary associated type parameterization with no 'where' clause
public func sum(_ c: some Container<Int>) -> Int {
    var total = 0
    for i in 0..<c.count {
        total += c[i]
    }
    return total
}

// Conforming to Container<Int>
public struct IntContainer: Container {
    private var items: [Int] = []
    
    public init(items: [Int] = []) {
        self.items = items
    }
    
    public var count: Int {
        return items.count
    }
    
    public mutating func append(_ item: Int) {
        items.append(item)
    }
    
    @discardableResult
    public mutating func remove(at index: Int) -> Int {
        return items.remove(at: index)
    }
    
    public subscript(index: Int) -> Int {
        return items[index]
    }
}

// Demo execution struct for Problem 8.4
public struct GenericModernGenerics_8_4 {
    public static func runDemo() {
        var intContainer = IntContainer()
        intContainer.append(10)
        intContainer.append(20)
        intContainer.append(30)
        
        let totalSum = sum(intContainer)
        print("Sum of container items [10, 20, 30]:", totalSum) // Output: 60
    }
}
