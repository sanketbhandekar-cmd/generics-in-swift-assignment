//
//  GenericModernGenerics-8.2.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 8.2: Modern Swift Generics
//  Model a small zoo. Define an Animal protocol with a describe() method. Create three conforming types (Dog, Cat, Bird).
//  Store all three in a single array using [any Animal], and loop over them printing each animal's description.
//

import Foundation

// Protocol Animal with a describe() method
public protocol Animal {
    func describe() -> String
}

// Conforming type 1: Dog
public struct Dog: Animal {
    public init() {}
    public func describe() -> String {
        return "Dog: Woof!"
    }
}

// Conforming type 2: Cat
public struct Cat: Animal {
    public init() {}
    public func describe() -> String {
        return "Cat: Meow!"
    }
}

// Conforming type 3: Bird
public struct Bird: Animal {
    public init() {}
    public func describe() -> String {
        return "Bird: Chirp!"
    }
}

// Demo execution struct for Problem 8.2
public struct GenericModernGenerics_8_2 {
    public static func runDemo() {
        // Heterogeneous array storing different Animal conforming types using [any Animal]
        let zoo: [any Animal] = [Dog(), Cat(), Bird()]
        
        print("Zoo Animals Descriptions:")
        for animal in zoo {
            print(animal.describe())
        }
    }
}
