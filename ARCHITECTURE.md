# Levoro App - Architecture & Implementation Plan

## 1. Project Folder Structure

```
Levoro/
├── App/
│   ├── LevoroApp.swift (main app entry)
│   └── ContentView.swift (TabView container)
├── Models/
│   ├── Session.swift
│   ├── Category.swift (enum)
│   ├── Outcome.swift (enum)
│   └── FocusScore.swift (computed properties/helpers)
├── Views/
│   ├── Home/
│   │   ├── HomeView.swift
│   │   └── TodayTimelineView.swift
│   ├── History/
│   │   ├── HistoryView.swift
│   │   ├── TimeRangeSelector.swift
│   │   ├── HistoryStatsView.swift
│   │   └── SessionListView.swift
│   ├── Settings/
│   │   └── SettingsView.swift
│   ├── Focus/
│   │   ├── StartFocusSheet.swift
│   │   ├── AIModeView.swift
│   │   ├── ManualModeView.swift
│   │   ├── SessionView.swift
│   │   ├── CompletionView.swift
│   │   └── PaywallView.swift
│   └── Components/
│       ├── FocusScoreCard.swift
│       ├── StatCard.swift
│       ├── DurationChip.swift
│       ├── CategoryChip.swift
│       └── CircularTimerView.swift
├── ViewModels/
│   ├── HomeViewModel.swift
│   ├── HistoryViewModel.swift
│   ├── SettingsViewModel.swift
│   └── FocusViewModel.swift
├── Services/
│   ├── AIService.swift (protocol)
│   └── AIServiceMock.swift (mock implementation)
├── Managers/
│   ├── SubscriptionManager.swift
│   ├── FocusScoreCalculator.swift
│   └── StreakCalculator.swift
├── Data/
│   ├── DataManager.swift (SwiftData wrapper)
│   └── SessionStore.swift (if using SwiftData directly)
└── Utilities/
    ├── Theme.swift (colors, styling)
    └── Extensions/
        ├── Date+Extensions.swift
        └── View+Extensions.swift
```

## 2. Main Swift Types & Files

### Models
- **Session.swift**: SwiftData model with properties: id (UUID), startDate, endDate, plannedMinutes, actualMinutes, category, taskText, outcome
- **Category.swift**: Enum (work, study, admin, chores, other)
- **Outcome.swift**: Enum (fullyFocused, someProgress, offTrack)
- **FocusScore.swift**: Helper struct/extension for score calculations

### Views
- **LevoroApp.swift**: App entry point, sets up SwiftData container
- **ContentView.swift**: Main TabView with 3 tabs
- **HomeView.swift**: Main focus dashboard
- **HistoryView.swift**: Historical data with time range selector
- **SettingsView.swift**: App settings and preferences
- **StartFocusSheet.swift**: Modal sheet with AI/Manual mode toggle
- **AIModeView.swift**: Brain dump input + AI suggestion
- **ManualModeView.swift**: Direct task input
- **SessionView.swift**: Full-screen countdown timer
- **CompletionView.swift**: Post-session outcome selection
- **PaywallView.swift**: Subscription paywall

### ViewModels
- **HomeViewModel.swift**: Manages today's stats, sessions, Focus Score
- **HistoryViewModel.swift**: Manages historical data, time range selection
- **SettingsViewModel.swift**: Manages user preferences (goal, reminder time)
- **FocusViewModel.swift**: Manages focus session state, timer, completion

### Services
- **AIService.swift**: Protocol with `suggestTask(from:) async throws -> String`
- **AIServiceMock.swift**: Mock implementation with delay + placeholder response

### Managers
- **SubscriptionManager.swift**: Observable object with `isPremiumUnlocked` property, ready for StoreKit 2
- **FocusScoreCalculator.swift**: Static methods for calculating session scores and period averages
- **StreakCalculator.swift**: Static method to calculate consecutive days with sessions

### Data
- **DataManager.swift**: Wrapper around SwiftData for CRUD operations on Session model

### Utilities
- **Theme.swift**: Color constants, styling helpers (dark theme, teal/warm gradient accents)

## 3. Implementation Plan

### Phase 1: Foundation (Steps 1-5)

**Step 1: Project Setup**
- Create new iOS 17+ SwiftUI project in Xcode
- Set up folder structure as defined above
- Configure app name, bundle ID, minimum iOS version
- Add SwiftData framework to project
- Create basic `LevoroApp.swift` with SwiftData container setup

**Step 2: Data Models**
- Create `Category.swift` enum (work, study, admin, chores, other)
- Create `Outcome.swift` enum (fullyFocused, someProgress, offTrack)
- Create `Session.swift` as SwiftData model with all required properties
- Add `@Model` macro and proper property wrappers
- Test model compilation

**Step 3: Core Services & Managers (Stubs)**
- Create `AIService.swift` protocol with `suggestTask(from:)` method
- Create `AIServiceMock.swift` implementing the protocol (async delay + placeholder string)
- Create `SubscriptionManager.swift` as ObservableObject with `isPremiumUnlocked: Bool` (default false)
- Create `FocusScoreCalculator.swift` with static methods:
  - `calculateSessionScore(outcome:actualMinutes:plannedMinutes:) -> Double`
  - `calculatePeriodScore(sessions: [Session]) -> Int`
- Create `StreakCalculator.swift` with static method:
  - `calculateStreak(sessions: [Session]) -> Int`

**Step 4: Data Layer**
- Create `DataManager.swift` as ObservableObject
- Add methods: `saveSession(_:)`, `fetchSessions(from:to:)`, `fetchTodaySessions()`, `deleteSession(_:)`
- Inject SwiftData ModelContext via environment
- Test basic CRUD operations

**Step 5: Theme & Utilities**
- Create `Theme.swift` with color constants (dark background, teal accent, warm gradient)
- Create basic styling helpers for cards, buttons
- Create `Date+Extensions.swift` for date range helpers
- Create `View+Extensions.swift` for reusable modifiers

### Phase 2: Core UI (Steps 6-10)

**Step 6: Main Navigation**
- Create `ContentView.swift` with TabView containing 3 tabs
- Set up tab bar styling (dark theme)
- Create placeholder views for Home, History, Settings tabs
- Ensure navigation works between tabs

**Step 7: Home Tab**
- Create `HomeView.swift` with:
  - Logo + app name at top
  - "Today: X min focused" summary
  - Today's Focus Score display (using FocusScoreCard component)
  - 3 stat cards (sessions today, Focus Score today, streak)
  - "Start Focus" hero button
  - Today's timeline (TodayTimelineView)
- Create `HomeViewModel.swift`:
  - Observable properties: todayMinutes, todayScore, todaySessions, streak
  - Methods to fetch and calculate stats
- Create `FocusScoreCard.swift` component
- Create `StatCard.swift` component
- Create `TodayTimelineView.swift` for session list
- Wire up ViewModel to View with @StateObject

**Step 8: Start Focus Flow - Sheet & Modes**
- Create `StartFocusSheet.swift` as sheet presentation
- Add mode toggle (AI Mode / Manual Mode)
- Create `AIModeView.swift`:
  - Multiline text field for brain dump
  - "Let Levoro choose my task" button
  - Loading state while AI processes
  - Display suggested task after AI responds
  - Duration chips (15/30/60, default 30)
  - Category chips (Work/Study/Admin/Chores/Other)
  - "Start X min focus" button
- Create `ManualModeView.swift`:
  - Duration chips
  - Category chips
  - Text field for task description
  - "Start focus" button
- Create `DurationChip.swift` and `CategoryChip.swift` components
- Create `FocusViewModel.swift` to manage:
  - Selected duration, category, task text
  - AI service integration
  - Mode state (AI vs Manual)

**Step 9: Session Screen & Timer**
- Create `SessionView.swift`:
  - Full-screen overlay
  - Circular countdown timer (CircularTimerView)
  - Display task text and category
  - "End session early" button
- Create `CircularTimerView.swift`:
  - Animated circular progress
  - Time remaining display
  - Uses Timer to update every second
- In `FocusViewModel`, add:
  - Timer state management
  - Session start/end tracking
  - Early termination logic
- Wire timer to update UI in real-time

**Step 10: Completion Flow**
- Create `CompletionView.swift`:
  - "You focused for X minutes" message
  - "How did it go?" prompt
  - 3 outcome buttons (Fully focused, Some progress, Totally off track)
- In `FocusViewModel`, add:
  - Method to save session with outcome
  - Transition from SessionView to CompletionView
- After outcome selection, save to DataManager and dismiss to Home

### Phase 3: History & Settings (Steps 11-12)

**Step 11: History Tab**
- Create `HistoryView.swift`:
  - Time range selector at top (Today/Last 7 days/Last 30 days/Custom)
  - Large Focus Score for selected range
  - Summary stats (total minutes, session count, outcome breakdown)
  - Session list below
- Create `TimeRangeSelector.swift` component (segmented control or picker)
- Create `HistoryStatsView.swift` for summary cards
- Create `SessionListView.swift` for session rows
- Create `HistoryViewModel.swift`:
  - Observable properties: selectedRange, periodScore, periodSessions, stats
  - Methods to fetch and calculate period data
- Wire ViewModel to View

**Step 12: Settings Tab**
- Create `SettingsView.swift` with:
  - Daily focus goal picker (15/30/60 min)
  - Daily reminder time picker
  - Subscription status display
  - "How Levoro uses AI" text section
  - About/version info
- Create `SettingsViewModel.swift`:
  - UserDefaults or AppStorage for preferences
  - Integration with SubscriptionManager for status
- Add navigation styling

### Phase 4: Monetization & Polish (Steps 13-14)

**Step 13: Paywall Integration**
- Create `PaywallView.swift`:
  - "Free for 3 days, then $9.99/month or $39.99/year" messaging
  - "Start free trial" primary button
  - "Not now" secondary button
- In `StartFocusSheet` or `FocusViewModel`:
  - Check `SubscriptionManager.isPremiumUnlocked` before starting session
  - If false, present PaywallView
  - After "Start free trial", set `isPremiumUnlocked = true` (simulated)
  - Then proceed with session start
- Add logic to show paywall on first "Start Focus" tap only

**Step 14: Styling & Polish**
- Apply dark theme consistently across all views
- Add teal ring and warm gradient accents to key elements
- Ensure rounded corners on cards and buttons
- Add smooth animations for transitions
- Test on different screen sizes
- Add haptic feedback for button taps
- Polish timer animation
- Ensure proper state management (loading, error states)

## 4. Tricky Parts & Risks

### Data Persistence
- **Risk**: SwiftData might have quirks with date queries and filtering
- **Mitigation**: Test date range queries thoroughly, consider using predicates carefully
- **Alternative**: If SwiftData proves problematic, Core Data is a solid fallback

### Timer Accuracy
- **Risk**: Background timer behavior when app is backgrounded
- **Mitigation**: Use `Timer.publish()` with proper lifecycle management, consider background task for critical sessions
- **Note**: For v1, pausing timer on background might be acceptable

### Focus Score Calculation
- **Risk**: Edge cases (0 sessions, very short sessions, cancelled sessions)
- **Mitigation**: Define clear rules: cancelled sessions don't count, minimum 1 minute to count, handle division by zero

### AI Service Integration
- **Risk**: Network failures, slow responses, API changes
- **Mitigation**: Protocol-based design allows easy swapping, add proper error handling, loading states, timeout handling
- **Future**: When integrating real API, add retry logic and offline fallback

### Subscription Flow
- **Risk**: StoreKit 2 integration complexity, testing in sandbox
- **Mitigation**: Architecture is ready (SubscriptionManager abstraction), but v1 uses simulation
- **Future**: Drop in StoreKit 2 implementation without changing UI code

### State Management
- **Risk**: Multiple ViewModels might share state (e.g., new session affects Home and History)
- **Mitigation**: Use SwiftData's reactive nature, or consider a shared AppState object if needed
- **Note**: SwiftData's @Query should auto-update views when data changes

### Date/Time Handling
- **Risk**: Timezone issues, day boundaries for "today" calculations
- **Mitigation**: Use Calendar.current consistently, define "day" as local calendar day
- **Test**: Verify streak calculation across day boundaries

### Performance
- **Risk**: Large session history might slow down queries
- **Mitigation**: For v1, local data should be fine. If needed later, add pagination or date-based indexing

## 5. Dependencies & Requirements

- **iOS 17.0+** (for SwiftData and latest SwiftUI features)
- **SwiftUI** (primary UI framework)
- **SwiftData** (data persistence)
- **StoreKit 2** (future, v1 uses simulation)
- **Foundation** (Timer, Date, Calendar utilities)

## 6. Testing Strategy (Future)

- Unit tests for FocusScoreCalculator and StreakCalculator
- Integration tests for DataManager CRUD operations
- UI tests for critical flows (start session, complete session, view history)
- Manual testing on different device sizes and iOS versions

---

**Next Steps**: Once you approve this architecture, the Builder agent can start with Step 1 and proceed sequentially through each step.
