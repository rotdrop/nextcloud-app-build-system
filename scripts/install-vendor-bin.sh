#!/bin/sh
set -eu

lib_dir=$1
base_dir=$2
tool=$3
output=$4
shift 4

case "$tool" in
  phpcs|phpmd|php-scoper|phpunit|phing|openapi-extractor|cs-fixer|php-to-typescript) ;;
  *) echo "Unknown shared Composer tool: $tool" >&2; exit 1 ;;
esac

tool_dir=$base_dir/$tool
mkdir -p "$tool_dir"
exec 9>"$tool_dir/.install.lock"
flock 9
manifest=$lib_dir/vendor-bin/$tool/composer.json
lock=$lib_dir/vendor-bin/$tool/composer.lock
stamp=$tool_dir/.installed
output_usable() {
  if [ "$output" = autoload.php ]; then
    test -f "$tool_dir/vendor/$output"
  else
    test -x "$tool_dir/vendor/$output"
  fi
}
newer_patches=
if [ -e "$stamp" ]; then
  newer_patches=$(find -L "$lib_dir/patches" \( -type d -o -type f -name '*.patch' \) -newer "$stamp" -print -quit)
fi
if [ -e "$stamp" ] && output_usable \
  && [ "$stamp" -nt "$manifest" ] \
  && { [ ! -e "$lock" ] || [ "$stamp" -nt "$lock" ]; } \
  && [ "$stamp" -nt "$lib_dir/scripts/install-vendor-bin.sh" ] \
  && [ -z "$newer_patches" ]; then
  exit 0
fi
rm -f "$tool_dir/.installed"
cp "$manifest" "$tool_dir/composer.json"
if [ -f "$lock" ]; then
  cp "$lock" "$tool_dir/composer.lock"
else
  rm -f "$tool_dir/composer.lock"
fi
ln -sfn "$lib_dir/patches" "$tool_dir/patches"
rm -rf "$tool_dir/vendor"
unset COMPOSER
COMPOSER_NO_DEV=0 ${APP_COMPOSER:-composer} -d "$tool_dir" install "$@"
output_usable
touch "$tool_dir/.installed"
touch "$tool_dir/vendor/$output" || { rm -f "$tool_dir/.installed"; exit 1; }
