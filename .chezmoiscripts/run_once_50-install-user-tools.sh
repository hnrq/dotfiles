#!/usr/bin/env sh

set -o errexit

cyan="\033[0;96m"
white="\033[0;97m"
endc="\033[0m"

msg() {
  echo "$cyan--------------------------------------------------$endc"
  echo "$cyan-->$white $1 $endc"
  echo ""
}

bye() {
  echo ""
  echo "$cyan-->$white End for $0 $endc"
  echo "$cyan--------------------------------------------------$endc"
}

msg "Execute $0..."

msg "Installing pi..."
curl -fsSL https://pi.dev/install.sh | sh

msg "Installing Proton Pass CLI..."
curl -fsSL https://proton.me/download/pass-cli/install.sh | bash

trap bye EXIT
