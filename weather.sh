#!/bin/bash

WEATHER_DATA=$(curl -s "wttr.in/Paris?format=j1")

CURRENT_TEMP=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].temp_C')
CURRENT_CONDITION=$(echo "$WEATHER_DATA" | jq -r '.current_condition[0].weatherDesc[0].value')

MORNING_TEMP=$(echo "$WEATHER_DATA" | jq -r '.weather[0].hourly[2].tempC')
NOON_TEMP=$(echo "$WEATHER_DATA" | jq -r '.weather[0].hourly[4].tempC')
EVENING_TEMP=$(echo "$WEATHER_DATA" | jq -r '.weather[0].hourly[6].tempC')
NIGHT_TEMP=$(echo "$WEATHER_DATA" | jq -r '.weather[0].hourly[7].tempC')

MORNING_DESC=$(echo "$WEATHER_DATA" | jq -r '.weather[0].hourly[2].weatherDesc[0].value')
NOON_DESC=$(echo "$WEATHER_DATA" | jq -r '.weather[0].hourly[4].weatherDesc[0].value')
EVENING_DESC=$(echo "$WEATHER_DATA" | jq -r '.weather[0].hourly[6].weatherDesc[0].value')
NIGHT_DESC=$(echo "$WEATHER_DATA" | jq -r '.weather[0].hourly[7].weatherDesc[0].value')

get_icon() {
    case $1 in
        *"Sunny"*|*"Clear"*) echo "☀️";;
        *"Partly cloudy"*) echo "⛅";;
        *"Cloudy"*|*"Overcast"*) echo "☁️";;
        *"rain"*|*"Rain"*) echo "🌧️";;
        *"snow"*|*"Snow"*) echo "❄️";;
        *"thunder"*|*"Thunder"*) echo "⛈️";;
        *"Mist"*|*"Fog"*) echo "🌫️";;
        *) echo "🌡️";;
    esac
}

CURRENT_ICON=$(get_icon "$CURRENT_CONDITION")
MORNING_ICON=$(get_icon "$MORNING_DESC")
NOON_ICON=$(get_icon "$NOON_DESC")
EVENING_ICON=$(get_icon "$EVENING_DESC")
NIGHT_ICON=$(get_icon "$NIGHT_DESC")

TOOLTIP="Now: $CURRENT_CONDITION ($CURRENT_TEMP°C)\n\n"
TOOLTIP+="Morning: $MORNING_DESC ($MORNING_TEMP°C)\n"
TOOLTIP+="Noon: $NOON_DESC ($NOON_TEMP°C)\n"
TOOLTIP+="Evening: $EVENING_DESC ($EVENING_TEMP°C)\n"
TOOLTIP+="Night: $NIGHT_DESC ($NIGHT_TEMP°C)"

echo "{\"text\":\"$MORNING_ICON$MORNING_TEMP° $NOON_ICON$NOON_TEMP° $EVENING_ICON$EVENING_TEMP° $NIGHT_ICON$NIGHT_TEMP°\", \"tooltip\":\"$TOOLTIP\", \"class\":\"weather\"}"
