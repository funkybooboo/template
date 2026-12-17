{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

# The template's runtime, hash-locked (v2): every tool its tasks and
# guards invoke comes from the flake, never from the machine --
# bash, git, the GNU text utilities, python, gitleaks. Editors and
# human-shell conveniences stay system concerns; a repo pins what
# the repo itself runs. Adopting repos add their stack here
# (languages, services, more packages) -- everything lands in the
# same lock, rolls via `devenv update`.
{
  # https://devenv.sh/packages/
  packages = [
    # the guards' interpreter -- pinned, not inherited: the scripts
    # lean on bash-era features (mapfile, case patterns, string
    # ops), and tools/lib.sh re-execs under it when a caller's
    # shell started them elsewhere
    pkgs.bashInteractive
    # the lint gate's own utilities
    pkgs.coreutils
    pkgs.gnugrep
    pkgs.gnused
    pkgs.gawk
    pkgs.git
    pkgs.python3
    # the secrets guard
    pkgs.gitleaks
  ];

  # https://devenv.sh/tasks/
  # Namespaced: devenv task names require `namespace:name`.
  # Stack slots (test, build, ...) land here as a repo's own
  # namespace when it adopts one.
  tasks = {
    "guard:lint" = {
      exec = "cd \"$DEVENV_ROOT\" && bash tools/lint.sh";
    };
    "guard:rulebook-check" = {
      exec = "cd \"$DEVENV_ROOT\" && bash tools/rulebook.sh check";
    };
    "guard:rulebook" = {
      exec = "cd \"$DEVENV_ROOT\" && bash tools/rulebook.sh";
    };
    "guard:selftest" = {
      exec = "cd \"$DEVENV_ROOT\" && bash tools/selftest.sh";
    };
    "secrets:scan" = {
      exec = "cd \"$DEVENV_ROOT\" && gitleaks detect --no-banner --redact -v";
    };
    "secrets:scan-staged" = {
      exec = "cd \"$DEVENV_ROOT\" && gitleaks protect --staged --no-banner --redact -v";
    };
  };

  # Entering the shell is the one-time setup: it builds the locked
  # environment and wires the git hooks (the repo carries its own
  # .githooks, so devenv's hook module stays off).
  enterShell = ''
    git config core.hooksPath .githooks
  '';
}
