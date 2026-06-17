#!/bin/sh

# Close System Settings to prevent it from overriding changes
osascript -e 'tell application "System Settings" to quit'

###############################################################################
# Keyboard                                                                    #
###############################################################################

defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 25
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false

###############################################################################
# Trackpad                                                                    #
###############################################################################

defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true

###############################################################################
# Dock                                                                        #
###############################################################################

defaults write com.apple.dock tilesize -int 51
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock mru-spaces -bool false

###############################################################################
# Menu Bar                                                                    #
###############################################################################

defaults write com.apple.controlcenter BatteryShowPercentage -bool true

###############################################################################
# Finder                                                                      #
###############################################################################

defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

###############################################################################
# Dialogs                                                                     #
###############################################################################

defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true

###############################################################################
# Apply changes                                                               #
###############################################################################

killall ControlCenter 2>/dev/null
killall Dock 2>/dev/null
killall Finder 2>/dev/null

echo "Done. Some changes may require a logout/restart to take effect."
