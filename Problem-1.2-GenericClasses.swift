//
//  GenericClasses-1.2.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 1.2: Generic Classes
//  Implement a generic Cache<Key, Value> class with a maximum capacity.
//  Implement an eviction strategy (LRU - Least Recently Used).
//

import Foundation

public class Cache<Key: Hashable, Value> {
    private let capacity: Int
    private var storage: [Key: Value] = [:]
    private var order: [Key] = [] // Stores keys in usage order (LRU item is at index 0)
    
    public init(capacity: Int) {
        self.capacity = max(1, capacity)
    }
    
    // Retrieve value for key and update usage order
    public func get(_ key: Key) -> Value? {
        guard let value = storage[key] else { return nil }
        
        // Move key to the end (most recently used)
        if let index = order.firstIndex(of: key) {
            order.remove(at: index)
            order.append(key)
        }
        
        return value
    }
    
    // Insert or update value for key
    public func set(key: Key, value: Value) {
        if storage[key] != nil {
            // Key already exists, update position in order array
            if let index = order.firstIndex(of: key) {
                order.remove(at: index)
            }
        } else if order.count >= capacity {
            // Evict least recently used key (first item in array)
            let evictedKey = order.removeFirst()
            storage.removeValue(forKey: evictedKey)
        }
        
        storage[key] = value
        order.append(key)
    }
}

// Demo execution struct for Problem 1.2
public struct GenericClasses_1_2 {
    public static func runDemo() {
        
        // Initializing Cache with capacity of 2
        let cache = Cache<String, Int>(capacity: 2)
        
        // Setting values in cache
        print("Setting 'A': 100")
        cache.set(key: "A", value: 100)
        
        print("Setting 'B': 200")
        cache.set(key: "B", value: 200)
        
        // Accessing 'A' makes it recently used
        print("Get 'A':", cache.get("A") ?? "nil") // Output: Optional(100)
        
        // Setting 'C': 300 triggers eviction of LRU item ('B')
        print("Setting 'C': 300 (Triggers LRU eviction)")
        cache.set(key: "C", value: 300)
        
        // 'B' was evicted, so getting 'B' returns nil
        print("Get 'B' (evicted):", cache.get("B") ?? "nil") // Output: nil
        
        // 'A' and 'C' are still in cache
        print("Get 'A':", cache.get("A") ?? "nil") // Output: Optional(100)
        print("Get 'C':", cache.get("C") ?? "nil") // Output: Optional(300)
    }
}
