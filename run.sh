#!/usr/bin/env bash
# تشغيل برنامج WiFi Guard (يتطلب صلاحيات الجذر)
set -e

if [ "$(id -u)" -ne 0 ]; then
  echo "هذا البرنامج يحتاج صلاحيات الجذر (root) لتطبيق قواعد الحجب والتحجيم."
  exec sudo python3 -m wifiguard "$@"
else
  exec python3 -m wifiguard "$@"
fi
