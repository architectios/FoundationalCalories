//
//  Meal.swift
//  FoundationalCalories
//
//  Created by emir yalçın on 30.12.2025.
//

import Foundation
import FoundationModels

struct Meal: Identifiable {
    let id = UUID()
    let name: String
    var calorieInfo: CalorieInfo?
}

@Generable
struct CalorieInfo {
    @Guide(description: "The estimated calories of the food item")
    var calories: Int
}
