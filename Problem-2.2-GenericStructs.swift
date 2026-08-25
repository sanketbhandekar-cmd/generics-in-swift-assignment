//
//  GenericStructs-2.2.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 2.2: Generic Structs
//  Implement a generic LinkedList<Element> struct that supports inserting, deleting, and searching for elements.
//  Searching should work for any element type.
//

import Foundation

public struct LinkedList<Element: Equatable> {
    private class Node {
        var value: Element
        var next: Node?

        init(_ value: Element) {
            self.value = value
        }
    }

    private var head: Node?
    private var tail: Node?

    public var isEmpty: Bool {
        head == nil
    }
    
    public init() {}

    // Insert at the end
    public mutating func insert(_ element: Element) {
        let newNode = Node(element)

        if let tail = tail {
            tail.next = newNode
        } else {
            head = newNode
        }

        tail = newNode
    }

    // Delete the first occurrence of an element
    @discardableResult
    public mutating func delete(_ element: Element) -> Bool {
        guard let head = head else {
            return false
        }

        // Element is at the head
        if head.value == element {
            self.head = head.next

            if self.head == nil {
                tail = nil
            }

            return true
        }

        // Search for the element
        var current: Node? = head

        while let node = current?.next {
            if node.value == element {
                current?.next = node.next

                // Update tail if deleting the last node
                if node === tail {
                    tail = current
                }

                return true
            }

            current = node
        }

        return false
    }

    // Search for an element
    public func contains(_ element: Element) -> Bool {
        var current = head

        while let node = current {
            if node.value == element {
                return true
            }

            current = node.next
        }

        return false
    }

    // Convert LinkedList to an Array for easy printing
    public func toArray() -> [Element] {
        var result: [Element] = []
        var current = head
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }
}

// Demo execution struct for Problem 2.2
public struct GenericStructs_2_2 {
    public static func runDemo() {
        var list = LinkedList<Int>()

        // Inserting elements
        list.insert(101)
        list.insert(201)
        list.insert(301)
        print("List after insert:", list.toArray()) // Output: [101, 201, 301]

        // Searching elements
        print("Contains 201?:", list.contains(201)) // Output: true
        print("Contains 501?:", list.contains(501)) // Output: false

        // Deleting element
        list.delete(201)
        print("List after deleting 201:", list.toArray()) // Output: [101, 301]
    }
}
