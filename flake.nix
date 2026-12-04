{
  description = "k8s: Kubernetes API client for Elixir";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            # Versions follow .mise.toml: Erlang/OTP 29, Elixir 1.20.
            beam29Packages.elixir_1_20
            elixir-ls

            # Integration tests (Makefile: integration.kind, integration.k3d).
            kind
            k3d
            kubectl
          ] ++ lib.optionals stdenv.isLinux [
            glibcLocales
          ];
        };
      });
}
