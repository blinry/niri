{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        cairo
        dbus
        libGL
        libdisplay-info
        libinput
        seatd
        libxkbcommon
        libgbm
        pango
        pipewire
        pkg-config
        systemd
        wayland
        dbus
        pipewire
      ];
      LIBCLANG_PATH = "${pkgs.llvmPackages.libclang.lib}/lib";
      # Force linking with libEGL and libwayland-client
      # so they can be discovered by `dlopen()`
      RUSTFLAGS = toString (
        map (arg: "-C link-arg=" + arg) [
          "-Wl,--push-state,--no-as-needed"
          "-lEGL"
          "-lwayland-client"
          "-Wl,--pop-state"
        ]
      );
    };
  };
}
