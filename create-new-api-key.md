# 🔑 Create New API Key - Quick Production Fix

Since your APIs are enabled but keys are failing, the issue is likely that your **API keys got invalidated** or have hidden restrictions.

## FASTEST FIX (2 minutes):

### 1. Create New API Key
Go to: https://console.cloud.google.com/apis/credentials

1. Click **"+ CREATE CREDENTIALS"**
2. Select **"API key"**
3. Copy the new key (starts with `AIzaSy...`)

### 2. Update Your .env File
Replace both keys in `api-gateway/.env` with the new key:

```bash
GOOGLE_PLACES_API_KEY="YOUR_NEW_KEY_HERE"
GOOGLE_MAPS_API_KEY="YOUR_NEW_KEY_HERE"
```

### 3. Restart API Server
The dev server will automatically restart, or run:
```bash
cd api-gateway && npm run start:dev
```

### 4. Test Immediately
```bash
curl "https://maps.googleapis.com/maps/api/geocode/json?key=YOUR_NEW_KEY_HERE&address=NYC"
```

## Why This Works
- New API keys don't inherit old restrictions
- Fresh keys avoid billing/quota issues from old keys
- Takes 2 minutes vs hours of debugging

## Current Failing Keys:
- `AIzaSyCEbI0uYQMwxWSrN4HkJEoBWkoP3nBTXog` (Places)
- `AIzaSyCdBJj-LF_5lk9Sv9RvWgJDme-iEPHFl_A` (Maps)

Replace both with your new key - **same key can be used for both services**.