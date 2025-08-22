#!/bin/sh
# Do all the stuff that needs to be done after the container is created
sudo apt update && sudo apt install ffmpeg flac -y

pip install markitdown-mcp
