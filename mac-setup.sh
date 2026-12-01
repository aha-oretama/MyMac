#!/bin/bash

## Enable Full key board access
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool false
defaults write NSGlobalDomain AppleKeyboardUIMode -int 3
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
## Enable detail save panel when saving a download file
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain AppleShowScrollBars -string "Always"

# Trackpad
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

# Keyboard
## Use F1, F2, etc. as standard function keys
defaults write NSGlobalDomain com.apple.keyboard.fnState -bool true

## Open spotlight by option + space
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 "
<dict>
  <key>enabled</key>
  <true/>
  <key>value</key>
  <dict>
    <key>parameters</key>
    <array>
      <integer>65535</integer>
      <integer>49</integer>
      <integer>524288</integer>
    </array>
    <key>type</key>
    <string>standard</string>
  </dict>
</dict>"
## Change input language by command + space
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 60 "
<dict>
  <key>enabled</key>
  <true/>
  <key>value</key>
  <dict>
    <key>parameters</key>
    <array>
      <integer>65535</integer>
      <integer>49</integer>
      <integer>1048576</integer>
    </array>
    <key>type</key>
    <string>standard</string>
  </dict>
</dict>"


# Dock
defaults write com.apple.dock autohide -bool false
defaults write com.apple.dock orientation -string "left"
killall Dock

# Menu bar clock
defaults write com.apple.menuextra.clock ShowSeconds -bool true
killall ControlCenter

# Finder
defaults write com.apple.finder AppleShowAllFiles -bool true
## Show full path
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder ShowPathbar -bool true
chflags nohidden ~/Library
killall Finder

# Screen Capture
mkdir -p ~/Desktop/screenCapture
defaults write com.apple.screencapture location ~/Desktop/screenCapture
killall SystemUIServer


