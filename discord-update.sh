#!/bin/bash

mkdir .temp_discord_update_dir
cd .temp_discord_update_dir

# Getting tar.gz file from discord website
wget -O discord.tar.gz "https://discord.com/api/download?platform=linux&format=tar.gz"

# Extracting everything from the tar.gz file
tar -xvzf discord.tar.gz

# Delete tar.gz file
rm discord.tar.gz

# Delete old discord file from /opt

if [ -d /opt/Discord ]; then
  rm -rf /opt/Discord
fi

# Move Discord directory to /opt/Discord
mv Discord /opt

# Remove .temp_discord_update_dir
cd ..
rm -rf .temp_discord_update_dir
