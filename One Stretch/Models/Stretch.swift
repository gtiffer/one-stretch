//
//  Stretch.swift
//  One Stretch
//
//  Data model for individual stretches
//

import Foundation

enum BodyPart: String, CaseIterable, Codable {
    case neck = "Neck"
    case shoulders = "Shoulders"
    case upperBack = "Upper Back"
    case lowerBack = "Lower Back"
    case hips = "Hips"
    case hipFlexors = "Hip Flexors"
    case hamstrings = "Hamstrings"
    case wrists = "Wrists"
    case fullBody = "Full Body"
}

enum Difficulty: Int, CaseIterable, Codable {
    case foundation = 1
    case building = 2
    case advancing = 3
    case mastery = 4
}

struct Stretch: Identifiable, Codable {
    let id: UUID
    let name: String
    let description: String
    let weekNumber: Int
    let duration: TimeInterval
    let bodyParts: [BodyPart]
    let difficulty: Difficulty
    let instructions: [String]
    let cues: [TimedCue]
    let baseStretchId: UUID?
    
    init(
        id: UUID = UUID(),
        name: String,
        description: String,
        weekNumber: Int,
        duration: TimeInterval = 90,
        bodyParts: [BodyPart],
        difficulty: Difficulty,
        instructions: [String] = [],
        cues: [TimedCue] = [],
        baseStretchId: UUID? = nil
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.weekNumber = weekNumber
        self.duration = duration
        self.bodyParts = bodyParts
        self.difficulty = difficulty
        self.instructions = instructions
        self.cues = cues
        self.baseStretchId = baseStretchId
    }
}

struct TimedCue: Codable {
    let time: TimeInterval
    let message: String
}