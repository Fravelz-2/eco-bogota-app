#!/usr/bin/env bash
# Entorno para compilar/ejecutar EcoBogotá en Android (Arch Linux).
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$HOME/Android/Sdk"
export JAVA_HOME="$HOME/.local/share/jdk-17"
export PATH="$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$PATH"

exec "$@"
