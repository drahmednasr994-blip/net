#!/usr/bin/env bash
# تثبيت برنامج WiFi Guard — لا حاجة لـ pip أو بيئة افتراضية.
# البرنامج يعتمد على مكتبات Python القياسية فقط.
set -e

echo "==> التحقق من Python3..."
if ! command -v python3 >/dev/null 2>&1; then
  echo "يجب تثبيت Python 3.9 أو أحدث أولاً."
  exit 1
fi

echo "✅ لا توجد اعتماديات خارجية للتثبيت — كل شيء جاهز."
echo ""
echo "تشغيل البرنامج:"
echo "  sudo $(pwd)/run.sh"
echo ""
echo "أو إذا كنت نزّلت الملف المفرد التنفيذي:"
echo "  sudo chmod +x wifiguard && sudo ./wifiguard"
echo ""
echo "ثم افتح المتصفح على: http://عنوان-الجهاز:8080"
