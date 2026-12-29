#!/bin/bash
# Apply the Android 4.1 (API 16) changes to the submodules. Safe to run twice.
# Run after "./kodev fetch-thirdparty".
set -e
here=$(cd "$(dirname "$0")" && pwd)
root=$(dirname "$here")

apply() { # submodule-dir patch-file
    if git -C "$root/$1" apply --reverse --check "$here/patches/$2" 2>/dev/null; then
        echo "already applied: $2"
    else
        git -C "$root/$1" apply "$here/patches/$2"
        echo "applied: $2"
    fi
}

apply base base.patch
apply platform/android/luajit-launcher launcher.patch

mkdir -p "$root/resources/fonts/bizud"
cp "$here/fonts/bizud/"* "$root/resources/fonts/bizud/"
echo "copied: BIZ UDMincho"
