#!/bin/bash
# Creates your Google Play upload key and android/keystore.properties. Neither goes to GitHub.
# Run once:  bash scripts/make-upload-key.sh
set -euo pipefail
cd "$(dirname "$0")/.."
KEY="${KEY:-$HOME/keys/sura-quiz-upload.jks}"
PROPS="${KEYSTORE_PROPERTIES:-android/keystore.properties}"
for f in "$KEY" "$PROPS"; do
  [ -e "$f" ] && { echo "$f already exists. Not overwriting it."; exit 1; }
done
JAVA_HOME="${JAVA_HOME:-$(/usr/libexec/java_home -v 21)}"

read -r -s -p "Choose a password for your upload key (8+ characters, no backslash): " PW; echo
read -r -s -p "Type it again: " PW2; echo
[ "$PW" = "$PW2" ] || { echo "The passwords don't match. Nothing was created."; exit 1; }
[ ${#PW} -ge 8 ] || { echo "Use at least 8 characters. Nothing was created."; exit 1; }
case "$PW" in *\\*) echo "Please don't use a backslash. Nothing was created."; exit 1;; esac

mkdir -p "$(dirname "$KEY")"
KEYPW="$PW" "$JAVA_HOME/bin/keytool" -genkeypair -keystore "$KEY" -alias upload \
  -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Sura Quiz, O=Islamic Apps" \
  -storepass:env KEYPW -keypass:env KEYPW
umask 077
printf 'storeFile=%s\nstorePassword=%s\nkeyAlias=upload\nkeyPassword=%s\n' "$KEY" "$PW" "$PW" > "$PROPS"
echo
echo "Done. Your upload key is at: $KEY"
echo "Back up that file and save the password in your password manager."
echo "Next: npm run release:android"
