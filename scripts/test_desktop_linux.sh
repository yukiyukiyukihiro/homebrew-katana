#!/usr/bin/env bash
# 専用の Linux コンテナで実行する。両方の方式が同じコマンド名を使う。
set -euo pipefail
cd "$HOME"
tap=yukiyukiyukihiro/katana
desktop="$tap/katana-desktop"
prefix="$(brew --prefix)"
repo="$(brew --repository "$tap")"
version=$(sed -n 's/^  version "\([0-9.]*\)"$/\1/p' "$repo/Formula/katana-desktop.rb")
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
[[ -f "$repo/Casks/katana-desktop.rb" && -f "$repo/Casks/katana-desktop@$version.rb" ]]

test_worker() {
  local status=0 output
  output=$(kdv-office-worker 2>&1) || status=$?
  [[ $status == 64 && $output == *"KDV office worker usage error: workspace argument is missing"* ]]
  echo "Office worker reached argument parser (exit $status)"
}

test_window() {
  export KATANA_CONFIG_DIR XDG_RUNTIME_DIR KATANA_STARTUP_HEARTBEAT VK_DRIVER_FILES
  KATANA_CONFIG_DIR=$(mktemp -d)
  XDG_RUNTIME_DIR="$KATANA_CONFIG_DIR"
  KATANA_STARTUP_HEARTBEAT="$KATANA_CONFIG_DIR/heartbeat"
  VK_DRIVER_FILES=$(find /usr/share/vulkan/icd.d -name '*lvp*.json' -print -quit)
  test -f "$VK_DRIVER_FILES"
  LIBGL_ALWAYS_SOFTWARE=1 WGPU_BACKEND=vulkan xvfb-run -a bash -se <<'GUI'
katana-desktop >"$KATANA_CONFIG_DIR/startup.log" 2>&1 &
pid=$!
trap 'kill "$pid" 2>/dev/null || true; wait "$pid" || true' EXIT
for attempt in {1..150}; do
  kill -0 "$pid" 2>/dev/null || break
  if grep -qx first-frame "$KATANA_STARTUP_HEARTBEAT" 2>/dev/null &&
      grep -Eq '^frame=([2-9]|[1-9][0-9]+)$' "$KATANA_STARTUP_HEARTBEAT"; then
    cat "$KATANA_STARTUP_HEARTBEAT"
    exit 0
  fi
  sleep 0.2
done
cat "$KATANA_CONFIG_DIR/startup.log" >&2
exit 1
GUI
}

for option in --cask --formula; do
  for name in "$desktop" "$desktop@$version"; do
    # 版指定の Formula はインストール時に通常版の情報も照会する。
    if [[ "$option" == --formula && "$name" != "$desktop" ]]; then
      brew trust --formula "$desktop"
    fi
    echo "brew install $option $name"
    brew install "$option" "$name"
    token=${name##*/}
    brew list "$option" --versions "$token" | grep -Fx "$token $version"
    if [[ "$option" == --formula ]]; then
      bindir="$prefix/Cellar/$token/$version/bin"
      executable=katana-desktop
      brew test "$name"
    else
      bindir="$prefix/Caskroom/$token/$version"
      executable=KatanA
    fi
    [[ $(readlink -f "$prefix/bin/katana-desktop") == "$bindir/$executable" ]]
    [[ $(readlink -f "$prefix/bin/kdv-office-worker") == "$bindir/kdv-office-worker" ]]
    test_worker
    test_window
    brew uninstall "$option" "$name"
    for tool in katana-desktop kdv-office-worker; do
      [[ ! -e "$prefix/bin/$tool" && ! -L "$prefix/bin/$tool" ]]
    done
  done
done
