{ pkgs, ... }:

let
  # Defines the standard cargo tasks for a workspace member, namespaced as `<name>:<task>`.
  cargoTasks = name: crate: {
    "${name}:build".exec = "cargo build --release -p ${crate}";
    "${name}:check".exec = "cargo check -p ${crate}";
    "${name}:test".exec = "cargo test -p ${crate}";
    "${name}:fmt".exec = "cargo fmt -p ${crate}";
    "${name}:fmt-check".exec = "cargo fmt -p ${crate} --check";
    "${name}:clippy".exec = "cargo clippy -p ${crate} -- -D warnings";
  };

  ciTasks = [
    "build"
    "check"
    "test"
    "fmt-check"
    "clippy"
  ];
in
{
  # https://devenv.sh/languages/
  languages.rust.enable = true;

  # https://devenv.sh/packages/
  packages = with pkgs; [
    git
    pkg-config
    openssl
  ];

  # https://devenv.sh/processes/
  processes.lcars = {
    exec = "cargo run";
    cwd = "./apps/lcars";
  };

  # https://devenv.sh/tasks/
  tasks =
    cargoTasks "lcars" "lcars"
    // cargoTasks "soulseek-protocol" "soulseek-protocol"
    // {
      "lcars:test-integration".exec =
        "cargo test -p lcars --test '*_test*' --test '*_tests' -- --test-threads=1";

      # Everything CI runs: `devenv tasks run ci:all`
      "ci:all" = {
        after =
          map (t: "lcars:${t}") ciTasks
          ++ map (t: "soulseek-protocol:${t}") ciTasks
          ++ [ "lcars:test-integration" ];
      };
    };
}
