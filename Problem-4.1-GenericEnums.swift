//
//  GenericEnums-4.1.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 4.1: Generic Enums
//  Define your own generic MyOptional<Wrapped> enum with two cases: some(Wrapped) and none.
//  Add a map method that transforms the wrapped value if present.
//

import Foundation

public enum MyOptional<Wrapped> {
    case some(Wrapped)
    case none
    
    // Transforms the wrapped value.
    public func map<T>(_ transform: (Wrapped) -> T) -> MyOptional<T> {
        switch self {
        case .some(let value):
            return .some(transform(value))
        case .none:
            return .none
        }
    }
}

// Demo execution struct for Problem 4.1
public struct GenericEnums_4_1 {
    public static func runDemo() {
        let number: MyOptional<Int> = .some(5)
        let emptyNumber: MyOptional<Int> = .none
        
        // Transforming Int to String using map
        let stringValue = number.map { "Number is \($0)" }
        let emptyStringValue = emptyNumber.map { "Number is \($0)" }
        
        print("Mapped .some value:")
        if case .some(let val) = stringValue {
            print(val) // Output: Number is 5
        }
        
        print("\nMapped .none value:")
        switch emptyStringValue {
        case .some(let val):
            print(val)
        case .none:
            print("Nil / None") // Output: Nil / None
        }
    }
}
