#!/data/data/com.termux/files/usr/bin/bash
set -e
gh repo set-default Chanwit-1998/LLM
RUN_ID=$(gh run list -R Chanwit-1998/LLM --workflow=build-android-apk.yml --limit 1 --json databaseId --jq '.[0].databaseId')
echo "กำลังติดตาม Build ID: $RUN_ID"
gh run watch "$RUN_ID" -R Chanwit-1998/LLM --exit-status
OUT_DIR="/sdcard/Download/LLM_APK"
mkdir -p "$OUT_DIR" 2>/dev/null || { OUT_DIR="$HOME/LLM_APK"; mkdir -p "$OUT_DIR"; }
gh run download "$RUN_ID" -R Chanwit-1998/LLM -n LLM-Android-APK -D "$OUT_DIR"
echo "ดาวน์โหลด APK สำเร็จที่: $OUT_DIR"
ls -lh "$OUT_DIR"/*.apk
