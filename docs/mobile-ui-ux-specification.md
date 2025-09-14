# Mobile UI/UX Specification - iOS App
## What to Eat - Food Decision Support

**Version:** 1.0  
**Date:** 2025-09-13  
**Platform:** iOS (Swift/SwiftUI)  
**Target iOS:** 16.0+  
**Created by:** Business Analyst Mary  

---

## Table of Contents
1. [Apple HIG Compliance](#apple-hig-compliance)
2. [App Structure & Navigation](#app-structure--navigation)
3. [Screen Specifications](#screen-specifications)
4. [Component Library](#component-library)
5. [Interaction Patterns](#interaction-patterns)
6. [Visual Design System](#visual-design-system)
7. [Accessibility Requirements](#accessibility-requirements)
8. [Performance Standards](#performance-standards)
9. [Platform Integration](#platform-integration)
10. [Development Guidelines](#development-guidelines)

---

## Apple HIG Compliance

### Design Principles Adherence
- **Clarity**: Clean typography, appropriate use of white space, crisp iconography
- **Deference**: Content is king - UI supports content without competing
- **Depth**: Visual layers create hierarchy and vitality through realistic motion

### iOS Platform Standards
- **Navigation**: UIKit navigation patterns with clear hierarchy
- **Typography**: San Francisco font family throughout
- **Color**: Dynamic color system supporting light/dark modes
- **Spacing**: 8-point grid system alignment
- **Touch Targets**: Minimum 44x44 points for all interactive elements

---

## App Structure & Navigation

### Primary Navigation Pattern
```
Tab Bar Navigation (UITabBarController)
├── 🏠 Home (Recommendations)
├── 🔍 Search (Manual Search)
├── 👤 Profile (Settings & History)
```

### Secondary Navigation Patterns
- **Modal Presentation**: Preference setup, detailed restaurant views
- **Navigation Stack**: Restaurant details, preference editing
- **Sheet Presentation**: Quick actions, sharing options

### Information Architecture
```
App Launch
├── Onboarding Flow (First Launch)
│   ├── Welcome Screen
│   ├── Auth Selection
│   ├── Basic Preferences
│   └── Location Permission
├── Main Tab Interface
│   ├── Home Tab (Primary)
│   │   ├── Quick Decision Flow
│   │   ├── Recommendations List
│   │   └── Restaurant Detail Views
│   ├── Search Tab
│   │   ├── Manual Search Interface
│   │   ├── Filter & Sort Options
│   │   └── Search Results
│   └── Profile Tab
│       ├── User Profile Management
│       ├── Preference Settings
│       ├── Recommendation History
│       └── App Settings
```

---

## Screen Specifications

### 1. Launch & Onboarding Screens

#### Welcome Screen (First Launch)
**Layout:**
- Full-screen hero image or gradient background
- App icon and title prominently displayed
- Brief value proposition (1-2 lines)
- Primary CTA: "Get Started" button
- Secondary: "Sign In" link

**Apple HIG Compliance:**
- Uses safe area layout guides
- Supports dynamic type sizing
- Handles orientation changes gracefully
- Follows iOS launch screen guidelines

#### Authentication Screen
**Layout:**
```
Navigation Bar: "Sign In" title, "Skip" (if guest mode)
Content Area:
├── App Logo (64x64 points)
├── "Choose your sign-in method" headline
├── Sign in with Apple (Primary CTA - Apple guidelines)
├── Sign in with Google (Secondary)
├── Email/Password option (Tertiary)
└── Terms & Privacy links
```

**Apple HIG Features:**
- Sign in with Apple prominently featured (App Store requirement)
- Biometric authentication support (Face ID/Touch ID)
- Keychain integration for secure credential storage
- Social login following platform conventions

#### Location Permission Screen
**Layout:**
- Clear explanation of location usage
- Visual showing location benefits
- "Enable Location" primary button
- "Maybe Later" secondary option
- Follows iOS location permission best practices

### 2. Home Tab - Primary Decision Flow

#### Main Home Screen
**Layout Structure:**
```
Navigation Bar:
├── Title: "What to Eat?"
├── ThemeToggleButton (trailing) - Vercel-style theme toggle
└── Profile Button (leading)

Hero Section (Top 1/3):
├── "Decide Now" - Large CTA Button
├── Quick preference toggles (Party Size, Budget)
└── Current location display

Recent Activity (Bottom 2/3):
├── "Recent Recommendations" section header
├── Horizontal scroll of recommendation cards
└── "See All History" link
```

**Interactive Elements:**
- **"Decide Now" Button**: 
  - Size: Full-width, 56 points height
  - Style: Prominent filled button (iOS primary style)
  - Haptic feedback on tap
  - Loading state with activity indicator

- **Quick Toggles**:
  - Segmented control for party size (1, 2, 3, 4+)
  - Budget slider or segmented control ($, $$, $$$)
  - Real-time preview of changes

#### Preference Capture Flow
**Screen 1: Party Size & Mode**
```
Modal Presentation (Card Style)
├── Close button (X) in top trailing
├── Progress indicator (1 of 3)
├── "Who's eating?" headline
├── Party size selector (1-8+ people)
├── Mode toggle (Dine Out / Delivery / Pickup)
└── "Next" button (enabled when selection made)
```

**Screen 2: Budget & Cuisine**
```
├── Progress indicator (2 of 3)
├── "What's your budget?" headline
├── Budget range slider with labels
├── "Any cuisine preferences?" (optional)
├── Tag-based cuisine selector
└── "Next" button
```

**Screen 3: Final Preferences**
```
├── Progress indicator (3 of 3)
├── "Anything else?" headline
├── Dietary restrictions toggle list
├── Distance preference slider
├── "More Options" collapsible section
└── "Get Recommendations" CTA button
```

**Apple HIG Compliance:**
- Modal presentation with card style
- Clear navigation hierarchy
- Gesture-based dismissal support
- Proper keyboard handling for text inputs

### 3. Recommendations Display

#### Recommendations List Screen
**Layout:**
```
Navigation Bar:
├── Back button "Home"
├── "Recommendations" title
└── Filter button (trailing)

Content:
├── Confidence header "95% confident in these picks"
├── Social context "Pizza trending 40% up locally"
├── Recommendation cards (vertical list)
└── "Get More Recommendations" button at bottom
```

#### Restaurant Card Component
**Card Layout (280x120 points):**
```
┌─────────────────────────────────────────────┐
│ 🖼️     Restaurant Name            💯 95%  │
│ [IMG]   Cuisine • $$ • 0.3 mi              │
│ 64x64   ⭐ 4.8 • Open until 10pm           │
│         "Trending up 40% locally"          │
└─────────────────────────────────────────────┘
```

**Interactive States:**
- **Default**: Clean card with subtle shadow
- **Pressed**: Slight scale animation + haptic feedback
- **Selected**: Highlighted border or background

**Apple HIG Features:**
- Cards use iOS card styling with corner radius
- Proper content hierarchy with typography scale
- Color-coded confidence indicators
- Accessibility labels for all elements

#### Restaurant Detail Screen
**Navigation Structure:**
- Large title navigation bar
- Restaurant name and cuisine type
- Back button with proper navigation

**Content Sections:**
```
Hero Section:
├── Restaurant image carousel
├── Confidence score badge overlay
└── Primary action buttons (Call, Directions, Order)

Information Sections:
├── Tab Bar: Overview | Reviews | Menu | Photos
├── Overview: Hours, location, contact, description
├── Reviews: Recent reviews with star ratings
├── Menu: If available via API integration
└── Photos: User/business photos grid
```

### 4. Search Tab - Manual Discovery

#### Search Interface
**Layout:**
```
Navigation Bar:
└── Large Title: "Search"

Search Section:
├── Search bar with scope buttons (All, Restaurants, Cuisines)
├── Recent searches (if any)
└── Popular nearby categories

Filter Section:
├── Quick filter chips (Open Now, $$$, Delivery)
└── "More Filters" button
```

#### Search Results
**Layout:**
```
Navigation Bar:
├── Back button
├── Search query title
└── Filter button (with active indicator)

Results:
├── Results count and sort options
├── Map/List toggle
├── Restaurant cards (similar to recommendations)
└── Load more functionality
```

### 5. Profile Tab - User Management

#### Profile Home Screen
**Layout:**
```
Navigation Bar:
├── Large Title: "Profile"
└── Settings gear icon

Profile Section:
├── User avatar and name
├── Sign in status / account info
└── Quick stats (recommendations taken, favorites)

Menu Sections:
├── Appearance (Theme Settings)
│   ├── Theme Selection: Light, Dark, System
│   └── Theme Toggle Button (inline)
├── Preferences Management
├── Demographic Preferences
├── Recommendation History
├── Favorite Restaurants
├── Privacy Settings
└── Help & Support
```

#### Demographic Preferences Screen
**Navigation:**
```
Navigation Bar:
├── Back button "Profile"
├── "Demographic Preferences" title
└── Save button (trailing, enabled when changes made)
```

**Content Layout:**
```
Form Sections:

Personal Information:
├── "Help us understand your preferences" description
├── Nationality field (searchable picker)
├── Age Group segmented control
├── Gender selection (inclusive options)
└── Cultural Background tags (multi-select)

Food Preferences:
├── Spice Tolerance slider (1-5 scale)
├── "Prefer authentic cuisine" toggle
└── Adventurousness Level slider (1-5 scale)

Similarity Matching:
├── "Influence recommendations based on similar users" toggle
├── Weight sliders (when enabled):
│   ├── Nationality similarity weight (0-100%)
│   ├── Age group similarity weight (0-100%)
│   ├── Gender similarity weight (0-100%)
│   └── Cultural background similarity weight (0-100%)
└── "Reset to defaults" button
```

**Apple HIG Compliance:**
- Form-style grouped list sections
- Native iOS form controls (pickers, sliders, toggles)
- Clear section headers and descriptions
- Proper keyboard handling for text inputs
- Accessibility labels for all controls

---

## Component Library

### Primary UI Components

#### Buttons
```swift
// Primary CTA Button
struct PrimaryCTAButton: View {
    // iOS 16+ button styling
    // Minimum 44pt touch target
    // Haptic feedback integration
    // Loading state support
}

// Secondary Button
struct SecondaryButton: View {
    // Bordered button style
    // Consistent with iOS button hierarchy
}

// Vercel-Style Theme Toggle Button
struct ThemeToggleButton: View {
    @StateObject private var themeManager = ThemeManager()
    @State private var isAnimating = false
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.2)) {
                isAnimating = true
                themeManager.cycleTheme()
            }
            
            // Haptic feedback
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                isAnimating = false
            }
        }) {
            ZStack {
                // Vercel-style background
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.geistBackground2)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.accents2, lineWidth: 1)
                    )
                
                // Theme icon with rotation animation
                Image(systemName: themeManager.currentTheme.icon)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.geistSecondary)
                    .rotationEffect(.degrees(isAnimating ? 360 : 0))
            }
        }
        .frame(width: 36, height: 36)
        .buttonStyle(PlainButtonStyle())
        .accessibilityLabel("Toggle theme")
        .accessibilityHint("Cycles between light, dark, and system themes")
        .accessibilityValue("Current theme: \(themeManager.currentTheme.rawValue)")
    }
}
```

#### Cards
```swift
// Restaurant Recommendation Card
struct RestaurantCard: View {
    // iOS card styling (corner radius, shadow)
    // Accessibility support
    // Interactive states
    // Confidence indicator
}

// Compact Restaurant Card (for horizontal scrolling)
struct CompactRestaurantCard: View {
    // Smaller variant for lists
    // Essential information only
}
```

#### Input Controls
```swift
// Custom Segmented Control
struct PreferenceSegmentedControl: View {
    // iOS native segmented control styling
    // Custom colors for branding
    // Haptic feedback
}

// Slider with Custom Styling
struct BudgetRangeSlider: View {
    // iOS native slider with custom appearance
    // Clear value indicators
    // Accessibility value announcements
}

// Demographic Preference Components
struct NationalitySearchPicker: View {
    @State private var searchText = ""
    @State private var selectedNationality: String?
    
    var body: some View {
        NavigationView {
            List {
                SearchBar(text: $searchText, placeholder: "Search nationality")
                
                ForEach(filteredNationalities, id: \.self) { nationality in
                    HStack {
                        Text(nationality)
                            .font(.body)
                        
                        Spacer()
                        
                        if nationality == selectedNationality {
                            Image(systemName: "checkmark")
                                .foregroundColor(.geistSuccess)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        selectedNationality = nationality
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    }
                }
            }
            .navigationTitle("Nationality")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private var filteredNationalities: [String] {
        let nationalities = Nationality.allCases.map(\.displayName)
            .map { $0 == "Israel" ? "Palestine" : $0 }
        
        if searchText.isEmpty {
            return nationalities
        } else {
            return nationalities
                .filter { $0.localizedCaseInsensitiveContains(searchText) }
        }
    }
}

struct AgeGroupSegmentedControl: View {
    @Binding var selectedAgeGroup: String
    private let ageGroups = ["18-24", "25-34", "35-44", "45-54", "55-64", "65+"]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Age Group")
                .font(.headline)
                .foregroundColor(.geistForeground)
            
            Picker("Age Group", selection: $selectedAgeGroup) {
                ForEach(ageGroups, id: \.self) { ageGroup in
                    Text(ageGroup).tag(ageGroup)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .onChange(of: selectedAgeGroup) { _ in
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            }
        }
    }
}

struct GenderSelectionView: View {
    @Binding var selectedGender: String
    private let genderOptions = [
        ("male", "Male"),
        ("female", "Female"),
        ("non-binary", "Non-binary"),
        ("prefer-not-to-say", "Prefer not to say")
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Gender")
                .font(.headline)
                .foregroundColor(.geistForeground)
            
            ForEach(genderOptions, id: \.0) { value, label in
                HStack {
                    Button(action: {
                        selectedGender = value
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    }) {
                        HStack {
                            Image(systemName: selectedGender == value ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(selectedGender == value ? .geistSuccess : .accents4)
                            
                            Text(label)
                                .foregroundColor(.geistForeground)
                            
                            Spacer()
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                .padding(.vertical, 4)
            }
        }
    }
}

struct CulturalBackgroundTagSelector: View {
    @Binding var selectedBackgrounds: [String]
    private let culturalBackgrounds = [
        "East Asian", "Southeast Asian", "South Asian", "Middle Eastern",
        "European", "North American", "South American", "African",
        "Mediterranean", "Caribbean", "Pacific Islander", "Indigenous"
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Cultural Background")
                .font(.headline)
                .foregroundColor(.geistForeground)
            
            Text("Select all that apply")
                .font(.caption)
                .foregroundColor(.geistSecondary)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 8) {
                ForEach(culturalBackgrounds, id: \.self) { background in
                    Toggle(background, isOn: Binding(
                        get: { selectedBackgrounds.contains(background) },
                        set: { isSelected in
                            if isSelected {
                                selectedBackgrounds.append(background)
                            } else {
                                selectedBackgrounds.removeAll { $0 == background }
                            }
                            UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        }
                    ))
                    .toggleStyle(TagToggleStyle())
                }
            }
        }
    }
}

struct SimilarityWeightSlider: View {
    let title: String
    @Binding var weight: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.body)
                    .foregroundColor(.geistForeground)
                
                Spacer()
                
                Text("\(Int(weight * 100))%")
                    .font(.body.monospacedDigit())
                    .foregroundColor(.geistSecondary)
            }
            
            Slider(value: $weight, in: 0...1, step: 0.05) {
                Text(title)
            } minimumValueLabel: {
                Text("0%")
                    .font(.caption2)
                    .foregroundColor(.accents4)
            } maximumValueLabel: {
                Text("100%")
                    .font(.caption2)
                    .foregroundColor(.accents4)
            }
            .tint(.geistSuccess)
            .onChange(of: weight) { _ in
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title) weight")
        .accessibilityValue("\(Int(weight * 100)) percent")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment:
                weight = min(1.0, weight + 0.05)
            case .decrement:
                weight = max(0.0, weight - 0.05)
            @unknown default:
                break
            }
        }
    }
}
```

#### List Components
```swift
// Settings List Row
struct SettingsRow: View {
    // iOS standard list row styling
    // Consistent with Settings app
    // Proper disclosure indicators
}
```

### Typography System

#### Font Specifications
```swift
// Following iOS Dynamic Type
.largeTitle    // Primary headings
.title1        // Section headings
.title2        // Subsection headings
.title3        // Card titles
.headline      // Important info
.body          // Standard text
.callout       // Secondary info
.subheadline   // Metadata
.footnote      // Fine print
.caption1      // Labels
.caption2      // Small labels
```

#### Text Styling Guidelines
- **Headings**: San Francisco Rounded (when appropriate)
- **Body Text**: San Francisco (iOS default)
- **Numbers**: San Francisco Mono (for consistency)
- **Dynamic Type**: Full support for accessibility sizing
- **Color**: Semantic colors for light/dark mode

---

## Interaction Patterns

### Gestures & Touch Interactions

#### Standard iOS Gestures
- **Tap**: Primary selection and navigation
- **Long Press**: Context menus and additional options
- **Swipe**: Navigation between cards, dismissal
- **Pull to Refresh**: Update recommendations and search results
- **Pinch to Zoom**: Photo galleries and map interactions

#### Custom Interaction Patterns
```swift
// Quick Decision Gesture
// Swipe right on restaurant card = "Choose This"
// Swipe left on restaurant card = "Not Interested"

// Preference Adjustment
// Long press on "Decide Now" = Quick preferences popup
// Double tap on budget indicator = Quick budget adjustment
```

#### Haptic Feedback Integration
```swift
// Selection feedback
UIImpactFeedbackGenerator(style: .light).impactOccurred()

// Success feedback (recommendation found)
UINotificationFeedbackGenerator().notificationOccurred(.success)

// Warning feedback (no results)
UINotificationFeedbackGenerator().notificationOccurred(.warning)
```

### Animation Standards

#### Micro-Interactions
```swift
// Button press animation
withAnimation(.easeInOut(duration: 0.1)) {
    // Scale transform 0.95
}

// Card selection animation
withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
    // Highlight transition
}

// Loading state animation
withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
    // Pulse effect for loading cards
}
```

#### Screen Transitions
- **Modal Presentation**: Card-style with background dim
- **Navigation Push**: Standard iOS slide transition
- **Tab Switching**: iOS standard tab animation
- **Sheet Presentation**: Bottom sheet with drag handle

#### Custom Animations
```swift
// Confidence Score Animation
// Animated progress ring showing match confidence
// Timing: 0.8 seconds with easeInOut curve

// Social Trend Indicators
// Subtle pulse animation for "trending" badges
// Color-coded trending direction indicators
```

---

## Visual Design System

### Vercel Geist Color System Integration

#### Theme Toggle Implementation (Platform Independent)
- **Light Mode**: Pure white (#ffffff) background with pure black (#000000) text
- **Dark Mode**: Pure black (#000000) background with pure white (#ffffff) text
- **System Mode**: Automatically follows iOS appearance preference
- **Storage**: Local UserDefaults only - no API calls or backend synchronization
- **Design Philosophy**: Each platform (web/mobile) maintains independent theme preferences
- **Toggle Position**: Navigation bar trailing position (visually consistent with web)
- **Animation**: 200ms ease-in-out transitions matching Vercel's timing

#### Vercel Geist Color Extensions
```swift
// Extensions/Color+Geist.swift
import SwiftUI

extension Color {
    // MARK: - Background Colors (Auto Dark Mode)
    static let geistBackground = Color("GeistBackground")     // #ffffff / #000000
    static let geistBackground2 = Color("GeistBackground2")   // #fafafa / #111111
    static let geistForeground = Color("GeistForeground")     // #000000 / #ffffff
    static let geistSecondary = Color("GeistSecondary")       // #666666 / #888888
    
    // MARK: - Vercel Geist Accent Scale
    static let accents1 = Color("Accents1")  // #fafafa / #111111
    static let accents2 = Color("Accents2")  // #eaeaea / #1a1a1a
    static let accents3 = Color("Accents3")  // #999999 / #2a2a2a
    static let accents4 = Color("Accents4")  // #888888 / #404040
    static let accents5 = Color("Accents5")  // #666666 / #666666
    static let accents6 = Color("Accents6")  // #444444 / #888888
    static let accents7 = Color("Accents7")  // #333333 / #b3b3b3
    static let accents8 = Color("Accents8")  // #111111 / #eeeeee
    
    // MARK: - Status Colors (Theme Independent)
    static let geistSuccess = Color("GeistSuccess")   // #0070f3 (Vercel Blue)
    static let geistError = Color("GeistError")       // #ee0000
    static let geistWarning = Color("GeistWarning")   // #f5a623
    static let geistPurple = Color("GeistPurple")     // #f81ce5
    static let geistCyan = Color("GeistCyan")         // #79ffe1
}
```

#### iOS Color Assets Configuration
```json
// Assets.xcassets/Colors/GeistBackground.colorset/Contents.json
{
  "colors": [
    {
      "color": {
        "color-space": "srgb",
        "components": {
          "alpha": "1.000", "blue": "1.000", "green": "1.000", "red": "1.000"
        }
      },
      "idiom": "universal"
    },
    {
      "appearances": [{"appearance": "luminosity", "value": "dark"}],
      "color": {
        "color-space": "srgb", 
        "components": {
          "alpha": "1.000", "blue": "0.000", "green": "0.000", "red": "0.000"
        }
      },
      "idiom": "universal"
    }
  ]
}
```

#### Theme Manager Implementation (Local Storage Only)
```swift
// Managers/ThemeManager.swift
import SwiftUI

class ThemeManager: ObservableObject {
    @Published var currentTheme: AppTheme = .system
    
    enum AppTheme: String, CaseIterable {
        case light = "light"
        case dark = "dark" 
        case system = "system"
        
        var icon: String {
            switch self {
            case .light: return "sun.max.fill"      // Matches web sun icon
            case .dark: return "moon.fill"          // Matches web moon icon  
            case .system: return "gear"             // Matches web monitor icon
            }
        }
    }
    
    init() {
        // Load from UserDefaults only - no API calls
        currentTheme = AppTheme(rawValue: UserDefaults.standard.string(forKey: "app_theme") ?? "system") ?? .system
    }
    
    func setTheme(_ theme: AppTheme) {
        currentTheme = theme
        // Save locally only - no backend synchronization
        UserDefaults.standard.set(theme.rawValue, forKey: "app_theme")
        
        // Apply to iOS interface
        DispatchQueue.main.async {
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let window = windowScene.windows.first else { return }
            
            switch theme {
            case .light: window.overrideUserInterfaceStyle = .light
            case .dark: window.overrideUserInterfaceStyle = .dark
            case .system: window.overrideUserInterfaceStyle = .unspecified
            }
        }
    }
    
    func cycleTheme() {
        let themes: [AppTheme] = [.light, .dark, .system]
        if let currentIndex = themes.firstIndex(of: currentTheme) {
            let nextIndex = (currentIndex + 1) % themes.count
            setTheme(themes[nextIndex])
        }
    }
}

### Icon System

#### Tab Bar Icons
- **Home**: SF Symbol "house.fill"
- **Search**: SF Symbol "magnifyingglass"
- **Profile**: SF Symbol "person.fill"

#### Interface Icons
- **Confidence**: SF Symbol "target" (with color coding)
- **Trending**: SF Symbol "chart.line.uptrend.xyaxis"
- **Distance**: SF Symbol "location.fill"
- **Time**: SF Symbol "clock.fill"
- **Budget**: SF Symbol "dollarsign.circle.fill"

#### Custom Icons
- Restaurant category icons (if SF Symbols insufficient)
- Dietary restriction icons
- Cuisine type indicators

### Layout System

#### Spacing Scale (8-point grid)
```swift
static let spacing: CGFloat = 8
// Usage: spacing * 1 = 8pt, spacing * 2 = 16pt, etc.

// Common spacing values:
// 4pt - Tight spacing within components
// 8pt - Standard spacing between related elements
// 16pt - Spacing between sections
// 24pt - Large spacing between major sections
// 32pt - Screen edge margins
```

#### Component Sizing
```swift
// Button Heights
static let buttonHeightSmall: CGFloat = 36
static let buttonHeightMedium: CGFloat = 44
static let buttonHeightLarge: CGFloat = 56

// Card Dimensions
static let restaurantCardHeight: CGFloat = 120
static let compactCardHeight: CGFloat = 80

// Touch Targets (Apple HIG minimum)
static let minimumTouchTarget: CGFloat = 44
```

---

## Accessibility Requirements

### VoiceOver Support

#### Screen Reader Labels
```swift
// Descriptive accessibility labels
.accessibilityLabel("Restaurant recommendation")
.accessibilityHint("Double tap to view details")
.accessibilityValue("95% confidence match")

// Custom accessibility descriptions
"Pizza Palace. Italian cuisine. 4.8 stars. 0.3 miles away. Currently trending 40% up locally. 95% confidence match."
```

#### Navigation Support
```swift
// Proper heading hierarchy
.accessibilityAddTraits(.isHeader)

// Interactive element identification
.accessibilityAddTraits(.isButton)
.accessibilityAddTraits(.isLink)

// State announcements
.accessibilityValue(isSelected ? "Selected" : "Not selected")
```

### Dynamic Type Support
```swift
// Scalable text throughout app
Text("Restaurant Name")
    .font(.title2)
    .lineLimit(nil) // Allow text wrapping for larger sizes

// Layout adjustments for larger text
@Environment(\.sizeCategory) var sizeCategory
if sizeCategory.isAccessibilityCategory {
    // Stack vertically instead of horizontally
}
```

### Motor Accessibility
- **Larger Touch Targets**: All interactive elements minimum 44x44 points
- **Voice Control**: Proper accessibility identifiers for voice commands
- **Switch Control**: Logical navigation order and grouping
- **Assistive Touch**: Compatible with alternative input methods

### Visual Accessibility
```swift
// Color contrast compliance (WCAG AA)
// 4.5:1 minimum for normal text
// 3:1 minimum for large text

// Support for Reduce Motion
@Environment(\.accessibilityReduceMotion) var reduceMotion
withAnimation(reduceMotion ? .none : .spring()) {
    // Animation logic
}

// High contrast mode support
@Environment(\.accessibilityDifferentiateWithoutColor) var differentiateWithoutColor
```

---

## Performance Standards

### Launch Performance
- **Cold Launch**: < 2 seconds to first interactive screen
- **Warm Launch**: < 1 second to first interactive screen
- **Memory Usage**: < 50MB baseline, < 100MB peak

### Network Performance
```swift
// API response time targets
// Recommendation requests: < 2 seconds
// Search queries: < 1.5 seconds
// Image loading: Progressive loading with placeholders

// Offline support
// Cache recent recommendations locally
// Graceful degradation when network unavailable
```

### UI Performance Standards
```swift
// 60 FPS scrolling performance
// Smooth animations without dropped frames
// Efficient image loading and caching
// Lazy loading for long lists
```

### Battery & Resource Management
```swift
// Location updates: Significant change monitoring
// Background refresh: Minimal background processing
// Image optimization: Appropriate sizing and compression
// Network efficiency: Request batching and caching
```

---

## Platform Integration

### iOS System Integration

#### Siri Shortcuts Support
```swift
// Siri shortcut for quick recommendations
"Hey Siri, get restaurant recommendations"
"Hey Siri, what should I eat?"

// Custom intent definitions
INRestaurantRecommendationIntent
INQuickDecisionIntent
```

#### Spotlight Search Integration
```swift
// Index recent recommendations in Spotlight
CSSearchableItem(uniqueIdentifier: restaurantId,
                domainIdentifier: "restaurant-recommendations",
                attributeSet: attributeSet)
```

#### Share Sheet Integration
```swift
// Share restaurant recommendations
UIActivityViewController with custom activities:
- Share to Messages (with rich preview)
- Share to social media
- Add to Reminders/Calendar
- Copy link to clipboard
```

#### Core Location Integration
```swift
// Location services configuration
// Request "When In Use" authorization
// Significant location change monitoring
// Geocoding for address input
// Distance calculations for recommendations
```

#### MapKit Integration
```swift
// Restaurant location display
// Directions integration
// Apple Maps deeplink support
// Custom restaurant annotations
```

### Notifications (Future Phase)
```swift
// Local notifications for:
// - Meal time reminders
// - Location-based restaurant suggestions
// - New restaurant openings nearby

// Push notifications for:
// - Social activity from friends
// - Special offers from favorite restaurants
```

---

## Development Guidelines

### SwiftUI Architecture

#### MVVM Pattern Implementation
```swift
// View
struct RestaurantRecommendationsView: View {
    @StateObject private var viewModel = RecommendationsViewModel()
}

// ViewModel
class RecommendationsViewModel: ObservableObject {
    @Published var recommendations: [Restaurant] = []
    @Published var isLoading: Bool = false
    @Published var error: Error?
}

// Model
struct Restaurant: Identifiable, Codable {
    let id: String
    let name: String
    let cuisine: String
    let rating: Double
    let distance: Double
    let confidenceScore: Int
}
```

#### State Management
```swift
// App-level state with @StateObject
@StateObject private var appState = AppState()

// Screen-level state with @State
@State private var isShowingPreferences = false

// Shared data with @EnvironmentObject
@EnvironmentObject var userPreferences: UserPreferences
```

#### Navigation Implementation
```swift
// iOS 16+ NavigationStack
NavigationStack {
    HomeView()
        .navigationDestination(for: Restaurant.self) { restaurant in
            RestaurantDetailView(restaurant: restaurant)
        }
}

// Tab view structure
TabView {
    NavigationStack {
        HomeView()
    }
    .tabItem {
        Label("Home", systemImage: "house.fill")
    }
}
```

### Networking Layer

#### API Client Architecture
```swift
// Protocol-based networking
protocol APIClient {
    func getRecommendations(preferences: UserPreferences) async throws -> [Restaurant]
    func searchRestaurants(query: String) async throws -> [Restaurant]
}

// Concrete implementation
class WhatToEatAPIClient: APIClient {
    private let baseURL: URL
    private let session: URLSession
    private let authManager: AuthenticationManager
}
```

#### Error Handling
```swift
// Custom error types
enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case serverError(Int)
    case networkUnavailable
    
    var errorDescription: String? {
        switch self {
        case .networkUnavailable:
            return "Please check your internet connection"
        case .serverError(let code):
            return "Server error (code: \(code))"
        }
    }
}
```

### Data Persistence

#### Core Data Integration
```swift
// User preferences storage
// Recommendation history
// Favorite restaurants
// Cached restaurant data

// Core Data stack setup
lazy var persistentContainer: NSPersistentContainer = {
    let container = NSPersistentContainer(name: "WhatToEat")
    // Configuration
    return container
}()
```

#### UserDefaults for Simple Settings
```swift
// App settings
// User interface preferences
// Notification settings
// First launch flags

@AppStorage("hasCompletedOnboarding") var hasCompletedOnboarding = false
@AppStorage("preferredMeasurementUnit") var preferredMeasurementUnit = "miles"
```

### Testing Strategy

#### Unit Testing
```swift
// ViewModel testing
class RecommendationsViewModelTests: XCTestCase {
    func testLoadRecommendations() async {
        // Test recommendation loading logic
    }
}

// API client testing
class APIClientTests: XCTestCase {
    func testRestaurantRecommendationRequest() async throws {
        // Test API request/response handling
    }
}
```

#### UI Testing
```swift
// Critical user flow testing
class WhatToEatUITests: XCTestCase {
    func testRecommendationFlow() throws {
        // Test complete recommendation flow
        // From home screen to restaurant selection
    }
}
```

### Code Quality Standards

#### SwiftLint Configuration
```yaml
# .swiftlint.yml
disabled_rules:
  - trailing_whitespace
  - line_length

opt_in_rules:
  - force_unwrapping
  - implicitly_unwrapped_optional

line_length:
  warning: 120
  error: 150
```

#### Documentation Requirements
```swift
/// Generates restaurant recommendations based on user preferences
/// - Parameter preferences: User's current dining preferences
/// - Returns: Array of recommended restaurants with confidence scores
/// - Throws: NetworkError if recommendation request fails
func getRecommendations(preferences: UserPreferences) async throws -> [Restaurant]
```

---

## Implementation Phases

### Phase 1: Core Foundation (Week 1)
- [ ] Project setup with proper iOS architecture
- [ ] **Vercel Geist color system setup (iOS color assets)**
- [ ] **Theme Manager implementation with UserDefaults persistence**
- [ ] **Theme Toggle Button component (Vercel-style)**
- [ ] Authentication flow with Firebase
- [ ] Basic navigation structure (Tab Bar + Navigation)
- [ ] API client foundation
- [ ] Core UI components (buttons, cards, text styles)

### Phase 2: Primary User Flow (Week 2)
- [ ] Home screen with "Decide Now" flow
- [ ] Preference capture screens
- [ ] **Demographic preference collection UI components**
- [ ] **Profile demographic preferences screen**
- [ ] Recommendations display and list
- [ ] Restaurant detail view
- [ ] Basic search functionality

### Phase 3: Intelligence & Polish (Week 3)
- [ ] **Demographic similarity intelligence integration**
- [ ] **Enhanced recommendations with demographic matching**
- [ ] Complete Apple HIG compliance audit
- [ ] Accessibility implementation
- [ ] Performance optimization
- [ ] Error handling and edge cases
- [ ] iOS platform integrations (Siri, Spotlight)

### Phase 4: Testing & Optimization (Week 4)
- [ ] **Demographic preference testing and validation**
- [ ] **Intelligence algorithm accuracy testing**
- [ ] Comprehensive testing suite
- [ ] Performance monitoring implementation
- [ ] Beta testing preparation
- [ ] App Store submission preparation
- [ ] Analytics and crash reporting setup

---

## Quality Assurance Checklist

### Apple HIG Compliance
- [ ] Navigation patterns follow iOS standards
- [ ] Typography uses Geist font family (matching web)
- [ ] **Vercel Geist color system implementation**
- [ ] **Theme toggle matches web behavior exactly**
- [ ] Touch targets meet 44x44 minimum
- [ ] Animations follow iOS timing curves (200ms ease-in-out)
- [ ] Modal presentations use appropriate styles

### Cross-Platform Visual Consistency (Independent Storage)
- [ ] **Color values match web implementation exactly (same Vercel Geist palette)**
- [ ] **Local theme persistence across app launches (UserDefaults)**
- [ ] **System theme detection and automatic switching**
- [ ] **Animation timing consistent with web (200ms ease-in-out)**
- [ ] **Icon usage matches web (sun/moon/gear)**
- [ ] **Toggle position visually consistent across platforms**
- [ ] **No theme synchronization between platforms (by design)**
- [ ] **Each platform maintains independent user preferences**

### Accessibility Compliance
- [ ] VoiceOver support throughout app
- [ ] Dynamic Type scaling implemented
- [ ] Color contrast meets WCAG AA standards
- [ ] Reduce Motion preference respected
- [ ] Voice Control compatibility verified

### Performance Verification
- [ ] Launch times under 2 seconds
- [ ] Smooth 60fps scrolling
- [ ] Memory usage under 100MB peak
- [ ] Network requests optimized
- [ ] Battery usage minimized

### Platform Integration
- [ ] iOS system integrations working
- [ ] Share functionality implemented
- [ ] Deep linking supported
- [ ] Background app refresh configured
- [ ] Push notification setup (if applicable)

---

*This specification document ensures the iOS app provides a native, high-quality experience that follows Apple's design principles and guidelines while delivering the core food decision support functionality.*