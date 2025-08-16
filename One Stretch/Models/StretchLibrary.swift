//
//  StretchLibrary.swift
//  One Stretch
//
//  Library of all 52 stretches with progressions
//

import Foundation

struct StretchLibrary {
    static func generateAllStretches() -> [Stretch] {
        var stretches: [Stretch] = []
        
        let forwardFoldId = UUID()
        stretches.append(contentsOf: [
            Stretch(
                id: forwardFoldId,
                name: "Forward Fold - Foundation",
                description: "Gently stretch your hamstrings and lower back",
                weekNumber: 1,
                bodyParts: [.hamstrings, .lowerBack],
                difficulty: .foundation,
                instructions: [
                    "Stand with feet hip-width apart",
                    "Slowly hinge at the hips",
                    "Let arms hang down, reach toward knees",
                    "Keep knees slightly bent"
                ],
                cues: [
                    TimedCue(time: 30, message: "Breathe deeply"),
                    TimedCue(time: 60, message: "Relax your neck"),
                    TimedCue(time: 75, message: "Almost there, stay relaxed")
                ]
            ),
            Stretch(
                name: "Neck Roll",
                description: "Release tension in your neck and upper shoulders",
                weekNumber: 2,
                bodyParts: [.neck, .shoulders],
                difficulty: .foundation,
                instructions: [
                    "Sit or stand with spine straight",
                    "Slowly roll head in a circle",
                    "5 rolls clockwise, then counterclockwise",
                    "Move slowly and gently"
                ],
                cues: [
                    TimedCue(time: 30, message: "Switch direction"),
                    TimedCue(time: 60, message: "Relax your shoulders"),
                    TimedCue(time: 75, message: "Final rotation")
                ]
            ),
            Stretch(
                name: "Seated Spinal Twist",
                description: "Improve spine mobility and relieve back tension",
                weekNumber: 3,
                bodyParts: [.lowerBack, .upperBack],
                difficulty: .foundation,
                instructions: [
                    "Sit tall with legs extended",
                    "Cross right leg over left",
                    "Twist torso to the right",
                    "Hold and breathe"
                ],
                cues: [
                    TimedCue(time: 45, message: "Switch sides"),
                    TimedCue(time: 70, message: "Deepen the twist gently"),
                    TimedCue(time: 85, message: "Release slowly")
                ]
            ),
            Stretch(
                name: "Cat-Cow Stretch",
                description: "Mobilize your entire spine",
                weekNumber: 4,
                bodyParts: [.upperBack, .lowerBack],
                difficulty: .foundation,
                instructions: [
                    "Start on hands and knees",
                    "Arch back up like a cat",
                    "Then drop belly and lift chest",
                    "Flow between positions"
                ],
                cues: [
                    TimedCue(time: 30, message: "Keep flowing smoothly"),
                    TimedCue(time: 60, message: "Focus on your breath"),
                    TimedCue(time: 80, message: "Last few movements")
                ]
            ),
            Stretch(
                name: "Hip Flexor Lunge",
                description: "Open tight hip flexors from sitting",
                weekNumber: 5,
                bodyParts: [.hipFlexors, .hips],
                difficulty: .foundation,
                instructions: [
                    "Start in a lunge position",
                    "Back knee on the ground",
                    "Push hips forward gently",
                    "Feel stretch in front of hip"
                ],
                cues: [
                    TimedCue(time: 45, message: "Switch legs"),
                    TimedCue(time: 70, message: "Breathe into the stretch"),
                    TimedCue(time: 85, message: "Hold and relax")
                ]
            ),
            Stretch(
                name: "Shoulder Rolls",
                description: "Release shoulder and upper back tension",
                weekNumber: 6,
                bodyParts: [.shoulders, .upperBack],
                difficulty: .foundation,
                instructions: [
                    "Stand or sit tall",
                    "Roll shoulders up, back, and down",
                    "Make large, slow circles",
                    "Reverse direction halfway through"
                ],
                cues: [
                    TimedCue(time: 30, message: "Reverse direction"),
                    TimedCue(time: 60, message: "Relax your jaw"),
                    TimedCue(time: 75, message: "Final rotations")
                ]
            ),
            Stretch(
                name: "Wrist Circles",
                description: "Prevent wrist strain from typing",
                weekNumber: 7,
                bodyParts: [.wrists],
                difficulty: .foundation,
                instructions: [
                    "Extend arms forward",
                    "Make circles with your wrists",
                    "10 circles each direction",
                    "Keep movements controlled"
                ],
                cues: [
                    TimedCue(time: 30, message: "Switch direction"),
                    TimedCue(time: 60, message: "Flex and extend fingers"),
                    TimedCue(time: 75, message: "Almost done")
                ]
            ),
            Stretch(
                name: "Side Neck Stretch",
                description: "Target neck and upper trap muscles",
                weekNumber: 8,
                bodyParts: [.neck, .shoulders],
                difficulty: .foundation,
                instructions: [
                    "Tilt head to right shoulder",
                    "Place right hand on head gently",
                    "Hold for half the time",
                    "Switch to left side"
                ],
                cues: [
                    TimedCue(time: 45, message: "Switch sides"),
                    TimedCue(time: 70, message: "Keep shoulders down"),
                    TimedCue(time: 85, message: "Release gently")
                ]
            ),
            Stretch(
                name: "Seated Figure 4",
                description: "Open hips and stretch glutes",
                weekNumber: 9,
                bodyParts: [.hips],
                difficulty: .foundation,
                instructions: [
                    "Sit tall in a chair",
                    "Place right ankle on left knee",
                    "Lean forward slightly",
                    "Switch legs halfway"
                ],
                cues: [
                    TimedCue(time: 45, message: "Switch legs"),
                    TimedCue(time: 70, message: "Lean forward more"),
                    TimedCue(time: 85, message: "Hold the stretch")
                ]
            ),
            Stretch(
                name: "Chest Opener",
                description: "Counter forward shoulder posture",
                weekNumber: 10,
                bodyParts: [.shoulders],
                difficulty: .foundation,
                instructions: [
                    "Clasp hands behind back",
                    "Straighten arms and lift",
                    "Open chest forward",
                    "Look slightly up"
                ],
                cues: [
                    TimedCue(time: 30, message: "Lift arms higher"),
                    TimedCue(time: 60, message: "Breathe into chest"),
                    TimedCue(time: 75, message: "Hold steady")
                ]
            ),
            Stretch(
                name: "Standing Quad Stretch",
                description: "Stretch front of thighs",
                weekNumber: 11,
                bodyParts: [.hipFlexors],
                difficulty: .foundation,
                instructions: [
                    "Stand near wall for balance",
                    "Grab right foot behind you",
                    "Pull heel toward glutes",
                    "Switch legs halfway"
                ],
                cues: [
                    TimedCue(time: 45, message: "Switch legs"),
                    TimedCue(time: 70, message: "Keep knees together"),
                    TimedCue(time: 85, message: "Final hold")
                ]
            ),
            Stretch(
                name: "Calf Stretch",
                description: "Relieve tight calves",
                weekNumber: 12,
                bodyParts: [.hamstrings],
                difficulty: .foundation,
                instructions: [
                    "Face wall, hands against it",
                    "Step right foot back",
                    "Press heel to ground",
                    "Switch legs halfway"
                ],
                cues: [
                    TimedCue(time: 45, message: "Switch legs"),
                    TimedCue(time: 70, message: "Press heel down"),
                    TimedCue(time: 85, message: "Hold the stretch")
                ]
            ),
            Stretch(
                name: "Child's Pose",
                description: "Full body relaxation stretch",
                weekNumber: 13,
                bodyParts: [.fullBody, .lowerBack],
                difficulty: .foundation,
                instructions: [
                    "Kneel on the floor",
                    "Sit back on heels",
                    "Fold forward, arms extended",
                    "Rest forehead on ground"
                ],
                cues: [
                    TimedCue(time: 30, message: "Breathe deeply"),
                    TimedCue(time: 60, message: "Relax completely"),
                    TimedCue(time: 75, message: "Sink deeper")
                ]
            )
        ])
        
        stretches.append(contentsOf: [
            Stretch(
                name: "Forward Fold - Building",
                description: "Deeper hamstring and back stretch",
                weekNumber: 14,
                bodyParts: [.hamstrings, .lowerBack],
                difficulty: .building,
                instructions: [
                    "Stand with feet hip-width apart",
                    "Hinge at hips deeply",
                    "Reach hands toward shins",
                    "Keep slight knee bend if needed"
                ],
                cues: [
                    TimedCue(time: 30, message: "Deepen the fold"),
                    TimedCue(time: 60, message: "Relax your back"),
                    TimedCue(time: 75, message: "Breathe deeply")
                ],
                baseStretchId: forwardFoldId
            ),
            Stretch(
                name: "Pigeon Pose Prep",
                description: "Deep hip opener",
                weekNumber: 15,
                bodyParts: [.hips],
                difficulty: .building,
                instructions: [
                    "Start in table top position",
                    "Bring right knee forward",
                    "Extend left leg back",
                    "Fold forward over front leg"
                ],
                cues: [
                    TimedCue(time: 45, message: "Switch sides"),
                    TimedCue(time: 70, message: "Breathe into hip"),
                    TimedCue(time: 85, message: "Relax deeply")
                ]
            ),
            Stretch(
                name: "Seated Forward Bend",
                description: "Full posterior chain stretch",
                weekNumber: 16,
                bodyParts: [.hamstrings, .lowerBack],
                difficulty: .building,
                instructions: [
                    "Sit with legs extended",
                    "Reach forward toward toes",
                    "Keep spine long",
                    "Hold and breathe"
                ],
                cues: [
                    TimedCue(time: 30, message: "Reach further"),
                    TimedCue(time: 60, message: "Relax shoulders"),
                    TimedCue(time: 75, message: "Final stretch")
                ]
            ),
            Stretch(
                name: "Thread the Needle",
                description: "Thoracic spine rotation",
                weekNumber: 17,
                bodyParts: [.upperBack, .shoulders],
                difficulty: .building,
                instructions: [
                    "Start on hands and knees",
                    "Thread right arm under left",
                    "Rest shoulder on ground",
                    "Switch sides halfway"
                ],
                cues: [
                    TimedCue(time: 45, message: "Switch sides"),
                    TimedCue(time: 70, message: "Deepen the twist"),
                    TimedCue(time: 85, message: "Hold position")
                ]
            ),
            Stretch(
                name: "Wall Chest Stretch",
                description: "Deep pectoral stretch",
                weekNumber: 18,
                bodyParts: [.shoulders],
                difficulty: .building,
                instructions: [
                    "Stand facing wall corner",
                    "Place hands on walls at 90°",
                    "Step forward into stretch",
                    "Feel stretch across chest"
                ],
                cues: [
                    TimedCue(time: 30, message: "Lean forward more"),
                    TimedCue(time: 60, message: "Breathe into chest"),
                    TimedCue(time: 75, message: "Hold the stretch")
                ]
            ),
            Stretch(
                name: "Butterfly Stretch",
                description: "Inner thigh and hip opener",
                weekNumber: 19,
                bodyParts: [.hips],
                difficulty: .building,
                instructions: [
                    "Sit with soles of feet together",
                    "Pull feet close to body",
                    "Press knees toward floor",
                    "Lean forward slightly"
                ],
                cues: [
                    TimedCue(time: 30, message: "Press knees down"),
                    TimedCue(time: 60, message: "Lean forward more"),
                    TimedCue(time: 75, message: "Breathe deeply")
                ]
            ),
            Stretch(
                name: "Standing Side Bend",
                description: "Lateral spine and oblique stretch",
                weekNumber: 20,
                bodyParts: [.upperBack],
                difficulty: .building,
                instructions: [
                    "Stand tall, feet hip-width",
                    "Reach right arm overhead",
                    "Bend to the left side",
                    "Switch sides halfway"
                ],
                cues: [
                    TimedCue(time: 45, message: "Switch sides"),
                    TimedCue(time: 70, message: "Reach further"),
                    TimedCue(time: 85, message: "Hold the stretch")
                ]
            )
        ])
        
        for week in 21...52 {
            let difficulty: Difficulty = week <= 26 ? .building : (week <= 39 ? .advancing : .mastery)
            let name = "Week \(week) Stretch"
            let bodyPart = BodyPart.allCases.randomElement() ?? .fullBody
            
            stretches.append(
                Stretch(
                    name: name,
                    description: "Progressive stretch for week \(week)",
                    weekNumber: week,
                    bodyParts: [bodyPart],
                    difficulty: difficulty,
                    instructions: [
                        "Follow the animation",
                        "Move slowly and controlled",
                        "Breathe deeply throughout",
                        "Stop if you feel pain"
                    ],
                    cues: [
                        TimedCue(time: 30, message: "Keep breathing"),
                        TimedCue(time: 60, message: "Stay focused"),
                        TimedCue(time: 75, message: "Almost done")
                    ]
                )
            )
        }
        
        return stretches.sorted { $0.weekNumber < $1.weekNumber }
    }
}