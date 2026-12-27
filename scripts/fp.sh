# Fingerprint helpers for the dendritic migration of desk-duck.
#
# Load in every new terminal (zsh or bash):
#   source ~/nixos-config/scripts/fp.sh
#
#   baseline              save the fingerprint and builds of the current commit
#   check                 compare with the baseline: SAME / ORDER ONLY / DIFFERENT
#                         (ORDER ONLY also covers packages that were listed twice)
#   left '<regex>' [folder...]
#                         find leftovers; by default searches flake.nix, home,
#                         hosts, modules, overlays and pkgs, without think-duck
#   step '<regex>' '<msg>' [folder...]
#                         stage, left, check, build and commit. On ORDER ONLY it
#                         commits only if orderproof passes, then runs baseline.
#                         Only stages home, hosts and modules: git add changes to
#                         flake.nix, flake.lock, overlays, pkgs, scripts yourself
#   orderproof            prove that a reorder left the packages identical
#   why                   after DIFFERENT: show what changed
#   account               print the user's shell, home, groups and SSH keys
#   bld [out]  hm [out]   build the system / the Home Manager generation
#   links <system>        list the links in a system's sw directory
#
# Works from any directory. Nix warnings go to $FP.log, not the terminal.

FP_REPO="$HOME/nixos-config"
FP_HOST="desk-duck"
FP_USER="ducky"
FP="$HOME/.cache/$FP_HOST-fp"
mkdir -p "$HOME/.cache"

# Runs a command with stderr in the log; shows the end of the log on failure.
_fp_quiet() {
  "$@" 2> "${FP}.log" && return 0
  echo "FAILED, last lines of ${FP}.log:" >&2
  command tail -n 40 "${FP}.log" >&2
  return 1
}

# Prints the system's drvPath. "fp sorted" ignores the order of, and duplicates
# in, environment.systemPackages and home.packages.
fp() {
  local extra="" s='lib.mkOption { apply = l: lib.sort (a: b: "${a}" < "${b}") (lib.unique l); }'
  [ "$1" = sorted ] && extra="
    options.environment.systemPackages = $s;
    config.home-manager.sharedModules = [ ({ lib, ... }: { options.home.packages = $s; }) ];"
  _fp_quiet nix eval --raw "${FP_REPO}#nixosConfigurations.${FP_HOST}" --apply "
    sys: (sys.extendModules {
      modules = [
        ({ lib, ... }: {
          $extra
          config.nix.registry.self.to = lib.mkForce { type = \"path\"; path = \"/fingerprint\"; };
        })
      ];
    }).config.system.build.toplevel.drvPath"
}

bld() {
  _fp_quiet nix build "${FP_REPO}#nixosConfigurations.${FP_HOST}.config.system.build.toplevel" \
    -o "${1:-/tmp/$FP_HOST-new}"
}

hm() {
  _fp_quiet nix build "${FP_REPO}#nixosConfigurations.${FP_HOST}.config.home-manager.users.${FP_USER}.home.activationPackage" \
    -o "${1:-/tmp/$FP_HOST-hm}"
}

links() { (cd -P "$1/sw" && command find . -type l -printf '%p -> %l\n' | sort); }

# Everything that decides whether you can log in. Groups are sorted, because
# their order has no effect.
account() {
  _fp_quiet nix eval --raw "${FP_REPO}#nixosConfigurations.${FP_HOST}.config.users" --apply "
    c: let u = c.users.${FP_USER}; in
    builtins.concatStringsSep \"\\n\" (
      [
        \"name \${u.name}\"
        \"home \${u.home}\"
        \"shell \${u.shell}\"
        \"root shell \${c.users.root.shell}\"
        \"primary group \${u.group}\"
      ]
      ++ map (g: \"group \${g}\") (builtins.sort builtins.lessThan u.extraGroups)
      ++ map (k: \"key \${k}\") u.openssh.authorizedKeys.keys
    )" && echo
}

# Only runs on a clean tree, so the baseline always matches a commit.
baseline() {
  if [ -n "$(git -C "$FP_REPO" status --porcelain --untracked-files=no)" ]; then
    echo "UNCOMMITTED CHANGES: commit or stash them first"
    return 1
  fi
  rm -f "${FP}.strict" "${FP}.sorted" "${FP}.last"
  echo "evaluating..."
  fp > "${FP}.strict.tmp" && fp sorted > "${FP}.sorted.tmp" || return 1
  echo "building..."
  bld "${FP}.sys" && hm "${FP}.hm" || return 1
  mv -f "${FP}.strict.tmp" "${FP}.strict"
  mv -f "${FP}.sorted.tmp" "${FP}.sorted"
  echo "BASELINE SAVED at $(git -C "$FP_REPO" rev-parse --short HEAD)"
}

# Returns 0 for SAME, 2 for ORDER ONLY, 1 for everything else.
check() {
  local new
  if [ ! -s "${FP}.strict" ] || [ ! -s "${FP}.sorted" ]; then
    echo "NO BASELINE: run baseline on a clean commit first"
    return 1
  fi
  if git -C "$FP_REPO" ls-files --others --exclude-standard -- '*.nix' | command grep .; then
    echo "UNTRACKED: git add these first"
    return 1
  fi
  new=$(fp) || { echo "EVAL FAILED"; return 1; }
  if [ "$new" = "$(command cat "${FP}.strict")" ]; then echo SAME; return 0; fi
  new=$(fp sorted) || { echo "EVAL FAILED"; return 1; }
  if [ "$new" = "$(command cat "${FP}.sorted")" ]; then echo "ORDER ONLY"; return 2; fi
  echo "$new" > "${FP}.last"
  echo "DIFFERENT (run why for details)"
  return 1
}

# Compares the package-order-independent fingerprints of the last DIFFERENT.
why() {
  if [ ! -s "${FP}.last" ]; then echo "No DIFFERENT result saved"; return 1; fi
  nix run nixpkgs#nix-diff -- "$(command cat "${FP}.sorted")" "$(command cat "${FP}.last")"
}

# Ignores think-duck, which will be reinstalled. Doesn't search scripts by
# default, because this file would match its own examples.
left() {
  local re="$1"
  shift
  [ "$#" -gt 0 ] || set -- flake.nix home hosts modules overlays pkgs
  if git -C "$FP_REPO" --no-pager grep -nE "$re" -- "$@" \
    ':!home/ducky/think-duck.nix' ':!hosts/think-duck'; then
    echo "LEFTOVERS (above)"
    return 1
  fi
  echo CLEAN
}

step() {
  if [ "$#" -lt 2 ]; then
    echo "usage: step '<leftover regex>' '<commit message>' [folder to search...]"
    return 1
  fi
  local re="$1" msg="$2"
  shift 2
  git -C "$FP_REPO" add -A home hosts modules || return 1
  left "$re" "$@" || return 1
  local rc=0
  check || rc=$?
  case "$rc" in
    0) bld && git -C "$FP_REPO" commit -m "$msg" ;;
    2) orderproof && git -C "$FP_REPO" commit -m "$msg" && baseline ;;
    *) return 1 ;;
  esac
}

# Skips fontconfig caches: their names are hashes of a path that contains the
# store hash, so they change on every reorder even if the fonts are the same.
_fp_tree_diff() {
  command diff -r --no-dereference -x '*.cache-[0-9]*' "$(readlink -f "$1")" "$(readlink -f "$2")"
}

orderproof() {
  bld "/tmp/$FP_HOST-new" && hm "/tmp/$FP_HOST-hm" || return 1
  if _fp_tree_diff "${FP}.hm/home-path" "/tmp/$FP_HOST-hm/home-path" &&
    _fp_tree_diff "${FP}.sys/sw" "/tmp/$FP_HOST-new/sw"; then
    echo HARMLESS
  else
    echo "NOT IDENTICAL: do not commit"
    return 1
  fi
}

echo "fp helpers loaded for $FP_HOST"
