{
  pkgs,
  lib,
  ...
}: {
  services.syncthing.enable = true;
  services.syncthing.user = "emzy";
}
