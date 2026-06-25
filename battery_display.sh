#!/usr/bin/env bash
eval 'upower -i $(upower -e | grep BAT) | grep per'
eval 'upower -i $(upower -e | grep BAT) | grep capacity:'

