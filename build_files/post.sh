#!/usr/bin/env bash

set -xeuo pipefail

cp -avf "/ctx/files"/. /

systemctl enable NetworkManager
systemctl preset brew-setup.service
