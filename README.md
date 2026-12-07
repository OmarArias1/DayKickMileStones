# DayKick

CPSC 411 Final Project. A daily habit tracker for iOS built with SwiftUI.

## Team
- Omar Arias
- Kevin Lim

## Application Description
Daykick is a daily habit-tracking app that helps people build consistent routines, especially in the morning. Users create daily habits such as "drink water" or "read for 20 minutes," check them off each day, and watch their streaks grow. Each habit keeps its own current and longest streak, so users can see how consistent they've been and stay motivated not to break the chain. Daykick is for students and anyone who wants a simple way to build better habits and start the day organized. Later milestones add saved data, a History screen, reminders, notifications and AI-assisted habit and reminder creation.

### Screens/Views List
1. **MainTabView**: Main entry point that controls three tabs: Home, Histroy, and Reminder.
2. **EditHabitView**: Details for one habit with an optional description, current and longest streak, and switches to toggle is part of morning routine and completed.
3. **HistoryView**: History Details for all habits, you can find badges and current streaks here as well.
4. **HomeView**: Shows today's progress (habits completed, best current streak) and buttons to view all habits or add a new one.
5. **HabitListView**: View all of your created habits here
6. **NewHabitView**: A view to create a Habit.
7. **RemindersView**: Placeholder for the Reminders screen 

### Screen Navigation Diagram
```
             +-----------------------------------------+
             |              MainTabView                |
             |      Home  ·  History  ·  Reminders     |
             +-----------------------------------------+
                  |               |               |
                  v               v               v
           +------------+  +-------------+  +---------------+
           |  HomeView  |  | HistoryView |  | RemindersView |
           +------------+  +-------------+  +---------------+
             |        |
             |        +------------------+
             v                           v
      +---------------+          +--------------+
      | HabitListView |          | NewHabitView |
      +---------------+          +--------------+
             |
             v
      +---------------+
      | EditHabitView |
      +---------------+
```

### Screenshots
Taken in the iPhone 18 Pro simulator.

| Home | Habit List | Habit Detail |
|:---:|:---:|:---:|
| <img src="Screenshots/Home.png" width="220" alt="Home screen"> | <img src="Screenshots/My Habits.png" width="220" alt="Habit List screen"> | <img src="Screenshots/HabitDetail.png" width="220" alt="Habit Detail screen"> |

| Add/Edit Habit | History | Reminders |
|:---:|:---:|:---:|
| <img src="Screenshots/Edit:New Habit.png" width="220" alt="Add Habit screen"> | <img src="Screenshots/History.png" width="220" alt="History Screen"> | <img src="Screenshots/Reminders.png" width="220" alt="Reminders Screen"> |

## Project Structure
```
Daykick_swiftUI/
├── Daykick_swiftUIApp.swift    App entry point & SwiftData ModelContainer setup
├── Models/
│   └── Habit.swift             SwiftData @Model class + dummy sample data
├── Views/
│   ├── MainTabView.swift       Root TabView (Home / History / Reminders)
│   ├── HomeView.swift          Today's progress + navigation to list and new habit
│   ├── HabitListView.swift     Displays all saved habits
│   ├── NewHabitView.swift      Create a new habit
│   ├── EditHabitView.swift     Habit details, streaks, and status toggles
│   ├── HistoryView.swift       All-time stats, badges, and current streaks
│   └── RemindersView.swift     Placeholder for reminders
├── Assets.xcassets             App icons and color/image assets
└── Info.plist                  App configuration
```

