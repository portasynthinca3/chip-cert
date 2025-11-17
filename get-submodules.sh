#!/usr/bin/env bash

set -xe

cd connectedhomeip

git submodule update --init --depth 1 third_party/pigweed/repo
git submodule update --init --depth 1 third_party/openthread/repo
git submodule update --init --depth 1 third_party/editline/repo
git submodule update --init --depth 1 third_party/jsoncpp/repo
git submodule update --init --depth 1 third_party/perfetto/repo
git submodule update --init --depth 1 third_party/libwebsockets/repo
git submodule update --init --depth 1 third_party/nlassert/repo
git submodule update --init --depth 1 third_party/nlio/repo
