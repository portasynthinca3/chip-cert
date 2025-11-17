#!/usr/bin/env bash

set -xe

cd connectedhomeip
cd src/credentials
source ../../scripts/activate.sh
gn gen out
ninja -C out

cd ../../../
mv connectedhomeip/src/credentials/out/chip-cert .

rm -rf connectedhomeip
