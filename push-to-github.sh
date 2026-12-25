#!/usr/bin/env bash
# رفع مشروع WiFi Guard إلى GitHub وإضافة رابط التحميل
#用法:
#   1) صمم الـ repo على GitHub أولًا (فارغ، بدون Git):
#      https://github.com/new
#      اسمها مثلاً: wifi-guard
#   2) على جهازك:
#      ./push-to-github.sh <اسم-المستخدم> <اسم-الrepo>
#   مثلاً:
#      ./push-to-github.sh ahmed wifi-guard
set -e

USERNAME="${1:-}"
REPO="${2:-}"

if [ -z "$USERNAME" ] || [ -z "$REPO" ]; then
  echo "❌ الاستخدام: ./push-to-github.sh <اسم-المستخدم> <اسم-الrepo>"
  echo "   مثال: ./push-to-github.sh ahmed wifi-guard"
  exit 1
fi

echo "==> إضافة الـ remote..."
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/${USERNAME}/${REPO}.git"

echo "==> رفع الكود إلى GitHub..."
git push -u origin main

echo ""
echo "✅ تم الرفع بنجاح!"
echo ""
echo "🔗 روابط التحميل من GitHub:"
echo "   - صفحة المشروع:  https://github.com/${USERNAME}/${REPO}"
echo "   - تحميل ZIP:       https://github.com/${USERNAME}/${REPO}/archive/refs/heads/main.zip"
echo ""
echo "   (أو من صفحة المشروع: Code ▸ Download ZIP)"
echo ""
echo "💡 بعد التحميل: افك الـ ZIP وشغل:"
echo "   sudo chmod +x wifiguard.pyz && sudo ./wifiguard.pyz"
