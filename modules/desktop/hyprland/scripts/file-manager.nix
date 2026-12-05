{
  pkgs,
  terminal,
  ...
}:
pkgs.writeShellScriptBin "file-manager" ''
  term="${terminal}"
  case "$1" in
    thunar) exec thunar ;;
    lf) exec ${terminal} --class "fileManager" -e lf ;;
  esac
''
