//
//  MissionData.swift
//  Fledge
//
//  Created by Daniel Diaz de Leon on 20/02/26.
//

import Foundation

@MainActor
struct MissionData {
    
    private static func makePlaceholder(title: String, pillar: Pillar, week: Int) -> Mission {
            return Mission(
                title: title,
                briefing: MoodVariant(
                    ready: "You're ready for this. Let's conquer \(title.lowercased()).",
                    overwhelmed: "Take a deep breath. Just focus on one step today.",
                    lonely: "Getting out and doing this will help you feel connected to {city}."
                ),
                truth: MoodVariant(
                    ready: "Action creates momentum.",
                    overwhelmed: "Small steps are still steps. They all count.",
                    lonely: "Connection starts with engaging the world around you."
                ),
                objective: "Complete the steps for: \(title)",
                steps: [
                    MissionStep(
                        number: 1,
                        action: "Start here",
                        howTo: "Placeholder instructions for this mission.",
                        tip: "Take your time."
                    )
                ],
                resources: [],
                win: MoodVariant(
                    ready: "Great job, you crushed it.",
                    overwhelmed: "You did it, despite the noise. Be proud.",
                    lonely: "You stepped out and succeeded. You're building a life here."
                ),
                pillar: pillar,
                weekNumber: week,
                tags: [],
                duration: "1 day",
                xpValue: 20
            )
        }

    static let all: [Mission] = {

        //MARK: WEEK 1

        // City
        let m1 = Mission(
            title: "Learn one route really well",
            briefing: MoodVariant(
                ready: "{city} is a maze and you don't have a map yet. Change that today. One route, owned completely.",
                overwhelmed: "Your nervous system is already working overtime. So we're doing exactly one thing: one route. Not the whole city. Not even the whole neighborhood. One path you can replay in your head tonight.",
                lonely: "Walking a city alone feels different when you know where you are. Own one route and {city} starts to feel less foreign — and so do you."
            ),
            truth: MoodVariant(
                ready: "Every city feels like a maze until suddenly it doesn't. That moment happens the first time you stop checking your phone.",
                overwhelmed: "You don't need confidence to do this. You need one small win. One familiar route becomes two. Two becomes a neighborhood. It starts right here.",
                lonely: "Feeling lost in a city and feeling lonely in a city are the same feeling. Fixing one fixes the other — a little, then a lot."
            ),
            objective: "Walk your most important route twice — once with Maps, once without.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Pick your one route",
                    howTo: "The place you go most this week — university, work, gym. Open Google Maps, look at it for 60 seconds, then close it.",
                    tip: "Don't pick the most interesting route. Pick the most important one. You can explore later."
                ),
                MissionStep(
                    number: 2,
                    action: "Scout it on StreetView first",
                    howTo: "In Google Maps, press and hold any point on your route to drop a pin, then tap the StreetView thumbnail. Preview two or three key intersections. You're removing the visual surprise before you leave the house.",
                    tip: "Your brain calms down when reality matches memory. A 2-minute preview can take most of the anxiety out of the walk."
                ),
                MissionStep(
                    number: 3,
                    action: "Walk it with Maps today",
                    howTo: "Phone in hand is fine. But look up at every single turn. Notice one specific thing per block — a building, a smell, a sound.",
                    tip: nil
                ),
                MissionStep(
                    number: 4,
                    action: "Find your three landmarks",
                    howTo: "Identify three things you'll always recognize: a specific mural, a colored building, a corner shop with a distinctive sign. These are your anchors — your brain's shortcut for 'I know exactly where I am.'",
                    tip: "Locals navigate by landmarks, not street names. Start thinking that way."
                ),
                MissionStep(
                    number: 5,
                    action: "Walk it again without Maps",
                    howTo: "Phone in your pocket. Let yourself be uncertain. If you take a wrong turn, that's not failure — that's data. You'll remember that corner forever.",
                    tip: nil
                ),
                MissionStep(
                    number: 6,
                    action: "Name and save the route",
                    howTo: "Open Notes and write: '{name} to [destination] — [landmark] at [street].' Then in Google Maps, drop a saved pin at your destination with a custom label.",
                    tip: "Naming something makes it yours. This route now belongs to you."
                )
            ],
            resources: [
                MissionResource(
                    type: .place,
                    name: "Find your compass landmark",
                    detail: "Look for something tall and visible from multiple directions — a cathedral, a tower, a colorful building. Use it as your north star when you feel disoriented in {city}.",
                    url: nil
                ),
                MissionResource(
                    type: .app,
                    name: "Google Maps — Offline Mode",
                    detail: "Download {city}'s offline map before you leave. Settings → Offline Maps. Works with zero data when you most need it.",
                    url: nil
                ),
                MissionResource(
                    type: .tip,
                    name: "StreetView as a preview tool",
                    detail: "Before any new trip, do a 2-minute StreetView walkthrough of the entrance and the last two turns. You'll recognize the building on arrival instead of frantically looking for it.",
                    url: nil
                ),
                MissionResource(
                    type: .cost,
                    name: "Cost: Free",
                    detail: "Time: 20 minutes × 2 walks. No equipment needed beyond your phone.",
                    url: nil
                )
            ],
            win: MoodVariant(
                ready: "{name}, you stopped being a tourist on that route. You became someone who lives here.",
                overwhelmed: "One piece of {city} is yours now. That's how belonging starts — one route, one corner, one face you start to recognize. You're already doing it.",
                lonely: "You know something about {city} today that you didn't know yesterday. That knowledge is yours. Nobody can take it."
            ),
            pillar: .city,
            weekNumber: 1,
            tags: [.city, .navigation, .independence],
            duration: "2 days",
            xpValue: 25
        )

        let m2 = Mission(
            title: "Find your local spots",
            briefing: MoodVariant(
                ready: "Every city has a version of itself that belongs to locals. Time to find yours in {city} — the taquería, the plaza, the park bench that becomes yours without anyone officially assigning it.",
                overwhelmed: "You don't need a social life yet. You just need two or three places in {city} that feel safe and familiar. Familiar is the opposite of threatening. That's enough for this week.",
                lonely: "Places become home when you become a regular. Pick one spot and go back. The second visit is always easier than the first — and by the third time, someone might nod at you."
            ),
            truth: MoodVariant(
                ready: "You don't discover a city all at once. You find one spot, then another. Your map of {city} grows one good place at a time.",
                overwhelmed: "Having a 'usual place' eliminates a decision. That matters enormously when everything else in your life is still new and everything costs energy.",
                lonely: "Regulars become familiar faces. Familiar faces become something close to community. It always starts with one place you keep returning to."
            ),
            objective: "Find, visit, and save three local spots within walking distance of where you live or study.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Find your café or taquería",
                    howTo: "Open Google Maps, search 'taquería' or 'café' near you. Pick one with recent reviews in the local language and real photos of people eating there — that's how you spot a local spot.",
                    tip: "Avoid chains. The best spots have handwritten menus and one person running the whole operation."
                ),
                MissionStep(
                    number: 2,
                    action: "Decide your order before you walk in",
                    howTo: "Check the menu photos on Google Maps or their Instagram. Pick exactly what you're going to order before you step inside. Having your answer ready before the counter moment removes the biggest anxiety trigger.",
                    tip: "The blank-mind panic at the register is real. Solve it at home, not in the queue."
                ),
                MissionStep(
                    number: 3,
                    action: "Go in and order it",
                    howTo: "Walk in. Order what you decided. Sit if you can — even if it feels self-conscious. Set a soft goal of staying 15 minutes.",
                    tip: "You don't have to talk to anyone beyond the transaction. That is a completely successful visit."
                ),
                MissionStep(
                    number: 4,
                    action: "Find your plaza or green space",
                    howTo: "Search 'parque' or 'plaza' near you. Go after 6pm — that's when {city} actually uses its public spaces. Sit for 10 minutes and watch the neighbourhood.",
                    tip: "You're not people-watching for entertainment. You're gathering data on how this part of {city} actually works."
                ),
                MissionStep(
                    number: 5,
                    action: "Save all three spots on Maps",
                    howTo: "In Google Maps, tap each location → Save → New List → name it 'My {city}.' Add a private note to each: what you ordered, what the vibe was. This becomes your personal local guide.",
                    tip: "Future-you will open this list on a bad day and feel immediately grounded."
                )
            ],
            resources: [
                MissionResource(
                    type: .app,
                    name: "Google Maps — Saved Lists",
                    detail: "Tap any place → Save → create a list called 'My {city}.' Add notes as you discover more spots. Your personal local guide builds itself.",
                    url: nil
                ),
                MissionResource(
                    type: .tip,
                    name: "Go at the right time",
                    detail: "Taquerías are best 1–3pm and 8–10pm. Cafés peak at 8–11am. Plazas come alive after 6pm. Timing is the difference between the tourist version and the local version of {city}.",
                    url: nil
                ),
                MissionResource(
                    type: .tip,
                    name: "The solo regular strategy",
                    detail: "Sit at the bar or counter, not a table in the middle of the room. It signals you're comfortable there, and staff will talk to you naturally. Tables are for groups; counters are where regulars sit.",
                    url: nil
                ),
                MissionResource(
                    type: .cost,
                    name: "Cost: ~$80–150 MXN",
                    detail: "Enough for a meal and a coffee. Think of it as an investment in having somewhere to go when your room feels too small.",
                    url: nil
                )
            ],
            win: MoodVariant(
                ready: "You have local spots now, {name}. That's not a small thing — that's the beginning of a life in {city}.",
                overwhelmed: "Three familiar places is three fewer unknowns in a very long list. You just made {city} measurably smaller and less threatening.",
                lonely: "You know where to go now. And the next time you walk through that door, you won't be a stranger. That's exactly how it starts."
            ),
            pillar: .city,
            weekNumber: 1,
            tags: [.city, .exploration, .routine],
            duration: "1 day",
            xpValue: 20
        )

        let m3 = Mission(
            title: "Decode the transit system",
            briefing: MoodVariant(
                ready: "You've walked your routes. Now it's time to unlock the whole grid. Master {city}'s transit and every destination in the city becomes yours.",
                overwhelmed: "Public transit in a new city feels like reading a foreign language. We're going to shrink the whole thing down to one very short, very planned ride. You'll know exactly what's going to happen before you leave the house.",
                lonely: "Sitting on a train alongside the people of {city} is a strange, quiet comfort. You're all going somewhere together. Let's take a ride."
            ),
            truth: MoodVariant(
                ready: "Understanding the transit map is like getting the cheat codes to a city. Every line you learn multiplies your range exponentially.",
                overwhelmed: "Everyone gets on the wrong train at some point. The absolute worst case is you get off at the next stop and cross the platform. That's the entire downside.",
                lonely: "There is a comfort in the shared, silent commute of a city. You belong to the same rhythm as everyone else in this car."
            ),
            objective: "Acquire a transit pass and complete one fully planned round-trip ride.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Get the card",
                    howTo: "Find the nearest metro station or convenience store and buy a physical transit card. Load enough for four rides — two there, two back.",
                    tip: "Having the card before you need it removes the panicked fumbling when the bus doors open and people are lining up behind you."
                ),
                MissionStep(
                    number: 2,
                    action: "Plan the ride before you leave home",
                    howTo: "Open Google Maps or Citymapper. Pick one line. Choose a destination exactly 3 stops away. Look up what's there — a park, a plaza, a convenience store. Screenshot the route so you have it offline.",
                    tip: "Having a destination — even a tiny one — turns 'wandering anxiously' into 'going somewhere.' The plan is the calm."
                ),
                MissionStep(
                    number: 3,
                    action: "Take your planned ride",
                    howTo: "Board the train or bus. Watch what locals do: how they tap their card, when they move toward the doors. Ride your 3 stops. Step off and stand there for 2 minutes. You made it.",
                    tip: "If something goes wrong — wrong direction, wrong stop — get off at the next station. You have your screenshot. You can always find your way back."
                ),
                MissionStep(
                    number: 4,
                    action: "Navigate back",
                    howTo: "Cross the street or the platform and take the same route home. Try to remember the station names without looking at the screenshot.",
                    tip: "You now know how to leave your neighbourhood. More importantly, you know how to come home."
                )
            ],
            resources: [
                MissionResource(
                    type: .app,
                    name: "Citymapper",
                    detail: "If Citymapper covers {city}, download it. It shows you exactly which exit to take and real-time departures — far better than other maps for transit.",
                    url: nil
                ),
                MissionResource(
                    type: .tip,
                    name: "Screenshot your route before you leave",
                    detail: "Take a screenshot of your planned route at home. If you lose signal underground, you still have the map. Works on any phone, zero data needed.",
                    url: nil
                ),
                MissionResource(
                    type: .tip,
                    name: "If you board in the wrong direction",
                    detail: "Stay calm. Ride one extra stop, get off, cross the platform, board the other direction. This happens to everyone. It costs 4 minutes, not your whole day.",
                    url: nil
                )
            ],
            win: MoodVariant(
                ready: "The borders of your world just expanded, {name}. You can reach anywhere in {city} now. The whole grid is yours.",
                overwhelmed: "You planned it, you executed it, you came home. The mystery is completely gone. It's just a metal box that moves on a schedule — and you can get on it any day now.",
                lonely: "You rode alongside the people of {city}. Shared the same packed car, the same stops, the same city. You're not just passing through anymore — you're commuting."
            ),
            pillar: .city,
            weekNumber: 1,
            tags: [.city, .navigation],
            duration: "40 mins",
            xpValue: 30
        )

        m2.prerequisiteMissionID = m1.id
        m3.prerequisiteMissionID = m2.id

        // Growth
        let m4 = Mission(
            title: "Claim your sanctuary",
            briefing: MoodVariant(
                ready: "Your space in {city} probably still feels like a hotel. Let's change the energy today and make it permanently, unmistakably yours.",
                overwhelmed: "Look past the unpacked boxes. You don't need to organize the whole room today. You just need one small, clean corner that belongs entirely to you. Everything else can wait.",
                lonely: "Being alone in a new room is heavy. We're going to put something in this room that reminds you of who you are — and then teach you how to return to it when things get hard."
            ),
            truth: MoodVariant(
                ready: "A space doesn't become yours because you pay rent. It becomes yours the moment you intentionally claim it.",
                overwhelmed: "Visual clutter forces your brain to keep scanning the room for unfinished tasks. Clearing one surface gives it permission to stop — and actually rest.",
                lonely: "Familiar objects are emotional anchors. They tell your nervous system: the person who owns these things is still here. You are still you."
            ),
            objective: "Create one clean, comforting micro-space in your room — and run the ritual that activates it.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Pick your surface and clear it",
                    howTo: "Choose your nightstand or desk. Take everything off it. Put the whole pile into one box or bag in the corner — you'll deal with it another day. Right now, we just need the surface empty.",
                    tip: "Don't sort the pile. Don't organize it. Just move it. Getting it off the surface is the entire goal of this step."
                ),
                MissionStep(
                    number: 2,
                    action: "Place your anchor objects",
                    howTo: "Choose 1 to 3 things that feel like 'you': a photo from home, a book you love, a plant, a candle, a small gift from someone you trust. Place them on the clean surface.",
                    tip: "Aim for something you want to look at when you first open your eyes in the morning and just before you close them at night. Not impressive — personal."
                ),
                MissionStep(
                    number: 3,
                    action: "Fix the lighting",
                    howTo: "Turn off the overhead light. Turn on a lamp, open the curtains, use fairy lights, or set your phone screen to warm and dim. Anything but the harsh overhead.",
                    tip: "Overhead lights trigger your brain's alert state. Warm, low light signals that you are safe and can stop being on guard."
                ),
                MissionStep(
                    number: 4,
                    action: "Run the ritual once, right now",
                    howTo: "Sit in front of your sanctuary. Look at your anchor objects for 30 seconds. Take three slow breaths. This is the activation — you're teaching your body that this specific spot means safety.",
                    tip: "From now on: when the city gets too loud or the day goes wrong, come here first. Not to fix anything. Just to sit."
                )
            ],
            resources: [
                MissionResource(
                    type: .app,
                    name: "White Noise or Endel",
                    detail: "If the sounds of {city} are keeping you awake, play brown noise or rain sounds. It creates an acoustic boundary between you and outside.",
                    url: nil
                ),
                MissionResource(
                    type: .tip,
                    name: "The one-box method",
                    detail: "Get one box or bag. Put every piece of surface clutter into it. Close it. Put it in a corner. Deal with it when you have the energy. The surface is clean — that's what matters today.",
                    url: nil
                )
            ],
            win: MoodVariant(
                ready: "The room has a completely different energy. You didn't just clean a surface — you built a space that works for you.",
                overwhelmed: "Sit here. Look at your corner. When the rest of the room, or the rest of {city}, is too much — come back to this exact spot.",
                lonely: "You have a piece of home right next to you now, {name}. And you know how to find it when you need it. Sleep well."
            ),
            pillar: .growth,
            weekNumber: 1,
            tags: [.growth, .mentalHealth],
            duration: "15 mins",
            xpValue: 15
        )

        let m5 = Mission(
            title: "A quiet reflection",
            briefing: MoodVariant(
                ready: "You've been running at full speed since you got here. It's time to pull over, look at the map, and actually process what's happening.",
                overwhelmed: "When everything feels urgent, the most productive thing you can do is stop. Just 10 minutes. We're going to get the noise out of your head and onto a page where it can't bounce around anymore.",
                lonely: "The silence in a new apartment can feel heavy. Let's fill it with your own voice — not to fix anything, just to hear yourself think."
            ),
            truth: MoodVariant(
                ready: "Reflection is what turns survival mode into actual growth. Without it, experience just passes through you.",
                overwhelmed: "You don't have to fix everything today. You just need to get it out of your head. Paper holds the weight so you don't have to.",
                lonely: "You are your own primary companion now. Checking in with yourself is how you build that relationship — one honest moment at a time."
            ),
            objective: "Do a 10-minute brain dump to externalize the mental load of the move.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Create the conditions",
                    howTo: "Stop whatever you're doing. Close all apps. Sit somewhere with a notepad, your Notes app, or a voice memo open. If there are boxes everywhere, face a wall or a window — physically block the visual to-do list.",
                    tip: "You cannot process the present if every surface in the room is shouting at you. Turn your chair if you have to."
                ),
                MissionStep(
                    number: 2,
                    action: "Set the timer and dump it out",
                    howTo: "Set a timer for 7 minutes. Write down everything in your head — worries, logistics, things you keep forgetting, feelings you haven't named yet. Do not try to organize it. Write fast and messy.",
                    tip: "This is a purge, not a journal. The goal is to empty the container, not document it beautifully. Grammar doesn't count here."
                ),
                MissionStep(
                    number: 3,
                    action: "Find the one true thing",
                    howTo: "Read the list back once. Then, at the very bottom, write one thing from this week that genuinely went okay — no matter how small. Found the grocery store. Made a good cup of coffee. Didn't get lost today. Circle it.",
                    tip: "Your brain is wired to archive the hard things and skim the small wins. Circling it makes it real. It happened. It counts."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Processed. The chaos is on paper now, not in your head. You can move forward from here, {name}.",
                overwhelmed: "The monster is just a list. You can handle a list. And look at the circled thing — that's real too.",
                lonely: "You listened to yourself today, {name}. That matters more than you think."
            ),
            pillar: .growth,
            weekNumber: 1,
            tags: [.growth, .mentalHealth],
            duration: "10 mins",
            xpValue: 20
        )

        let m6 = Mission(
            title: "Summon a piece of home",
            briefing: MoodVariant(
                ready: "You are building a new life in {city}, but you don't have to start from zero. Your past is not dead weight — it's fuel. Let's bring an anchor from home into the present.",
                overwhelmed: "Everything here is new, and 'new' is exhausting to the nervous system. Tonight, you're getting a dose of the deeply familiar. No effort, no socialising. Just comfort.",
                lonely: "You miss the feeling of being deeply known and completely comfortable. Let's recreate that feeling tonight — fully and without apology."
            ),
            truth: MoodVariant(
                ready: "You don't have to erase where you came from to belong here. The two versions of you can coexist — and they should.",
                overwhelmed: "Nostalgia is a powerful grounding tool when the present feels unstable. Using it tonight isn't regressing — it's refueling.",
                lonely: "Home isn't a geographic location. It's a sensory experience you can carry with you and reconstruct anywhere."
            ),
            objective: "Recreate one sensory experience from your old life to ground and recharge yourself in your new space.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Choose your sensory anchor",
                    howTo: "Pick something hyper-specific to your past: a meal your family made regularly, a scent that lived in your old bedroom, or a playlist tied to a specific memory or feeling. The more specific, the more powerful.",
                    tip: "Scent and sound bypass the thinking brain and go straight to emotional memory. If you can smell it or hear it, it's the right choice."
                ),
                MissionStep(
                    number: 2,
                    action: "Get what you need — or order it in",
                    howTo: "If it's a meal, check what you already have in the kitchen first. Use what's there even if it's imperfect. If you're missing ingredients and cooking feels like too much tonight, order the closest version from a delivery app. The intent is identical.",
                    tip: "This is not a cooking mission. It's a comfort mission. The attempt — not the perfection — is what gives your nervous system the signal it needs."
                ),
                MissionStep(
                    number: 3,
                    action: "Set the environment",
                    howTo: "Dim the lights, put your phone face-down, and dedicate the next 30 minutes to nothing else. Play the playlist, light the candle, or start cooking. No multitasking. No scrolling while you eat.",
                    tip: "You're not watching comfort from a distance — you're actually having it. That requires your full presence."
                ),
                MissionStep(
                    number: 4,
                    action: "Let the two worlds overlap",
                    howTo: "Sit with the food or the music inside your apartment in {city}. Let yourself feel nostalgic without guilt or urgency. When it's over, notice if the room feels even slightly different — warmer, more yours.",
                    tip: "You are teaching your nervous system that 'safe' and '{city}' can exist in the same sentence. That's the entire psychological purpose of this mission."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Roots planted. You're carrying your past forward, not leaving it behind. That's how you build something real in {city}.",
                overwhelmed: "You gave your nervous system exactly what it needed tonight. Remember this feeling — you can summon it again whenever the new gets too loud.",
                lonely: "You brought your safe space to {city}, {name}. That means {city} can be home. It already started tonight."
            ),
            pillar: .growth,
            weekNumber: 1,
            tags: [.growth, .mentalHealth, .routine],
            duration: "1 hour",
            xpValue: 25
        )

        m5.prerequisiteMissionID = m4.id
        m6.prerequisiteMissionID = m5.id

        // Adult Mode
        let m7 = Mission(
            title: "The survival grocery run",
            briefing: MoodVariant(
                ready: "Time to stock the fridge, {name}. Not a massive haul — just exactly enough to feed yourself well for three days without defaulting to takeout every night.",
                overwhelmed: "The grocery store is loud, the options are overwhelming, and you don't know the layout yet. So we're going to solve that before you leave the apartment. List written, store found, route confirmed — then you go in with a plan and get out fast.",
                lonely: "Cooking for one feels strange at first — too much, too quiet. But the act of feeding yourself real food is the most basic form of self-care available to you. Let's put something good in your kitchen."
            ),
            truth: MoodVariant(
                ready: "A stocked fridge is baseline infrastructure. You make better decisions when you're not hungry.",
                overwhelmed: "You don't need a perfect meal plan. You need protein, a carb, and a vegetable. That's the whole list.",
                lonely: "Going to the same grocery store every week is one of the fastest ways to feel like a resident of {city} instead of a visitor. The checkout staff will know your face before you know theirs."
            ),
            objective: "Buy ingredients for exactly three simple, repeatable meals.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Write the list before you leave",
                    howTo: "Open Notes. Write down 3 meals you actually know how to make — eggs on toast, pasta, chicken and rice. Then list only the ingredients you're missing. That's your entire shopping list.",
                    tip: "Don't buy aspirational ingredients. Buy what you will actually cook when you're tired on a Tuesday and don't want to think."
                ),
                MissionStep(
                    number: 2,
                    action: "Find your store before you leave",
                    howTo: "Open Google Maps and search 'supermercado' or 'grocery store near me'. Pick the closest one, check it's open, and save it. Note the walking time. Leave knowing exactly where you're going.",
                    tip: "Arriving at an unfamiliar store without a plan is its own anxiety. Knowing the route before you step outside converts 'errand' into 'task I can finish in 40 minutes.'"
                ),
                MissionStep(
                    number: 3,
                    action: "Shop the perimeter",
                    howTo: "At the store, stick to the outside edges: produce, meat/eggs, dairy. Only go down the middle aisles for specific items already on your list. Get what you came for and nothing else.",
                    tip: "Grocery stores put the essentials on the perimeter and the expensive distractions in the middle. The layout is designed against you. The list is your defense."
                ),
                MissionStep(
                    number: 4,
                    action: "Buy one morale booster",
                    howTo: "Grab one thing that requires zero prep and makes you genuinely happy — a favourite snack, a good coffee, a pre-made dessert. One. Don't overthink it.",
                    tip: "Surviving the week is the mission. Enjoying the week is also allowed. The good snack matters."
                )
            ],
            resources: [
                MissionResource(
                    type: .tip,
                    name: "The freezer is your best friend",
                    detail: "Fresh spinach lasts 3 days. Frozen spinach lasts 6 months. Buy frozen vegetables by default and fresh only when you know you'll use them this week.",
                    url: nil
                )
            ],
            win: MoodVariant(
                ready: "Fridge stocked. You just bought yourself three days of peace of mind, {name}.",
                overwhelmed: "You made the list, found the store, and got out. You have food. You are safe.",
                lonely: "You are officially taking care of yourself in {city}. The kitchen is yours now."
            ),
            pillar: .adultMode,
            weekNumber: 1,
            tags: [.adultMode, .routine, .independence],
            duration: "1 hour",
            xpValue: 20
        )

        let m8 = Mission(
            title: "The sick day protocol",
            briefing: MoodVariant(
                ready: "Being sick alone in a new city is one of the most disorienting experiences of independent living. Build the safety net now, while you feel good, so future-you doesn't have to figure this out with a fever.",
                overwhelmed: "We're buying three things and saving one number. That's the whole mission. When it's done, 'getting sick alone' stops being a terror and becomes an inconvenience.",
                lonely: "The hardest thing about living alone isn't the daily stuff — it's knowing that if you get sick, nobody will bring you soup. Let's solve that in advance. Future {name} will be grateful you did this today."
            ),
            truth: MoodVariant(
                ready: "Preparation is the highest form of self-reliance. You can't always prevent getting sick. You can always control how prepared you are.",
                overwhelmed: "You don't need a full pharmacy. You need four things and a phone number. That's it.",
                lonely: "Taking care of yourself when you're sick — having the supplies, knowing the address — is how you prove to yourself that you are going to be okay in {city}."
            ),
            objective: "Purchase baseline medical supplies and locate emergency care before you ever need them.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Find your nearest pharmacy",
                    howTo: "Open Google Maps, search 'farmacia' or 'pharmacy near me'. Pick one that's walking distance and check its hours. Open it in Maps and walk there — you'll know the route now, not when you're sick.",
                    tip: "Do not wait until you have a fever at 2 AM to realise you don't know where the pharmacy is. Find it now, while it costs nothing but 10 minutes."
                ),
                MissionStep(
                    number: 2,
                    action: "Buy the core kit",
                    howTo: "Inside the pharmacy: ibuprofen or paracetamol, a thermometer, and your preferred cold medicine. That's the list. Pay and leave.",
                    tip: "If you don't know which cold medicine to buy, ask the pharmacist. That's literally what they're there for."
                ),
                MissionStep(
                    number: 3,
                    action: "Stock the sick pantry",
                    howTo: "At the grocery store: two cans of soup, saltines or plain crackers, and electrolytes (Gatorade, Liquid IV, or coconut water). Put them at the back of a cupboard and do not touch them.",
                    tip: "These are untouchable. You only eat them when you are sick. The agreement you make with yourself right now is the agreement that saves you when you're 38.5° and can barely think."
                ),
                MissionStep(
                    number: 4,
                    action: "Save the emergency contact",
                    howTo: "Google 'urgent care near me' or 'clínica de urgencias {city}'. Pick the closest one, copy the address, and save it in your phone contacts as 'Urgent Care — {city}'. You never have to search for it again.",
                    tip: "The deep fear of being sick alone isn't the illness — it's not knowing where to go. You just removed that fear permanently. It took 2 minutes."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Protocol established. Supplies stocked, route known, number saved. You're ready.",
                overwhelmed: "One massive anxiety trigger permanently crossed off the list. Deep breath. Future you is taken care of.",
                lonely: "You just parented yourself, {name}. You found the pharmacy, you stocked the pantry, you saved the number. Be proud of that."
            ),
            pillar: .growth,
            weekNumber: 1,
            tags: [.growth, .health, .independence],
            duration: "30 mins",
            xpValue: 25
        )

        let m9 = Mission(
            title: "Conquer the doom box",
            briefing: MoodVariant(
                ready: "Mail, receipts, random documents — they pile up fast in a new apartment. Today we conquer the paper mountain before it grows a second floor.",
                overwhelmed: "Unopened mail is anxiety in physical form. We aren't going to process everything or do anything about it today. We are just going to sort it into three piles. That's the entire mission.",
                lonely: "Dealing with bureaucratic paperwork alone is one of the least glamorous parts of independence. But the pile is just paper. We'll take it one sheet at a time."
            ),
            truth: MoodVariant(
                ready: "Clutter is just delayed decision making. Today you make the decisions.",
                overwhelmed: "The fear of what's inside the envelope is almost always worse than the actual document. The unknown is the anxiety, not the paper.",
                lonely: "Sorting your own paperwork is the unglamorous side of independence that nobody warns you about. You are doing it anyway. That's the definition of capable."
            ),
            objective: "Sort all loose paper and mail into three categories: trash, action, and file.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Build the pile",
                    howTo: "Take every piece of loose paper, mail, and receipt in your room and put it in one pile on your bed.",
                    tip: "If it's on your bed, you're forced to deal with it before you can sleep. This is intentional. The bed is the deadline."
                ),
                MissionStep(
                    number: 2,
                    action: "The trash phase",
                    howTo: "Open every envelope. Immediately throw away junk mail, promotional flyers, and the envelopes themselves. Get the trash out of the room before you move on.",
                    tip: "Do not read the junk. Rip it in half and bin it. Half the pile disappears right here."
                ),
                MissionStep(
                    number: 3,
                    action: "The file phase",
                    howTo: "Pull out anything you need to keep but that requires no action — your rental contract, a receipt for a big purchase, an ID copy, insurance documents. Put these in an envelope or folder and label it 'Documents'.",
                    tip: "This pile is small but critical. These are the papers that cause genuine panic when lost. Giving them a home takes 2 minutes and saves hours of future stress."
                ),
                MissionStep(
                    number: 4,
                    action: "The action phase",
                    howTo: "Everything left either needs a payment, a phone call, or a form. Put it in a single folder or clip. You don't have to do any of it today. You just have to isolate it.",
                    tip: "The action pile only has power over you when it's invisible. Named and clipped, it's just a list of tasks. You can handle a list."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "The paper mountain is gone. You are in control of your space, {name}.",
                overwhelmed: "The pile is sorted. The visual weight is gone. And the action pile is just paper — one item at a time, whenever you're ready.",
                lonely: "You handled your own bureaucracy today. That's exactly what living independently looks like."
            ),
            pillar: .adultMode,
            weekNumber: 2,
            tags: [.adultMode, .admin, .routine],
            duration: "20 mins",
            xpValue: 20
        )

        m8.prerequisiteMissionID = m7.id
        m9.prerequisiteMissionID = m8.id

        // City
        let m10 = Mission(
            title: "Find your third place",
            briefing: MoodVariant(
                ready: "Home is for rest. School is for output. You need a third place in {city} just for existing — a place that's yours without any obligation attached.",
                overwhelmed: "Keeping the stakes extremely low: 20 minutes, one location, zero pressure to talk to anyone. You are not socialising today. You are just sharing the air with strangers.",
                lonely: "When the silence of your room gets too loud, a third place offers the specific comfort of being around people without the pressure to perform. You can be invisible and present at the same time."
            ),
            truth: MoodVariant(
                ready: "A third place is what turns a city into a neighbourhood. Once you have one, {city} starts to feel like yours.",
                overwhelmed: "You don't have to talk to anyone. You just have to share the air.",
                lonely: "Ambient socialisation — just being near others — is a valid and necessary cure for isolation. You don't have to earn it by being social. You just have to show up."
            ),
            objective: "Scout one local café, library, or park and spend 20 deliberate minutes there.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Research before you leave",
                    howTo: "Open Google Maps and search for cafés, libraries, or parks within 15 minutes of you. Pick 2-3 candidates, check their hours and photos. Choose one based on your energy today: café for background noise, library for silence and no spend, park for open sky.",
                    tip: "Libraries are the underrated choice — zero expectation to spend money, built-in quiet, and usually interesting people. Consider them first."
                ),
                MissionStep(
                    number: 2,
                    action: "Bring an anchor",
                    howTo: "Before you leave: pack a book, a sketchbook, your laptop, or headphones with a podcast. Don't use your phone as the anchor.",
                    tip: "An anchor signals to yourself — and to anyone around you — that you belong here. It transforms 'sitting alone awkwardly' into 'person doing a thing.' That distinction matters more than it sounds."
                ),
                MissionStep(
                    number: 3,
                    action: "Arrive and observe",
                    howTo: "Get your coffee or find your bench. Set a 20-minute timer and just be there. Notice the regulars, who comes alone, the light, the noise level, the pace. You're not killing time — you're running an assessment.",
                    tip: "The question running in the background the whole time: 'Is this somewhere I could work, decompress, or read once a week?'"
                ),
                MissionStep(
                    number: 4,
                    action: "Deliver the verdict",
                    howTo: "When the timer ends, give this place a yes or a no. Would you come back? If yes, save it in Google Maps with a note. If no, you've ruled one out — which is also progress. Next week, try candidate two.",
                    tip: "You're looking for 'good enough to return to,' not 'perfect.' The third place relationship builds over multiple visits, not the first one."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Beachhead established in {city}. You have a place that's yours. Come back whenever you need to focus or decompress.",
                overwhelmed: "You proved you can take up space in public safely. Twenty minutes. No one bothered you. You can go again.",
                lonely: "You were a part of the city today. You are visible, {name}."
            ),
            pillar: .city,
            weekNumber: 2,
            tags: [.city, .mentalHealth, .exploration],
            duration: "45 mins",
            xpValue: 30
        )

        let m11 = Mission(
            title: "The financial rip-the-band-aid",
            briefing: MoodVariant(
                ready: "Time to face the numbers. A 15-minute financial audit — look at the balance, scroll the transactions, find one leak, plug it. That's the whole mission.",
                overwhelmed: "Checking your bank account when you're worried about money is genuinely uncomfortable. So here's the rule: you look for exactly 5 minutes, you observe without judging, and you leave knowing the number. Avoidance makes it worse. Looking makes it smaller.",
                lonely: "Managing your own money is one of the most private and isolating parts of living alone — no one to split bills with, ask what's normal, or compare notes. Let's take the mystery out of the numbers. Just yours, just now."
            ),
            truth: MoodVariant(
                ready: "Information is power. You can't manage what you don't measure.",
                overwhelmed: "The number in the account does not determine your worth. It is just data. Data can be worked with.",
                lonely: "Taking control of your finances is a promise to yourself that you can sustain your independence."
            ),
            objective: "Log into your bank, face your balance, and identify and act on one recurring drain.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Set the conditions, then look",
                    howTo: "Sit somewhere comfortable. Make a drink if you want one. Then open your banking app, take a breath, and look directly at your checking and savings balances. Read the number. Let it land.",
                    tip: "Numbers can't hurt you. They can only inform you. If there's physical anxiety — shallow breath, tight chest — that's normal. Sit with it for 10 seconds before scrolling."
                ),
                MissionStep(
                    number: 2,
                    action: "Scroll for the leak",
                    howTo: "Go through the last 30 days of transactions. You're looking for one recurring charge you forgot about or don't actively use — a streaming service, a trial that auto-renewed, delivery fees that quietly added up.",
                    tip: "Don't judge past-you for spending it. You're not here to feel bad. You're here to see clearly."
                ),
                MissionStep(
                    number: 3,
                    action: "Do something about it",
                    howTo: "If you can cancel it in under 2 minutes — Settings → Subscriptions, or directly in the app — do it now while it's in front of you. If it takes longer, open Reminders and write 'Cancel [X]' for tomorrow. Either outcome closes the loop.",
                    tip: "You just gave yourself a raise. Even a small one is real."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Data acquired, leak plugged. You know your number and you moved on it. That's a tight ship.",
                overwhelmed: "You looked the monster in the eye and it didn't eat you. The anxiety will start to fade now — it always does once you've seen the actual number.",
                lonely: "You are solely responsible for your survival, and you are doing it, {name}."
            ),
            pillar: .adultMode,
            weekNumber: 3,
            tags: [.adultMode, .money, .admin],
            duration: "15 mins",
            xpValue: 20
        )

        let m12 = Mission(
            title: "Laundry logistics",
            briefing: MoodVariant(
                ready: "Clean clothes are non-negotiable infrastructure. Let's establish the laundry loop so it becomes automatic — find the machines, run a load, handle the fold.",
                overwhelmed: "Shared laundry rooms and laundromats have unspoken rules that feel stressful when you're new. We're going to demystify every step before you ever have a heavy basket in your arms and no idea what to do.",
                lonely: "Doing chores in a shared laundry room or a public laundromat is one of the most universal human experiences. Everyone in {city} has to wash their socks. You are not alone in this."
            ),
            truth: MoodVariant(
                ready: "Mastering your chores frees up mental RAM for everything you actually want to think about.",
                overwhelmed: "The anxiety of the chore is almost always worse than the chore itself.",
                lonely: "Routines create a sense of normalcy when everything else feels new. Laundry every Sunday is an anchor — small, predictable, yours."
            ),
            objective: "Locate your machines, run one small load, and own the full cycle.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Reconnaissance",
                    howTo: "Find the machines — building basement, shared floor laundry, or nearest laundromat. If you don't know where they are, check your welcome letter, building info sheet, or just ask your building manager. Figure out payment: coins, an app, or a card.",
                    tip: "Do this reconnaissance before you ever have a heavy basket in your arms. Going in once to look around costs nothing."
                ),
                MissionStep(
                    number: 2,
                    action: "Load the machine",
                    howTo: "Pack a small load — not a full week, just enough for one cycle. Grab your detergent (if you don't have any yet, liquid pods are the easiest to start with). Start the machine and set a phone timer the moment the cycle begins.",
                    tip: "Laundry rule #1: Never leave your clothes sitting in a finished machine. Other people are waiting. Set your timer with a 5-minute buffer."
                ),
                MissionStep(
                    number: 3,
                    action: "Own the wait",
                    howTo: "You have 30–45 minutes. Decide now: sit in the laundry space with your phone or a book, or go home and watch something — but don't lose track of the timer. The machine stopping is the only thing that matters.",
                    tip: "The wait is where laundry goes wrong. People drift, lose track, and clothes sit wet for two hours. The timer is the entire plan."
                ),
                MissionStep(
                    number: 4,
                    action: "Fold it immediately",
                    howTo: "When the dryer's done, fold it right there — or bring it home and fold within 15 minutes. Do not let it sit in the basket.",
                    tip: "Living out of a laundry basket creates a low-level background stress that's hard to name but easy to remove. Fold it. It takes 8 minutes."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Loop established. Find → load → wait → fold. You've got the rhythm now.",
                overwhelmed: "You navigated a new social environment, figured out the machines, and completed the full cycle. That is a genuine win.",
                lonely: "Your room smells like clean laundry now. That's what home smells like."
            ),
            pillar: .adultMode,
            weekNumber: 1,
            tags: [.adultMode, .routine],
            duration: "1.5 hours",
            xpValue: 25
        )

        m11.prerequisiteMissionID = m10.id
        m12.prerequisiteMissionID = m11.id

        // City
        let m13 = Mission(
            title: "The untethered walk",
            briefing: MoodVariant(
                ready: "You've been relying on GPS since you got here. It's time to take off the training wheels and learn the city through your feet and your eyes.",
                overwhelmed: "Looking at your phone constantly keeps your brain in high-alert mode. Even 20 minutes of walking without the screen lets your nervous system properly downshift. You don't have to go far.",
                lonely: "When you stare at your phone on a walk, you miss the eye contact, the architecture, and the rhythm of {city}. The city is right there. Look up."
            ),
            truth: MoodVariant(
                ready: "Spatial awareness is what turns a map into a neighbourhood. Your internal compass builds one block at a time.",
                overwhelmed: "One block further than yesterday. That's the only metric today.",
                lonely: "You have to look up to let the city in."
            ),
            objective: "Take a 20-minute walk without looking at your phone once.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Pick a visual landmark",
                    howTo: "Identify a park, a tall building, or a specific intersection you roughly know the direction of. If you don't know any landmarks yet — that's fine. Walk to the end of your street and back. That's a valid mission.",
                    tip: "Keep the target within 10 minutes of home. This is not an adventure. It's a training walk."
                ),
                MissionStep(
                    number: 2,
                    action: "Pocket the screen",
                    howTo: "Put your phone in your pocket and do not pull it out — not for music, not for texts, not for anything. Walk with your hands free.",
                    tip: "Notice how often your hand twitches to grab it when you feel even slightly awkward. That reflex is what we're unwiring."
                ),
                MissionStep(
                    number: 3,
                    action: "Play the observation game",
                    howTo: "Walk toward your landmark with one active task: find the most interesting storefront on the street, count the doors painted a non-standard colour, or identify one thing you'd remember well enough to describe to someone tonight.",
                    tip: "You will notice three storefronts you've walked past a dozen times and never actually seen. Guaranteed."
                ),
                MissionStep(
                    number: 4,
                    action: "The debrief",
                    howTo: "When you get back inside, name — out loud or in a note — one specific thing you noticed that you'd have missed looking at your phone. Just one.",
                    tip: "This 10-second habit converts a phone-free walk into a memory. It's the difference between experiencing the city and passing through it."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "You are building an internal compass. {city} is getting smaller.",
                overwhelmed: "You survived without the digital safety blanket. The real world is right here, and it's quieter than the feed.",
                lonely: "You saw the city today, {name}. And the city saw you."
            ),
            pillar: .city,
            weekNumber: 2,
            tags: [.city, .exploration, .navigation],
            duration: "20 mins",
            xpValue: 20
        )

        let m14 = Mission(
            title: "The 24-hour highlight reel detox",
            briefing: MoodVariant(
                ready: "Social media is a useful tool, but right now it's skewing your reference point for what normal looks like. Let's take a tactical 24-hour pause and recalibrate.",
                overwhelmed: "Your brain cannot distinguish between real threat signals and stressful content in a feed. Mindless scrolling is keeping your nervous system in high alert without your permission. We need to cut the signal.",
                lonely: "Social media shows you the curated version of your friends' lives — the parties, the laughs, the plans — without the struggle. Watching that while you're building something new is comparison without context. We need 24 hours off the highlight reel."
            ),
            truth: MoodVariant(
                ready: "The story you're building in {city} doesn't appear in anyone else's feed. You're the only one who can write it — but only if you're paying attention to it.",
                overwhelmed: "Your brain cannot tell the difference between a real threat and a stressful feed.",
                lonely: "Nobody posts their lonely Tuesday nights on Instagram."
            ),
            objective: "Delete your primary social media apps for exactly 24 hours.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Name your reason first",
                    howTo: "Before you delete anything — open Notes and write one sentence: 'I'm doing this because...' Finish it honestly. That sentence is your anchor for hour 4, when the habit kicks in and your thumb has nowhere to go.",
                    tip: "The urge hits hardest between 8–10 PM. Know in advance that it's coming. The sentence is what you read instead of opening the app."
                ),
                MissionStep(
                    number: 2,
                    action: "The purge",
                    howTo: "Delete Instagram, TikTok, or whatever you doom-scroll the most. Don't just log out — delete it, all the way off the home screen.",
                    tip: "Redownloading takes 10 seconds tomorrow. The only thing that matters is that it's not there tonight."
                ),
                MissionStep(
                    number: 3,
                    action: "Direct connection instead",
                    howTo: "If you feel the urge to check on someone, text them directly. Ask how their day was. Have the actual conversation.",
                    tip: "A direct text is real connection. A story view is a ghost connection."
                ),
                MissionStep(
                    number: 4,
                    action: "Give your hands something tactile",
                    howTo: "When the boredom hits tonight, reach for something physical: a book, a sketchbook, cooking something, or another Fledge mission. Pick one right now, before you need it, so the decision is already made.",
                    tip: "Your thumbs will literally twitch. Let the boredom happen. Boredom is not a problem to solve — it's the threshold before something original."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Focus restored. You are living your life, not watching others live theirs.",
                overwhelmed: "Notice how quiet your brain is without the feed. That restlessness you felt earlier? That was withdrawal. This, now, is what your baseline sounds like.",
                lonely: "You stopped comparing your Chapter 1 to their Chapter 20. Stay in your story, {name}."
            ),
            pillar: .growth,
            weekNumber: 3,
            tags: [.growth, .mentalHealth],
            duration: "24 hours",
            xpValue: 40
        )

        let m15 = Mission(
            title: "The 10-minute nightly reset",
            briefing: MoodVariant(
                ready: "Mornings are hard enough. A 10-minute sweep tonight removes the small frictions that compound into bad starts. This is what reliability looks like before breakfast.",
                overwhelmed: "When you wake up to a mess, you start the day in a deficit before you've even made coffee. We are doing a tiny 10-minute sweep to protect tomorrow-you. It's not cleaning — it's resetting to zero.",
                lonely: "Building rituals is how you parent yourself. Let's tuck the apartment in for the night."
            ),
            truth: MoodVariant(
                ready: "Discipline at night equals freedom in the morning.",
                overwhelmed: "You don't need to deep clean. You just need to reset to zero.",
                lonely: "Doing this for tomorrow-you is a form of self-care that doesn't require anyone else. You are enough."
            ),
            objective: "Perform a strict 10-minute reset of your living space before bed.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Sink to zero",
                    howTo: "Wash everything in the sink. Do not leave a single fork. Wipe the counter. Takes 3 minutes.",
                    tip: "Walking into a clean kitchen in the morning changes your psychological baseline before you've spoken a single word. The kitchen is where the day starts — don't let last night be the first thing you see."
                ),
                MissionStep(
                    number: 2,
                    action: "The clothes trap",
                    howTo: "Pick up everything on the floor or 'the chair'. Put it in the hamper, hang it up, or fold it. Not tomorrow. Now.",
                    tip: "Visual clutter = mental clutter. Your brain passively registers disorder as unfinished work, even while you sleep."
                ),
                MissionStep(
                    number: 3,
                    action: "Prep the launchpad",
                    howTo: "Lay out your clothes for tomorrow. Put your keys, bag, and anything else you'll need by the door. If you have a morning class or meeting, check the time now.",
                    tip: "Every decision you've already made is one less decision under morning brain fog. Your future self will notice."
                ),
                MissionStep(
                    number: 4,
                    action: "Close the night",
                    howTo: "Put your phone on charge — ideally not on your nightstand. Dim or turn off the main light. Take one slow breath and decide the day is done.",
                    tip: "A deliberate close signals to your nervous system that the day is finished. Without it, the reset has no ending and your brain stays half-on."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Launchpad prepped. Tomorrow morning starts from a clean slate, not a deficit.",
                overwhelmed: "Tomorrow morning is going to feel so much softer because of what you just did.",
                lonely: "You are taking care of yourself. Sleep well, {name}."
            ),
            pillar: .adultMode,
            weekNumber: 2,
            tags: [.adultMode, .routine],
            duration: "10 mins",
            xpValue: 15
        )

        m14.prerequisiteMissionID = m13.id
        m15.prerequisiteMissionID = m14.id

        // City
        let m16 = Mission(
            title: "The emergency contacts map",
            briefing: MoodVariant(
                ready: "We hope you never need this, but professionals don't rely on luck. Let's map your emergency grid in {city} so it's already done when you need it.",
                overwhelmed: "Thinking about emergencies triggers panic. But completing this 15-minute task while you're safe will permanently lower your background anxiety. Preparation is the antidote to dread.",
                lonely: "When you're far from family, you have to build your own safety net. This mission builds it — location by location, number by number."
            ),
            truth: MoodVariant(
                ready: "Knowledge is armor.",
                overwhelmed: "Taking action against a hypothetical fear neutralizes its power over you.",
                lonely: "You are securing your perimeter. You are safe here."
            ),
            objective: "Locate and save your essential emergency services — and one trusted human contact.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "The 24-hour pharmacy",
                    howTo: "Open Maps and search 'farmacia 24 horas' or '24-hour pharmacy near me'. Find one that's actually open all night — not just late. Save it to a list labeled 'Emergency'.",
                    tip: "This is different from the pharmacy you found in the sick day mission. That one handles daytime supplies. This one is for 2 AM. You need both."
                ),
                MissionStep(
                    number: 2,
                    action: "The hospital ER",
                    howTo: "Search 'hospital de urgencias' or 'emergency room near me'. Save the nearest hospital emergency department — not a walk-in clinic, the actual ER. Note the address and add it to your Emergency list.",
                    tip: "You already saved the walk-in clinic in the sick day mission — that handles sprains and bad flus. The hospital ER is the next tier up, for the serious stuff. Know where it is before you need it."
                ),
                MissionStep(
                    number: 3,
                    action: "The ICE setup",
                    howTo: "Open your phone's Medical ID (Health app on iPhone) or Emergency Info (Android). Update your blood type, allergies, and emergency contact name and number. Make sure it's accessible from your lock screen.",
                    tip: "First responders check this immediately. It takes 3 minutes to fill in and could be the most important 3 minutes you spend this week."
                ),
                MissionStep(
                    number: 4,
                    action: "The trusted local contact",
                    howTo: "Identify one person in {city} — a classmate, a neighbour, anyone — who knows roughly where you live. Send them a short message: 'Hey, saving you as my local emergency contact — hope that's okay.' Save them in your phone as 'Local Emergency — [Name]'.",
                    tip: "The grid isn't complete with just addresses. You need one human who knows where you are. Even an acquaintance is enough. Most people are honoured to be asked."
                )
            ],
            resources: [
                MissionResource(
                    type: .tip,
                    name: "Apple Medical ID",
                    detail: "Open the Health app → tap your profile photo → Medical ID. Enable 'Show When Locked' so first responders can access it without your passcode. Android users: Health Connect → Emergency Info.",
                    url: nil
                )
            ],
            win: MoodVariant(
                ready: "Grid mapped. Pharmacy found, ER saved, ICE updated, human identified. You are a hardened local now.",
                overwhelmed: "The scary task is over. You are infinitely safer than you were 15 minutes ago — and you know it.",
                lonely: "You built your safety net today, {name}. It has addresses, numbers, and now a person in it. That's not nothing. That's everything."
            ),
            pillar: .city,
            weekNumber: 1,
            tags: [.city, .health, .admin],
            duration: "15 mins",
            xpValue: 20
        )

        let m17 = Mission(
            title: "Table for one",
            briefing: MoodVariant(
                ready: "Eating out alone is a superpower most people never develop. Let's build it today — a proper, sit-down meal for one, in {city}, on your terms.",
                overwhelmed: "The idea of sitting alone in a restaurant might make your chest tight. We aren't doing a 5-star dinner. We're finding the most low-pressure table in the most low-pressure place, and staying for exactly one meal.",
                lonely: "Sitting alone in a restaurant forces you into the silence — and then shows you it doesn't bite. You are your own best company. Today you find out what that feels like."
            ),
            truth: MoodVariant(
                ready: "People who can eat alone comfortably can go anywhere they want. Alone is not the same as lonely.",
                overwhelmed: "Nobody is staring at you. Everyone is too worried about themselves to notice you eating a sandwich.",
                lonely: "Solitude is just loneliness that you've made peace with."
            ),
            objective: "Go to a sit-down restaurant or café and eat a meal completely alone.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Find the right spot before you go",
                    howTo: "Open Google Maps and search for casual cafés or restaurants near you. Look at the photos — you want counter seating or small tables. Confirm it doesn't require a reservation. Save it and go.",
                    tip: "Counter seating or bar seating is the easiest entry point — you face forward, not across an empty chair. Look for it in the photos before you leave the apartment."
                ),
                MissionStep(
                    number: 2,
                    action: "Walk in and claim your seat",
                    howTo: "This is the hardest 30 seconds of the mission. Walk in, make eye contact with the host or staff, and say 'Just one.' Sit down. Take a slow breath. You are allowed to be here.",
                    tip: "The anxiety peaks at the door and drops sharply once you're seated. The entry is the entire hurdle — everything after it is just dinner."
                ),
                MissionStep(
                    number: 3,
                    action: "Deploy the shield",
                    howTo: "While you wait for your food, open your book or journal. Do not use your phone as the prop.",
                    tip: "A book signals 'I chose to be here reading.' A phone signals 'I am waiting for someone to text me.' The difference in how you feel is immediate."
                ),
                MissionStep(
                    number: 4,
                    action: "Stay for the whole meal",
                    howTo: "Order something you actually want. When the food arrives, put the book down, eat slowly, and notice the room. Tip well when you leave.",
                    tip: "Tipping well when you dine alone signals to the staff you're worth remembering. Next time you walk in, they'll know you — and that's when the place starts feeling like yours."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "You just expanded the radius of what you can do alone. That radius gets bigger every time you use it.",
                overwhelmed: "You faced the social anxiety and won. It gets easier every single time.",
                lonely: "You enjoyed your own company today. That is a beautiful thing, {name}."
            ),
            pillar: .growth,
            weekNumber: 3,
            tags: [.growth, .independence, .mentalHealth],
            duration: "1 hour",
            xpValue: 35
        )

        let m18 = Mission(
            title: "The bathroom deep clean",
            briefing: MoodVariant(
                ready: "The bathroom is the first room you're in every morning and the last before bed. Cleaning it properly changes both ends of your day.",
                overwhelmed: "Cleaning the bathroom feels gross and exhausting. We are going to use chemistry to do 90% of the work for us. Your job is spray, wait, and wipe. That's it.",
                lonely: "Taking care of your living space is a physical way to show yourself respect. Let's make the most personal room in the apartment feel like yours."
            ),
            truth: MoodVariant(
                ready: "You deserve a clean place to wash up.",
                overwhelmed: "You don't have to scrub for hours. You just have to let the spray sit.",
                lonely: "A sparkling bathroom is a small, quiet victory that is entirely yours."
            ),
            objective: "Thoroughly clean the sink, mirror, toilet, and floor using the spray-and-wait method.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Clear the deck",
                    howTo: "Remove everything from the counters, sink edge, and shower ledges. Put it all in a box or basket outside the door.",
                    tip: "You cannot clean around bottles. The surfaces must be completely bare before anything gets sprayed."
                ),
                MissionStep(
                    number: 2,
                    action: "The chemical warfare",
                    howTo: "Open the window or turn on the fan first. Then spray your all-purpose cleaner on the sink, inside the toilet bowl, and the tub or shower floor. Set a 10-minute timer and walk out.",
                    tip: "Do not mix cleaners — pick one product and let it work. The 10 minutes of waiting is the mission. Chemistry does the hard part while you make a drink."
                ),
                MissionStep(
                    number: 3,
                    action: "The wipe down",
                    howTo: "Come back and wipe everything clean with paper towels or cloths. Work top to bottom: mirror first, then sink and counters, then toilet outside then inside, then tub.",
                    tip: "Top to bottom means any drips fall onto surfaces you haven't cleaned yet. Doing it the other way takes twice as long."
                ),
                MissionStep(
                    number: 4,
                    action: "The floor",
                    howTo: "Give the floor a quick sweep to collect hair and dust, then wipe it down with a damp cloth or flat mop. Three minutes.",
                    tip: "The floor is always the last step and the first one people skip. It makes the biggest visible difference in the room. Don't skip it."
                )
            ],
            resources: [
                MissionResource(
                    type: .tip,
                    name: "Ventilation",
                    detail: "Always open the window or run the bathroom fan when spraying cleaners. Never mix products — one all-purpose cleaner handles everything.",
                    url: nil
                )
            ],
            win: MoodVariant(
                ready: "Spotless. You are running a professional operation.",
                overwhelmed: "The gross part is over. Enjoy your pristine bathroom tomorrow morning.",
                lonely: "You are maintaining your sanctuary, {name}."
            ),
            pillar: .adultMode,
            weekNumber: 4,
            tags: [.adultMode, .routine],
            duration: "30 mins",
            xpValue: 25
        )

        m17.prerequisiteMissionID = m16.id
        m18.prerequisiteMissionID = m17.id

        // Growth
        let m19 = Mission(
            title: "Reclaim your sleep hygiene",
            briefing: MoodVariant(
                ready: "Sleep is a weapon. If your schedule is slipping, we need to enforce a hard reset tonight — a 45-minute wind-down that works whether or not you feel tired.",
                overwhelmed: "When the day feels out of control, you stay up late to reclaim some time that feels like yours. There's a name for this: revenge bedtime procrastination. Your brain is looking for autonomy. Tonight we find a different way to give it that.",
                lonely: "Nights are the hardest. The quiet makes you want to scroll until you pass out just to avoid the silence. Let's build a gentler landing instead."
            ),
            truth: MoodVariant(
                ready: "You cannot perform at a high level if you are running on fumes.",
                overwhelmed: "Revenge bedtime procrastination feels like freedom, but it's just stealing energy from tomorrow.",
                lonely: "A structured bedtime routine tells your nervous system that you are safe."
            ),
            objective: "Execute a strict 45-minute digital sundown before sleeping.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Set the hard stop",
                    howTo: "Pick your target bedtime — if your schedule is already off, 11 PM is fine, just pick one. Count back 45 minutes. That's your stop time. Plug your phone into a charger across the room right now.",
                    tip: "If you have to get out of bed to reach your phone, you won't doom-scroll. The physical distance is the entire strategy."
                ),
                MissionStep(
                    number: 2,
                    action: "Dim the environment",
                    howTo: "Turn off all overhead lights. Use only lamps or a bedside light. Brush your teeth in low light if possible.",
                    tip: "Bright overhead lights suppress melatonin production for up to 90 minutes after exposure. Your bedroom lighting is either helping or fighting your sleep — and most setups are fighting it."
                ),
                MissionStep(
                    number: 3,
                    action: "The analog transition",
                    howTo: "Get into bed with a physical book, a journal, or nothing at all. Give yourself 20–30 minutes in this in-between state before actually trying to sleep.",
                    tip: "If your mind starts racing, write the thoughts down on paper next to the bed. Empty the RAM. Once it's on paper, your brain lets go of it."
                ),
                MissionStep(
                    number: 4,
                    action: "Lights out protocol",
                    howTo: "Set tomorrow's alarm now, before you turn the light off, so you don't lie there wondering about it. Then turn the light off. Take three slow breaths. The day is over.",
                    tip: "The last thing you do before sleep sets the tone for what your brain processes overnight. Ending with a breath — not a scroll — is the actual reset."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "System powered down. You'll be sharp tomorrow.",
                overwhelmed: "You broke the cycle tonight. Tomorrow is a clean slate.",
                lonely: "You closed out the day with peace. Sleep well, {name}."
            ),
            pillar: .growth,
            weekNumber: 4,
            tags: [.growth, .health, .routine],
            duration: "45 mins",
            xpValue: 20
        )

        let m20 = Mission(
            title: "Attend a local event",
            briefing: MoodVariant(
                ready: "It's time to integrate. Let's go find the people who actually live and participate in {city} — not online, in person.",
                overwhelmed: "Going to a social event alone sounds like a nightmare. You do not have to talk to anyone. We are just practising being in the room.",
                lonely: "You can't meet your people if you never leave the apartment. Let's put you in the path of serendipity."
            ),
            truth: MoodVariant(
                ready: "Showing up is 80% of belonging.",
                overwhelmed: "You always have the power to leave. You are not trapped.",
                lonely: "Your future friends are currently strangers walking around {city}. Go find them."
            ),
            objective: "Find a free local event and attend it for at least 30 minutes.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Find the event",
                    howTo: "Search Instagram, Eventbrite, or local café bulletin boards for a free, low-stakes event this weekend. Markets, open-air concerts, art walks, university club fairs. Find one specific event at a specific time — not a list of maybes.",
                    tip: "Farmer's markets are the ideal first event — the primary activity is walking, not talking, which means you can be there without performing."
                ),
                MissionStep(
                    number: 2,
                    action: "Lock it in",
                    howTo: "Add it to your phone calendar with a 30-minute reminder. Then tell one person — a family member, a classmate, anyone — that you're going. You don't need to say you're nervous. Just say 'I'm going to [event] on Saturday.'",
                    tip: "A decision that lives only in your head is easy to cancel. A decision with a record is harder. Saying it out loud makes it real."
                ),
                MissionStep(
                    number: 3,
                    action: "Set the escape hatch",
                    howTo: "Before you walk in, remind yourself: 'I only have to stay for 30 minutes. After that, I have full permission to go home.' Mean it. The 30 minutes is the commitment. Everything after is a bonus.",
                    tip: "Lowering the commitment is what gets you through the front door. Once you're there, you'll usually stay longer — but the permission to leave is the mechanism that works."
                ),
                MissionStep(
                    number: 4,
                    action: "Make one tiny interaction",
                    howTo: "Before you leave: buy something, ask a vendor a question, or say one sentence to a stranger. It doesn't have to be interesting. It just has to happen.",
                    tip: "Micro-interactions build social momentum. The goal isn't a new friend — it's proof to yourself that you can initiate. One sentence is enough."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "You showed up. You are part of the fabric of {city} now.",
                overwhelmed: "You went. You existed. You survived. That is massive progress, {name}.",
                lonely: "You put yourself out there. The city feels a little smaller now, {name}."
            ),
            pillar: .city,
            weekNumber: 3,
            tags: [.city, .exploration],
            duration: "1 hour",
            xpValue: 40
        )

        let m21 = Mission(
            title: "The weekend void",
            briefing: MoodVariant(
                ready: "Saturday mornings can slip away if you don't anchor them. Ten minutes right now builds the framework that saves the day.",
                overwhelmed: "Without structure, the weekend collapses. Free time isn't relaxing when your brain doesn't know what 'free' means yet. We're planning exactly one thing so the day has a shape — and shape is what makes rest feel like rest.",
                lonely: "Waking up on a weekend with no plans and no one to see is incredibly hard. Let's give your day a gentle purpose."
            ),
            truth: MoodVariant(
                ready: "A good weekend balances one productive thing, one exploration, and one block of genuine rest.",
                overwhelmed: "You don't need a rigid schedule. You just need an anchor.",
                lonely: "Creating your own Saturday is a skill you're building. It gets easier every week."
            ),
            objective: "Establish one anchor activity for Saturday to prevent the weekend slump.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Set the anchor",
                    howTo: "Pick ONE non-negotiable activity for Saturday morning with a specific time. Not 'I'll go for a walk' — but 'I will walk to the bakery at 10 AM.' Write it down.",
                    tip: "It must require you to put on shoes and leave the building. That constraint eliminates every loophole."
                ),
                MissionStep(
                    number: 2,
                    action: "Pick one chore",
                    howTo: "Choose one chore you'll knock out this weekend — laundry, groceries, cleaning the bathroom. Just one, with a specific time slot attached.",
                    tip: "One chore earns you genuine rest — not guilt-free rest, but actual rest. There's a difference, and you'll feel it."
                ),
                MissionStep(
                    number: 3,
                    action: "Protect the rest",
                    howTo: "Write 'Do nothing' in your calendar for the remaining hours. That's the plan. You're not killing time — you're executing scheduled rest.",
                    tip: "If you plan to do nothing, it's rest. If you accidentally do nothing, it feels like a failure. On Sunday evening, ask yourself: did the day have a shape? That's all the review it needs."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Weekend secured. Enjoy the balance.",
                overwhelmed: "The day has a shape now. You can actually relax.",
                lonely: "You gave yourself a reason to get out of bed, {name}. Have a great Saturday."
            ),
            pillar: .growth,
            weekNumber: 2,
            tags: [.growth, .routine, .mentalHealth],
            duration: "10 mins",
            xpValue: 15
        )

        m20.prerequisiteMissionID = m19.id
        m21.prerequisiteMissionID = m20.id

        // City / Adult Mode
        let m22 = Mission(
            title: "The doctor hunt",
            briefing: MoodVariant(
                ready: "You can't fly back home every time you need a dentist or a checkup. Time to establish your medical base in {city} — and it starts closer than you think.",
                overwhelmed: "Navigating health insurance and making calls to medical offices is a universal anxiety trigger. We are going to break it into small pieces, and we will use a script for the hard part.",
                lonely: "Taking care of your long-term health is the quietest, most profound way to show up for yourself. Nobody else is going to book these appointments — but you can."
            ),
            truth: MoodVariant(
                ready: "Adults have local doctors.",
                overwhelmed: "The receptionist's entire job is to help you figure this out. They aren't judging you.",
                lonely: "You are building the infrastructure of your life here."
            ),
            objective: "Find a doctor or clinic in {city} and make an appointment.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Check your campus health services first",
                    howTo: "Search '[your university] student health center' or 'servicios médicos [tu universidad]'. Most universities have an on-campus clinic for students that is free or heavily subsidised and requires no external insurance. This is almost always the easiest path — and most students don't know it exists.",
                    tip: "Campus clinics are designed for exactly your situation: new student, new city, no established doctor. Start here before looking anywhere else."
                ),
                MissionStep(
                    number: 2,
                    action: "If not, find an in-network option",
                    howTo: "Check your insurance card or policy documents for a list of covered providers in {city}. Search for doctors near you who accept your plan. If you're unsure which insurance you have, check your university enrolment documents.",
                    tip: "Always ask 'Are you accepting new patients?' before anything else. Many practices have waiting lists — the sooner you're on one, the better."
                ),
                MissionStep(
                    number: 3,
                    action: "Write the script",
                    howTo: "Before you call, write this down: 'Hi, I'm a new patient looking to schedule a standard checkup. Do you accept [your insurance / the university plan]?' That's the whole call.",
                    tip: "Having the words on paper stops your brain from freezing when they answer. You're reading, not performing."
                ),
                MissionStep(
                    number: 4,
                    action: "Make the call or book online",
                    howTo: "Call the number or use the online booking system. Have your insurance card or student ID ready. If they say no, say 'Thank you' and try the next one on the list.",
                    tip: "The moment you put a date in the calendar, the dread evaporates. That's what you're after — not the appointment itself, but the relief of having made it."
                )
            ],
            resources: [
                MissionResource(
                    type: .tip,
                    name: "Campus health first",
                    detail: "University student health services are free or near-free, require no external insurance setup, and see students from exactly your situation daily. Check your university's website before looking for external providers.",
                    url: nil
                )
            ],
            win: MoodVariant(
                ready: "Medical base established. You're fully operational in {city}.",
                overwhelmed: "You made the scary call. The date is in the calendar. The dread is gone.",
                lonely: "You are actively ensuring your own future health, {name}. That is excellent work."
            ),
            pillar: .city,
            weekNumber: 4,
            tags: [.city, .health, .admin],
            duration: "30 mins",
            xpValue: 30
        )

        let m23 = Mission(
            title: "The maintenance reality check",
            briefing: MoodVariant(
                ready: "Something in your apartment is going to break. Let's figure out the protocol before water is leaking everywhere.",
                overwhelmed: "Dealing with landlords feels intimidating. We are just going to find out the 'how' today — who to call, how to report it, what you need to handle yourself. No actual calls required.",
                lonely: "When something breaks and you're alone, it can feel catastrophic. Knowing exactly who to call and what to do takes the fear out of it permanently."
            ),
            truth: MoodVariant(
                ready: "You are renting the space, which means you are also renting the maintenance. Use it.",
                overwhelmed: "You don't need to know how to fix a sink. You just need to know how to submit the ticket.",
                lonely: "Having a working apartment is the foundation of everything else. Maintaining it is how you stay in control of your space."
            ),
            objective: "Locate your building's maintenance protocol, build a basics kit, and log any current issues.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Find the portal or number",
                    howTo: "Check your lease, welcome letter, or building app for the exact phone number or portal used for maintenance requests. Write it down or save it as a contact.",
                    tip: "If there's an 'Emergency After Hours' number, save it in your phone right now. You will not be able to find it calmly during an actual plumbing emergency."
                ),
                MissionStep(
                    number: 2,
                    action: "The plunger rule",
                    howTo: "Go to your bathroom right now. Do you have a plunger? If not, order one today.",
                    tip: "You absolutely cannot wait until you need a plunger to buy a plunger. This is the one maintenance item you must handle yourself, immediately, before anything else in this mission."
                ),
                MissionStep(
                    number: 3,
                    action: "Build the basics kit",
                    howTo: "Add to your next shopping list: one spare lightbulb (matching the most common fitting in your apartment), a roll of duct tape, and a pack of batteries. Put them all in one place.",
                    tip: "Three items. They cover the three situations maintenance can't fix fast enough: a bulb that blows at 11 PM, a broken hinge at midnight, a dead smoke alarm at 2 AM. Buy them before you need them."
                ),
                MissionStep(
                    number: 4,
                    action: "The visual sweep",
                    howTo: "Walk through every room. Slow drain? Flickering light? Window that won't close properly? Write it all down and submit a ticket for anything that qualifies.",
                    tip: "Landlords expect things to break. Submitting a ticket doesn't make you a nuisance — it makes you a responsible tenant who protects the property."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Protocol locked in. Let the pipes do their worst.",
                overwhelmed: "You have a plan now. When things break, you just follow the steps.",
                lonely: "You are safeguarding your home, {name}."
            ),
            pillar: .adultMode,
            weekNumber: 2,
            tags: [.adultMode, .admin],
            duration: "15 mins",
            xpValue: 20
        )

        let m24 = Mission(
            title: "The zero-energy emergency dinner",
            briefing: MoodVariant(
                ready: "You will have days where cooking is impossible and delivery feels too expensive or too slow. This mission builds the fallback plan before you need it.",
                overwhelmed: "On your worst days, you'll be too tired to cook AND too guilty to order in. That specific trap is what this mission removes. We are buying a guilt-free emergency button.",
                lonely: "Feeding yourself when you have zero energy is one of the quietest acts of self-compassion available to you. Let's make sure that option is always there."
            ),
            truth: MoodVariant(
                ready: "A frozen pizza is a strategically brilliant backup plan.",
                overwhelmed: "Fed is best. Nutritional perfection is a luxury for days with high energy.",
                lonely: "Self-compassion isn't what you feel when things are going well. It's what you reach for at 9 PM when you're exhausted and alone and dinner hasn't happened yet."
            ),
            objective: "Purchase, store, and do one voluntary trial run of your zero-effort emergency meal.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Buy two emergency meals",
                    howTo: "Go to the store and get two of the same zero-prep meal — frozen pizza, dumplings, pre-made lasagna, anything that goes straight from freezer to heat. Buy two: one to trial voluntarily, one to keep stashed as the permanent backup.",
                    tip: "Do not buy something that requires chopping, multiple pans, or more than 10 minutes of active effort. Freezer to heat source — that's the only rule."
                ),
                MissionStep(
                    number: 2,
                    action: "The Plus One trick",
                    howTo: "Buy one easy addition that keeps well: a block of cheese, a tin of corn, a bag of frozen vegetables. Something that waits in the fridge or freezer until you need it.",
                    tip: "Adding frozen corn to a frozen pizza psychologically turns it from 'giving up' into 'a balanced meal.' That framing matters more than the actual nutrition."
                ),
                MissionStep(
                    number: 3,
                    action: "Stash one and forget it",
                    howTo: "Put one meal deep in the freezer. It stays there until the day you physically cannot cook or afford delivery.",
                    tip: "Knowing it's in the freezer will genuinely reduce your background anxiety. The comfort isn't in eating it — it's in knowing it's there."
                ),
                MissionStep(
                    number: 4,
                    action: "Do a voluntary trial run",
                    howTo: "This week, on any evening when you're tired but not in crisis, make the second meal voluntarily. Eat it without guilt. Enjoy it.",
                    tip: "The first time you eat emergency food during an actual emergency, it feels like rock bottom. The first time you eat it voluntarily, it just tastes like dinner. Remove the stigma now, while the stakes are low."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Backup plan secured, tested, and ready. You've outsmarted future-you.",
                overwhelmed: "You just bought yourself a night off for the next time you feel like this — and the one after that.",
                lonely: "You are making sure you are taken care of, {name}. That matters."
            ),
            pillar: .adultMode,
            weekNumber: 3,
            tags: [.adultMode, .health, .routine],
            duration: "30 mins",
            xpValue: 20
        )

        m23.prerequisiteMissionID = m22.id
        m24.prerequisiteMissionID = m23.id

        // Growth / City
        let m25 = Mission(
            title: "Exorcise your digital ghosts",
            briefing: MoodVariant(
                ready: "Your social feed is anchored in your past. It's time to curate it for your future in {city}.",
                overwhelmed: "Seeing people from home hanging out without you is causing unnecessary pain. Let's mute the noise.",
                lonely: "You feel lonely partly because you're watching old friends live their lives while you're building yours. We need to change the channel — not cut the cord."
            ),
            truth: MoodVariant(
                ready: "Your environment includes your digital environment. Protect it.",
                overwhelmed: "Muting someone isn't malicious. It's an act of self-preservation.",
                lonely: "You cannot inhabit your new life if you are constantly spectating your old one."
            ),
            objective: "Mute or unfollow accounts that trigger homesickness or FOMO, and reseed your feed with {city}.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Identify the ghosts",
                    howTo: "Open your most-used social app and scroll for 5 minutes. When you feel a tightening in your chest or a flash of 'I wish I was there' — note that account. Those are the ghosts.",
                    tip: "It's almost never coming from your closest friends. It's usually the peripheral ones — old classmates, acquaintances, someone you barely knew. The pain is rarely where you expect it."
                ),
                MissionStep(
                    number: 2,
                    action: "The ruthless mute",
                    howTo: "Mute their stories and posts. You don't have to unfollow — that can feel too permanent. Just remove them from your daily view.",
                    tip: "They will not be notified. You are simply changing the channel. The relationship is intact — you've just stopped watching a show that hurts you."
                ),
                MissionStep(
                    number: 3,
                    action: "Follow the new",
                    howTo: "Follow three local accounts in {city}: a local meme page, a neighbourhood guide, a coffee shop you've been to or want to go to. Then scroll for 2 minutes and notice how the feed has already started to shift.",
                    tip: "You're retraining the feed to show you where you are, not where you were. The algorithm will follow your lead — but only if you lead."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Your digital space now reflects your actual geography.",
                overwhelmed: "You just removed a massive source of daily friction. Breathe.",
                lonely: "You stopped looking backward, {name}. The view forward is better — and now your phone knows it too."
            ),
            pillar: .growth,
            weekNumber: 2,
            tags: [.growth, .mentalHealth],
            duration: "15 mins",
            xpValue: 25
        )

        let m26 = Mission(
            title: "Become a regular",
            briefing: MoodVariant(
                ready: "Anonymity in a city is cool until it isn't. Let's build a tiny bridge to the local community — one consistent order at a time.",
                overwhelmed: "You don't need to make friends with the barista. We are just going to establish familiarity. Familiarity is enough.",
                lonely: "The fastest cure for feeling invisible is having someone recognise your face and your order."
            ),
            truth: MoodVariant(
                ready: "Consistency creates community.",
                overwhelmed: "Familiarity is comforting to the nervous system. Predictable routine is safe.",
                lonely: "Being perceived in a positive, low-stakes way reminds you that you exist here."
            ),
            objective: "Visit the same coffee shop, bodega, or bakery three times in one week.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Choose the right spot",
                    howTo: "Pick a small, locally-owned place within walking distance that fits naturally into your existing routine — near home, between you and campus, or next to your third place. Check that the hours match when you're actually out.",
                    tip: "Avoid corporate chains — staff rotates too fast for them to remember you. A family-run café or neighbourhood bakery is the right scale."
                ),
                MissionStep(
                    number: 2,
                    action: "Decide your order before you go",
                    howTo: "Right now, before your first visit: choose what you're going to order and decide that it's your order. Write it down. Same item, same size, roughly the same time of day — every visit this week.",
                    tip: "Don't decide at the counter. That's a different kind of pressure. You are training their memory. 'Small iced oat latte at 9 AM' becomes your identity."
                ),
                MissionStep(
                    number: 3,
                    action: "The eye contact rule",
                    howTo: "Every visit: take out your headphones before you reach the counter. Make eye contact. Smile and say thank you when you receive your order. Phone stays in your pocket for the whole transaction.",
                    tip: "Your phone is a universal 'do not disturb' sign. Putting it away signals that this moment matters — and that you're the kind of customer worth remembering."
                ),
                MissionStep(
                    number: 4,
                    action: "Wait for the nod",
                    howTo: "By your third visit, watch for a shift — a slightly different smile, a 'the usual?' before you order, or a small nod of recognition that you've been here before. That's it. That's the whole signal.",
                    tip: "When it comes, you're a regular. That word means you are expected here. In a city where everything is still new, being expected somewhere is not a small thing."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "You are woven into the neighbourhood fabric now.",
                overwhelmed: "You created a safe, predictable social interaction. That's the foundation. Build on it.",
                lonely: "Somebody in {city} knows your face now, {name}. You aren't a ghost."
            ),
            pillar: .city,
            weekNumber: 2,
            tags: [.city, .routine, .exploration],
            duration: "3 days",
            xpValue: 35
        )

        let m27 = Mission(
            title: "The neighbourhood nod",
            briefing: MoodVariant(
                ready: "You walk past the same people every day and treat each other like furniture. It's time to acknowledge them.",
                overwhelmed: "Saying hello to a stranger feels terrifying. We are keeping it to a literal nod and one word. That's the entire mission.",
                lonely: "Living in a building full of strangers is the starting condition. The nod is the first crack in the invisible wall."
            ),
            truth: MoodVariant(
                ready: "Neighbours are the first line of defence if something goes wrong.",
                overwhelmed: "A simple 'hey' does not trap you in a conversation. It just establishes goodwill.",
                lonely: "Acknowledging others makes you feel seen in return."
            ),
            objective: "Initiate a low-stakes greeting with one neighbour or building staff member.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Create the opportunity",
                    howTo: "Don't wait for a random encounter. Walk out with the specific intention of checking your mailbox, taking out recycling, or going to the lobby and back. Morning (8–10 AM) and evening (6–8 PM) are when people are most likely to be in the hallways.",
                    tip: "You are manufacturing a natural crossing. Nobody will know. You'll pass someone, do the thing, and it'll be over in 4 seconds."
                ),
                MissionStep(
                    number: 2,
                    action: "Drop the shield",
                    howTo: "When you're 10 feet away from someone, look up from your phone. Do not look at the floor.",
                    tip: "Your phone is a universal 'do not disturb' signal. The moment you look up, you've already started the interaction."
                ),
                MissionStep(
                    number: 3,
                    action: "The execution",
                    howTo: "Make eye contact, give a slight smile or nod, and say 'Hey.' Then keep walking.",
                    tip: "That's it. You don't need to introduce yourself or make conversation. You are just establishing that you are a friendly local entity. The wall is cracked."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Goodwill established. You're part of the ecosystem.",
                overwhelmed: "You survived the interaction. It was painless. And it gets easier from here.",
                lonely: "You broke the silence, {name}."
            ),
            pillar: .city,
            weekNumber: 3,
            tags: [.city, .independence],
            duration: "5 mins",
            xpValue: 15
        )

        m26.prerequisiteMissionID = m25.id
        m27.prerequisiteMissionID = m26.id

        // Adult Mode
        let m28 = Mission(
            title: "The payday alignment",
            briefing: MoodVariant(
                ready: "Money hitting your account is a risk if you don't give it a destination. Let's build a payday routine that runs automatically.",
                overwhelmed: "Seeing a fresh paycheck can make you want to spend it immediately to relieve stress. That impulse is real — and we're going to build a system that moves before you can.",
                lonely: "Financial stability is the foundation of your independence. Every bit of money you direct deliberately is one more vote for the life you're building."
            ),
            truth: MoodVariant(
                ready: "Money without a plan will find a way to disappear.",
                overwhelmed: "You don't need a complex spreadsheet. You just need one rule.",
                lonely: "Paying future-you first is the highest form of self-care."
            ),
            objective: "Establish an automatic 5% transfer rule and a simple spending framework for the rest.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Do the math",
                    howTo: "Look at your average paycheck. Calculate 5% of it. That's the number you're going to move automatically before you touch the rest.",
                    tip: "Five percent is the starting point because it's small enough to feel easy and large enough to matter. It compounds. Start here."
                ),
                MissionStep(
                    number: 2,
                    action: "Set the automation",
                    howTo: "Log into your bank and set up an automatic recurring transfer of that 5% from your main account to savings, scheduled for the day after you usually get paid.",
                    tip: "If you have to do it manually every month, you will fail. Automate it. The system works without willpower."
                ),
                MissionStep(
                    number: 3,
                    action: "Name the account",
                    howTo: "Rename your savings account 'Emergency Shield' or 'Future {name}' — something with intention. Then hide it from your main dashboard view if your bank allows it.",
                    tip: "A savings account named 'savings' feels like money waiting to be spent. A savings account named 'Emergency Shield' feels like something you protect. The name changes your relationship to the money."
                ),
                MissionStep(
                    number: 4,
                    action: "Split the rest",
                    howTo: "For the remaining 95%, use a simple three-bucket rule: roughly half for fixed needs (rent, food, transport), a third for flexible spending (going out, clothes, extras), and the remainder topped up on savings or any debt. Adjust the ratios to your reality — this is a starting shape, not a law.",
                    tip: "You don't need a spreadsheet. You need a mental model. The three buckets prevent the 95% from quietly disappearing the same way the full amount would have without the automation."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Wealth building initiated. You are thinking long-term.",
                overwhelmed: "You made a smart decision while you had the energy. The system works for you now — even on the days you don't.",
                lonely: "You are securing your own future, {name}."
            ),
            pillar: .adultMode,
            weekNumber: 4,
            tags: [.adultMode, .money, .routine],
            duration: "20 mins",
            xpValue: 30
        )

        let m29 = Mission(
            title: "Make time physical",
            briefing: MoodVariant(
                ready: "Your phone calendar is a black box. If you want to master your time, you need to see it — physically, on your wall, all at once.",
                overwhelmed: "Time blindness is real. When days blur together, you lose the sense that you're moving forward — and that stasis-feeling is its own anxiety driver. Let's put the month on the wall so your brain can see it has a shape.",
                lonely: "When you have no plans, the days feel endlessly long. Seeing a visual shape of the week — with days you can cross off — helps."
            ),
            truth: MoodVariant(
                ready: "Physical calendars command attention in a way digital notifications do not.",
                overwhelmed: "Getting the schedule out of your brain and onto a wall stops the mental looping.",
                lonely: "Marking off the days proves that time is passing and you are moving forward."
            ),
            objective: "Acquire and set up a physical calendar or whiteboard in a highly visible spot.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Get the board",
                    howTo: "Buy a cheap monthly whiteboard or a paper wall calendar.",
                    tip: "Do not buy a planner that closes. If you can close it, you will ignore it. It must go on the wall."
                ),
                MissionStep(
                    number: 2,
                    action: "The anchor points",
                    howTo: "Hang it near your door or desk — somewhere you pass at least twice a day. Write only the unmovable anchors: classes, work, bills due, any fixed commitment.",
                    tip: "Keep it simple. Don't colour-code it yet. Just get the baseline data on the board."
                ),
                MissionStep(
                    number: 3,
                    action: "The daily cross-off",
                    howTo: "Cross off yesterday. Every morning from now on: cross off the previous day as the first or last thing you do.",
                    tip: "The physical act of crossing off a day provides a tiny dopamine hit of completion. The crossed-off days accumulate into evidence that you are getting through this."
                ),
                MissionStep(
                    number: 4,
                    action: "Add one thing to look forward to",
                    howTo: "Pick one upcoming date — a weekend, a holiday, anything — and write something positive on it in a different colour or with a star: a dinner plan, a film you want to see, even just 'sleep in.' Put it on the board now.",
                    tip: "A calendar that only tracks obligations is a calendar you'll start avoiding. One anchor of anticipation keeps you looking at it — and turns survival mode into a life with moments worth circling."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "You've externalized your brain. Your execution will improve instantly.",
                overwhelmed: "Look at the board. The whole month fits in a box. It's manageable.",
                lonely: "You have a visual record of your survival in {city}, {name}."
            ),
            pillar: .growth,
            weekNumber: 1,
            tags: [.growth, .routine, .admin],
            duration: "30 mins",
            xpValue: 25
        )

        let m30 = Mission(
            title: "Locate the green lung",
            briefing: MoodVariant(
                ready: "Concrete fatigue is a real psychological phenomenon. Let's find your nearest escape hatch.",
                overwhelmed: "The noise and grey of {city} can overstimulate your nervous system. You need to know where the trees are — and you need to have been there once before you need to be there.",
                lonely: "Nature is completely indifferent to your loneliness. Sometimes, that is exactly what you need to feel better."
            ),
            truth: MoodVariant(
                ready: "Access to green space is a tactical advantage for mental clarity.",
                overwhelmed: "Trees lower your heart rate. It is biological fact.",
                lonely: "Sitting under a tree reminds you that the world is much bigger than your apartment."
            ),
            objective: "Find the nearest public park or green space and spend 15 minutes there.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "The map scan",
                    howTo: "Open Maps. Find the closest green patch and plot a walking route. Then go today — if you genuinely can't today, put it in your calendar for tomorrow with a specific time.",
                    tip: "If the closest park is a 30-minute journey, find a nearer community garden or tree-lined street. Any green works. Distance is not the point."
                ),
                MissionStep(
                    number: 2,
                    action: "The grounding walk",
                    howTo: "Walk to the park. Leave your headphones in your pocket for the walk there.",
                    tip: "Listen to the difference in the acoustic environment when you enter the park. The city gets quieter. That shift is the signal that it's working."
                ),
                MissionStep(
                    number: 3,
                    action: "Sit and stare",
                    howTo: "Find a bench. Look at a tree or the sky. Don't meditate, don't read, don't scroll. If your mind won't slow down, try this: name 5 things you can see, 4 you can hear, 3 you can feel. Then go back to just looking.",
                    tip: "Your eyes spend all day focusing on screens two feet away. Let them focus on infinity. The rest is biological."
                ),
                MissionStep(
                    number: 4,
                    action: "Notice the before and after",
                    howTo: "When you stand up to leave, pause for 10 seconds. Notice: is the weight slightly different from when you arrived? Is the chest slightly less tight? The noise a little more distant?",
                    tip: "You just ran a small self-experiment. The data point is: it worked. Keep that data. Next time the city feels too heavy, you'll already know the remedy."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Escape route mapped. Use it when the city feels too heavy.",
                overwhelmed: "Your nervous system just got a reset. Remember this feeling — and remember where you found it.",
                lonely: "The earth is here to hold you, {name}."
            ),
            pillar: .city,
            weekNumber: 2,
            tags: [.city, .mentalHealth, .exploration],
            duration: "40 mins",
            xpValue: 30
        )

        m29.prerequisiteMissionID = m28.id
        m30.prerequisiteMissionID = m29.id

        // Growth
        let m31 = Mission(
            title: "The Bad Brain Day protocol",
            briefing: MoodVariant(
                ready: "Everyone has days where their brain just doesn't cooperate. Let's build a safety net before you need one.",
                overwhelmed: "When anxiety hits, even small decisions feel impossible. We're going to make those decisions right now, while you can — so that future-you doesn't have to make a single one.",
                lonely: "A bad brain day feels so much harder when you're going through it alone. Let's write an instruction manual from you to future-you — calm-you to struggling-you."
            ),
            truth: MoodVariant(
                ready: "Systems catch you when willpower fails.",
                overwhelmed: "You don't have to fight the feeling. You just need a gentle way to survive the day.",
                lonely: "You're allowed to have bad days. Preparing for them doesn't make you weak — it makes you wise."
            ),
            objective: "Write out a strict, 3-step 'minimum viable day' list for when depression or anxiety spikes.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Create the note",
                    howTo: "Open Notes and create a new one titled 'Bad Brain Day.' Write at the top: 'You are okay. This is temporary. Here's what to do next.'",
                    tip: "Pin this note so it's the first thing you see when you open Notes. When you're spiraling, you won't have the bandwidth to search for it."
                ),
                MissionStep(
                    number: 2,
                    action: "Define the absolute minimum",
                    howTo: "Write exactly 3 things that count as a 'successful' bad day. Example: 1. Drink a full glass of water. 2. Brush your teeth. 3. Eat your emergency freezer meal.",
                    tip: "The bar has to be embarrassingly low. If you think 'that's too easy,' lower it more. The whole point is to guarantee a win, not earn one."
                ),
                MissionStep(
                    number: 3,
                    action: "Write the permission slip",
                    howTo: "Add one final line at the bottom: 'If I checked these three boxes, today was a success. I am allowed to rest now. No guilt.'",
                    tip: "The guilt of a bad day is often worse than the day itself. This sentence is the antidote — and it works because you wrote it, not because someone told you to say it."
                ),
                MissionStep(
                    number: 4,
                    action: "Tell one person it exists",
                    howTo: "Text one person you trust — a friend, a parent, anyone — and say: 'Hey, I made a bad brain day plan for myself. If I seem off, you can remind me it exists.' That's all.",
                    tip: "A private system is fragile. When you're in the spiral, you'll forget the note is there. A human who knows can point you back. This step takes 30 seconds and adds a layer nothing else in this mission can provide."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "You just built a parachute, {name}. It's there whenever you need it.",
                overwhelmed: "When it gets dark, just open the note and follow the instructions. You already know what to do.",
                lonely: "You just gave yourself permission to be human, {name}. That's one of the most caring things you can do for yourself."
            ),
            pillar: .growth,
            weekNumber: 3,
            tags: [.growth, .mentalHealth],
            duration: "10 mins",
            xpValue: 25
        )

        let m32 = Mission(
            title: "The digital lockbox",
            briefing: MoodVariant(
                ready: "Lost passport, forgotten password, expired ID — they all cause the same instant panic. Let's build your backup system before you need it.",
                overwhelmed: "One lost card or forgotten password can spiral into hours of stress. We're going to spend 20 minutes making sure that never happens to you again.",
                lonely: "You don't have a parent's filing cabinet to raid anymore. You are your own administrator now — let's make sure you're a good one."
            ),
            truth: MoodVariant(
                ready: "The best backup plan is the one you built before you needed it.",
                overwhelmed: "Twenty minutes now will save you hours of genuine terror later. That's the whole trade.",
                lonely: "Taking care of your documents is taking care of yourself. You deserve to feel this organised."
            ),
            objective: "Digitise your essential life documents and back them up securely.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Gather the cards",
                    howTo: "Find your ID or passport, health insurance card, and any other essential document you'd panic without. Put them all on your desk right now.",
                    tip: "If you genuinely don't know where any of these are, finding them is the whole mission today. No judgment — just go find them."
                ),
                MissionStep(
                    number: 2,
                    action: "Scan to a secure folder",
                    howTo: "Use your phone's built-in scanner to photograph front and back of each document. iPhone: inside a Notes note, tap the camera icon → 'Scan Documents'. Android: open Google Drive → '+' → 'Scan'. Move the results to a locked or encrypted folder.",
                    tip: "Your camera roll isn't a backup plan — it's unsecured and tied to one device. A locked folder protected by Face ID or your PIN is the minimum acceptable security level."
                ),
                MissionStep(
                    number: 3,
                    action: "Check your Password Manager",
                    howTo: "Open your password manager: iPhone: Settings → Passwords. Android: Settings → Passwords & Accounts → Google Password Manager. Confirm your bank, email, and any lease or utility portals are saved there — not on a sticky note, not memorised.",
                    tip: "If you're reusing one password across multiple accounts, fix one now. Your password manager will generate and save a strong unique one in under 10 seconds."
                ),
                MissionStep(
                    number: 4,
                    action: "The cloud backup",
                    howTo: "Email yourself scans of your most critical documents — passport and insurance card at minimum — to a secure email address. Or upload them to an encrypted cloud folder (iCloud, Google Drive). Label clearly and leave it somewhere you can find it from any device.",
                    tip: "The lockbox only works if it survives losing your phone. A cloud copy means you can access your documents from any device, anywhere. If you lose your wallet and your phone on the same day, this step is the one that saves you."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "You're backed up, {name}. Lose your wallet tomorrow and you'll be fine.",
                overwhelmed: "That's a real weight off. You are officially prepared for the thing you were quietly dreading.",
                lonely: "You've got your own back now, {name}. That's not nothing — that's everything."
            ),
            pillar: .adultMode,
            weekNumber: 3,
            tags: [.adultMode, .admin],
            duration: "20 mins",
            xpValue: 30
        )

        let m33 = Mission(
            title: "Play the tourist",
            briefing: MoodVariant(
                ready: "You've been trying so hard to be a 'cool local.' Let's release that pressure for one afternoon and act like a tourist — completely unapologetically.",
                overwhelmed: "Taking yourself too seriously is exhausting. We're going to do something deliberately cheesy and completely low-stakes. You don't need to plan perfectly — just pick the most famous place in {city} and show up.",
                lonely: "Tourists don't feel lonely — they feel awe. And awe is contagious, even when you're solo. Let's borrow their perspective for a few hours."
            ),
            truth: MoodVariant(
                ready: "The famous landmarks are famous for a reason. You've just been too cool to notice.",
                overwhelmed: "Nobody cares if you look at a monument or take a selfie. Joy is better than looking cool. Always.",
                lonely: "Connecting with the history of {city} makes you realize you are part of a very long story — one that was here before you arrived and will continue long after you leave."
            ),
            objective: "Visit the most clichéd, famous tourist attraction in {city}.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Pick the cliché and check the details",
                    howTo: "Name the number one thing visitors come to {city} to see — the famous bridge, the big park, the waterfront, the historic district. Google it: check opening hours, whether it needs a ticket, and search 'sunset time {city} today' so you know exactly when golden hour hits. Then leave knowing where you're going and when.",
                    tip: "You know exactly what it is — it's the place you told yourself you'd 'never go because only tourists go there.' That's the one. Arriving with a plan is the difference between a mission and a wander that quietly fizzles."
                ),
                MissionStep(
                    number: 2,
                    action: "Go during golden hour",
                    howTo: "Head there 30 minutes before the sunset time you looked up. When you arrive, put the phone in your pocket for the first five minutes. Just look. The light does something different to every city at that hour — notice what it does to yours.",
                    tip: "Watch the other people looking at the city. Their excitement and wonder aren't embarrassing — they're a reminder that {city} is genuinely worth being excited about."
                ),
                MissionStep(
                    number: 3,
                    action: "Take the photo",
                    howTo: "Take an unapologetic, cheesy photo — the landmark, yourself in front of it, the skyline, all of it. Then send it to someone back home in Messages.",
                    tip: "They want to see where you live. Sending this photo is proof — to them and to you — that you actually live there now."
                ),
                MissionStep(
                    number: 4,
                    action: "Find one thing the guidebooks missed",
                    howTo: "Before you leave, put the phone away and spend 5 minutes looking for one detail that isn't on any postcard — a worn step, a plaque nobody reads, a weird architectural quirk, an angle the photos never capture. File it as yours.",
                    tip: "This is the moment you stop being a tourist. A tourist sees the famous thing. A local notices what the famous thing is sitting next to. Both are worth doing. You just did both."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "You finally saw the postcard version of your city, {name}. It looks good.",
                overwhelmed: "You left the apartment and had a genuinely good time. That is a huge victory.",
                lonely: "You belong in this city just as much as anyone else, {name}. You were never a visitor."
            ),
            pillar: .city,
            weekNumber: 4,
            tags: [.city, .exploration],
            duration: "2 hours",
            xpValue: 40
        )

        m32.prerequisiteMissionID = m31.id
        m33.prerequisiteMissionID = m32.id

        // Growth
        let m34 = Mission(
            title: "The proactive call home",
            briefing: MoodVariant(
                ready: "Calling home is great. But calling home when you aren't in crisis completely changes the dynamic — for you and for them.",
                overwhelmed: "You don't need to perform 'I'm fine' or have everything figured out. Just pick one thing that went okay this week and make the call. You're not calling for them — you're calling because reaching out is a skill you're building.",
                lonely: "We usually call home when we feel broken. Let's flip that. Call them today to share one thing that went right — and notice how different the call feels when you lead from strength."
            ),
            truth: MoodVariant(
                ready: "The adult version of your relationship with your family is something you have to build on purpose.",
                overwhelmed: "You control the narrative of this call. 'One good thing' is a complete, honest, and sufficient reason to dial.",
                lonely: "Connection is a two-way street. You can reach back without going backwards."
            ),
            objective: "Call a friend or family member back home and tell them about one good thing that happened this week.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Pick the anchor point",
                    howTo: "Before you dial, decide on one specific positive story from this week. 'I found a great coffee shop.' 'I cooked a real dinner.' 'I figured out the transit system.' One concrete thing, in one sentence.",
                    tip: "Having a concrete topic prevents the call from collapsing into silence and 'so... how are you.' You lead, they follow."
                ),
                MissionStep(
                    number: 2,
                    action: "Make it a walking call",
                    howTo: "Put your headphones in, step outside, and call while you walk a loop around your block.",
                    tip: "Walking while talking does two things: it burns off the nervous energy that makes these calls feel awkward, and the motion keeps the conversation from stalling. The best talks always happen on walks."
                ),
                MissionStep(
                    number: 3,
                    action: "Control the exit",
                    howTo: "Keep the call under 20 minutes. When you're ready to wrap, say: 'I just wanted to check in — I've got to run to the store. Love you!'",
                    tip: "Ending on a high note leaves both of you feeling warm, not drained. Short and genuine beats long and obligatory every single time."
                ),
                MissionStep(
                    number: 4,
                    action: "Book the next one",
                    howTo: "Before you hang up — or right after — say 'Let's do this again in a couple of weeks' and add one recurring reminder to your phone. One line: 'Call [name] — Sunday noon.'",
                    tip: "A one-off call is a nice gesture. A recurring call is a relationship. The new, adult version of this connection doesn't happen by accident — you have to schedule it into existence."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "You're maintaining your roots while growing new branches, {name}. That's what flourishing actually looks like.",
                overwhelmed: "You made the call and you led with something good. That's not small — that's the whole skill.",
                lonely: "You aren't cut off from your past, {name}. You just expanded your world. The old love and the new life can coexist."
            ),
            pillar: .growth,
            weekNumber: 4,
            tags: [.growth, .mentalHealth],
            duration: "20 mins",
            xpValue: 30
        )

        let m35 = Mission(
            title: "The host protocol",
            briefing: MoodVariant(
                ready: "You've proven you can survive on your own. Now it's time to make your place somewhere people actually want to be.",
                overwhelmed: "Having someone over can feel like a full judgment of your entire life. It isn't. We're going to fix the three specific things guests actually notice — and nothing else.",
                lonely: "The fastest cure for loneliness is an open door. Let's get yours ready — and then let's actually open it."
            ),
            truth: MoodVariant(
                ready: "A good host is just someone who thought about a guest's basic needs before they arrived.",
                overwhelmed: "They are not inspecting your baseboards. They are looking for hand soap and a place to sit. That is genuinely it.",
                lonely: "Preparing the space comes before the invite. Do this first, then ask someone over."
            ),
            objective: "Get your space guest-ready — then send the invite.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "The bathroom upgrade",
                    howTo: "Go buy a pump bottle of decent-smelling hand soap — not dish soap, not a bar — and a clean hand towel reserved only for guests. Set both out by the sink.",
                    tip: "This is the #1 thing guests notice. A pump bottle of nice soap says 'someone thoughtful lives here.' A dish soap bottle says 'someone hasn't gotten there yet.' One trip to the store fixes this permanently."
                ),
                MissionStep(
                    number: 2,
                    action: "The TP reserve",
                    howTo: "Check under the sink. Make sure there are at least two backup rolls stored visibly in the bathroom.",
                    tip: "A guest running out of toilet paper and having to ask is a social experience that belongs to no one. This is a two-minute fix with a permanent payoff."
                ),
                MissionStep(
                    number: 3,
                    action: "Clear the second seat",
                    howTo: "Make sure there is at least one place to sit in your space that is not your bed. Clear the laundry off the chair. Add a pillow if you have one. Then put something cold in the fridge — a bottle of water, a juice, anything you can offer.",
                    tip: "If a guest's only option is your bed, they'll leave early. A comfortable second seat is an unspoken invitation to stay a little longer. And 'want something to drink?' is the oldest hospitality move in history."
                ),
                MissionStep(
                    number: 4,
                    action: "Send the invite",
                    howTo: "Text one specific person right now — before you change your mind. 'Hey, want to come over this week? I've been meaning to have people over.' That is the whole message.",
                    tip: "The host protocol was never really about the soap or the chair. It was about having the confidence to say 'come over.' You have it now. Use it."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Your apartment is ready for company, {name}. The invite is already sent.",
                overwhelmed: "You handled the basics. Anyone who comes through your door will feel comfortable and welcome.",
                lonely: "Your door is open now, {name}. Literally and figuratively."
            ),
            pillar: .adultMode,
            weekNumber: 4,
            tags: [.adultMode, .routine],
            duration: "30 mins",
            xpValue: 25
        )

        let m36 = Mission(
            title: "The 'I live here' walk",
            briefing: MoodVariant(
                ready: "You've completed all 35 missions. Now it's time to go outside and feel what that actually means.",
                overwhelmed: "Look how far you've come. The things that paralyzed you in Week 1 are just Tuesday now. Let that land.",
                lonely: "You are not a visitor anymore. You are a resident of {city}. Let's go outside and prove it to yourself."
            ),
            truth: MoodVariant(
                ready: "Every small thing you did this month compounded into a completely different life. That's not an accident — that's you.",
                overwhelmed: "You survived 100% of the scary days.",
                lonely: "You built a life here. You did that. Nobody did it for you."
            ),
            objective: "Take a final reflection walk along your favourite route without your phone.",
            steps: [
                MissionStep(
                    number: 1,
                    action: "Leave the apartment",
                    howTo: "Take your keys. Leave your phone on the desk. Walk out the door.",
                    tip: "You know how to get back. You've known for a while now. You don't need the Maps app for this one."
                ),
                MissionStep(
                    number: 2,
                    action: "Walk your route",
                    howTo: "Go to the coffee shop you found in Week 1. The park you sat in when you needed air. The transit stop that confused you until it didn't. Walk them slowly. You're not going anywhere. You're already there.",
                    tip: "Notice how your body feels on these streets now. The low hum of panic from that first week is gone. This is what settled feels like."
                ),
                MissionStep(
                    number: 3,
                    action: "Acknowledge the victory",
                    howTo: "Stop at a corner — your corner. Say out loud, quietly or loudly: 'I live here.' Then turn around and walk home. Because you have one now.",
                    tip: "It sounds small. It isn't. Saying it out loud makes it real in a way that thinking it never quite does. Let the gravity of what you've done settle in. You fledged."
                )
            ],
            resources: [],
            win: MoodVariant(
                ready: "Congratulations, {name}. The city is yours.",
                overwhelmed: "You made it. You are safe. You are capable.",
                lonely: "You are home, {name}."
            ),
            pillar: .growth,
            weekNumber: 4,
            tags: [.growth, .exploration, .independence],
            duration: "30 mins",
            xpValue: 50
        )

        m35.prerequisiteMissionID = m34.id
        m36.prerequisiteMissionID = m35.id

        let allMissions = [
            m1, m2, m3, m4, m5, m6, m7, m8, m9,
            m10, m11, m12, m13, m14, m15, m16, m17, m18,
            m19, m20, m21, m22, m23, m24, m25, m26, m27,
            m28, m29, m30, m31, m32, m33, m34, m35, m36
        ]

        allMissions.forEach { MissionStore.restore($0) }

        return allMissions
    }()

    static func missions(forWeek week: Int, tags: [MissionTag] = []) -> [Mission] {
        let weekMissions = all.filter { $0.weekNumber == week }
        if tags.isEmpty { return weekMissions }
        return weekMissions.sorted { a, b in
            let aMatches = a.tags.filter { tags.contains($0) }.count
            let bMatches = b.tags.filter { tags.contains($0) }.count
            return aMatches > bMatches
        }
    }

    static func missions(forWeek week: Int, pillar: Pillar, tags: [MissionTag] = []) -> [Mission] {
        missions(forWeek: week, tags: tags).filter { $0.pillar == pillar }
    }

    static func mission(withID id: UUID) -> Mission? {
        all.first { $0.id == id }
    }

    /// Returns `true` when `mission`'s prerequisite has not yet been completed,
    /// meaning the mission should be rendered locked and non-navigable.
    static func isLocked(_ mission: Mission) -> Bool {
        guard let prereqID = mission.prerequisiteMissionID else { return false }
        return !(MissionData.mission(withID: prereqID)?.isComplete ?? false)
    }
}
