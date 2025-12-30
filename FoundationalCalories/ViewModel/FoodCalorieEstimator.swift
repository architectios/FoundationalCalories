//
//  FoodCalorieEstimator.swift
//  FoundationalCalories
//
//  Created by emir yalçın on 30.12.2025.
//

import Foundation
import Foundation
import FoundationModels

@Observable
class FoodCalorieEstimator {
    private let session = LanguageModelSession()
    
    func estimateCalories(for meal: Meal) async throws -> CalorieInfo {
        let prompt = "Calculate the approximate calories count for meal with name \(meal.name)"
        let response = try await session.respond(to: prompt, generating: CalorieInfo.self)
        
        return response.content
    }
}
