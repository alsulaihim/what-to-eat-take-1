# Theme Toggle Specification - Vercel Style
## Dark (Black) / Light (White) Theme Implementation

**Version:** 1.0  
**Date:** 2025-09-13  
**Platforms:** iOS (SwiftUI) + Web (Next.js)  
**Design System:** Vercel Geist Colors  
**Created by:** Business Analyst Mary  

---

## Table of Contents
1. [Vercel Geist Color System](#vercel-geist-color-system)
2. [Web Implementation (Next.js)](#web-implementation-nextjs)
3. [iOS Implementation (SwiftUI)](#ios-implementation-swiftui)
4. [Theme Toggle Component](#theme-toggle-component)
5. [Cross-Platform Consistency](#cross-platform-consistency)
6. [Implementation Guidelines](#implementation-guidelines)
7. [Code Examples](#code-examples)

---

## Vercel Geist Color System

### Core Color Philosophy
Vercel's Geist design system provides a **10-step color scale** with P3 color space support for enhanced color depth on compatible displays. The system prioritizes:
- **High contrast** for accessibility
- **Semantic meaning** through consistent color usage
- **Smooth transitions** between light and dark modes

### Complete Color Palette

#### Background Colors
```css
/* Light Theme Backgrounds */
--geist-background: #ffffff;        /* Pure white background */
--geist-background-2: #fafafa;      /* Secondary background */

/* Dark Theme Backgrounds */
--geist-background: #000000;        /* Pure black background */
--geist-background-2: #111111;      /* Secondary background */
```

#### Gray Scale (Accents)
```css
/* Light Theme Gray Scale */
--accents-1: #fafafa;    /* Lightest gray */
--accents-2: #eaeaea;    /* Very light gray */
--accents-3: #999999;    /* Light gray */
--accents-4: #888888;    /* Medium-light gray */
--accents-5: #666666;    /* Medium gray */
--accents-6: #444444;    /* Medium-dark gray */
--accents-7: #333333;    /* Dark gray */
--accents-8: #111111;    /* Very dark gray */

/* Dark Theme Gray Scale */
--accents-1: #111111;    /* Darkest background */
--accents-2: #1a1a1a;    /* Very dark background */
--accents-3: #2a2a2a;    /* Dark background */
--accents-4: #404040;    /* Medium-dark */
--accents-5: #666666;    /* Medium */
--accents-6: #888888;    /* Medium-light */
--accents-7: #b3b3b3;    /* Light */
--accents-8: #eeeeee;    /* Very light */
```

#### Text Colors
```css
/* Light Theme Text */
--geist-foreground: #000000;        /* Primary text - pure black */
--geist-secondary: #666666;         /* Secondary text */

/* Dark Theme Text */
--geist-foreground: #ffffff;        /* Primary text - pure white */
--geist-secondary: #888888;         /* Secondary text */
```

#### Status Colors (Consistent across themes)
```css
/* Success Colors */
--geist-success: #0070f3;           /* Primary blue */
--geist-success-light: #3291ff;     /* Light blue */
--geist-success-dark: #0366d6;      /* Dark blue */

/* Error Colors */
--geist-error: #ee0000;             /* Primary red */
--geist-error-light: #ff1a1a;       /* Light red */
--geist-error-dark: #cc0000;        /* Dark red */

/* Warning Colors */
--geist-warning: #f5a623;           /* Primary orange */
--geist-warning-light: #f7b955;     /* Light orange */
--geist-warning-dark: #f49b0b;      /* Dark orange */
```

#### Accent Colors
```css
/* Highlight Colors */
--geist-purple: #f81ce5;            /* Bright purple */
--geist-cyan: #79ffe1;              /* Bright cyan */
--geist-violet: #7928ca;            /* Deep violet */
--geist-alert: #ff0080;             /* Hot pink */
```

#### Component-Specific Colors
```css
/* Borders */
--geist-border: var(--accents-2);   /* Light theme border */
--geist-border-hover: var(--accents-3); /* Hover border */

/* Shadows */
--shadow-small: 0 5px 10px rgba(0, 0, 0, 0.12);
--shadow-medium: 0 8px 30px rgba(0, 0, 0, 0.12);
--shadow-large: 0 30px 60px rgba(0, 0, 0, 0.12);

/* Dark theme shadows */
--shadow-small-dark: 0 5px 10px rgba(0, 0, 0, 0.5);
--shadow-medium-dark: 0 8px 30px rgba(0, 0, 0, 0.5);
--shadow-large-dark: 0 30px 60px rgba(0, 0, 0, 0.5);
```

---

## Web Implementation (Next.js)

### Theme Provider Setup

#### 1. Install Dependencies
```bash
npm install next-themes
```

#### 2. Theme Provider Configuration
```typescript
// providers/theme-provider.tsx
'use client'

import * as React from 'react'
import { ThemeProvider as NextThemesProvider } from 'next-themes'
import { type ThemeProviderProps } from 'next-themes/dist/types'

export function ThemeProvider({ children, ...props }: ThemeProviderProps) {
  return (
    <NextThemesProvider
      attribute="class"
      defaultTheme="system"
      enableSystem
      themes={['light', 'dark']}
      {...props}
    >
      {children}
    </NextThemesProvider>
  )
}
```

#### 3. Root Layout Integration
```typescript
// app/layout.tsx
import { ThemeProvider } from '@/providers/theme-provider'
import './globals.css'

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="en" suppressHydrationWarning>
      <body>
        <ThemeProvider>
          {children}
        </ThemeProvider>
      </body>
    </html>
  )
}
```

### CSS Variables Implementation

#### 4. Global CSS Variables
```css
/* globals.css */
:root {
  /* Light Theme Variables */
  --geist-background: #ffffff;
  --geist-foreground: #000000;
  --geist-background-2: #fafafa;
  --geist-secondary: #666666;
  
  --accents-1: #fafafa;
  --accents-2: #eaeaea;
  --accents-3: #999999;
  --accents-4: #888888;
  --accents-5: #666666;
  --accents-6: #444444;
  --accents-7: #333333;
  --accents-8: #111111;
  
  /* Status Colors (same for both themes) */
  --geist-success: #0070f3;
  --geist-error: #ee0000;
  --geist-warning: #f5a623;
  --geist-purple: #f81ce5;
  --geist-cyan: #79ffe1;
  
  /* Borders & Shadows */
  --geist-border: var(--accents-2);
  --shadow-small: 0 5px 10px rgba(0, 0, 0, 0.12);
  --shadow-medium: 0 8px 30px rgba(0, 0, 0, 0.12);
}

.dark {
  /* Dark Theme Variables */
  --geist-background: #000000;
  --geist-foreground: #ffffff;
  --geist-background-2: #111111;
  --geist-secondary: #888888;
  
  --accents-1: #111111;
  --accents-2: #1a1a1a;
  --accents-3: #2a2a2a;
  --accents-4: #404040;
  --accents-5: #666666;
  --accents-6: #888888;
  --accents-7: #b3b3b3;
  --accents-8: #eeeeee;
  
  /* Dark theme specific shadows */
  --shadow-small: 0 5px 10px rgba(0, 0, 0, 0.5);
  --shadow-medium: 0 8px 30px rgba(0, 0, 0, 0.5);
}

/* Base styles */
body {
  background-color: var(--geist-background);
  color: var(--geist-foreground);
  transition: background-color 0.2s ease, color 0.2s ease;
}
```

#### 5. Tailwind CSS Integration
```javascript
// tailwind.config.js
module.exports = {
  darkMode: 'class',
  content: [
    './pages/**/*.{js,ts,jsx,tsx,mdx}',
    './components/**/*.{js,ts,jsx,tsx,mdx}',
    './app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      colors: {
        background: 'var(--geist-background)',
        foreground: 'var(--geist-foreground)',
        'background-2': 'var(--geist-background-2)',
        secondary: 'var(--geist-secondary)',
        
        // Accent colors
        'accents-1': 'var(--accents-1)',
        'accents-2': 'var(--accents-2)',
        'accents-3': 'var(--accents-3)',
        'accents-4': 'var(--accents-4)',
        'accents-5': 'var(--accents-5)',
        'accents-6': 'var(--accents-6)',
        'accents-7': 'var(--accents-7)',
        'accents-8': 'var(--accents-8)',
        
        // Status colors
        success: 'var(--geist-success)',
        error: 'var(--geist-error)',
        warning: 'var(--geist-warning)',
        purple: 'var(--geist-purple)',
        cyan: 'var(--geist-cyan)',
      },
      boxShadow: {
        'small': 'var(--shadow-small)',
        'medium': 'var(--shadow-medium)',
        'large': 'var(--shadow-large)',
      }
    },
  },
  plugins: [],
}
```

### Theme Toggle Component (Web)

#### 6. Vercel-Style Theme Toggle
```typescript
// components/theme-toggle.tsx
'use client'

import * as React from 'react'
import { useTheme } from 'next-themes'
import { Sun, Moon, Monitor } from 'lucide-react'

export function ThemeToggle() {
  const { theme, setTheme, themes } = useTheme()
  const [mounted, setMounted] = React.useState(false)

  React.useEffect(() => {
    setMounted(true)
  }, [])

  if (!mounted) {
    return (
      <div className="w-9 h-9 rounded-md border border-accents-2 bg-background-2" />
    )
  }

  const cycleTheme = () => {
    const currentIndex = themes.indexOf(theme || 'system')
    const nextIndex = (currentIndex + 1) % themes.length
    setTheme(themes[nextIndex])
  }

  const getIcon = () => {
    switch (theme) {
      case 'light':
        return <Sun className="h-4 w-4" />
      case 'dark':
        return <Moon className="h-4 w-4" />
      default:
        return <Monitor className="h-4 w-4" />
    }
  }

  return (
    <button
      onClick={cycleTheme}
      className="
        w-9 h-9 rounded-md border border-accents-2 bg-background-2
        hover:bg-accents-1 hover:border-accents-3
        transition-all duration-200 ease-in-out
        flex items-center justify-center
        text-secondary hover:text-foreground
      "
      aria-label={`Switch to ${theme === 'light' ? 'dark' : theme === 'dark' ? 'system' : 'light'} theme`}
    >
      {getIcon()}
    </button>
  )
}
```

#### 7. Usage Example
```typescript
// components/header.tsx
import { ThemeToggle } from './theme-toggle'

export function Header() {
  return (
    <header className="border-b border-accents-2 bg-background">
      <div className="container mx-auto px-4 h-16 flex items-center justify-between">
        <h1 className="text-xl font-semibold text-foreground">What to Eat</h1>
        <ThemeToggle />
      </div>
    </header>
  )
}
```

---

## iOS Implementation (SwiftUI)

### Color System Setup

#### 1. Color Extensions
```swift
// Extensions/Color+Geist.swift
import SwiftUI

extension Color {
    // MARK: - Background Colors
    static let geistBackground = Color("GeistBackground")
    static let geistBackground2 = Color("GeistBackground2")
    static let geistForeground = Color("GeistForeground")
    static let geistSecondary = Color("GeistSecondary")
    
    // MARK: - Accent Colors
    static let accents1 = Color("Accents1")
    static let accents2 = Color("Accents2")
    static let accents3 = Color("Accents3")
    static let accents4 = Color("Accents4")
    static let accents5 = Color("Accents5")
    static let accents6 = Color("Accents6")
    static let accents7 = Color("Accents7")
    static let accents8 = Color("Accents8")
    
    // MARK: - Status Colors
    static let geistSuccess = Color("GeistSuccess")
    static let geistError = Color("GeistError")
    static let geistWarning = Color("GeistWarning")
    static let geistPurple = Color("GeistPurple")
    static let geistCyan = Color("GeistCyan")
}
```

#### 2. Color Assets Configuration
```json
// Assets.xcassets/Colors/GeistBackground.colorset/Contents.json
{
  "colors" : [
    {
      "color" : {
        "color-space" : "srgb",
        "components" : {
          "alpha" : "1.000",
          "blue" : "1.000",
          "green" : "1.000",
          "red" : "1.000"
        }
      },
      "idiom" : "universal"
    },
    {
      "appearances" : [
        {
          "appearance" : "luminosity",
          "value" : "dark"
        }
      ],
      "color" : {
        "color-space" : "srgb",
        "components" : {
          "alpha" : "1.000",
          "blue" : "0.000",
          "green" : "0.000",
          "red" : "0.000"
        }
      },
      "idiom" : "universal"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
```

#### 3. Theme Manager
```swift
// Managers/ThemeManager.swift
import SwiftUI
import Combine

class ThemeManager: ObservableObject {
    @Published var currentTheme: AppTheme = .system
    
    enum AppTheme: String, CaseIterable {
        case light = "light"
        case dark = "dark"
        case system = "system"
        
        var displayName: String {
            switch self {
            case .light: return "Light"
            case .dark: return "Dark"
            case .system: return "System"
            }
        }
        
        var icon: String {
            switch self {
            case .light: return "sun.max.fill"
            case .dark: return "moon.fill"
            case .system: return "gear"
            }
        }
    }
    
    init() {
        currentTheme = AppTheme(rawValue: UserDefaults.standard.string(forKey: "app_theme") ?? "system") ?? .system
    }
    
    func setTheme(_ theme: AppTheme) {
        currentTheme = theme
        UserDefaults.standard.set(theme.rawValue, forKey: "app_theme")
        
        // Apply theme to window
        DispatchQueue.main.async {
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let window = windowScene.windows.first else { return }
            
            switch theme {
            case .light:
                window.overrideUserInterfaceStyle = .light
            case .dark:
                window.overrideUserInterfaceStyle = .dark
            case .system:
                window.overrideUserInterfaceStyle = .unspecified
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
```

### Theme Toggle Component (iOS)

#### 4. Vercel-Style Theme Toggle Button
```swift
// Components/ThemeToggleButton.swift
import SwiftUI

struct ThemeToggleButton: View {
    @StateObject private var themeManager = ThemeManager()
    @State private var isAnimating = false
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.2)) {
                isAnimating = true
                themeManager.cycleTheme()
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                isAnimating = false
            }
        }) {
            ZStack {
                // Background
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.accents2)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.accents3, lineWidth: 1)
                    )
                
                // Icon
                Image(systemName: themeManager.currentTheme.icon)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.geistSecondary)
                    .rotationEffect(.degrees(isAnimating ? 360 : 0))
            }
        }
        .frame(width: 36, height: 36)
        .buttonStyle(PlainButtonStyle())
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.1)) {
                // Add hover effect if needed for Mac Catalyst
            }
        }
        .accessibilityLabel("Toggle theme")
        .accessibilityHint("Cycles between light, dark, and system themes")
    }
}
```

#### 5. Theme Toggle Menu (Alternative)
```swift
// Components/ThemeToggleMenu.swift
import SwiftUI

struct ThemeToggleMenu: View {
    @StateObject private var themeManager = ThemeManager()
    
    var body: some View {
        Menu {
            ForEach(ThemeManager.AppTheme.allCases, id: \.self) { theme in
                Button(action: {
                    themeManager.setTheme(theme)
                }) {
                    HStack {
                        Image(systemName: theme.icon)
                        Text(theme.displayName)
                        
                        if theme == themeManager.currentTheme {
                            Spacer()
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            Image(systemName: themeManager.currentTheme.icon)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.geistSecondary)
                .frame(width: 36, height: 36)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.accents2)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.accents3, lineWidth: 1)
                        )
                )
        }
        .menuStyle(BorderlessButtonMenuStyle())
    }
}
```

#### 6. App Integration
```swift
// WhatToEatApp.swift
import SwiftUI

@main
struct WhatToEatApp: App {
    @StateObject private var themeManager = ThemeManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(themeManager)
                .background(Color.geistBackground)
                .preferredColorScheme(colorScheme)
        }
    }
    
    private var colorScheme: ColorScheme? {
        switch themeManager.currentTheme {
        case .light:
            return .light
        case .dark:
            return .dark
        case .system:
            return nil
        }
    }
}
```

---

## Theme Toggle Component

### Design Specifications

#### Visual Design
```css
/* Toggle Button Specifications */
.theme-toggle {
  width: 36px;
  height: 36px;
  border-radius: 8px;
  border: 1px solid var(--accents-2);
  background-color: var(--geist-background-2);
  
  /* Hover State */
  &:hover {
    background-color: var(--accents-1);
    border-color: var(--accents-3);
  }
  
  /* Transition */
  transition: all 0.2s ease-in-out;
}

/* Icon Specifications */
.theme-toggle-icon {
  width: 16px;
  height: 16px;
  color: var(--geist-secondary);
  
  /* Hover State */
  .theme-toggle:hover & {
    color: var(--geist-foreground);
  }
  
  /* Animation on change */
  transition: transform 0.2s ease-in-out;
}
```

#### States & Behavior
1. **Light Mode**: Sun icon (`☀️` or `sun.max.fill`)
2. **Dark Mode**: Moon icon (`🌙` or `moon.fill`)
3. **System Mode**: Monitor/gear icon (`⚙️` or `gear`)

#### Interaction Pattern
- **Single Click/Tap**: Cycles through themes (Light → Dark → System → Light)
- **Long Press** (iOS): Opens theme selection menu
- **Keyboard**: Space/Enter to activate

---

## Cross-Platform Visual Consistency (Independent Storage)

### Design Philosophy
**Each platform maintains independent theme preferences** - no synchronization between web and mobile. This keeps the implementation simple while allowing users flexibility (e.g., dark mode on mobile, light mode on web).

### Color Matching Verification

#### Light Theme Verification
```typescript
// Test component to verify color consistency
const ColorTest = () => (
  <div className="grid grid-cols-2 gap-4 p-4">
    <div className="bg-background text-foreground p-4">
      Background: #ffffff, Text: #000000
    </div>
    <div className="bg-background-2 text-secondary p-4">
      Background-2: #fafafa, Secondary: #666666
    </div>
  </div>
)
```

```swift
// iOS color verification view
struct ColorTestView: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Rectangle()
                    .fill(Color.geistBackground)
                    .overlay(
                        Text("Background: #ffffff")
                            .foregroundColor(.geistForeground)
                    )
                
                Rectangle()
                    .fill(Color.geistBackground2)
                    .overlay(
                        Text("Background-2: #fafafa")
                            .foregroundColor(.geistSecondary)
                    )
            }
        }
        .frame(height: 100)
    }
}
```

### Platform-Independent Storage Strategy

#### Local Persistence Only (No Synchronization)
```typescript
// Web: localStorage only - no API calls
const saveTheme = (theme: string) => {
  localStorage.setItem('theme', theme)
  // No backend API call needed
}

const getTheme = (): string => {
  return localStorage.getItem('theme') || 'system'
  // No API fetch needed
}
```

```swift
// iOS: UserDefaults only - no API calls
func saveTheme(_ theme: AppTheme) {
    UserDefaults.standard.set(theme.rawValue, forKey: "app_theme")
    // No backend synchronization needed
}

func getTheme() -> AppTheme {
    let saved = UserDefaults.standard.string(forKey: "app_theme") ?? "system"
    return AppTheme(rawValue: saved) ?? .system
    // No API fetch needed
}
```

#### Benefits of Independent Storage:
- **Simplicity**: No API complexity or backend theme endpoints
- **Performance**: Instant theme switching with no network calls
- **Offline Support**: Works without internet connection
- **User Flexibility**: Different themes per device (mobile dark, web light)
- **Backend Focus**: Keeps API focused on core food recommendation features

---

## Implementation Guidelines

### Development Phases

#### Phase 1: Color System Setup (Day 1)
- [ ] Define CSS variables for web
- [ ] Create iOS color assets
- [ ] Implement base color extensions
- [ ] Test color consistency across platforms

#### Phase 2: Theme Toggle Components (Day 2)
- [ ] Build web theme toggle component
- [ ] Build iOS theme toggle component
- [ ] Implement theme cycling logic
- [ ] Add hover/press states

#### Phase 3: Integration & Testing (Day 3)
- [ ] Integrate theme providers
- [ ] Test theme persistence
- [ ] Verify accessibility compliance
- [ ] Cross-platform color verification

#### Phase 4: Polish & Optimization (Day 4)
- [ ] Smooth transition animations
- [ ] System theme detection
- [ ] Performance optimization
- [ ] Documentation completion

### Best Practices

#### Performance
```typescript
// Avoid flash of unstyled content (FOUC)
const ThemeScript = () => (
  <script
    dangerouslySetInnerHTML={{
      __html: `
        (function() {
          var theme = localStorage.getItem('theme') || 'system'
          if (theme === 'dark' || (theme === 'system' && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
            document.documentElement.classList.add('dark')
          }
        })()
      `,
    }}
  />
)
```

#### Accessibility
```css
/* Respect user's reduced motion preference */
@media (prefers-reduced-motion: reduce) {
  .theme-toggle {
    transition: none;
  }
}

/* High contrast mode support */
@media (prefers-contrast: high) {
  .theme-toggle {
    border-width: 2px;
  }
}
```

#### SEO & Meta Tags
```typescript
// Dynamic meta tags for theme
const ThemeMeta = () => {
  const { theme } = useTheme()
  
  return (
    <Head>
      <meta 
        name="theme-color" 
        content={theme === 'dark' ? '#000000' : '#ffffff'} 
      />
      <meta 
        name="color-scheme" 
        content={theme === 'system' ? 'light dark' : theme} 
      />
    </Head>
  )
}
```

---

## Code Examples

### Complete Component Examples

#### Web Component
```typescript
// components/restaurant-card.tsx
interface RestaurantCardProps {
  restaurant: Restaurant
  confidence: number
}

export function RestaurantCard({ restaurant, confidence }: RestaurantCardProps) {
  return (
    <div className="
      bg-background-2 
      border border-accents-2 
      rounded-lg p-4 
      hover:bg-accents-1 
      hover:border-accents-3
      transition-all duration-200
      shadow-small
    ">
      <div className="flex items-center justify-between mb-2">
        <h3 className="text-foreground font-semibold">{restaurant.name}</h3>
        <span className="
          bg-success text-white 
          px-2 py-1 rounded-full 
          text-sm font-medium
        ">
          {confidence}%
        </span>
      </div>
      <p className="text-secondary text-sm">
        {restaurant.cuisine} • {restaurant.priceRange} • {restaurant.distance}
      </p>
    </div>
  )
}
```

#### iOS Component
```swift
// Views/RestaurantCardView.swift
struct RestaurantCardView: View {
    let restaurant: Restaurant
    let confidence: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(restaurant.name)
                    .font(.headline)
                    .foregroundColor(.geistForeground)
                
                Spacer()
                
                Text("\(confidence)%")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.geistSuccess)
                    .cornerRadius(12)
            }
            
            Text("\(restaurant.cuisine) • \(restaurant.priceRange) • \(restaurant.distance)")
                .font(.caption)
                .foregroundColor(.geistSecondary)
        }
        .padding()
        .background(Color.geistBackground2)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.accents2, lineWidth: 1)
        )
        .cornerRadius(12)
    }
}
```

### Theme Detection
```typescript
// hooks/use-system-theme.ts
import { useEffect, useState } from 'react'

export function useSystemTheme() {
  const [systemTheme, setSystemTheme] = useState<'light' | 'dark'>('light')
  
  useEffect(() => {
    const mediaQuery = window.matchMedia('(prefers-color-scheme: dark)')
    
    const handleChange = (e: MediaQueryListEvent) => {
      setSystemTheme(e.matches ? 'dark' : 'light')
    }
    
    setSystemTheme(mediaQuery.matches ? 'dark' : 'light')
    mediaQuery.addEventListener('change', handleChange)
    
    return () => mediaQuery.removeEventListener('change', handleChange)
  }, [])
  
  return systemTheme
}
```

```swift
// Extensions/ColorScheme+System.swift
extension ColorScheme {
    static var system: ColorScheme? {
        guard let window = UIApplication.shared.windows.first else { return nil }
        return window.traitCollection.userInterfaceStyle == .dark ? .dark : .light
    }
}
```

---

*This specification ensures perfect consistency with Vercel's Geist design system while providing a seamless theme toggle experience across both iOS and web platforms.*