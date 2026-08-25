//
//  GenericProtocol-7.2.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 7.2: Protocols with Associated Types
//  Define a protocol Container with an associated type Item. It should support adding an item,
//  removing an item at an index, retrieving an item via subscript, and printing its count.
//

import Foundation

// Protocol Container with primary associated type Item
public protocol Container<Item> {
    associatedtype Item
    
    mutating func append(_ item: Item)
    mutating func remove(at index: Int) -> Item
    subscript(index: Int) -> Item { get }
    var count: Int { get }
}

// Conforming to Container protocol
public struct GenericContainer<Item>: Container {
    private var items: [Item] = []
    
    public init() {}
    
    public var count: Int {
        return items.count
    }
    
    public mutating func append(_ item: Item) {
        items.append(item)
    }
    
    @discardableResult
    public mutating func remove(at index: Int) -> Item {
        return items.remove(at: index)
    }
    
    public subscript(index: Int) -> Item {
        return items[index]
    }
}

// Demo execution struct for Problem 7.2
public struct GenericProtocol_7_2 {
    public static func runDemo() {
        var container = GenericContainer<String>()
        
        // Adding items
        container.append("Apple1")
        container.append("Apple2")
        container.append("Apple3")
        
        print("Total count:", container.count) // Output: 3
        print("Item at subscript[1]:", container[1]) // Output: Apple2
        
        // Removing item at index 1
        let removedItem = container.remove(at: 1)
        print("Removed item:", removedItem) // Output: Apple1
        print("New count after removal:", container.count) // Output: 2
        print("New item at subscript[1]:", container[1]) // Output: Apple3
    }
}
