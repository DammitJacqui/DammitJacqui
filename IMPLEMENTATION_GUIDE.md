# Implementation Guide

This guide helps you understand the codebase and continue development.

## 🏗️ Architecture Overview

### MVVM Pattern
- **Models**: SwiftData models for persistence
- **Views**: SwiftUI views for UI
- **ViewModels**: Observable objects for business logic

### Data Flow
```
User Action → View → ViewModel → Model → SwiftData → Persistence
                ↑                                         ↓
                └─────────── Update ←──────────────────────┘
```

## 📦 Key Components

### Models Layer

#### Language.swift
The central model representing a language being studied.

**Key Properties**:
- `name`: English name
- `nativeName`: Native script name
- `colorHex`: Accent color
- `mascotStyle`: Character type ("han", "geul", "mal")
- `sessions`: Relationship to study sessions
- `goals`: Relationship to goals

**Computed Properties**:
- `totalHours`: Sum of all session durations
- `hoursThisWeek`: Sessions from last 7 days
- `currentStreak`: Consecutive days with activity
- `hoursForSkill(_:)`: Hours for specific skill type

#### StudySession.swift
Represents a single study session.

**Key Properties**:
- `startTime`: When session began
- `endTime`: When session ended
- `duration`: Total time in hours
- `skillType`: Which skill was practiced
- `sessionType`: Focus timer or activity logger
- `isActive`: Currently running or not
- `language`: Parent language
- `journal`: Optional journal entry

**Methods**:
- `end()`: Completes the session and calculates duration

#### Goal.swift
Represents a learning goal.

**Key Properties**:
- `title`: Goal name
- `targetHours`: Hours to achieve
- `currentHours`: Progress so far
- `deadline`: Optional due date
- `skillType`: Optional skill focus
- `isCompleted`: Achievement status

**Computed Properties**:
- `progress`: 0.0 to 1.0
- `progressPercentage`: 0 to 100
- `isOverdue`: Past deadline check
- `daysRemaining`: Days until deadline

#### JournalEntry.swift
Notes and reflections for a session.

**Key Properties**:
- `content`: Free text notes
- `mood`: Emotion rating
- `tags`: Array of string labels
- `session`: Parent session

### ViewModels Layer

#### TimerViewModel.swift
Manages timer state for both timer types.

**State Properties**:
- `isRunning`: Timer active
- `isPaused`: Timer paused
- `elapsedSeconds`: Current duration
- `focusDuration`: Target time for focus mode
- `shouldBlockApps`: App blocking enabled

**Methods**:
- `startFocusTimer(duration:blockApps:)`: Begin focus session
- `startActivityLogger()`: Begin flexible session
- `pauseTimer()`: Pause current timer
- `resumeTimer()`: Resume paused timer
- `stopTimer()`: End and return elapsed seconds

**Computed Properties**:
- `formattedTime`: "HH:MM:SS" or "MM:SS"
- `progressPercentage`: For circular progress indicator

### Views Layer

#### Timer Views

**FocusTimerView.swift**
- Pomodoro-style timer interface
- Duration selection picker
- Skill type picker
- App blocking toggle
- Circular progress indicator
- Start/pause/stop controls

**ActivityLoggerView.swift**
- Simple start/stop interface
- Real-time elapsed display
- Skill selection grid
- Automatic journal prompt on completion

#### Language Views

**LanguageListView.swift**
- Dashboard showing all languages
- Overall statistics card
- Language cards with quick stats
- Add language button
- Empty state for new users

**LanguageDetailView.swift**
- Three-tab interface (Overview, Goals, History)
- Detailed statistics
- Skill breakdown visualization
- Goal management
- Session history

**AddLanguageView.swift**
- Form-based language creation
- Color picker grid
- Mascot selection
- Tips and guidance

#### Goal Views

**AddGoalView.swift**
- Goal creation form
- Target hours stepper
- Optional deadline picker
- Optional skill focus
- Examples for inspiration

#### Journal Views

**JournalEntryView.swift**
- Session summary display
- Mood selection grid
- Text editor for notes
- Tag input field
- Skip or save options

#### Stats Views

**StatsView.swift**
- Overall progress cards
- Language comparison chart
- Recent activity list
- Multi-language analytics

#### Mascot Views

**MascotView.swift**
- Character rendering based on style
- Emotion-based expressions
- Size variants (small, medium, large)
- Speech bubble messages

**MascotCelebrationView.swift**
- Full-screen achievement animation
- Confetti effects
- Achievement details
- Mascot celebration

#### Component Views

**ShareCardView.swift**
- Social media ready cards
- Gradient backgrounds
- Statistics display
- Mascot integration

## 🔧 Implementation Details

### SwiftData Integration

**Setup** (LanguageTrackerApp.swift):
```swift
let schema = Schema([
    Language.self,
    StudySession.self,
    Goal.self,
    JournalEntry.self
])
let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
let container = try ModelContainer(for: schema, configurations: [modelConfiguration])
```

**Querying in Views**:
```swift
@Query(sort: \Language.createdAt) private var languages: [Language]
```

**Modifying Data**:
```swift
@Environment(\.modelContext) private var modelContext

// Insert
modelContext.insert(newLanguage)

// Delete
modelContext.delete(language)

// Save
try? modelContext.save()
```

### Timer Implementation

The timer uses Foundation's `Timer.scheduledTimer`:
```swift
timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
    self?.elapsedSeconds += 1
}
```

**Important**:
- Timer must be invalidated when stopped
- Use `[weak self]` to prevent retain cycles
- Store reference to cancel later

### Color System

Custom `Color(hex:)` initializer in `Language.swift`:
```swift
Color(hex: "#FF6B6B")
```

Supports both 6-digit (RGB) and 8-digit (ARGB) hex codes.

### Relationships

SwiftData handles relationships automatically:

**One-to-Many**:
```swift
// In Language.swift
@Relationship(deleteRule: .cascade) var sessions: [StudySession]?

// In StudySession.swift
var language: Language?
```

**Delete Rules**:
- `.cascade`: Delete children when parent deleted
- `.nullify`: Set relationship to nil
- `.deny`: Prevent deletion if children exist

## 🎨 Styling Conventions

### Spacing
- Section padding: 16-24pt
- Card padding: 16pt
- Element spacing: 8-12pt
- Section spacing: 24-32pt

### Typography
- Large title: `.largeTitle` + `.bold`
- Headers: `.headline` or `.title2`
- Body: `.body` or `.subheadline`
- Captions: `.caption` + `.secondary` color

### Colors
- Use semantic colors: `.primary`, `.secondary`
- Accent colors from Language model
- Skill colors from SkillType enum
- System backgrounds: `Color(.systemGray6)`

### Corner Radius
- Cards: 12-16pt
- Buttons: 8-12pt
- Small elements: 6-8pt

## 🔄 State Management

### View State
Use `@State` for view-local state:
```swift
@State private var showingSheet = false
@State private var selectedSkill: SkillType = .reading
```

### Shared State
Use `@Observable` for shared ViewModels:
```swift
@Observable
class TimerViewModel {
    var isRunning: Bool = false
}

// In view
@State private var timerViewModel = TimerViewModel()
```

### Environment
Use `@Environment` for context:
```swift
@Environment(\.modelContext) private var modelContext
@Environment(\.dismiss) private var dismiss
```

## 🚧 TODO: Features to Implement

### High Priority

1. **Goal Progress Update Logic**
   - Currently goals don't auto-update with new sessions
   - Need to calculate `currentHours` from sessions
   - Location: `Goal.swift` or session completion handler

2. **App Blocking Integration**
   - Requires Family Controls framework
   - Need user permission
   - iOS 15+ only
   - Location: `TimerViewModel.swift`

3. **Session-Goal Linking**
   - Link completed sessions to active goals
   - Update goal progress automatically
   - Handle skill-specific goals

### Medium Priority

4. **Calendar Heatmap**
   - GitHub-style contribution graph
   - Show daily activity
   - Color intensity by hours

5. **Widgets**
   - Today's progress widget
   - Current streak widget
   - Quick timer start widget

6. **iCloud Sync**
   - Enable CloudKit
   - Handle sync conflicts
   - Offline support

7. **Notifications**
   - Study reminders
   - Streak warnings
   - Goal deadlines

### Low Priority

8. **Achievement System**
   - Define achievement criteria
   - Badge designs
   - Unlock animations

9. **Export/Import**
   - CSV export
   - PDF reports
   - Data backup

10. **Advanced Analytics**
    - Study time patterns
    - Productivity scores
    - Recommendations

## 🐛 Known Issues

1. **Timer Background Accuracy**
   - iOS may suspend app in background
   - Timer might drift for long sessions
   - Solution: Use `Date` comparison instead of counter

2. **Large Data Performance**
   - Fetching all sessions for stats
   - Could be slow with 1000+ sessions
   - Solution: Add fetch limits and pagination

3. **Color Picker**
   - Fixed set of colors
   - No custom colors yet
   - Enhancement: Add color picker

## 🧪 Testing Strategy

### Unit Tests
- Model logic (streaks, progress calculations)
- ViewModel state changes
- Computed properties

### UI Tests
- Timer functionality
- Navigation flow
- Data entry forms

### Manual Testing Checklist
- [ ] Create language
- [ ] Start/stop focus timer
- [ ] Start/stop activity logger
- [ ] Create goal with deadline
- [ ] Add journal entry
- [ ] Check streak calculation
- [ ] View statistics
- [ ] Delete language (cascade check)

## 📱 Device Testing

Test on:
- iPhone SE (small screen)
- iPhone 15 Pro (standard)
- iPhone 15 Pro Max (large)
- iPad (if supporting)

## 🎯 Performance Tips

1. **Lazy Loading**
   - Use `LazyVStack`/`LazyVGrid` for long lists
   - Already implemented in language list

2. **Query Optimization**
   - Add fetch limits
   - Use predicates for filtering
   - Sort in database, not in view

3. **Animation Performance**
   - Use `.animation(_:value:)` not `.animation(_:)`
   - Minimize view updates during animations

4. **Image Optimization**
   - SF Symbols are vector (perfect)
   - If adding photos: compress and cache

## 📚 Resources

### SwiftUI
- [Apple SwiftUI Tutorials](https://developer.apple.com/tutorials/swiftui)
- [SwiftUI Lab](https://swiftui-lab.com)

### SwiftData
- [Apple SwiftData Documentation](https://developer.apple.com/documentation/swiftdata)
- [WWDC 2023: SwiftData](https://developer.apple.com/videos/play/wwdc2023/10187/)

### Design
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [SF Symbols](https://developer.apple.com/sf-symbols/)

## 🤝 Contributing Guidelines

1. **Code Style**
   - Follow Swift naming conventions
   - Use meaningful variable names
   - Comment complex logic
   - Group related code with `// MARK:`

2. **Commits**
   - Clear, descriptive messages
   - One feature per commit
   - Reference issues if applicable

3. **Pull Requests**
   - Describe changes
   - Include screenshots for UI changes
   - Test on device

## 🎓 Learning Path

**New to SwiftUI?**
1. Start with Apple's tutorials
2. Understand `@State` and `@Binding`
3. Learn navigation patterns
4. Study SwiftData basics

**Ready to Contribute?**
1. Pick a TODO item
2. Create a feature branch
3. Implement and test
4. Submit PR

---

Happy coding! 🚀
