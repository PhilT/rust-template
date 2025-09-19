{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    rustc
    cargo
    clippy
    rustfmt
    pkg-config

    # Fast linker for improved build times
    lld_21
    clang
  ];

  shellHook = ''
    echo "Rust Template initialized!"
  '';
}

