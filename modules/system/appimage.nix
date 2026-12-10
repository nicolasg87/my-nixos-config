{ ... }:
{
  flake.modules.nixos."system/appimage" = { pkgs, ... }: {
    programs.appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
	 # Só o Go Live precisa destes CLIs (pactl/parec) no sandbox.
        extraPkgs = _: [ pkgs.pulseaudio ];
      };
    };
  };
}
