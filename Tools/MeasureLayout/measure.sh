#!/bin/bash
# Measures every iPhone and iPad, or every Apple Watch, that a runtime supports. It creates all the temporary Simulators,
# boots a few at a time and deletes each one after its measurement, also when it fails.
#
# usage: measure.sh <results folder> <runtime identifier> [device type pattern] [Simulators at a time]
# A model that already has a result is skipped, so run it again for the models that failed.
# Then: generate.py <results folder>
set -u
here="$(cd "$(dirname "$0")" && pwd)"

# measure.sh --one <Simulator> <name> <app> <results folder>
if [ "$1" = --one ]; then
  id="$2"; name="$3"; app="$4"; results="$5"
  ( sleep 420; xcrun simctl shutdown "$id" ) >/dev/null 2>&1 &
  watchdog=$!
  xcrun simctl bootstatus "$id" -b >/dev/null 2>&1
  xcrun simctl spawn "$id" defaults write com.apple.Preferences AutomaticMinimizationEnabled -bool NO
  # A new Simulator takes the languages and keyboards of the Mac. Always measure the US English keyboard.
  xcrun simctl spawn "$id" defaults write -g AppleLanguages -array en-US
  xcrun simctl spawn "$id" defaults write -g AppleLocale en_US
  xcrun simctl spawn "$id" defaults write -g AppleKeyboards -array 'en_US@sw=QWERTY;hw=Automatic'
  xcrun simctl install "$id" "$app" && xcrun simctl launch "$id" dev.local.measure >/dev/null
  file="$(xcrun simctl get_app_container "$id" dev.local.measure data)/Documents/measure.json"
  for _ in $(seq 90); do [ -s "$file" ] && break; sleep 2; done
  if [ -s "$file" ]; then
    cp "$file" "$results/$name.json"; echo "$name $(cat "$file")"
  else
    echo "$name FAILED"
  fi
  pkill -P "$watchdog" 2>/dev/null; kill "$watchdog" 2>/dev/null; wait "$watchdog" 2>/dev/null
  xcrun simctl shutdown "$id" 2>/dev/null; xcrun simctl delete "$id" 2>/dev/null
  exit 0
fi

mkdir -p "$1"; results="$(cd "$1" && pwd)"
runtime="$2"; pattern="${3:-.}"; count="${4:-4}"
work="$(mktemp -d)"; app="$work/Measure.app"; mkdir "$app"; touch "$work/simulators"
cleanup() {
  while read -r id _; do
    xcrun simctl shutdown "$id" 2>/dev/null </dev/null; xcrun simctl delete "$id" 2>/dev/null </dev/null
  done < "$work/simulators"
  rm -rf "$work"
}
trap cleanup EXIT
trap 'kill $! 2>/dev/null; exit 1' INT TERM HUP

case "$runtime" in
  *watchOS*)
    family='^Apple Watch'; cp "$here/WatchInfo.plist" "$app/Info.plist"
    xcrun -sdk watchsimulator swiftc -swift-version 5 -parse-as-library \
      -target arm64-apple-watchos9.0-simulator "$here/WatchApp.swift" -o "$app/Measure" || exit 1 ;;
  *)
    family='^i(Phone|Pad)'; cp "$here/Info.plist" "$app/"
    xcrun -sdk iphonesimulator swiftc -swift-version 5 -target arm64-apple-ios15.0-simulator \
      "$here/main.swift" -o "$app/Measure" || exit 1 ;;
esac
codesign -s - -f "$app" 2>/dev/null

for type in $(xcrun simctl list devicetypes | grep -E "$family" | sed -E 's/.*\((com[^)]*)\)$/\1/' | grep -E -- "$pattern"); do
  name="${type##*.}"
  [ -s "$results/$name.json" ] && continue
  if id=$(xcrun simctl create "dd-measure-$name" "$type" "$runtime" 2>/dev/null); then
    echo "$id $name" >> "$work/simulators"
  else
    echo "$name is not supported by $runtime"
  fi
done
echo "$(wc -l < "$work/simulators" | tr -d ' ') Simulators created"

xargs -P "$count" -L 1 sh -c '"$1" --one "$4" "$5" "$2" "$3"' _ "$here/measure.sh" "$app" "$results" < "$work/simulators" &
wait $!
