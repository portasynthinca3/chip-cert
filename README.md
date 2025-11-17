# Matter chip-cert

## What is this?

This is a precompiled device attestation certificate tool (`chip-cert`) from the
[Matter smart home standard](https://github.com/project-chip/connectedhomeip).
CSA-IOT doesn't provide binaries for this tool, so I built one for you.

## Installation options

### AppImage

Just download the [`chip-cert.AppImage` from the root of this repository](https://raw.githubusercontent.com/portasynthinca3/chip-cert/refs/heads/master/chip-cert-x86_64.AppImage).
It's a fully self-contained executable for x86-64 Linux.

Example usage:
```
chmod +x chip-cert-x86_64.AppImage
./chip-cert-x86_64.AppImage help
```

### Raw build

Takes about an hour:
```
git clone https://github.com/portasynthinca3/chip-cert.git
cd chip-cert
git clone -b v1.4.0.0 --depth 1 https://github.com/project-chip/connectedhomeip.git
./get-submodules.sh
./build.sh
rm -rf connectedhomeip

./chip-cert help
```

Additionally, you can package an AppImage yourself:
```
mv chip-cert chip-cert.AppDir/AppRun
appimagetool-x86_64.AppImage chip-cert.AppDir
```

(get the `appimagetool` [here](https://github.com/AppImage/appimagetool/releases/tag/continuous))

### Docker

There's a `Dockerfile` in the root of this repository. Unfortunately, it doesn't
work. An AppImage was good enough for me so I abandoned it :)
