# LanguageTracker 🌍

A beautiful, feature-rich iOS app for polyglots to track their language learning journey. Built with SwiftUI and SwiftData.

## ✨ Features

### 🎯 Dual Timer System
- **Focus Timer**: Pomodoro-style timer with optional app blocking to minimize distractions
- **Activity Logger**: Flexible start/stop timer for tracking study sessions on-the-go

### 📚 Multi-Language Support
- Track multiple languages simultaneously
- Each language gets its own color theme and mascot
- Quick switching between languages
- Comprehensive statistics per language

### 🎓 Four Skill Tracking
Track your progress across all language skills:
- 🎧 **Listening**: Audio content, podcasts, music
- 🗣️ **Speaking**: Conversation practice, pronunciation
- 📖 **Reading**: Books, articles, subtitles
- ✍️ **Writing**: Journaling, essays, messages

### 🎯 Goal Setting
- Create multiple goals per language
- Set target hours and deadlines
- Track progress with visual indicators
- Celebrate milestone achievements

### 📝 Session Journaling
- Add notes and reflections after each study session
- Track your mood and energy levels
- Tag sessions with custom labels
- Review your learning journey

### 🎭 Korean Character Mascots
Cute companions that make learning fun:
- **한 (Han)**: The enthusiastic main mascot
- **글 (Geul)**: Reading/writing specialist with glasses
- **말 (Mal)**: Speaking-focused character with a mic

Each mascot:
- Shows different emotions based on your progress
- Celebrates your achievements
- Provides encouragement and motivation
- Changes expressions during different activities

### 📊 Beautiful Visualizations
- Progress heatmaps (GitHub-style)
- Skill distribution charts
- Weekly/monthly statistics
- Language comparison views
- Streak tracking with flame badges

### 📱 Shareable Progress Cards
- Instagram-ready progress cards
- Show off your study stats
- Beautiful gradient designs with your mascot
- Weekly, monthly, and all-time views

## 🏗️ Technical Stack

- **Framework**: SwiftUI (iOS 17+)
- **Persistence**: SwiftData
- **Architecture**: MVVM
- **UI Components**: Native SwiftUI components
- **Charts**: Swift Charts framework

## 📁 Project Structure

```
LanguageTracker/
├── LanguageTrackerApp.swift          # App entry point
├── Models/
│   ├── Language.swift                # Language model with stats
│   ├── StudySession.swift            # Session tracking
│   ├── Goal.swift                    # Goal management
│   └── JournalEntry.swift            # Session journals
├── ViewModels/
│   └── TimerViewModel.swift          # Timer state management
├── Views/
│   ├── ContentView.swift             # Main tab view
│   ├── Timer/
│   │   ├── FocusTimerView.swift     # Pomodoro timer
│   │   └── ActivityLoggerView.swift # Activity tracking
│   ├── Languages/
│   │   ├── LanguageListView.swift   # Dashboard
│   │   ├── LanguageDetailView.swift # Language details
│   │   └── AddLanguageView.swift    # Add new language
│   ├── Goals/
│   │   └── AddGoalView.swift        # Goal creation
│   ├── Journal/
│   │   └── JournalEntryView.swift   # Session notes
│   ├── Stats/
│   │   └── StatsView.swift          # Analytics dashboard
│   ├── Mascot/
│   │   ├── MascotView.swift         # Character components
│   │   └── MascotCelebrationView.swift # Achievements
│   └── Components/
│       └── ShareCardView.swift      # Social sharing
```

## 🎨 Design Philosophy

### Color System
Each language gets a unique accent color that appears throughout the app:
- Red (#FF6B6B) - Passionate learner
- Orange (#FF9F43) - Energetic practice
- Yellow (#FFC048) - Bright progress
- Green (#54A259) - Growing fluency
- Blue (#5C7CFA) - Calm study
- Purple (#9775FA) - Creative expression
- Pink (#E91E63) - Joyful learning

### Mascot Emotions
Characters react to your activity:
- **Happy**: Regular study sessions
- **Excited**: Starting a new session
- **Celebrating**: Achievements and milestones
- **Encouraging**: When you need motivation
- **Sleeping**: No recent activity
- **Studying**: Active focus mode
- **Thinking**: Reviewing stats

## 🚀 Getting Started

### Requirements
- Xcode 15.0+
- iOS 17.0+
- Swift 5.9+

### Installation
1. Clone the repository
2. Open `LanguageTracker.xcodeproj` in Xcode
3. Build and run on your device or simulator

### First Steps
1. Add your first language
2. Choose a mascot and color theme
3. Start a study session using the Focus Timer or Activity Logger
4. Set your first goal
5. Add journal entries to track your thoughts

## ✅ Enhanced Features (v1.5)

The following advanced features have been fully implemented:

- [x] **Home Screen Widgets**: 3 sizes showing daily progress, streaks, and stats
- [x] **Achievement System**: 25+ achievements across 5 categories with unlock animations
- [x] **Smart Notifications**: Daily reminders, streak warnings, goal milestones
- [x] **Calendar Heatmap**: GitHub-style visualization of your study activity
- [x] **Data Export**: Export to CSV, PDF, or JSON formats
- [x] **Onboarding Flow**: Beautiful welcome experience for new users
- [x] **Comprehensive Settings**: Full control over app preferences
- [x] **App Blocking**: Focus mode with Screen Time API integration (iOS 16+)
- [x] **iCloud Sync**: Configure cloud synchronization across devices

See [ENHANCEMENTS.md](ENHANCEMENTS.md) for detailed documentation of all new features.

## 🎯 Future Roadmap (v2.0)

- [ ] **Apple Watch**: Quick session logging from your wrist
- [ ] **Vocabulary Tracking**: Built-in flashcard system
- [ ] **Social Features**: Connect with fellow learners (optional)
- [ ] **Dark Mode Mascots**: Special night-time character variants
- [ ] **Audio Recording**: Practice speaking and listen back
- [ ] **Calendar Integration**: Block out study time
- [ ] **Siri Shortcuts**: Voice commands to start sessions
- [ ] **Multiple Mascot Outfits**: Seasonal and K-pop inspired looks

### Premium Features (Potential)
- Advanced analytics and insights
- Unlimited languages (free tier: 3 languages)
- Custom color themes
- Priority mascot costume updates
- Ad-free experience

## 🎭 Why This App Will Go Viral

### 1. **Cute Factor**
The Korean character mascots are adorable and unique. Language learners love sharing progress with cute visuals.

### 2. **Shareable Content**
Beautiful progress cards designed for Instagram, Twitter, and TikTok. Each share is free marketing.

### 3. **Gamification**
Streaks, achievements, and visible progress keep users engaged and coming back daily.

### 4. **Polyglot Community**
Language learners are highly active on social media and love sharing their methods and progress.

### 5. **Aesthetic Design**
Clean, modern UI with thoughtful colors and animations. Users will want to show it off.

### 6. **Practical Value**
Unlike many "viral" apps, this solves a real problem for serious language learners.

## 🤝 Contributing

This is a personal project, but ideas and feedback are welcome! Open an issue to discuss potential features.

## 📄 License

Copyright © 2024. All rights reserved.

## 🙏 Acknowledgments

- Korean language learners worldwide for inspiration
- The polyglot community for methodology insights
- SwiftUI community for amazing tutorials and examples

---

**Start your language learning journey today! 🚀**

*Made with ❤️ for language enthusiasts everywhere*
