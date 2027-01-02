{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Go toolchain
    go

    # Rust toolchain
    cargo
    clippy
    rustc
    rustfmt
  ];
}
