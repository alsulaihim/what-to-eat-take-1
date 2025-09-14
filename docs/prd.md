# Product Requirements Document (PRD)
## Food Decision Support App

**Version:** 1.0  
**Date:** 2025-09-12  
**Owner:** Alsulaihim  
**Stakeholders:** Development Team, Business Analyst  

## Executive Summary

**Topic:** Food decision-making app that helps people choose where/what to eat

**Session Goals:** Design a sophisticated, socially-powered decision support system with innovative recommendation algorithms

**Techniques Used:** Role Playing (15 min), Morphological Analysis (20 min), First Principles Thinking (15 min), Time Shifting/User Journey Mapping (20 min), Assumption Reversal/Competitive Analysis (10 min), Analogical Thinking/Monetization Strategy (10 min)

**Total Ideas Generated:** 45+ core concepts and features

**Key Themes Identified:**
- Decision paralysis is the core problem, not lack of options
- Social intelligence provides unique competitive advantage
- Real-time trending data creates better recommendations than static reviews
- Simple UX with intelligent backend is key to adoption
- B2B licensing model offers scalable revenue path

## Technique Sessions

### Role Playing - User Personas (15 minutes)

**Description:** Explored different user perspectives to understand pain points and requirements

**Ideas Generated:**
1. **Stressed Parent Persona**: Variety fatigue, conflicting dietary needs, time pressure
2. **Indecisive College Student**: Budget constraints, paralysis by choice, social validation needs
3. **Group Decision Scenarios**: Multiple preferences, compromise mechanisms needed

**Insights Discovered:**
- Users want to avoid eating same food repeatedly
- Dietary restrictions create complex group dynamics
- Social signals (what others are ordering) influence decisions
- Time pressure requires instant, confident recommendations

**Notable Connections:**
- Social feeds solve both variety problem and decision confidence
- Group size fundamentally changes recommendation algorithm needs

### Morphological Analysis - System Parameters (20 minutes)

**Description:** Systematically mapped all variables the recommendation system should consider

**Ideas Generated:**
1. **Social Data Inputs**: Current ordering trends, friend activity, search patterns, real-time behavior
2. **User Profile Data**: Dietary restrictions, past preferences, budget range, group dynamics
3. **Contextual Factors**: Time of day, weather, location type, traffic conditions
4. **Third-Party Data Sources**: Google APIs, social media feeds, event calendars
5. **Location Variables**: Home vs restaurant, indoor/outdoor, parking, walk-ability
6. **Temporal Patterns**: Day of week, seasonality, local events, rush hour timing

**Insights Discovered:**
- Google's combined API ecosystem provides comprehensive data foundation
- Real-time social signals more valuable than historical data
- Context (weather, time, events) significantly impacts food preferences
- Admin dashboard with adjustable weights enables real-time optimization

**Notable Connections:**
- Weather + social trends + personal history = powerful prediction model
- Third-party data aggregation creates unique competitive moat

### First Principles Thinking - Algorithm Design (15 minutes)

**Description:** Broke down recommendation engine to fundamental mathematical components

**Ideas Generated:**
1. **Weighted Scoring System**: Social signals + personal preferences + contextual factors
2. **Admin Dashboard Controls**: Real-time weight adjustment for different parameters
3. **Conflict Resolution Logic**: How to handle dietary restrictions vs trending foods
4. **ChatGPT Integration Strategy**: Rich context feeding for intelligent recommendations

**Insights Discovered:**
- Algorithm needs adjustable weights for different scenarios
- Open source data can provide social intelligence foundation
- Google's full API suite (Places + Trends + Maps) sufficient for MVP
- ChatGPT reasoning adds transparency and trust to recommendations

**Notable Connections:**
- Admin controls + AI reasoning = continuously improving system
- Multiple data sources create redundancy and accuracy

### User Journey Mapping - Time Shifting (20 minutes)

**Description:** Mapped complete user experience from hunger to food consumption

**Ideas Generated:**
1. **"Decide Now" Button**: Big, immediate action trigger bypasses analysis paralysis
2. **Lightning-Fast Preference Flow**: 10-second capture (party size, mode, budget)
3. **Optional "More Preferences"**: Advanced dietary/cuisine filters for power users
4. **Mode-Specific Optimization**: Delivery vs dine-out tailored recommendations
5. **Confidence Scoring Display**: 95% match with social validation reasoning
6. **Dual Toggle System**: "See More Recommendations" + "Switch Mode" options

**Insights Discovered:**
- First 5 seconds critical for user engagement
- Mode selection (delivery vs dine-out) enables better optimization
- Social validation ("Pizza up 40% locally") builds decision confidence
- Flexibility without overwhelming interface key to UX success

**Notable Connections:**
- Speed + intelligence + social proof = user adoption formula
- Simple interface hiding complex backend intelligence

### Competitive Analysis - Assumption Reversal (10 minutes)

**Description:** Challenged core assumptions of existing food apps

**Ideas Generated:**
1. **Decision Support Gap**: Current apps provide lists, not decisions
2. **Information Overload Problem**: More options create paralysis, not satisfaction
3. **Static vs Dynamic Intelligence**: Real-time trends beat historical reviews
4. **Individual vs Social Focus**: Community intelligence missing from market

**Insights Discovered:**
- Existing platforms assume people know what they want (false)
- Decision support is completely missing from current market
- Social intelligence creates unique competitive advantage
- Focus on confidence over choice quantity

**Notable Connections:**
- Market gap = massive opportunity for AI-powered decision support
- B2B licensing model leverages existing platform distribution

### Monetization Strategy - Analogical Thinking (10 minutes)

**Description:** Explored revenue models using analogies to successful tech companies

**Ideas Generated:**
1. **"Intel Inside" Model**: License recommendation engine to existing platforms
2. **Freemium Consumer Model**: Basic decisions free, premium features paid
3. **B2B First, B2C Later**: Establish with platforms, then direct consumer features
4. **Value-Based Pricing**: Per-recommendation, platform fees, or revenue sharing

**Insights Discovered:**
- Licensing creates scalable revenue without logistics complexity
- Platform partnerships provide distribution and validation
- Consumer premium features natural evolution after B2B success

## Idea Categorization

### Immediate Opportunities
*Ideas ready to implement now*

1. **Google API Integration MVP**
   - Description: Integrate Google Places + Trends + Maps APIs for core data
   - Why immediate: APIs available, well-documented, provides complete foundation
   - Resources needed: Developer time, API costs, basic infrastructure

2. **"Decide Now" Button UX**
   - Description: Simple, fast preference capture with big decision trigger
   - Why immediate: Clear UX pattern, addresses core user pain point
   - Resources needed: Frontend development, basic backend logic

3. **ChatGPT Recommendation Engine**
   - Description: AI-powered recommendation with confidence scoring and reasoning
   - Why immediate: OpenAI API available, proven technology, differentiating feature
   - Resources needed: API integration, prompt engineering, response formatting

### Future Innovations
*Ideas requiring development/research*

1. **Advanced Social Intelligence Network**
   - Description: Friend activity tracking, group decision tools, social dining features
   - Development needed: Social graph infrastructure, privacy controls, real-time updates
   - Timeline estimate: 6-12 months post-MVP

2. **Machine Learning Optimization Engine**
   - Description: Self-improving recommendation weights based on user feedback
   - Development needed: ML pipeline, feedback collection, model training infrastructure
   - Timeline estimate: 9-15 months post-launch

3. **Multi-Platform Integration Suite**
   - Description: White-label widgets for restaurant apps, delivery platforms
   - Development needed: API standardization, customizable UI components, partnership framework
   - Timeline estimate: 12-18 months

### Moonshots
*Ambitious, transformative concepts*

1. **Predictive Food Trend Engine**
   - Description: Predict local food trends 24-48 hours before they peak
   - Transformative potential: First-mover advantage for restaurants, users get ahead of trends
   - Challenges to overcome: Complex data science, real-time processing at scale

2. **AI-Powered Group Dining Coordinator**
   - Description: Automatically resolve complex group dining decisions with preference optimization
   - Transformative potential: Eliminate group dining coordination friction entirely
   - Challenges to overcome: Complex preference algorithms, social dynamics modeling

3. **Hyper-Local Food Culture Intelligence**
   - Description: Understand micro-neighborhood food preferences, cultural patterns
   - Transformative potential: Unprecedented local market insight for businesses and consumers
   - Challenges to overcome: Massive data collection, cultural sensitivity, privacy concerns

### Insights & Learnings
*Key realizations from the session*

- **Decision paralysis is the real problem**: People don't need more options, they need confident decisions
- **Social intelligence creates competitive moat**: Real-time trending data provides unique value
- **Simple UX + complex backend wins**: Hide sophistication behind intuitive interface
- **B2B licensing enables scale**: Platform partnerships provide distribution without logistics
- **Google APIs provide sufficient foundation**: Full ecosystem available for comprehensive MVP
- **Admin controls enable continuous optimization**: Real-time weight adjustment critical for success

## Action Planning

### Top 3 Priority Ideas

#### #1 Priority: MVP Development with Google APIs + ChatGPT
- **Rationale**: Core product validation, immediate market entry, leverages existing technologies
- **Next steps**: Set up development environment, integrate APIs, build basic UX flow
- **Resources needed**: Full-stack developer, API budgets, hosting infrastructure
- **Timeline**: 8-12 weeks for functional MVP

#### #2 Priority: User Testing and Feedback Loop
- **Rationale**: Validate decision support concept, optimize recommendation accuracy
- **Next steps**: Beta user recruitment, feedback collection system, analytics implementation
- **Resources needed**: User research tools, analytics platform, iteration development time
- **Timeline**: Parallel with MVP development, ongoing optimization

#### #3 Priority: Technical Architecture for Scale
- **Rationale**: Foundation for future features, platform integrations, performance at scale
- **Next steps**: Database design, API architecture, microservices planning
- **Resources needed**: DevOps expertise, cloud infrastructure, scalability planning
- **Timeline**: 4-6 weeks post-MVP launch

## Technical Architecture Requirements

## System Architecture Overview

### Distributed Architecture Pattern
```
┌─────────────────┐    ┌─────────────────┐
│   Web Frontend  │    │ Mobile Frontend │
│   (Next.js 14)  │    │   (Swift iOS)   │
└─────────┬───────┘    └─────────┬───────┘
          │                      │
          └──────────┬───────────┘
                     │ HTTP/REST APIs
          ┌──────────▼───────────┐
          │   API Gateway        │
          │   (NestJS/Express)   │
          │   ┌─────────────────┐│
          │   │ Business Logic  ││
          │   │ Authentication  ││
          │   │ Rate Limiting   ││
          │   │ Request Routing ││
          │   └─────────────────┘│
          └──────────┬───────────┘
                     │
          ┌──────────▼───────────┐
          │   Data Layer         │
          │ ┌─────┐   ┌────────┐ │
          │ │Fire-│   │Postgre-│ │
          │ │base │   │SQL     │ │
          │ │Auth │   │Core DB │ │
          │ └─────┘   └────────┘ │
          └─────────────────────┘
               │
          ┌────▼──────┐
          │ External  │
          │ APIs      │
          │ (Google,  │
          │ ChatGPT)  │
          └───────────┘
```

### Tech Stack Specifications

#### Frontend Applications (Client Layer)
- **Web Frontend**: Next.js 14+ with TypeScript, Shadcn/ui, Tailwind CSS
- **Mobile Frontend**: Swift for iOS native app (Android with React Native later)
- **UI Framework**: Shadcn/ui + Tailwind CSS + Radix UI primitives (web only)
- **Design System**: Vercel-style aesthetic, dark/light theme support
- **Client Responsibilities**: UI/UX, local state, API consumption, user authentication tokens

#### API Gateway (Business Logic Layer)
- **Framework**: NestJS (recommended) or Express.js with TypeScript
- **Architecture**: RESTful API with microservices patterns
- **Responsibilities**: Business logic, authentication validation, rate limiting, external API orchestration
- **Infrastructure**: Docker containers, horizontal scaling capability
- **API Documentation**: OpenAPI/Swagger integration

#### Data Layer
- **Authentication**: Firebase Auth (user identity, JWT tokens)
- **Core Database**: PostgreSQL (user preferences, app data, analytics)
- **Session Management**: JWT tokens validated by API Gateway
- **Data Encryption**: At-rest and in-transit encryption

#### External Services
- **Core APIs**: Google Places API, Google Trends API, Google Maps API, OpenAI ChatGPT API
- **Intelligence APIs**: 
  - Weather Intelligence: OpenWeatherMap API, WeatherAPI
  - Event Intelligence: Eventbrite API, Ticketmaster API, Sports APIs
  - **Social Media Intelligence: Apify Scraping Platform**
    - Instagram Scraper: `apify/instagram-scraper`
    - Twitter Scraper: `apify/twitter-scraper`
    - Reddit Scraper: `apify/reddit-scraper`
    - TikTok Scraper: `apify/tiktok-scraper`
    - YouTube Scraper: `apify/youtube-scraper`
    - Facebook Pages Scraper: `apify/facebook-pages-scraper`
  - Economic Intelligence: Federal Reserve APIs, Bureau of Labor Statistics API
  - Health Intelligence: CDC APIs, OpenWeatherMap Air Quality API (Global)
  - Demographics Intelligence: US Census Bureau APIs
  - Traditional Media Intelligence: News APIs, Entertainment APIs
- **Integration**: All external API calls handled exclusively by API Gateway
- **No Restaurant Dependencies**: System relies entirely on public APIs and AI intelligence

## API Gateway Detailed Specifications

### NestJS API Gateway Architecture (Recommended)

#### Core Modules Structure
```typescript
src/
├── auth/
│   ├── auth.module.ts
│   ├── firebase-auth.guard.ts
│   └── jwt.strategy.ts
├── recommendations/
│   ├── recommendations.module.ts
│   ├── recommendations.controller.ts
│   └── recommendations.service.ts
├── intelligence/
│   ├── intelligence.module.ts
│   ├── intelligence.controller.ts
│   ├── intelligence.service.ts
│   ├── weather/
│   │   ├── weather-intelligence.service.ts
│   │   └── weather-food-correlation.service.ts
│   ├── events/
│   │   ├── event-intelligence.service.ts
│   │   └── event-food-impact.service.ts
│   ├── sentiment/
│   │   ├── sentiment-analysis.service.ts
│   │   └── food-sentiment.service.ts
│   ├── economic/
│   │   ├── economic-intelligence.service.ts
│   │   └── economic-dining-impact.service.ts
│   ├── health/
│   │   ├── health-intelligence.service.ts
│   │   └── health-food-correlation.service.ts
│   ├── demographics/
│   │   ├── demographics.service.ts
│   │   └── cultural-food-patterns.service.ts
│   ├── temporal/
│   │   ├── temporal-intelligence.service.ts
│   │   └── behavioral-patterns.service.ts
│   └── media/
│       ├── media-intelligence.service.ts
│       └── media-food-influence.service.ts
├── external-apis/
│   ├── google/
│   │   ├── places.service.ts
│   │   ├── trends.service.ts
│   │   └── maps.service.ts
│   ├── openai/
│   │   └── chatgpt.service.ts
│   ├── apify/
│   │   ├── apify-client.service.ts
│   │   ├── instagram-scraper.service.ts
│   │   ├── twitter-scraper.service.ts
│   │   ├── reddit-scraper.service.ts
│   │   ├── tiktok-scraper.service.ts
│   │   ├── youtube-scraper.service.ts
│   │   └── facebook-scraper.service.ts
│   ├── weather/
│   │   ├── openweather.service.ts
│   │   └── weatherapi.service.ts
│   ├── events/
│   │   ├── eventbrite.service.ts
│   │   └── ticketmaster.service.ts
│   ├── news/
│   │   └── newsapi.service.ts
│   └── government/
│       ├── census.service.ts
│       ├── fed.service.ts
│       └── cdc.service.ts
├── users/
│   ├── users.module.ts
│   ├── users.controller.ts
│   └── users.service.ts
└── common/
    ├── guards/
    ├── interceptors/
    ├── dto/
    └── types/
        └── intelligence.types.ts
```

#### API Gateway Responsibilities

**Authentication Layer**
- Validate Firebase JWT tokens from both web and mobile clients
- Implement rate limiting per user/IP address
- Handle session management and token refresh
- Provide unified auth validation for all endpoints

**Business Logic Layer**
- Process food recommendation requests
- Orchestrate external API calls (Google APIs + ChatGPT)
- Implement recommendation algorithm with configurable weights
- Handle user preference management and storage

**Data Access Layer**
- CRUD operations for user profiles in PostgreSQL
- Cache frequently accessed data (Redis recommended)
- Manage user preference persistence
- Analytics data collection and storage

**External API Integration**
- Google Places API integration with rate limiting
- Google Trends API for social intelligence data
- Google Maps API for location services
- ChatGPT API for recommendation generation
- API cost monitoring and usage tracking

#### API Endpoints Specification

**Authentication Endpoints**
```typescript
POST /api/auth/validate-token    // Validate Firebase token
POST /api/auth/refresh-token     // Refresh expired tokens  
DELETE /api/auth/logout          // Logout user
```

**User Management Endpoints**
```typescript
GET /api/users/profile           // Get user profile
PUT /api/users/profile           // Update user profile
PUT /api/users/preferences       // Update food preferences
DELETE /api/users/account        // Delete user account
```

**Recommendation Endpoints**
```typescript
POST /api/recommendations        // Get food recommendations
POST /api/recommendations/batch  // Bulk recommendation requests
GET /api/recommendations/history // User recommendation history
```

**Intelligence Endpoints**
```typescript
GET /api/intelligence/weather-correlation    // Weather-food correlation analysis
GET /api/intelligence/event-impact          // Event-driven food behavior prediction
GET /api/intelligence/economic-impact       // Economic factors affecting dining
GET /api/intelligence/health-correlation    // Health trends and food recommendations
GET /api/intelligence/demographic-patterns  // Cultural and demographic food patterns
GET /api/intelligence/temporal-behavior     // Time-based food behavior analysis
POST /api/intelligence/comprehensive        // Comprehensive multi-layer intelligence analysis
```

**Apify Social Media Intelligence Endpoints**
```typescript
POST /api/apify/instagram/food-trends       // Instagram food trend analysis via Apify
POST /api/apify/twitter/food-mentions      // Twitter food mentions and sentiment
POST /api/apify/reddit/food-discussions    // Reddit food community discussions
POST /api/apify/tiktok/viral-food-content  // TikTok viral food videos analysis
POST /api/apify/youtube/food-reviews       // YouTube food review analysis
POST /api/apify/facebook/food-pages        // Facebook food page activity
GET /api/apify/scraping-status/{job_id}    // Check Apify scraping job status
POST /api/apify/social-comprehensive       // Multi-platform social intelligence
GET /api/apify/usage-metrics               // Apify usage and cost tracking
```

**Demographic Intelligence Endpoints**
```typescript
POST /api/intelligence/demographic-matching    // Find similar users for recommendation enhancement
GET /api/intelligence/nationality-trends/{nationality}  // Food trends by nationality
GET /api/intelligence/age-group-preferences/{ageGroup}  // Food preferences by age group
GET /api/intelligence/gender-food-patterns/{gender}     // Food patterns by gender
POST /api/intelligence/cultural-fusion-analysis        // Multi-cultural food preferences
GET /api/intelligence/demographic-similarity           // Calculate user similarity scores
POST /api/intelligence/personalized-social-trends      // Social trends filtered by demographics
```

**Admin Endpoints**
```typescript
GET /api/admin/api-usage        // API usage statistics
PUT /api/admin/algorithm-weights // Update recommendation weights
GET /api/admin/user-analytics   // User behavior analytics
GET /api/admin/intelligence-metrics // Intelligence service performance metrics
```

## Firebase Integration Patterns

### Authentication Flow
```typescript
// Frontend (Next.js/Swift) Flow:
1. User signs in via Firebase Auth SDK
2. Frontend receives Firebase JWT token
3. Frontend includes token in all API Gateway requests
4. API Gateway validates token with Firebase Admin SDK
5. API Gateway proceeds with business logic

// API Gateway Firebase Integration:
import { Injectable } from '@nestjs/common';
import * as admin from 'firebase-admin';

@Injectable()
export class FirebaseAuthService {
  async verifyIdToken(idToken: string) {
    return admin.auth().verifyIdToken(idToken);
  }
}
```

### Data Separation Strategy
```typescript
// Firebase: Authentication only
interface FirebaseUser {
  uid: string;
  email: string;
  displayName: string;
  photoURL?: string;
  provider: string;
}

// PostgreSQL: Application data
interface UserProfile {
  firebaseUid: string;  // References Firebase user
  preferences: {
    dietaryRestrictions: string[];
    cuisinePreferences: string[];
    budgetRange: string;
    defaultPartySize: number;
  };
  appData: {
    recommendationHistory: RecommendationRecord[];
    favoriteRestaurants: string[];
    createdAt: Date;
    lastActive: Date;
  };
}
```

### Security Implementation
- **Token Validation**: All API Gateway endpoints validate Firebase tokens
- **Role-Based Access**: Admin endpoints require elevated permissions
- **Rate Limiting**: Implement per-user API rate limits
- **CORS Configuration**: Restrict to known frontend domains
- **Input Validation**: Sanitize all user inputs before processing
- **Error Handling**: Never expose internal system details in API responses

### Development Environment
- **Version Control**: Git with feature branch workflow (main/develop/feature branches)
- **CI/CD**: Automated testing, linting, and deployment pipeline
- **Monitoring**: Application performance monitoring and user analytics
- **Scaling**: Microservices architecture ready for horizontal scaling
- **Code Quality**: ESLint, Prettier, TypeScript strict mode

## Intelligence Services Architecture

### Multi-Layer Intelligence System

#### Design Philosophy
The intelligence system enhances food recommendations through **eight independent intelligence layers** that analyze real-time data from public APIs. Each layer feeds into the ChatGPT recommendation engine, creating sophisticated decision support without any restaurant dependencies.

#### Intelligence Layer Specifications

### 1. Weather Intelligence Service
**Purpose**: Correlate weather conditions with food preferences and dining behavior

**Data Sources**: OpenWeatherMap API, WeatherAPI, National Weather Service

**Intelligence Analysis**:
```typescript
interface WeatherIntelligence {
  weather_context: {
    current_conditions: string;
    forecast: string;
    air_quality: number;
    pollen_count: string;
  };
  food_correlation: {
    temperature_impact: number;    // Food preference shift based on temp
    precipitation_effect: string;  // Indoor/outdoor dining preference
    seasonal_trends: string[];     // Seasonal food preferences
    comfort_food_trigger: boolean; // Weather-driven comfort food needs
  };
  recommendations: {
    cuisine_boost: string[];       // Weather-appropriate cuisines
    temperature_preference: string; // Hot/cold food recommendations
    dining_mode: string;          // Delivery/dine-out preference
  };
}
```

### 2. Event Intelligence Service
**Purpose**: Analyze local events impact on food availability and preferences

**Data Sources**: Eventbrite API, Ticketmaster API, Sports APIs, Transit APIs

**Intelligence Analysis**:
```typescript
interface EventIntelligence {
  local_events: {
    sports_events: Event[];
    cultural_events: Event[];
    business_conferences: Event[];
    transportation_disruptions: Event[];
  };
  impact_analysis: {
    restaurant_demand: number;     // Predicted demand increase/decrease
    traffic_impact: string;       // Transportation difficulty level
    crowd_displacement: string[]; // Areas to avoid due to crowds
    alternative_areas: string[];  // Recommended dining areas
  };
  timing_optimization: {
    pre_event_dining: string;     // Optimal dining time before events
    post_event_alternatives: string[]; // Less crowded options after events
  };
}
```

### 3. Social Media Intelligence Service (Apify-Powered)
**Purpose**: Analyze real-time social media trends, sentiment, and viral food content across multiple platforms

**Data Sources**: Apify Social Media Scrapers (Instagram, Twitter, Reddit, TikTok, YouTube, Facebook)

**Apify Integration Architecture**:
```typescript
interface ApifyScrapingConfig {
  instagram: {
    hashtags: string[];           // #foodie, #restaurant, #[location]food
    location_tags: string[];      // Geographic targeting
    results_limit: number;        // Posts to analyze (100-500)
    include_stories: boolean;     // Instagram Stories analysis
  };
  twitter: {
    keywords: string[];           // Food-related search terms
    location: string;             // Geographic bounds
    max_tweets: number;           // Tweet limit (200-1000)
    include_retweets: boolean;    // Retweet analysis
  };
  reddit: {
    subreddits: string[];         // r/food, r/[city], r/restaurant
    search_terms: string[];       // Food keywords
    post_types: ['posts', 'comments']; // Content types
    time_filter: '24h' | '7d' | '30d';  // Time range
  };
  tiktok: {
    hashtags: string[];           // #foodtok, #restaurant, #[city]eats
    keywords: string[];           // Food trend keywords
    video_limit: number;          // Videos to analyze (50-200)
  };
  youtube: {
    search_queries: string[];     // "best restaurants [city]", food reviews
    channel_ids: string[];        // Food influencer channels
    video_limit: number;          // Videos to analyze (100-300)
  };
  facebook: {
    page_urls: string[];          // Restaurant/food pages
    keywords: string[];           // Food-related terms
    post_limit: number;           // Posts to analyze (100-200)
  };
}

interface ApifySocialIntelligence {
  platform_data: {
    instagram: {
      posts_analyzed: number;
      trending_hashtags: string[];
      viral_restaurants: string[];
      user_sentiment: number;      // -1 to 1
      engagement_metrics: {
        avg_likes: number;
        avg_comments: number;
        top_influencers: string[];
      };
    };
    twitter: {
      tweets_analyzed: number;
      trending_topics: string[];
      mention_sentiment: number;
      retweet_velocity: number;    // Viral spread rate
      influence_metrics: {
        verified_mentions: number;
        follower_reach: number;
      };
    };
    reddit: {
      discussions_analyzed: number;
      hot_topics: string[];
      community_recommendations: string[];
      upvote_sentiment: number;
      subreddit_activity: {
        [subreddit: string]: {
          post_count: number;
          engagement_score: number;
        };
      };
    };
    tiktok: {
      videos_analyzed: number;
      viral_food_trends: string[];
      hashtag_performance: {
        [hashtag: string]: {
          video_count: number;
          total_views: number;
          engagement_rate: number;
        };
      };
      creator_influence: {
        top_creators: string[];
        trend_adoption_rate: number;
      };
    };
    youtube: {
      videos_analyzed: number;
      review_sentiment: number;
      channel_recommendations: string[];
      trending_food_content: string[];
      subscriber_influence: number;
    };
    facebook: {
      posts_analyzed: number;
      page_engagement: number;
      event_mentions: string[];
      community_sentiment: number;
    };
  };
  
  cross_platform_analysis: {
    unified_sentiment: number;     // Combined sentiment across platforms
    viral_convergence: string[];   // Trends appearing on multiple platforms
    platform_influence_ranking: string[]; // Most influential platforms for trends
    trend_lifecycle: {
      emerging: string[];          // New trends starting
      peak: string[];             // Currently viral
      declining: string[];        // Fading trends
    };
  };

  demographic_intelligence: {
    nationality_preferences: {
      [nationality: string]: {
        trending_cuisines: string[];
        preference_strength: number;    // 0-1 strength of preference
        authenticity_importance: number; // How much authenticity matters
        spice_preference: number;       // Average spice tolerance 1-5
        viral_dishes: string[];         // Currently viral among this nationality
      };
    };
    age_group_trends: {
      [ageGroup: string]: {
        trending_foods: string[];
        social_platform_influence: {   // Which platforms influence this age group most
          instagram: number;
          tiktok: number;
          twitter: number;
          reddit: number;
        };
        adventurousness_score: number; // Willingness to try new foods 1-5
        budget_preferences: string[];   // Preferred budget ranges
        viral_content_types: string[]; // What type of content goes viral
      };
    };
    gender_patterns: {
      [gender: string]: {
        cuisine_preferences: string[];
        health_consciousness: number;   // Health-focused food choices 1-5
        sharing_behavior: number;      // Likelihood to share food content 1-5
        influence_channels: string[];  // Which platforms/influencers they follow
      };
    };
    cultural_fusion_analysis: {
      [culturalMix: string]: {        // e.g., "Korean-American", "Italian-British"
        fusion_food_popularity: number;
        traditional_vs_modern: number; // Preference ratio
        trending_fusion_dishes: string[];
      };
    };
  };

  ai_social_insights: {
    authenticity_score: number;   // Real vs sponsored content ratio
    trend_sustainability: number; // Likelihood trend will continue
    local_vs_global: 'local' | 'global' | 'mixed'; // Trend scope
    demographic_appeal: string[]; // Target demographics
    optimal_recommendation_timing: string; // Best time to recommend trending items
    similarity_matching: {
      nationality_match_strength: number;  // How well trends match user's nationality
      age_group_relevance: number;        // How relevant trends are to user's age
      gender_alignment: number;           // How well trends align with user's gender
      cultural_resonance: number;         // Overall cultural alignment score
    };
  };

  cost_tracking: {
    apify_units_consumed: number;
    estimated_monthly_cost: number;
    cost_per_intelligence_query: number;
    optimization_suggestions: string[];
  };
}
```

**Apify Scraping Workflow**:
```typescript
class ApifyFoodTrendService {
  private apifyClient = new ApifyApi({ 
    token: process.env.APIFY_TOKEN,
    defaultRequestOptions: {
      timeout: 60000 // 60 second timeout
    }
  });

  async orchestrateSocialIntelligence(location: string, foodCategories: string[]) {
    // Parallel scraping across platforms
    const scrapingJobs = await Promise.allSettled([
      this.scrapeInstagram(location, foodCategories),
      this.scrapeTwitter(location, foodCategories), 
      this.scrapeReddit(location, foodCategories),
      this.scrapeTikTok(location, foodCategories),
      this.scrapeYouTube(location, foodCategories),
      this.scrapeFacebook(location, foodCategories)
    ]);

    // Process and analyze results
    const socialIntelligence = this.analyzeCrossPlatformData(scrapingJobs);
    
    // Generate AI insights using ChatGPT
    const aiInsights = await this.generateAIInsights(socialIntelligence);
    
    return {
      ...socialIntelligence,
      ai_insights: aiInsights,
      timestamp: new Date().toISOString(),
      confidence_score: this.calculateConfidenceScore(socialIntelligence)
    };
  }

  async scrapeInstagram(location: string, categories: string[]) {
    const hashtags = this.generateLocationHashtags(location, categories);
    
    const run = await this.apifyClient.actor("apify/instagram-scraper").call({
      hashtags: hashtags,
      resultsLimit: 200,
      addParentData: false,
      onlyPosts: true,
      extendOutputFunction: `($) => {
        return {
          foodMentions: $.caption?.match(/(restaurant|food|delicious|yummy|tasty)/gi)?.length || 0,
          locationRelevant: $.caption?.toLowerCase().includes('${location.toLowerCase()}') || false,
          engagementRate: ($.likes + $.comments) / Math.max($.followerCount, 1000)
        }
      }`
    });

    return this.processInstagramResults(run);
  }

  private generateLocationHashtags(location: string, categories: string[]): string[] {
    const baseHashtags = ['#foodie', '#restaurant', '#delicious', '#yummy'];
    const locationHashtags = [`#${location.toLowerCase().replace(/\s+/g, '')}food`, `#${location.toLowerCase().replace(/\s+/g, '')}eats`];
    const categoryHashtags = categories.map(cat => `#${cat.toLowerCase()}`);
    
    return [...baseHashtags, ...locationHashtags, ...categoryHashtags];
  }
}
```

### 4. Economic Intelligence Service
**Purpose**: Factor economic conditions into dining behavior predictions

**Data Sources**: Federal Reserve APIs, Bureau of Labor Statistics, Gas Price APIs

**Intelligence Analysis**:
```typescript
interface EconomicIntelligence {
  economic_indicators: {
    local_unemployment: number;
    gas_prices: number;
    food_inflation: number;
    consumer_confidence: number;
  };
  dining_behavior_impact: {
    budget_shift: string;         // Trend toward budget/premium dining
    delivery_sensitivity: number; // Gas price impact on delivery
    value_seeking: boolean;       // Increased deal/coupon seeking
    category_preferences: string[]; // Fast-casual vs fine dining trends
  };
}
```

### 5. Health Intelligence Service
**Purpose**: Correlate public health trends with nutritional food recommendations

**Data Sources**: CDC APIs, OpenWeatherMap Air Quality API, Health.gov APIs

**Intelligence Analysis**:
```typescript
interface HealthIntelligence {
  health_trends: {
    flu_activity: string;
    air_quality_index: number;
    allergy_forecast: string;
    fitness_season: string;       // Marathon training, beach season, etc.
  };
  nutritional_recommendations: {
    immune_boost_foods: string[]; // Vitamin C, zinc-rich options
    respiratory_considerations: string[]; // Foods to avoid/prefer
    anti_inflammatory: string[];  // Allergy season recommendations
    performance_nutrition: string[]; // Athletic performance foods
  };
}
```

### 6. Demographics Intelligence Service
**Purpose**: Understand cultural and demographic food preferences in the area

**Data Sources**: US Census Bureau APIs, Demographics APIs

**Intelligence Analysis**:
```typescript
interface DemographicsIntelligence {
  area_profile: {
    median_age: number;
    education_level: string;
    income_bracket: string;
    cultural_diversity: {
      [ethnicity: string]: number; // Percentage breakdown
    };
  };
  food_culture_correlation: {
    authenticity_expectations: string[]; // Cuisines expected to be authentic
    fusion_acceptance: number;    // Openness to fusion cuisines
    experimental_dining: number;  // Willingness to try new foods
    cultural_food_events: string[]; // Local cultural food celebrations
  };
}
```

### 7. Temporal Intelligence Service
**Purpose**: Analyze time-based patterns in food behavior and preferences

**Data Sources**: Google Trends, Public Research Datasets

**Intelligence Analysis**:
```typescript
interface TemporalIntelligence {
  time_context: {
    current_time: string;
    day_of_week: string;
    seasonal_period: string;
    local_time_zone: string;
  };
  behavioral_patterns: {
    energy_state: string;         // Human energy levels at current time
    craving_predictions: string[]; // Typical cravings for this time
    social_dining_likelihood: number; // Likelihood of group dining
    meal_timing: string;          // Meal vs snack timing
  };
}
```

### 8. Media Intelligence Service
**Purpose**: Track media influence on food trends and viral content impact

**Data Sources**: News APIs, Entertainment APIs, Social Media APIs

**Intelligence Analysis**:
```typescript
interface MediaIntelligence {
  media_trends: {
    viral_food_content: string[]; // TikTok, YouTube viral food content
    celebrity_influence: string[]; // Celebrity chef/restaurant mentions
    tv_show_impact: string[];     // Food shows driving trends
    news_coverage: string[];      // Local food news and reviews
  };
  trend_prediction: {
    peak_interest_timing: string; // When trends typically peak
    geographic_spread: string;    // How trends spread geographically
    sustainability: number;       // Likelihood of trend persistence
  };
}
```

### Intelligence Integration Architecture

#### Comprehensive Intelligence Endpoint
```typescript
POST /api/intelligence/comprehensive
{
  "location": "San Francisco, CA",
  "radius": 10,
  "user_context": {
    "preferences": ["Asian", "vegetarian-friendly"],
    "budget": "$$",
    "group_size": 2,
    "mode": "dine-out"
  },
  "demographic_context": {
    "nationality": "Korean-American",
    "age_group": "25-34",
    "gender": "female",
    "cultural_background": ["Korean", "American"],
    "spice_tolerance": 4,
    "prefer_authentic": true,
    "adventurousness": 3,
    "similarity_weights": {
      "nationality": 0.8,
      "age_group": 0.6,
      "gender": 0.4,
      "cultural_background": 0.7
    }
  }
}

Response: {
  "intelligence_summary": {
    "weather_factor": 0.85,      // Cold weather boosts comfort food
    "event_impact": 0.3,         // Low event interference
    "social_media_boost": 0.95,  // ENHANCED: Strong across all platforms
    "economic_factor": 0.7,      // Moderate economic pressure
    "health_consideration": 0.6, // Flu season - immune boosting foods
    "demographic_match": 0.98,   // ENHANCED: High similarity with Korean-Americans 25-34
    "temporal_optimal": 0.8,     // Good timing for dinner
    "traditional_media": 0.75    // Korean food trending from Netflix show
  },
  "demographic_intelligence": {
    "nationality_matching": {
      "korean_american_trends": "Korean BBQ trending 450% among Korean-Americans vs 300% general population",
      "authenticity_preference": "87% of similar users prefer traditional banchan over fusion",
      "spice_level_match": "Korean-American women 25-34 average spice preference: 4.2/5 (matches user: 4/5)"
    },
    "age_group_insights": {
      "25_34_preferences": "Instagram and TikTok drive 73% of food discoveries for this age group",
      "trending_content": "Korean corn cheese viral among 25-34 females (2.1M TikTok views)",
      "budget_alignment": "$$ budget preferred by 68% of similar demographic"
    },
    "gender_patterns": {
      "female_food_trends": "Korean women highly value authentic flavors and health-conscious options",
      "sharing_behavior": "89% likelihood of Instagram food posting in this demographic",
      "influence_sources": "Food influencers like @maangchi drive Korean food trends for similar users"
    },
    "cultural_fusion_analysis": {
      "korean_american_preferences": "60% prefer traditional Korean, 40% enjoy Korean-American fusion",
      "trending_dishes": "Korean fried chicken, bibimbap bowls, Korean corn dogs trending among similar users"
    }
  },
  "apify_social_intelligence": {
    "instagram_buzz": "Korean BBQ featured in 340 posts (+400% from last week)",
    "twitter_mentions": "Trending #1 in SF food mentions (2.3K tweets)",
    "reddit_consensus": "Top recommendation in 5 food subreddits",
    "tiktok_viral": "3 viral Korean BBQ videos this week (1.2M total views)",
    "youtube_reviews": "4 major food reviewers covered Korean spots",
    "facebook_activity": "SF Foodies group: 89% positive Korean food sentiment",
    "demographic_filtered_buzz": "Korean-American women 25-34 engagement rate 340% higher on Korean food content"
  },
  "similarity_scoring": {
    "users_analyzed": 1847,      // Similar demographic profiles analyzed
    "nationality_match": 0.95,   // Very high Korean-American alignment
    "age_group_match": 0.88,     // Strong 25-34 alignment
    "gender_match": 0.78,        // Good female preference alignment
    "cultural_match": 0.92,      // Excellent Korean-American cultural fit
    "overall_similarity": 0.91   // 91% similar user preference match
  },
  "ai_recommendation_context": "EXCEPTIONAL demographic alignment: Korean BBQ trending 450% among Korean-Americans vs 300% general population. Your profile matches 91% similarity with 1,847 users who highly rated Korean BBQ this week. Korean-American women 25-34 show 340% higher engagement with Korean food content. Strong authenticity preference (87% prefer traditional banchan) aligns with your preference. Instagram/TikTok viral content in your demographic confirms trend strength. Perfect storm: social media buzz + cultural alignment + demographic similarity = highest confidence recommendation.",
  "confidence_score": 98       // ENHANCED: Demographic similarity boosts confidence
}
```

### Apify Cost Analysis & Optimization

#### Projected Monthly Costs (Based on Usage Patterns)
```typescript
interface ApifyCostBreakdown {
  platform_costs: {
    instagram: {
      monthly_scrapes: 720;        // 24 scrapes/day (hourly during peak)
      avg_results_per_scrape: 200;
      apify_units_per_scrape: 2.5;
      monthly_units: 1800;
      estimated_cost: "$45-60";
    };
    twitter: {
      monthly_scrapes: 1440;       // 48 scrapes/day (30min intervals)
      avg_results_per_scrape: 300;
      apify_units_per_scrape: 1.8;
      monthly_units: 2592;
      estimated_cost: "$65-85";
    };
    reddit: {
      monthly_scrapes: 480;        // 16 scrapes/day (90min intervals)
      avg_results_per_scrape: 150;
      apify_units_per_scrape: 1.2;
      monthly_units: 576;
      estimated_cost: "$15-25";
    };
    tiktok: {
      monthly_scrapes: 240;        // 8 scrapes/day (3hr intervals)
      avg_results_per_scrape: 100;
      apify_units_per_scrape: 3.5;
      monthly_units: 840;
      estimated_cost: "$35-50";
    };
    youtube: {
      monthly_scrapes: 120;        // 4 scrapes/day (6hr intervals)
      avg_results_per_scrape: 50;
      apify_units_per_scrape: 4.0;
      monthly_units: 480;
      estimated_cost: "$20-30";
    };
    facebook: {
      monthly_scrapes: 240;        // 8 scrapes/day (3hr intervals)
      avg_results_per_scrape: 75;
      apify_units_per_scrape: 2.0;
      monthly_units: 480;
      estimated_cost: "$15-25";
    };
  };
  
  optimization_strategies: {
    intelligent_scheduling: {
      peak_hours: "11am-2pm, 6pm-9pm local time",
      reduced_off_hours: "50% fewer scrapes during low-activity periods",
      cost_savings: "25-35%"
    };
    
    result_caching: {
      cache_duration: "15-30 minutes for trending content",
      redundancy_reduction: "Skip scraping if no new significant activity",
      cost_savings: "20-30%"
    };
    
    geo_targeting: {
      location_radius: "Focus on specific geographic areas",
      relevance_filtering: "Pre-filter irrelevant content",
      cost_savings: "15-25%"
    };
  };
  
  total_monthly_estimate: {
    without_optimization: "$195-275",
    with_optimization: "$130-180",
    cost_per_recommendation: "$0.08-0.15",
    break_even_users: "1,000-1,500 monthly active users"
  };
}
```

#### Apify Integration Best Practices
```typescript
// Cost-optimized scraping configuration
const optimizedScrapingConfig = {
  rate_limiting: {
    max_concurrent_actors: 3,     // Prevent rate limiting penalties
    delay_between_requests: 2000, // 2 second delays
    respect_robot_txt: true       // Automatic compliance
  },
  
  error_handling: {
    max_retries: 2,
    timeout_per_actor: 300000,    // 5 minute timeout
    fallback_to_cache: true       // Use cached data if scraping fails
  },
  
  data_efficiency: {
    minimal_fields: true,         // Only scrape needed data fields
    compress_results: true,       // Gzip compression for large datasets
    incremental_updates: true     // Only scrape new content since last run
  },
  
  monitoring: {
    cost_alerts: {
      daily_budget_limit: 15,     // $15/day limit
      usage_threshold: 0.8        // Alert at 80% of budget
    },
    performance_tracking: {
      success_rate_threshold: 0.95,
      average_response_time_limit: 30000 // 30 seconds
    }
  }
}
```

## UI/UX Design System

### Design Philosophy
- **Vercel Geist aesthetic**: Clean, minimal, modern interface following Vercel's exact design system
- **Mobile-first responsive design**: Optimized for all screen sizes
- **Accessibility compliant**: WCAG 2.1 AA standards
- **Performance focused**: Fast loading, smooth animations
- **Theme consistency**: Seamless dark/light theme toggle across web and mobile platforms

### Component Library: Shadcn/ui Integration

#### Core UI Components
```bash
# Required Shadcn/ui components to install
npx shadcn-ui@latest add button card badge dialog select toggle progress
npx shadcn-ui@latest add avatar tabs separator collapsible
# Intelligence UI components
npx shadcn-ui@latest add alert tooltip popover skeleton chart
```

#### Screen-Specific Component Usage

**Landing Screen:**
- `Button` (size="lg") - Primary "Decide Now" CTA
- Typography utilities for hero text
- Responsive layout containers

**Preference Flow:**
- `Card` with `CardHeader`, `CardTitle`, `CardContent`
- `Select` with `SelectTrigger`, `SelectValue`, `SelectContent`, `SelectItem`
- `Button` variants (outline, ghost) for options
- `Collapsible` for "More Preferences" section

**Recommendations Display:**
- `Card` for restaurant listings with hover effects
- `Badge` for confidence scores and trending indicators  
- `Progress` component for match confidence visualization
- `Avatar` for restaurant logos/images
- `Separator` for content division

**Restaurant Detail:**
- `Tabs` with `TabsList`, `TabsTrigger`, `TabsContent`
- Action buttons for external platform integration
- Information grid layouts

**Intelligence Features UI Components:**

**Weather Intelligence Display:**
- `Alert` component for weather-driven food suggestions
- `Badge` with weather icons for temperature/conditions
- `Tooltip` for detailed weather-food correlation explanations

**Event Intelligence Display:**
- `Popover` for event impact details
- `Badge` variants for traffic/crowd warnings
- `Alert` for time-sensitive event recommendations

**Social Media Intelligence Display (Apify-Powered):**
- `Chart` component for multi-platform sentiment visualization
- `Badge` with platform icons (Instagram, Twitter, TikTok, Reddit) and trend arrows
- `Progress` bars for cross-platform engagement scores
- `Alert` for viral content notifications ("Trending on 4 platforms!")
- `Tooltip` with detailed platform breakdown on hover
- `Skeleton` for real-time scraping status ("Analyzing Instagram... 45% complete")
- `Card` grid for platform-specific insights with engagement metrics

**Economic Intelligence Display:**
- `Badge` for budget-friendly indicators
- `Alert` for economic impact notifications
- `Tooltip` for value recommendation explanations

**Health Intelligence Display:**
- `Badge` with health icons for immune-boosting foods
- `Alert` for allergy/global air quality food recommendations
- `Collapsible` for detailed nutritional benefits

**Comprehensive Intelligence Summary:**
- `Card` with multi-section intelligence breakdown
- `Progress` component for overall confidence score
- `Separator` between different intelligence layers
- `Skeleton` for loading states during intelligence processing

**Intelligence-Enhanced Recommendation Cards:**
```typescript
interface IntelligentRecommendationCard {
  restaurant: Restaurant;
  intelligence_indicators: {
    weather_match: number;      // 0-100 weather appropriateness
    event_optimal: boolean;     // Optimal timing considering events
    sentiment_boost: number;    // Trending sentiment boost
    economic_fit: string;       // Budget alignment indicator
    health_benefit: string[];   // Health considerations
    cultural_authentic: boolean; // Cultural authenticity match
    media_trending: boolean;    // Viral/trending indicator
  };
  ai_explanation: string;       // ChatGPT reasoning for recommendation
}
```

**Real-Time Intelligence Feed:**
- `Alert` component for live updates
- `Badge` with pulse animation for "trending now" indicators
- `Tooltip` for intelligence source explanations
- Auto-refresh every 5 minutes with `Skeleton` loading states

## Theme System - Vercel Geist Integration

### Theme Toggle Requirements

#### Core Theme Modes
- **Light Theme**: Pure white (#ffffff) background with black (#000000) text
- **Dark Theme**: Pure black (#000000) background with white (#ffffff) text  
- **System Theme**: Automatically follows user's device preference
- **Cycling Behavior**: Light → Dark → System → Light (single click/tap)

#### Cross-Platform Implementation
**Web Platform (Next.js):**
```typescript
// Theme Provider with next-themes
<ThemeProvider attribute="class" defaultTheme="system" enableSystem themes={['light', 'dark']}>
  {children}
</ThemeProvider>
```

**Mobile Platform (iOS/SwiftUI):**
```swift
// Theme Manager with UserDefaults persistence
enum AppTheme: String, CaseIterable {
  case light = "light"
  case dark = "dark" 
  case system = "system"
}
```

#### Theme Toggle Component Specifications
- **Size**: 36x36px (web) / 36x36 points (iOS)
- **Border**: 1px solid border with accent color
- **Icons**: Sun (light), Moon (dark), Monitor/Gear (system)
- **Animation**: 200ms ease-in-out transitions
- **Position**: Header/navigation bar (consistent placement)

### Vercel Geist Color System

#### CSS Variables (Web)
```css
:root {
  /* Light Theme */
  --geist-background: #ffffff;
  --geist-foreground: #000000;
  --geist-background-2: #fafafa;
  --geist-secondary: #666666;
  
  /* Accent Scale */
  --accents-1: #fafafa;
  --accents-2: #eaeaea;
  --accents-3: #999999;
  --accents-4: #888888;
  --accents-5: #666666;
  --accents-6: #444444;
  --accents-7: #333333;
  --accents-8: #111111;
}

.dark {
  /* Dark Theme */
  --geist-background: #000000;
  --geist-foreground: #ffffff;
  --geist-background-2: #111111;
  --geist-secondary: #888888;
  
  /* Inverted Accent Scale */
  --accents-1: #111111;
  --accents-2: #1a1a1a;
  --accents-3: #2a2a2a;
  --accents-4: #404040;
  --accents-5: #666666;
  --accents-6: #888888;
  --accents-7: #b3b3b3;
  --accents-8: #eeeeee;
}
```

#### iOS Color Assets
```json
// GeistBackground.colorset/Contents.json
{
  "colors": [
    {
      "color": {
        "components": {
          "red": "1.000", "green": "1.000", "blue": "1.000", "alpha": "1.000"
        }
      },
      "idiom": "universal"
    },
    {
      "appearances": [{"appearance": "luminosity", "value": "dark"}],
      "color": {
        "components": {
          "red": "0.000", "green": "0.000", "blue": "0.000", "alpha": "1.000"
        }
      },
      "idiom": "universal"
    }
  ]
}
```

#### Status Colors (Theme-Independent)
```css
/* Consistent across light/dark modes */
--geist-success: #0070f3;     /* Vercel Blue */
--geist-error: #ee0000;       /* Error Red */
--geist-warning: #f5a623;     /* Warning Orange */
--geist-purple: #f81ce5;      /* Accent Purple */
--geist-cyan: #79ffe1;        /* Accent Cyan */
```

### Theme Persistence (Platform Independent)

#### Simple Local Storage Strategy
**Web**: `localStorage.setItem('theme', selectedTheme)` - No API calls needed
**iOS**: `UserDefaults.standard.set(theme.rawValue, forKey: "app_theme")` - No API calls needed

**Design Philosophy**: Each platform maintains its own theme preference locally. Users can have different themes per device if desired (e.g., dark on mobile, light on web). This keeps the backend focused on core features while providing maximum simplicity.

#### System Theme Detection
```typescript
// Web - Media query detection
const mediaQuery = window.matchMedia('(prefers-color-scheme: dark)')

// iOS - Trait collection monitoring
window.traitCollection.userInterfaceStyle == .dark
```

### Theme Implementation Requirements

#### Performance Standards
- **Theme switching**: < 100ms visual transition
- **No FOUC**: Flash of unstyled content prevention
- **Memory efficient**: Minimal re-renders on theme change
- **Battery optimized**: Efficient color calculations

#### Accessibility Compliance
- **Color contrast**: WCAG AA standards (4.5:1 minimum)
- **Reduced motion**: `prefers-reduced-motion` support
- **Screen readers**: Proper theme announcement
- **Keyboard navigation**: Theme toggle accessible via keyboard

#### Mobile Responsive Guidelines
- Mobile-first responsive design patterns
- Breakpoint usage: `sm:`, `md:`, `lg:`, `xl:`
- Touch-friendly minimum sizes (44px minimum tap targets)
- Swipe gestures for mobile navigation

#### Animation Standards
- Framer Motion integration for smooth transitions
- Loading states with skeleton components
- Micro-interactions for better UX feedback
- 60fps performance requirements

### Typography Scale (Vercel Geist Font)
- **Font Family**: Geist Sans (primary), Geist Mono (code/numbers)
- **Headings**: Geist Sans, weights 400-700
- **Body**: Geist Sans, weights 400-500
- **Scale**: 12px, 14px, 16px, 18px, 24px, 32px, 48px
- **Dynamic Type**: Full iOS Dynamic Type support for accessibility

## Developer Guidelines & Best Practices

### 🚨 CRITICAL: NON-NEGOTIABLE REQUIREMENTS

#### Code Quality Standards
- **TypeScript**: Strict mode enabled, no `any` types allowed
- **ESLint**: Must pass all linting rules before commits
- **Prettier**: Code formatting enforced in pre-commit hooks
- **Test Coverage**: Minimum 80% unit test coverage required
- **Documentation**: All functions and components must have JSDoc comments

#### Architecture Principles
- **Single Responsibility**: Each component/function has one clear purpose
- **DRY Principle**: Eliminate code duplication through reusable utilities
- **Separation of Concerns**: Clear boundaries between UI, business logic, and data
- **API-First Design**: Backend APIs designed before frontend implementation

#### Component Development Rules
```typescript
// ✅ REQUIRED: Proper TypeScript interfaces
interface RestaurantCardProps {
  restaurant: Restaurant;
  confidence: number;
  onSelect: (id: string) => void;
}

// ✅ REQUIRED: Proper component structure
export const RestaurantCard: React.FC<RestaurantCardProps> = ({ 
  restaurant, 
  confidence, 
  onSelect 
}) => {
  // Component logic here
};

// ❌ FORBIDDEN: No prop drilling beyond 2 levels
// ❌ FORBIDDEN: No inline styles (use Tailwind classes only)
// ❌ FORBIDDEN: No hardcoded strings (use constants/i18n)
```

#### State Management Rules
- **Local State**: useState for component-level state only
- **Global State**: Context API or Zustand for app-level state
- **Server State**: React Query/SWR for API data management
- **No Redux**: Avoid unless absolutely necessary for complex state

#### API Integration Standards
```typescript
// ✅ REQUIRED: Proper error handling
try {
  const response = await fetch('/api/recommendations', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(preferences)
  });
  
  if (!response.ok) {
    throw new Error(`API Error: ${response.status}`);
  }
  
  return await response.json();
} catch (error) {
  console.error('Recommendation API failed:', error);
  // Handle error appropriately
}
```

#### Performance Requirements
- **Core Web Vitals**: LCP < 2.5s, FID < 100ms, CLS < 0.1
- **Bundle Size**: Main bundle < 250KB gzipped
- **Image Optimization**: Next.js Image component mandatory
- **Lazy Loading**: Implement for below-the-fold content

#### Security Guidelines
- **API Keys**: Never expose in frontend code (use environment variables)
- **Input Validation**: Sanitize all user inputs client and server-side
- **HTTPS Only**: All API communications must use HTTPS
- **Data Privacy**: Comply with GDPR/CCPA requirements

#### Git Workflow Requirements
```bash
# ✅ REQUIRED: Branch naming convention
feature/[ticket-id]-brief-description
bugfix/[ticket-id]-brief-description  
hotfix/[ticket-id]-brief-description

# ✅ REQUIRED: Commit message format
type(scope): brief description

feat(ui): add restaurant recommendation cards
fix(api): handle Google Places API rate limiting
docs(readme): update installation instructions
```

#### Testing Requirements
```typescript
// ✅ REQUIRED: Unit tests for all utilities
describe('calculateConfidenceScore', () => {
  it('should return 95% for perfect match', () => {
    expect(calculateConfidenceScore(mockData)).toBe(95);
  });
});

// ✅ REQUIRED: Integration tests for API endpoints
describe('POST /api/recommendations', () => {
  it('should return 3 recommendations with confidence scores', async () => {
    const response = await request(app)
      .post('/api/recommendations')
      .send(mockPreferences);
    
    expect(response.status).toBe(200);
    expect(response.body.recommendations).toHaveLength(3);
  });
});
```

### Deployment Standards
- **Environment Parity**: Dev/staging/prod environments identical
- **Zero-Downtime Deployments**: Blue-green deployment strategy
- **Rollback Strategy**: Ability to revert within 5 minutes
- **Health Checks**: Comprehensive monitoring and alerting

### Documentation Requirements
- **README**: Setup instructions, development workflow
- **API Documentation**: OpenAPI/Swagger specs for all endpoints
- **Component Storybook**: Visual documentation for UI components
- **Architecture Decision Records**: Document all major technical decisions

## 🚨 TECHNICAL IMPLEMENTATION STANDARDS

### Non-Negotiable Implementation Requirements

#### Official Documentation Compliance
- **All implementations MUST follow official documentation** from respective frameworks and libraries
- **No workarounds, hacks, or temporary solutions** are permitted in production code
- **No mock data or placeholder implementations** - all features must use real APIs and data
- **Best practices adherence** is mandatory for all code contributions

#### API Integration Standards
```typescript
// ✅ REQUIRED: Proper error handling with official patterns
try {
  const response = await fetch('/api/intelligence/weather-correlation', {
    method: 'GET',
    headers: {
      'Content-Type': 'application/json',
      'Authorization': `Bearer ${token}`
    }
  });
  
  if (!response.ok) {
    throw new Error(`API Error: ${response.status} - ${response.statusText}`);
  }
  
  const data = await response.json();
  return data;
} catch (error) {
  logger.error('Weather intelligence API failed:', error);
  throw new APIError('Weather intelligence unavailable', error);
}
```

#### Intelligence Services Implementation Standards
- **Real API Integration Only**: No mock weather, event, or social media data
- **Apify Integration Requirements**: Must use official Apify SDK with proper error handling
- **Social Media Compliance**: All scraping must use Apify actors with built-in legal compliance
- **Cost Optimization**: Implement intelligent caching and rate limiting to minimize Apify costs
- **Proper Rate Limiting**: Implement official rate limiting patterns for all external APIs
- **Error Resilience**: Graceful degradation when intelligence services are unavailable
- **Data Validation**: Strict TypeScript interfaces for all intelligence responses
- **Caching Strategy**: Redis implementation following official Redis patterns

#### Apify Implementation Requirements
```typescript
// ✅ REQUIRED: Official Apify SDK integration
import { ApifyApi } from 'apify-client';

const apifyClient = new ApifyApi({
  token: process.env.APIFY_TOKEN,
  defaultRequestOptions: {
    timeout: 60000,
    retries: 2
  }
});

// ✅ REQUIRED: Proper error handling for Apify actors
async function scrapeSocialMedia(actorId: string, input: any) {
  try {
    const run = await apifyClient.actor(actorId).call(input);
    
    if (run.status !== 'SUCCEEDED') {
      throw new ApifyError(`Actor run failed with status: ${run.status}`);
    }
    
    const dataset = await apifyClient.dataset(run.defaultDatasetId);
    const { items } = await dataset.listItems();
    
    return items;
  } catch (error) {
    logger.error('Apify scraping failed:', error);
    // Fallback to cached data or reduced functionality
    return this.getFallbackSocialData();
  }
}

// ❌ FORBIDDEN: Direct web scraping or unofficial APIs
const puppeteerData = await page.goto('instagram.com'); // PROHIBITED
const unofficialAPI = await fetch('unofficial-instagram-api.com'); // PROHIBITED
```

#### TypeScript Implementation Requirements
```typescript
// ✅ REQUIRED: Strict TypeScript with proper interfaces
interface WeatherIntelligenceRequest {
  location: string;
  radius: number;
  include_forecast: boolean;
}

interface WeatherIntelligenceResponse {
  weather_context: WeatherContext;
  food_correlation: FoodCorrelation;
  recommendations: WeatherRecommendations;
  confidence_score: number;
  last_updated: string;
}

// ❌ FORBIDDEN: Any types or loose typing
const weatherData: any = await getWeatherData(); // PROHIBITED
```

#### Database Implementation Standards
- **PostgreSQL Best Practices**: Follow official PostgreSQL performance guidelines
- **Proper Indexing**: Index all frequently queried columns
- **Migration Scripts**: All schema changes via proper migration files
- **Connection Pooling**: Official connection pooling implementation
- **Data Validation**: Server-side validation before database operations

#### Authentication Implementation Standards
- **Firebase Auth Official SDK**: No custom authentication implementations
- **JWT Validation**: Follow Firebase Admin SDK patterns exactly
- **Security Headers**: Implement all recommended security headers
- **Session Management**: Official session handling patterns only

#### Frontend Implementation Standards
```typescript
// ✅ REQUIRED: Next.js 14+ App Router patterns
export default async function RecommendationsPage({
  params,
}: {
  params: { location: string }
}) {
  // Server-side data fetching following Next.js patterns
  const intelligenceData = await getIntelligenceData(params.location);
  
  return (
    <div className="container mx-auto">
      <IntelligenceRecommendations data={intelligenceData} />
    </div>
  );
}

// ❌ FORBIDDEN: Legacy patterns or workarounds
const [data, setData] = useState(null); // Avoid when SSR is appropriate
useEffect(() => { /* client-side data fetching when SSR should be used */ });
```

#### UI Component Implementation Standards
```typescript
// ✅ REQUIRED: Shadcn/ui official patterns
import { Alert, AlertDescription, AlertTitle } from "@/components/ui/alert"
import { Badge } from "@/components/ui/badge"

export function WeatherIntelligenceAlert({ weatherData }: { weatherData: WeatherIntelligence }) {
  return (
    <Alert>
      <AlertTitle>Weather-Based Recommendation</AlertTitle>
      <AlertDescription>
        {weatherData.ai_explanation}
        <Badge variant="secondary" className="ml-2">
          {weatherData.confidence_score}% confidence
        </Badge>
      </AlertDescription>
    </Alert>
  );
}

// ❌ FORBIDDEN: Custom implementations of existing Shadcn components
const CustomAlert = ({ children }) => <div className="custom-alert">{children}</div>;
```

#### Performance Implementation Standards
- **Lazy Loading**: Official React.lazy and dynamic imports only
- **Code Splitting**: Next.js automatic code splitting patterns
- **Image Optimization**: Next.js Image component mandatory
- **Bundle Analysis**: Regular bundle size monitoring
- **Core Web Vitals**: LCP < 2.5s, FID < 100ms, CLS < 0.1

#### Testing Implementation Standards
```typescript
// ✅ REQUIRED: Comprehensive test coverage
describe('WeatherIntelligenceService', () => {
  beforeEach(() => {
    jest.clearAllMocks();
  });

  it('should fetch weather data and correlate with food preferences', async () => {
    const mockWeatherResponse = createMockWeatherResponse();
    jest.spyOn(openWeatherAPI, 'getCurrentWeather').mockResolvedValue(mockWeatherResponse);
    
    const result = await weatherIntelligenceService.getWeatherFoodCorrelation('San Francisco');
    
    expect(result.confidence_score).toBeGreaterThan(0);
    expect(result.recommendations.cuisine_boost).toBeDefined();
  });

  it('should handle API failures gracefully', async () => {
    jest.spyOn(openWeatherAPI, 'getCurrentWeather').mockRejectedValue(new Error('API Error'));
    
    const result = await weatherIntelligenceService.getWeatherFoodCorrelation('Invalid Location');
    
    expect(result.fallback_mode).toBe(true);
    expect(result.confidence_score).toBe(0);
  });
});
```

### 🚫 ABSOLUTELY FORBIDDEN
- Committing API keys or secrets
- Pushing directly to main branch
- Bypassing TypeScript errors with `@ts-ignore`
- Using `console.log` in production code
- Hardcoding URLs or configuration values
- Skipping tests for "quick fixes"
- Copy-pasting code without understanding
- Using deprecated React patterns (class components, etc.)
- **Mock data in production code**
- **Workarounds instead of proper solutions**
- **Custom implementations when official alternatives exist**
- **Ignoring official documentation patterns**
- **Temporary or "quick fix" implementations**

### Code Review Checklist
- [ ] TypeScript compilation passes
- [ ] All tests pass
- [ ] ESLint/Prettier checks pass
- [ ] No console.logs or debugging code
- [ ] Performance considerations addressed
- [ ] Accessibility standards met
- [ ] Mobile responsiveness verified
- [ ] Error handling implemented
- [ ] Documentation updated

**⚠️ VIOLATION CONSEQUENCES:** 
Code that violates these standards will be rejected in PR review. Repeated violations may result in development privileges being revoked.

## Authentication Requirements

### Firebase Configuration
- **Project Name**: "what-to-eat-1" (exact name required)
- **Authentication Providers**: 
  - Google Sign-In (OAuth 2.0)
  - Apple Sign-In (OAuth 2.0) 
  - Email/Password authentication
- **User Data Storage**: Firebase Auth for authentication, PostgreSQL for user preferences and app data
- **Security Rules**: Implement proper Firebase security rules for data access

### Sign-Up/Sign-In Flow
- **Landing Integration**: Auth options available from main landing page
- **Quick Access**: "Continue with Google" as primary CTA
- **Alternative Options**: Apple Sign-In and Email registration equally prominent
- **Guest Mode**: Optional - allow limited app usage without signup for testing
- **User Onboarding**: Collect basic preferences after successful authentication

### User Profile Schema
```typescript
interface UserProfile {
  uid: string;
  email: string;
  displayName: string;
  photoURL?: string;
  provider: 'google' | 'apple' | 'email';
  createdAt: Date;
  lastLogin: Date;
  preferences?: {
    dietaryRestrictions: string[];
    cuisinePreferences: string[];
    budgetRange: string;
    defaultPartySize: number;
  };
  demographics?: {
    nationality: string;              // User's nationality/cultural background
    ageGroup: '18-24' | '25-34' | '35-44' | '45-54' | '55-64' | '65+';
    gender: 'male' | 'female' | 'non-binary' | 'prefer-not-to-say';
    culturalBackground: string[];     // Additional cultural influences
    spiceToleranceLevel: 1 | 2 | 3 | 4 | 5; // 1=mild, 5=very spicy
    preferAuthentic: boolean;         // Prefers authentic vs fusion cuisine
    adventurousnessLevel: 1 | 2 | 3 | 4 | 5; // 1=traditional, 5=experimental
  };
  similarityPreferences?: {
    weightNationality: number;        // 0-1 importance of nationality matching
    weightAgeGroup: number;          // 0-1 importance of age group matching  
    weightGender: number;            // 0-1 importance of gender matching
    weightCulturalBackground: number; // 0-1 importance of cultural matching
    enableDemographicFiltering: boolean; // Enable demographic-based intelligence
  };
}
```

### Authentication Security Requirements
- **Session Management**: Implement proper token refresh and session timeout
- **Privacy Compliance**: GDPR/CCPA compliant data handling for all auth providers
- **Data Protection**: Encrypt sensitive user data in PostgreSQL
- **Account Deletion**: Provide complete account deletion functionality

## Development Phase Sequence (Distributed Architecture)

### **Phase 1: Backend Foundation (Week 1)**

#### 1. **API Gateway Setup**
- Initialize NestJS project with TypeScript strict mode
- Set up project structure following distributed architecture pattern
- Configure Docker environment for API Gateway
- Set up PostgreSQL database schema and connection
- Create environment variables template for all services

#### 2. **Firebase & Authentication Infrastructure**
- **Create Firebase project named "what-to-eat-1"**
- **Configure Firebase Auth with Google, Apple, and Email providers**
- Set up Firebase Admin SDK in API Gateway
- Implement JWT token validation middleware
- Create user profile management endpoints

#### 3. **External API Integration Foundation**
- Set up Google APIs (Places, Trends, Maps) with rate limiting
- Implement ChatGPT API integration
- Create external API orchestration services
- Add API usage monitoring and cost tracking

### **Phase 2: Frontend Applications (Week 2)**

#### 4. **Web Frontend (Next.js)**
- Initialize Next.js 14 project with TypeScript
- Configure Shadcn/ui + Tailwind CSS + Vercel Geist theme system
- **Implement Vercel-style theme toggle (Light/Dark/System)**
- Set up Firebase Auth SDK for web
- Create authentication pages (sign-in/sign-up)
- Implement API Gateway client with token management

#### 5. **Mobile Frontend (Swift iOS)**
- Initialize iOS Swift project
- **Set up Vercel Geist color system with iOS color assets**
- **Implement native theme toggle matching web behavior**
- Set up Firebase Auth SDK for iOS
- Create native authentication flow
- Implement API Gateway HTTP client
- Design responsive UI matching web design system

### **Phase 3: Core Business Logic (Week 3)**

#### 6. **Recommendation Engine (API Gateway)**
- Build recommendation business logic service
- Implement social intelligence data processing
- Create confidence scoring algorithm
- Add admin dashboard API endpoints for weight management

#### 7. **Frontend Integration & Intelligence Services**
- Build recommendation UI components (web + mobile)
- Implement preference capture flows
- Create restaurant recommendation displays
- **Implement Intelligence Services Architecture (8 layers)**
- **Set up Apify SDK integration with official actors**
- **Configure social media scraping workflows (Instagram, Twitter, Reddit, TikTok, YouTube, Facebook)**
- **Add intelligence-enhanced UI components (Alert, Badge, Chart, Progress)**
- **Integrate real-time social media intelligence feeds with auto-refresh**
- **Implement Apify cost optimization and monitoring**
- **Add comprehensive intelligence endpoint testing including Apify actors**

### **Phase 4: Full Integration & Polish (Week 4)**

#### 8. **Intelligence System Integration & Testing**
- **Test all 8 intelligence layers with real API data**
- **Test Apify social media scraping across all 6 platforms with real data**
- **Implement intelligence data caching and error resilience**
- **Add Apify cost monitoring and budget alerts ($15/day limit)**
- **Verify legal compliance of all Apify actor configurations**
- **Add comprehensive intelligence metrics and monitoring**
- Test complete user flow: Auth → Preferences → Social Intelligence-Enhanced Recommendations
- Implement error handling and loading states for intelligence services
- Add comprehensive API testing suite including Apify integration endpoints
- Performance optimization and caching for intelligence and social media data

#### 9. **Production Readiness**
- Set up CI/CD pipelines for both frontends and API Gateway
- Configure production environments and monitoring
- Implement comprehensive logging and analytics
- Security hardening and penetration testing


## Reflection & Follow-up

### What Worked Well
- Role playing provided deep user insight and empathy
- Morphological analysis ensured comprehensive feature coverage
- Time shifting revealed critical UX friction points
- Assumption reversal identified unique market positioning
- Progressive technique flow built complexity naturally

### Areas for Further Exploration
- **Technical deep-dive**: Specific API integration challenges and solutions
- **Business model refinement**: Platform partnership negotiation strategies  
- **User research planning**: Beta testing methodology and success metrics
- **Competitive intelligence**: Deep analysis of potential platform responses

### Recommended Follow-up Techniques
- **SCAMPER analysis**: Systematic feature enhancement and innovation
- **Forced relationships**: Connect food decisions to other daily decision points
- **Question storming**: Generate user research questions for validation testing

### Questions That Emerged
- How do we handle API rate limiting at scale?
- What's the optimal balance of social vs personal preference weighting?
- Which platform partnerships provide the most strategic value?
- How do we maintain recommendation quality across different geographic markets?
- What privacy concerns arise from social intelligence features?

### Next Session Planning
- **Suggested topics**: Technical architecture deep-dive, platform partnership strategy, user research methodology
- **Recommended timeframe**: 2-3 weeks (allow time for initial technical research)
- **Preparation needed**: Technical feasibility research, competitive platform analysis, initial cost estimates

---

*Session facilitated using the BMAD-METHOD™ brainstorming framework*