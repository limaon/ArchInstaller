#!/usr/bin/env bash

# Checking if is running in Repo Folder
if [[ "$(basename "$(pwd)" | tr '[:upper:]' '[:lower:]')" =~ ^scripts$ ]]; then
    echo "You are running this in ArchInstaller Folder."
    echo "Please use ./archinstall.sh instead"
    exit
fi
setfont ter-v22b

REPO_DIR="$HOME/ArchInstaller"

# Installing git
echo "Installing git."
pacman -Sy --noconfirm --needed git glibc || exit 1

if [[ -e "$REPO_DIR" ]]; then
    echo "$REPO_DIR already exists. Remove or rename it and try again."
    exit 1
fi

echo "Cloning the Project"
git clone --depth=1 https://github.com/limaon/ArchInstaller "$REPO_DIR" || exit 1

echo -e "\nExecuting Script"

cd "$REPO_DIR" || exit 1

exec ./archinstall.sh
