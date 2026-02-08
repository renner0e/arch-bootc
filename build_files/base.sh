#!/usr/bin/env bash
set -xeuo pipefail

pacman -S --noconfirm \
  networkmanager \
  bash-completion \
  flatpak \
  sudo \
  whois
