#!/bin/bash
# Build the Android 4.1 APK. Run inside the koreader/koandroid container, from a
# clone of this repository:  ./android-api16/build.sh
# Output: koreader-android-arm-<version>.apk in the repository root.
set -e
root=$(cd "$(dirname "$0")/.." && pwd)

# The image's NDK lacks the API 16 libraries, so fetch the official r23c.
ndk_dir=${NDK_CACHE:-$HOME}
export ANDROID_NDK_HOME=$ndk_dir/android-ndk-r23c
export ANDROID_NDK_ROOT=$ANDROID_NDK_HOME
if [ ! -d "$ANDROID_NDK_HOME" ]; then
    zip=$ndk_dir/android-ndk-r23c-linux.zip
    curl -sSfL -o "$zip" https://dl.google.com/android/repository/android-ndk-r23c-linux.zip
    echo "e5053c126a47e84726d9f7173a04686a71f9a67a  $zip" | sha1sum -c -
    unzip -q "$zip" -d "$ndk_dir"
fi
export PATH=$ANDROID_NDK_HOME/toolchains/llvm/prebuilt/linux-x86_64/bin:$PATH

# Host compiler, needed for the translations.
command -v g++ >/dev/null || { sudo apt-get update -qq && sudo apt-get install -y -qq g++; }

cd "$root"
./kodev fetch-thirdparty
"$root/android-api16/apply.sh"
./kodev release android-arm
