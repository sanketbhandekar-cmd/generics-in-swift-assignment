//
//  GenericEnums-4.2.swift
//  Generics-In-Swift-1
//
//  Created by Sanket Bhandekar on 25/08/26.
//
//  Problem 4.2: Generic Enums
//  Define your own generic MyResult<Success, Failure: Error> enum with success(Success) and failure(Failure) cases.
//  Add a map method that transforms the success value.
//

import Foundation

public enum MyResult<Success, Failure: Error> {
    case success(Success)
    case failure(Failure)
    
    // Transforms the success value using the provided closure
    public func map<T>(_ transform: (Success) -> T) -> MyResult<T, Failure> {
        switch self {
        case .success(let value):
            return .success(transform(value))
        case .failure(let error):
            return .failure(error)
        }
    }
}

// Custom Error enum for demonstration
public enum SampleError: Error {
    case invalidData
}

// Demo execution struct for Problem 4.2
public struct GenericEnums_4_2 {
    public static func runDemo() {
        // Success result
        let successResult: MyResult<Int, SampleError> = .success(101)
        let mappedSuccess = successResult.map { "Success count: \($0)" }
        
        print("Mapped Success:")
        switch mappedSuccess {
        case .success(let msg):
            print(msg) // Output: Success count: 100
        case .failure(let error):
            print("Error:", error)
        }
        
        // Failure result
        let failureResult: MyResult<Int, SampleError> = .failure(.invalidData)
        let mappedFailure = failureResult.map { "Success count: \($0)" }
        
        print("\nMapped Failure:")
        switch mappedFailure {
        case .success(let msg):
            print(msg)
        case .failure(let error):
            print("Error:", error) // Output: Error: invalidData
        }
    }
}
