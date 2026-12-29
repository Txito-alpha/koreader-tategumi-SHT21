# Android 4.1 (API 16) build

For the Sharp AQUOS PAD SHT21. Based on koreader-tategumi `v2026.10.1`.

## What differs from upstream

| Change | Where |
| --- | --- |
| Minimum API 18 → 16 | `patches/base.patch`, `patches/launcher.patch` |
| `cpu_features` and `glib` compile fixes for API 16 | `patches/base.patch` |
| Load `libluajit` before `libluajit-launcher` (startup hang on Android < 4.3) | `patches/launcher.patch` |
| `getRealMetrics` only on API 17+ | `patches/launcher.patch` |
| BIZ UDMincho bundled and used as the default book font (SIL OFL 1.1) | `fonts/`, `frontend/document/credocument.lua` |

## Build

With Docker, from the root of this repository (cloned with LF line endings:
`git clone -c core.autocrlf=false ...`, and with tags):

```sh
docker run --rm -it -v sht21-src:/work koreader/koandroid:latest bash
# inside the container
sudo chown ko:ko /work && cd /work
git clone -b android-4.1 https://github.com/Txito-alpha/koreader-tategumi-SHT21 kr
cd kr && git fetch --tags https://github.com/m-tky/koreader-tategumi
NDK_CACHE=/work ./android-api16/build.sh
```

## Notes

- Do not use the in-app update: official builds do not run on Android 4.1.
- APKs are signed with the public debug key of `uber-apk-signer`. It allows
  updating over an earlier build, but it does not prove who built an APK.
- Tested: startup, vertical text and ruby on an Android 4.1.2 x86 emulator
  (with an emulator-only memory alignment workaround), and startup on an SHT21.
