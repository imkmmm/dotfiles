#!/usr/bin/env bash
pkill -x polybar 2>/dev/null || true
while pgrep -u $UID -x polybar >/dev/null; do sleep 0.2; done
polybar main >/tmp/polybar.log 2>&1 &
