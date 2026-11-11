#!/bin/bash
case "$(powerprofilesctl get)" in
    power-saver) next=balanced ;;
    balanced)    next=performance ;;
    *)           next=power-saver ;;
esac
powerprofilesctl set "$next" || powerprofilesctl set balanced
pkill -RTMIN+9 waybar
