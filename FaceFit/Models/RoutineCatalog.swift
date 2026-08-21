import Foundation

struct Exercise: Identifiable {
    let index: Int
    let name: String
    let area: String
    let baseDuration: Int
    let steps: [String]
    let cue: String
    let reps: String?
    var id: Int { index }
}

struct Routine: Identifiable {
    let id: String
    let name: String
    let minutes: Int
    let desc: String
    let area: String
    let exercises: [Exercise]
}

struct RoutineCardInfo: Identifiable {
    let id: String
    let name: String
    let minutesLabel: String
    let image: String
}

import SwiftUI

private struct FeaturedInfo {
    let name: String
    let area: String
    let desc: String
}

private struct ExerciseContent {
    let area: String
    let duration: Int
    let reps: String?
    let steps: [String]
    let cue: String
}

enum RoutineCatalog {
    static let pool: [String: [String]] = [
        "forehead": ["Brow Smoother", "Third Eye Press", "Temple Lift", "Forehead Sweep", "Surprise Brows", "Frown Release"],
        "eyes": ["Eye Circles", "Lower Lid Lift", "Outer Corner Smoother", "Blink Release", "Under-Eye Tap", "Wide Gaze Hold"],
        "cheeks": ["Cheek Lift", "Fish Face", "Puff & Hold", "Smile Smoother", "Cheekbone Press", "Air Roll"],
        "jawline": ["Jaw Release", "Chin Lift", "Lion's Breath", "Tongue Press", "Jaw Glide", "Masseter Massage"],
        "neck": ["Neck Stretch", "Platysma Lift", "Chin Tuck", "Collar Press", "Side Tilt", "Swan Reach"],
        "lips": ["Lip Pucker", "Smile Stretch", "O-E Stretch", "Nasolabial Smoother", "Lip Roll", "Corner Lift"],
    ]

    static let restSeconds = 10

    private static let content: [String: ExerciseContent] = [
        // Forehead
        "Brow Smoother": ExerciseContent(area: "forehead", duration: 45, reps: nil, steps: [
            "Place three fingertips of each hand flat just above your brows.",
            "Apply light pressure and sweep slowly outward to the temples.",
            "Lift your fingers, return to the center and repeat the sweep.",
        ], cue: "Keep your forehead relaxed — the fingers do the work, not the brows."),
        "Third Eye Press": ExerciseContent(area: "forehead", duration: 30, reps: nil, steps: [
            "Stack your index and middle fingertips between your brows.",
            "Press gently and make small, slow circles.",
            "Close your eyes and let the brow soften.",
        ], cue: "Breathe slowly through your nose and release tension on each exhale."),
        "Temple Lift": ExerciseContent(area: "forehead", duration: 30, reps: nil, steps: [
            "Place the heels of your hands lightly on your temples.",
            "Press in and lift the skin slightly up and back.",
            "Hold, breathing evenly, then release slowly.",
        ], cue: "Keep your jaw loose and shoulders down while you hold."),
        "Forehead Sweep": ExerciseContent(area: "forehead", duration: 45, reps: nil, steps: [
            "Place one palm flat across your forehead.",
            "Sweep slowly from the brows up into the hairline.",
            "Alternate hands in a smooth, continuous rhythm.",
        ], cue: "Featherlight pressure — this is a lymphatic sweep, not a rub."),
        "Surprise Brows": ExerciseContent(area: "forehead", duration: 30, reps: "Repeat 10 times", steps: [
            "Raise your brows high, as if surprised.",
            "Hold for two seconds.",
            "Lower slowly and fully relax the brows.",
        ], cue: "Lift on an inhale, release on an exhale."),
        "Frown Release": ExerciseContent(area: "forehead", duration: 30, reps: "Repeat 8 times", steps: [
            "Place a fingertip at the inner end of each brow.",
            "Anchor the skin gently while you try to frown.",
            "Feel the muscles push against your fingers, then relax fully.",
        ], cue: "Keep the effort small — about half of your maximum."),
        // Eyes
        "Eye Circles": ExerciseContent(area: "eyes", duration: 45, reps: nil, steps: [
            "Close your eyes softly.",
            "With your ring fingers, trace slow circles around the eye sockets.",
            "Change direction halfway through.",
        ], cue: "Ring fingers only — they give the lightest touch."),
        "Lower Lid Lift": ExerciseContent(area: "eyes", duration: 30, reps: "Repeat 10 times", steps: [
            "Rest your index fingers at the outer eye corners without pulling.",
            "Squint upward using only your lower lids.",
            "Hold for two seconds, then release.",
        ], cue: "Keep your brows still — only the lower lids move."),
        "Outer Corner Smoother": ExerciseContent(area: "eyes", duration: 40, reps: nil, steps: [
            "Place two fingertips flat at the outer corner of each eye.",
            "Smooth slowly outward toward the temples with gentle pressure.",
            "Lift off and repeat in slow strokes.",
        ], cue: "Featherlight pressure — never drag the delicate eye skin."),
        "Blink Release": ExerciseContent(area: "eyes", duration: 30, reps: "Repeat 10 times", steps: [
            "Open your eyes to a relaxed gaze.",
            "Close them slowly, as if lowering a blind.",
            "Squeeze gently for one second, then open slowly.",
        ], cue: "Let your forehead stay smooth — only the eyelids work."),
        "Under-Eye Tap": ExerciseContent(area: "eyes", duration: 45, reps: nil, steps: [
            "With your ring fingers, tap lightly along the bone under each eye.",
            "Move from the inner corner out toward the temple.",
            "Circle back and repeat in a steady rhythm.",
        ], cue: "Tap on the bone, light as raindrops."),
        "Wide Gaze Hold": ExerciseContent(area: "eyes", duration: 20, reps: nil, steps: [
            "Open your eyes wide without lifting your brows.",
            "Fix your gaze softly on a point straight ahead.",
            "Hold, breathing evenly, then close your eyes and rest.",
        ], cue: "Stop if your eyes feel strained or start to water."),
        // Cheeks
        "Cheek Lift": ExerciseContent(area: "cheeks", duration: 30, reps: "Repeat 10 times", steps: [
            "Shape your lips into a relaxed \"O\".",
            "Smile with your cheeks to lift them upward.",
            "Hold for two seconds, then release back to the \"O\".",
        ], cue: "Keep your eyes soft — lift with the cheeks, not by squinting."),
        "Fish Face": ExerciseContent(area: "cheeks", duration: 30, reps: nil, steps: [
            "Suck your cheeks in between your teeth.",
            "Try to smile while holding the position.",
            "Release and let the cheeks soften.",
        ], cue: "Breathe through your nose the whole time."),
        "Puff & Hold": ExerciseContent(area: "cheeks", duration: 30, reps: "Repeat 4 times", steps: [
            "Inhale through your nose and puff air into both cheeks.",
            "Hold for five seconds, moving the air slowly from cheek to cheek.",
            "Exhale slowly through pursed lips.",
        ], cue: "Make the exhale twice as long as the inhale."),
        "Smile Smoother": ExerciseContent(area: "cheeks", duration: 40, reps: nil, steps: [
            "Press your palms lightly against your cheeks.",
            "Smile gently against the resistance of your hands.",
            "Release and sweep your palms up toward your ears.",
        ], cue: "Slow, upward strokes — always lift, never drag down."),
        "Cheekbone Press": ExerciseContent(area: "cheeks", duration: 30, reps: nil, steps: [
            "Place your fingertips under your cheekbones, near the nose.",
            "Press gently upward into the bone and hold for three seconds.",
            "Move a finger-width outward and press again, out to the ears.",
        ], cue: "Exhale as you press, inhale as you move."),
        "Air Roll": ExerciseContent(area: "cheeks", duration: 30, reps: "5 circles each way", steps: [
            "Fill your cheeks with a little air.",
            "Roll the air in a circle: right cheek, upper lip, left cheek, lower lip.",
            "Reverse the direction.",
        ], cue: "Keep your lips sealed and your jaw relaxed."),
        // Jawline
        "Jaw Release": ExerciseContent(area: "jawline", duration: 40, reps: nil, steps: [
            "Close your lips softly with your teeth apart.",
            "Move your jaw slowly as if chewing.",
            "Then open your mouth wide with an exhale and a soft \"ahh\".",
        ], cue: "Never force the opening — keep it comfortable."),
        "Chin Lift": ExerciseContent(area: "jawline", duration: 40, reps: "Repeat 3 times", steps: [
            "Tilt your head back gently to look toward the ceiling.",
            "Pucker your lips and push them toward the ceiling.",
            "Hold for ten seconds, then return your head to neutral.",
        ], cue: "Stop if you feel pinching at the back of the neck."),
        "Lion's Breath": ExerciseContent(area: "jawline", duration: 20, reps: "Repeat 3 times", steps: [
            "Inhale deeply through your nose.",
            "Open your mouth wide and stretch your tongue toward your chin.",
            "Exhale forcefully with a \"ha\" sound, eyes looking up.",
            "Close your mouth and relax.",
        ], cue: "Let the exhale empty completely before you inhale again."),
        "Tongue Press": ExerciseContent(area: "jawline", duration: 30, reps: "Repeat 8 times", steps: [
            "Press the flat of your tongue firmly against the roof of your mouth.",
            "Hold for three seconds, breathing through your nose.",
            "Release fully.",
        ], cue: "Feel the muscles under your chin engage as you press."),
        "Jaw Glide": ExerciseContent(area: "jawline", duration: 30, reps: nil, steps: [
            "Keep your teeth slightly apart and lips relaxed.",
            "Glide your lower jaw slowly to the right, back to center, then left.",
            "Keep the movement small and smooth.",
        ], cue: "Stop short of any clicking or pain."),
        "Masseter Massage": ExerciseContent(area: "jawline", duration: 60, reps: nil, steps: [
            "Clench lightly once to find the muscle at the angle of your jaw.",
            "Unclench, then make slow, firm circles over it with your fingertips.",
            "Work gradually along the jawline toward the chin.",
        ], cue: "Keep your teeth apart the whole time."),
        // Neck
        "Neck Stretch": ExerciseContent(area: "neck", duration: 40, reps: nil, steps: [
            "Sit tall and drop your right ear toward your right shoulder.",
            "Hold for a few breaths, feeling the left side lengthen.",
            "Return to center and repeat on the left.",
        ], cue: "Keep both shoulders heavy — don't lift them to meet your ear."),
        "Platysma Lift": ExerciseContent(area: "neck", duration: 30, reps: "Repeat 8 times", steps: [
            "Tilt your chin up slightly.",
            "Pull the corners of your mouth down and out, tensing the front of the neck.",
            "Hold for two seconds, then release.",
        ], cue: "Keep the rest of your face soft — the effort stays in the neck."),
        "Chin Tuck": ExerciseContent(area: "neck", duration: 30, reps: "Repeat 8 times", steps: [
            "Sit tall and look straight ahead.",
            "Glide your chin straight back, making a gentle double chin.",
            "Hold for two seconds, then release.",
        ], cue: "Move straight back, not down — the crown of your head stays tall."),
        "Collar Press": ExerciseContent(area: "neck", duration: 45, reps: nil, steps: [
            "Place your fingertips flat just above your collarbones.",
            "Press down gently and release, in a slow pumping rhythm.",
            "Then sweep softly from under your ears down to the collarbones.",
        ], cue: "Very light pressure — lymph sits just under the skin."),
        "Side Tilt": ExerciseContent(area: "neck", duration: 40, reps: nil, steps: [
            "Tilt your head to the right and turn your chin slightly upward.",
            "Hold, breathing slowly, then return to center.",
            "Repeat on the left side.",
        ], cue: "Lengthen on each exhale instead of pushing deeper."),
        "Swan Reach": ExerciseContent(area: "neck", duration: 30, reps: "Repeat 5 times", steps: [
            "Lengthen the back of your neck.",
            "Glide your chin slightly forward and up, like a swan.",
            "Return to neutral with control.",
        ], cue: "Slow and smooth — no jutting or jerking."),
        // Lips
        "Lip Pucker": ExerciseContent(area: "lips", duration: 30, reps: "Repeat 10 times", steps: [
            "Pucker your lips forward as if for an exaggerated kiss.",
            "Hold for two seconds.",
            "Release and relax your mouth fully.",
        ], cue: "Keep your chin still — only the lips reach forward."),
        "Smile Stretch": ExerciseContent(area: "lips", duration: 30, reps: "Repeat 8 times", steps: [
            "With lips closed, smile as wide as is comfortable.",
            "Hold for three seconds, feeling the stretch at the corners.",
            "Slowly release to neutral.",
        ], cue: "Keep your jaw relaxed, teeth apart behind closed lips."),
        "O-E Stretch": ExerciseContent(area: "lips", duration: 30, reps: "Repeat 10 times", steps: [
            "Shape your mouth into a big round \"O\".",
            "Stretch into a wide \"E\", showing your teeth slightly.",
            "Alternate slowly between the two shapes.",
        ], cue: "Exaggerate each shape but keep your forehead smooth."),
        "Nasolabial Smoother": ExerciseContent(area: "cheeks", duration: 45, reps: nil, steps: [
            "Place your ring fingertips at the corners of your mouth.",
            "Sweep slowly up along the smile line to the sides of your nose.",
            "Finish out and up over the cheekbones, then repeat.",
        ], cue: "Light, upward strokes only — a drop of face oil helps the glide."),
        "Lip Roll": ExerciseContent(area: "lips", duration: 30, reps: "Repeat 5 times", steps: [
            "Roll both lips inward over your teeth.",
            "Press them together gently and smile slightly.",
            "Hold for five seconds, then release.",
        ], cue: "Breathe through your nose while you hold."),
        "Corner Lift": ExerciseContent(area: "lips", duration: 30, reps: "Repeat 8 times", steps: [
            "Rest an index fingertip lightly at each corner of your mouth.",
            "Lift the corners up toward your cheekbones against gentle resistance.",
            "Hold for two seconds, then release.",
        ], cue: "Keep the lift symmetrical — both corners rise together."),
    ]

    private static let featuredOrder = [
        "morning-lift", "full-face", "depuff", "jaw-unclench",
        "evening-wind-down", "desk-reset", "glow-boost", "smile-lines",
    ]

    private static let featured: [String: FeaturedInfo] = [
        "morning-lift": FeaturedInfo(name: "Morning Lift", area: "cheeks", desc: "A short wake-up sequence for a brighter, lifted face. Light tapping and lymphatic sweeps to move overnight puffiness."),
        "full-face": FeaturedInfo(name: "Full Face", area: "forehead", desc: "A comprehensive routine focused on tone and circulation across the whole face. Move through 12 exercises targeting the forehead, eyes, cheeks, jaw and neck."),
        "depuff": FeaturedInfo(name: "Depuff", area: "eyes", desc: "Gentle lymphatic drainage around the eyes and cheekbones to release fluid and soften morning puffiness."),
        "jaw-unclench": FeaturedInfo(name: "Jaw Unclench", area: "jawline", desc: "Release a tight jaw with masseter massage, tongue presses and slow glides. Good after a long day of screens."),
        "evening-wind-down": FeaturedInfo(name: "Wind Down", area: "neck", desc: "Slow holds and breathwork to unwind the face and neck before sleep."),
        "desk-reset": FeaturedInfo(name: "Desk Reset", area: "lips", desc: "A quick reset you can do at your desk without a mirror."),
        "glow-boost": FeaturedInfo(name: "Glow Boost", area: "cheeks", desc: "Circulation-first sequence that brings colour to the cheeks before an event."),
        "smile-lines": FeaturedInfo(name: "Smile Lines", area: "lips", desc: "Targeted work around the nasolabial folds and mouth corners."),
    ]

    private static let featuredExercises: [String: [String]] = [
        "morning-lift": ["Under-Eye Tap", "Cheekbone Press", "Cheek Lift", "Smile Smoother", "Forehead Sweep", "Corner Lift"],
        "full-face": ["Brow Smoother", "Surprise Brows", "Eye Circles", "Lower Lid Lift", "Cheek Lift", "Puff & Hold", "Masseter Massage", "Tongue Press", "Chin Tuck", "Neck Stretch", "O-E Stretch", "Nasolabial Smoother"],
        "depuff": ["Collar Press", "Eye Circles", "Under-Eye Tap", "Outer Corner Smoother", "Cheekbone Press", "Nasolabial Smoother", "Smile Smoother"],
        "jaw-unclench": ["Masseter Massage", "Jaw Release", "Jaw Glide", "Tongue Press", "Lion's Breath", "Chin Lift"],
        "evening-wind-down": ["Lion's Breath", "Neck Stretch", "Side Tilt", "Chin Tuck", "Collar Press", "Swan Reach", "Masseter Massage", "Puff & Hold"],
        "desk-reset": ["Neck Stretch", "Chin Tuck", "Tongue Press", "Jaw Glide", "Blink Release", "Puff & Hold"],
        "glow-boost": ["Cheek Lift", "Fish Face", "Air Roll", "Puff & Hold", "Cheekbone Press", "Smile Smoother", "Nasolabial Smoother"],
        "smile-lines": ["Nasolabial Smoother", "Corner Lift", "Smile Stretch", "O-E Stretch", "Lip Roll", "Cheek Lift", "Smile Smoother"],
    ]

    private static let areaRoutines: [String: [(name: String, exercises: [String])]] = [
        "forehead": [
            ("Brow Wake-Up", ["Surprise Brows", "Temple Lift", "Brow Smoother"]),
            ("Frown Line Release", ["Frown Release", "Third Eye Press", "Brow Smoother", "Forehead Sweep"]),
            ("Smooth & Sweep", ["Forehead Sweep", "Brow Smoother", "Third Eye Press"]),
            ("Tension Melt", ["Third Eye Press", "Temple Lift", "Frown Release", "Forehead Sweep"]),
            ("Complete Forehead", ["Brow Smoother", "Third Eye Press", "Temple Lift", "Forehead Sweep", "Surprise Brows", "Frown Release"]),
        ],
        "eyes": [
            ("Bright Eyes", ["Under-Eye Tap", "Eye Circles", "Lower Lid Lift"]),
            ("Screen Strain Relief", ["Blink Release", "Eye Circles", "Wide Gaze Hold", "Outer Corner Smoother"]),
            ("Crow's Feet Care", ["Outer Corner Smoother", "Lower Lid Lift", "Eye Circles"]),
            ("Morning Depuff", ["Under-Eye Tap", "Outer Corner Smoother", "Eye Circles", "Blink Release"]),
            ("Complete Eyes", ["Eye Circles", "Lower Lid Lift", "Outer Corner Smoother", "Blink Release", "Under-Eye Tap", "Wide Gaze Hold"]),
        ],
        "cheeks": [
            ("Cheek Sculpt", ["Cheek Lift", "Fish Face", "Cheekbone Press"]),
            ("Apple Lift", ["Cheek Lift", "Smile Smoother", "Cheekbone Press", "Air Roll"]),
            ("Circulation Boost", ["Air Roll", "Puff & Hold", "Fish Face"]),
            ("Soft Release", ["Smile Smoother", "Cheekbone Press", "Puff & Hold"]),
            ("Complete Cheeks", ["Cheek Lift", "Fish Face", "Puff & Hold", "Smile Smoother", "Cheekbone Press", "Air Roll"]),
        ],
        "jawline": [
            ("Quick Unclench", ["Masseter Massage", "Jaw Release", "Jaw Glide"]),
            ("Jaw Definition", ["Chin Lift", "Tongue Press", "Jaw Glide", "Jaw Release"]),
            ("Stress Melt", ["Lion's Breath", "Masseter Massage", "Jaw Release"]),
            ("Tension Reset", ["Jaw Glide", "Tongue Press", "Masseter Massage", "Lion's Breath"]),
            ("Complete Jawline", ["Jaw Release", "Chin Lift", "Lion's Breath", "Tongue Press", "Jaw Glide", "Masseter Massage"]),
        ],
        "neck": [
            ("Neck Melt", ["Neck Stretch", "Side Tilt", "Collar Press"]),
            ("Tech Neck Fix", ["Chin Tuck", "Swan Reach", "Neck Stretch", "Side Tilt"]),
            ("Firm & Lift", ["Platysma Lift", "Swan Reach", "Chin Tuck"]),
            ("Lymph Flow", ["Collar Press", "Neck Stretch", "Side Tilt", "Swan Reach"]),
            ("Complete Neck", ["Neck Stretch", "Platysma Lift", "Chin Tuck", "Collar Press", "Side Tilt", "Swan Reach"]),
        ],
        "lips": [
            ("Lip Tone-Up", ["Lip Pucker", "O-E Stretch", "Lip Roll"]),
            ("Smile Line Softener", ["Nasolabial Smoother", "Corner Lift", "Smile Stretch"]),
            ("Corner Lift & Hold", ["Corner Lift", "Smile Stretch", "Lip Roll", "Lip Pucker"]),
            ("Mouth Mobility", ["O-E Stretch", "Lip Pucker", "Smile Stretch", "Lip Roll"]),
            ("Complete Lips", ["Lip Pucker", "Smile Stretch", "O-E Stretch", "Nasolabial Smoother", "Lip Roll", "Corner Lift"]),
        ],
    ]

    static let categories: [(id: String, name: String)] = [
        ("depuff", "Depuffing"), ("glow-boost", "Glow Boost"), ("jaw-unclench", "Jaw Tension"),
        ("smile-lines", "Smile Lines"), ("morning-lift", "Morning"), ("evening-wind-down", "Evening"),
        ("desk-reset", "At the Desk"), ("full-face", "Full Face"),
    ]

    static let groups = ["LIFT & TONE", "LONG HOLD"]

    static let homePicks = ["morning-lift", "depuff"]
    static let recommended = ["full-face", "evening-wind-down"]
    static let quickEasy = ["desk-reset", "jaw-unclench"]

    /// 8 featured + 5 per area x 6 areas, matching the design's `allIds`.
    static let allIds: [String] = featuredOrder + Areas.all.flatMap { area in
        (1...5).map { "\(area.id)-\($0)" }
    }

    /// Debug-only: every routine name must resolve to a content entry.
    private static let contentValidated: Bool = {
        let routineNames = featuredExercises.values.flatMap { $0 }
            + areaRoutines.values.flatMap { $0.flatMap(\.exercises) }
        for name in pool.values.flatMap({ $0 }) + routineNames {
            assert(content[name] != nil, "Missing exercise content for \(name)")
        }
        return true
    }()

    private static func exercise(_ index: Int, _ name: String) -> Exercise {
        let c = content[name]!
        return Exercise(index: index, name: name, area: c.area,
                        baseDuration: c.duration, steps: c.steps, cue: c.cue, reps: c.reps)
    }

    static func routine(for id: String) -> Routine {
        assert(contentValidated)
        if let f = featured[id] {
            let exercises = featuredExercises[id]!.enumerated().map { exercise($0, $1) }
            return Routine(id: id, name: f.name, minutes: minutes(for: exercises), desc: f.desc, area: f.area, exercises: exercises)
        }

        let parts = id.split(separator: "-")
        let k = Int(parts.last ?? "1") ?? 1
        let areaId = parts.dropLast().joined(separator: "-")
        let area = Areas.area(areaId)
        let (name, names) = areaRoutines[area.id]![min(5, max(1, k)) - 1]
        let exercises = names.enumerated().map { exercise($0, $1) }
        let desc = "A series of \(area.name.lowercased()) exercises designed to build tone and circulation, including targeted holds, release work and lymphatic sweeps."
        return Routine(id: id, name: name, minutes: minutes(for: exercises), desc: desc, area: area.id, exercises: exercises)
    }

    /// The advertised minutes for a routine must always equal its real total time, rests included.
    private static func minutes(for exercises: [Exercise]) -> Int {
        let totalSeconds = exercises.reduce(0) { $0 + $1.baseDuration }
            + restSeconds * max(0, exercises.count - 1)
        return max(1, Int((Double(totalSeconds) / 60).rounded()))
    }

    static func card(for id: String) -> RoutineCardInfo {
        let r = routine(for: id)
        let image = "routine-\(id)"
        return RoutineCardInfo(id: id, name: r.name, minutesLabel: "\(r.minutes) MINUTES", image: image)
    }

    static func exerciseImage(for exercise: Exercise) -> String {
        for (area, names) in pool {
            if let i = names.firstIndex(of: exercise.name) { return "ex-\(area)-\(i + 1)" }
        }
        return Areas.area(exercise.area).exerciseImage
    }
}
