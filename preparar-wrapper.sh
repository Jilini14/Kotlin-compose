#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"
url=https://raw.githubusercontent.com/gradle/gradle/v8.7.0
curl -fL "$url/gradle/wrapper/gradle-wrapper.jar" -o gradle/wrapper/gradle-wrapper.jar.tmp
printf '%s  %s\n' cb0da6751c2b753a16ac168bb354870ebb1e162e9083f116729cec9c781156b8 gradle/wrapper/gradle-wrapper.jar.tmp | shasum -a 256 -c -
mv gradle/wrapper/gradle-wrapper.jar.tmp gradle/wrapper/gradle-wrapper.jar
curl -fL "$url/gradlew" -o gradlew
curl -fL "$url/gradlew.bat" -o gradlew.bat
chmod +x gradlew
