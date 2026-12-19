#!/usr/bin/env zsh

# Base/Common - can be overridden
  /usr/bin/pmset -a displaysleep 4 || true
# Battery Power (BAT -b)
  /usr/bin/pmset -b hibernatemode 3 || true
# UPS (UPS -u)
  # Behave just like on battery
