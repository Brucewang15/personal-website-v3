#!/bin/zsh
# usage: ./make.sh  -> renders gimlet-dark.png and gimlet-light.png
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
for mode in dark light; do
  if [[ $mode == dark ]]; then BG="#191A1F"; MARK="#ECECEE"; FG="#ECECEE"; else BG="#FFFFFF"; MARK="#242528"; FG="#191A1F"; fi
  cat > $mode.html <<HTML
<!doctype html><html><head><meta charset="utf-8">
<link href="https://fonts.googleapis.com/css2?family=Inter+Tight:wght@600&display=block" rel="stylesheet">
<style>
html,body{margin:0;width:1200px;height:675px;background:$BG;}
body{display:flex;align-items:center;justify-content:center;}
.logo{display:flex;align-items:center;gap:40px;}
svg{height:171px;width:auto;display:block}
.word{font-family:'Inter Tight',sans-serif;font-weight:600;font-size:180px;letter-spacing:-0.012em;color:$FG;line-height:1;transform:translateY(-7px);}
</style></head><body><div class="logo">
<svg viewBox="0 3.4 96 91.6" xmlns="http://www.w3.org/2000/svg" fill="$MARK">
<path d="M45.7458 4.11015C33.7885 4.11015 22.321 8.86015 13.8659 17.3152C5.41089 25.7703 0.66089 37.2378 0.660889 49.195C0.660888 61.1523 5.41089 72.6198 13.8659 81.0748C22.321 89.5299 33.7885 94.2799 45.7458 94.2799L45.7458 49.195V4.11015Z"/>
<path d="M54.7625 94.2795C60.0911 94.2795 65.3675 93.2299 70.2905 91.1908C75.2134 89.1516 79.6865 86.1628 83.4544 82.3949C87.2222 78.627 90.2111 74.1539 92.2502 69.231C94.2894 64.308 95.3389 59.0316 95.3389 53.7031H54.7625V94.2795Z"/>
<rect x="54.7621" y="4.11059" width="40.5764" height="40.5764"/>
</svg><div class="word">gimlet</div></div></body></html>
HTML
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
    --window-size=1200,675 --virtual-time-budget=5000 --screenshot="$PWD/gimlet-$mode.png" "file://$PWD/$mode.html" 2>/dev/null
done
ls -la *.png
