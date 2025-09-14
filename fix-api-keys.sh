#!/bin/bash

echo "🚀 Quick Fix for Google API Keys"
echo "================================"
echo ""
echo "The current keys are not authorized. Here's how to fix it:"
echo ""
echo "STEP 1: Go to Google Cloud Console"
echo "https://console.cloud.google.com/apis/credentials"
echo ""
echo "STEP 2: Create or use existing project"
echo ""
echo "STEP 3: Enable these APIs (click 'Enable' for each):"
echo "  - Geocoding API: https://console.cloud.google.com/apis/library/geocoding-backend.googleapis.com"
echo "  - Places API: https://console.cloud.google.com/apis/library/places-backend.googleapis.com"
echo "  - Maps JavaScript API: https://console.cloud.google.com/apis/library/maps-backend.googleapis.com"
echo ""
echo "STEP 4: Create API Key"
echo "  - Go to Credentials > Create Credentials > API Key"
echo "  - Copy the key"
echo ""
echo "STEP 5: Update the .env file with your new key"
read -p "Enter your new Google Maps API key: " NEW_API_KEY

if [ -n "$NEW_API_KEY" ]; then
    cd api-gateway

    # Backup current .env
    cp .env .env.backup.$(date +%Y%m%d_%H%M%S)

    # Update both keys to use the same key (they can be the same)
    sed -i.tmp "s/GOOGLE_PLACES_API_KEY=.*/GOOGLE_PLACES_API_KEY=\"$NEW_API_KEY\"/" .env
    sed -i.tmp "s/GOOGLE_MAPS_API_KEY=.*/GOOGLE_MAPS_API_KEY=\"$NEW_API_KEY\"/" .env

    # Remove temp file
    rm .env.tmp

    echo ""
    echo "✅ API key updated in .env file"
    echo ""
    echo "STEP 6: Test the key"
    echo "Testing new API key..."

    RESPONSE=$(curl -s "https://maps.googleapis.com/maps/api/geocode/json?key=$NEW_API_KEY&address=New+York,+NY")
    STATUS=$(echo $RESPONSE | grep -o '"status" : "[^"]*"' | cut -d'"' -f4)

    if [ "$STATUS" = "OK" ]; then
        echo "✅ SUCCESS! API key is working"
        echo ""
        echo "The API server should automatically restart with the new key."
        echo "Try your web app now - the 400 Bad Request error should be fixed."
    else
        echo "❌ API key test failed. Status: $STATUS"
        echo "Make sure you:"
        echo "  1. Enabled billing on your Google Cloud project"
        echo "  2. Enabled all required APIs"
        echo "  3. Copied the key correctly"
        echo ""
        echo "Full response: $RESPONSE"
    fi

    cd ..
else
    echo "❌ No API key provided. Please run the script again with a valid key."
fi

echo ""
echo "Need help? Check the setup guide: ./setup-google-apis.sh"