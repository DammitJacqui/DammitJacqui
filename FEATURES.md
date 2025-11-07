# LanguageTracker - Detailed Feature Specification

## 🎯 Core Features

### 1. Dual Timer System

#### Focus Timer (Pomodoro-Style)
- **Default Settings**: 25 minutes work, 5 minutes break
- **Customizable Durations**: 15, 25, 45, or 60 minutes
- **Optional App Blocking**: Toggle to restrict access to other apps (requires Screen Time API integration)
- **Visual Feedback**: Circular progress indicator
- **Audio/Haptic Alerts**: Customizable completion notifications
- **Pause/Resume**: Flexible control during sessions
- **Break Tracking**: Automatic break timer after work sessions

**User Flow**:
1. Select language
2. Choose skill type (listening, speaking, reading, writing)
3. Set timer duration
4. Enable/disable app blocking
5. Start timer
6. Receive notification on completion
7. Option to add journal entry

#### Activity Logger (Flexible Timer)
- **Simple Start/Stop**: No preset duration
- **Running Counter**: Real-time display of elapsed time
- **Background Tracking**: Continue tracking even when app is backgrounded
- **Quick Logging**: Minimal friction to start tracking
- **Pause Capability**: Pause and resume as needed

**User Flow**:
1. Select language
2. Choose skill type
3. Tap start
4. Study freely
5. Tap stop when done
6. Add journal entry (optional)

### 2. Language Management

#### Adding Languages
- **Language Name**: English name (e.g., "Korean")
- **Native Name**: Optional native script (e.g., "한국어")
- **Color Theme**: Choose from 7 predefined colors
- **Mascot Selection**: Choose character companion
- **Weekly Goal**: Optional target hours per week

#### Language Dashboard
- **Quick Stats**: Total hours, weekly hours, current streak
- **Skill Breakdown**: Visual representation of time per skill
- **Recent Sessions**: List of last 10 sessions
- **Active Goals**: Progress bars for each goal
- **Edit/Delete**: Manage language settings

### 3. Skill Categories

All activities are categorized into four skills:

#### 🎧 Listening
- Podcasts
- Music
- Audio lessons
- Movies/TV with audio focus
- Conversation listening

#### 🗣️ Speaking
- Conversation practice
- Pronunciation drills
- Speaking exercises
- Language exchange
- Shadowing practice

#### 📖 Reading
- Books
- Articles
- News
- Subtitles
- Textbooks

#### ✍️ Writing
- Journaling in target language
- Essays
- Text messages
- Social media posts
- Translation exercises

### 4. Goal System

#### Goal Types
- **Total Hours Goal**: Reach X hours overall
- **Skill-Specific Goal**: Focus on one skill
- **Time-Bound Goal**: Complete by deadline
- **Weekly Target**: Recurring weekly goal

#### Goal Properties
- **Title**: Custom name (e.g., "Master Korean Listening")
- **Description**: Optional details
- **Target Hours**: Numeric goal
- **Deadline**: Optional date
- **Skill Focus**: Optional specific skill
- **Progress Tracking**: Automatic based on sessions
- **Completion Status**: Auto-complete at 100%

#### Goal Features
- **Multiple Goals**: No limit on active goals
- **Visual Progress**: Progress bars with percentage
- **Deadline Warnings**: Red flag for overdue goals
- **Celebration**: Mascot animation on completion
- **History**: Archive of completed goals

### 5. Session Journaling

After each session, users can add:

#### Journal Entry Components
- **Mood Rating**: 5 emoji-based moods
  - Great 🎉: Feeling accomplished
  - Good 😊: Productive session
  - Neutral 😐: Average practice
  - Challenging 🤔: Difficult but learning
  - Frustrated 😤: Struggled today

- **Text Notes**: Free-form reflection
  - What did you learn?
  - What was challenging?
  - What will you focus on next?

- **Tags**: Comma-separated labels
  - grammar
  - vocabulary
  - conversation
  - pronunciation
  - Custom tags

#### Journal Features
- **Optional**: Can skip journal entry
- **Auto-Save**: No data loss
- **Searchable**: Find entries by tag or text
- **Calendar View**: See entries by date
- **Mood Trends**: Analytics on mood patterns

### 6. Mascot System

#### Character Designs

**한 (Han)** - Main Mascot
- **Appearance**: Blue-purple gradient, friendly Korean character
- **Personality**: Enthusiastic, motivating
- **Best For**: All-around learners
- **Special Trait**: Most expressive emotions

**글 (Geul)** - Reading/Writing Specialist
- **Appearance**: Green-teal gradient, wears reading glasses
- **Personality**: Studious, thoughtful
- **Best For**: Readers and writers
- **Special Trait**: Book accessory

**말 (Mal)** - Speaking Specialist
- **Appearance**: Orange-pink gradient, has microphone
- **Personality**: Outgoing, talkative
- **Best For**: Conversation enthusiasts
- **Special Trait**: Microphone accessory

#### Mascot Emotions & Contexts

| Emotion | When It Appears | Visual Changes |
|---------|----------------|----------------|
| Happy | Regular study sessions | Smiling face, content |
| Excited | Starting new session | Wide eyes, energy |
| Celebrating | Achievements, milestones | Confetti, stars |
| Encouraging | Missed days, low progress | Supportive expression |
| Sleeping | No activity for days | Closed eyes, Zzz |
| Studying | Active timer running | Focused face, accessories |
| Thinking | Viewing stats | Contemplative look |

#### Mascot Interactions
- **Welcome Messages**: Different greetings based on time of day
- **Milestone Celebrations**: Full-screen animations
- **Gentle Reminders**: Soft nudges when inactive
- **Progress Commentary**: Contextual messages

### 7. Statistics & Analytics

#### Dashboard Views

**Overview Tab**
- Total hours across all languages
- Total sessions count
- Best current streak
- Languages being studied

**Language Comparison**
- Horizontal bar chart
- Hours per language
- Color-coded by language theme

**Recent Activity**
- Last 10 sessions
- Skill icons
- Duration and timestamp
- Language name

**Skill Distribution (Per Language)**
- Four-part breakdown
- Visual progress bars
- Hours and percentage per skill
- Color-coded by skill type

**Streak Tracking**
- Current streak counter
- Flame emoji badge
- Best streak record
- Calendar heatmap (planned)

#### Data Insights
- **Weekly Summary**: Hours studied this week vs. goal
- **Most Active Skill**: Which skill you practice most
- **Study Patterns**: Best study times (planned)
- **Progress Velocity**: Hours per week trend (planned)

### 8. Shareable Content

#### Progress Cards
Beautiful, Instagram-ready cards featuring:
- Language name (native + English)
- Timeframe (week/month/all-time)
- Total hours in large text
- Skill breakdown
- Current streak
- Mascot character
- Gradient background in language color

#### Export Options (Planned)
- Save to camera roll
- Share to social media
- Story-sized format (1080x1920)
- Post-sized format (1080x1080)
- Custom text overlay

## 🎨 UI/UX Details

### Design Language
- **Typography**: SF Pro (system font)
- **Corner Radius**: 12-16px for cards, 8px for buttons
- **Shadows**: Subtle, iOS-style depth
- **Animations**: Spring physics for natural feel
- **Haptics**: Feedback on important actions

### Color Palette
- Primary action: Blue (#5C7CFA)
- Success: Green (#54A259)
- Warning: Orange (#FF9F43)
- Error: Red (#FF6B6B)
- Listening: Purple (#9775FA)
- Speaking: Orange (#FF9F43)
- Reading: Blue (#5C7CFA)
- Writing: Green (#54A259)

### Accessibility
- Dynamic Type support
- VoiceOver labels
- High contrast mode
- Reduced motion option
- Color-blind friendly schemes

## 🔔 Notifications (Planned)

### Types
- **Timer Complete**: Focus timer finished
- **Study Reminder**: Daily study prompt
- **Streak Alert**: Don't break your streak!
- **Goal Progress**: 50%, 75%, 90% milestones
- **Achievement Unlocked**: New badges earned

## 💾 Data Management

### SwiftData Models
- Automatic persistence
- Relationship management
- Query optimization
- Migration support

### iCloud Sync (Planned)
- Seamless cross-device sync
- Conflict resolution
- Offline-first approach

## 🚀 Performance Targets

- **Launch Time**: < 1 second
- **Timer Accuracy**: ± 1 second per hour
- **Data Load**: < 100ms for dashboard
- **Animation FPS**: 60fps minimum
- **Memory Usage**: < 100MB typical

## 🎯 Success Metrics

### User Engagement
- Daily Active Users (DAU)
- Weekly Active Users (WAU)
- Average session duration
- Retention rate (Day 1, 7, 30)

### Social Metrics
- Share card generations
- Social media mentions
- App Store ratings
- User testimonials

### Learning Metrics
- Average hours logged per user
- Goal completion rate
- Streak lengths
- Skill distribution balance
