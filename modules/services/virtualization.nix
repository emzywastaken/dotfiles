{pkgs, ...}: {
  virtualisation = {
    libvirtd.enable = true;
    docker.enable = true;
  };

  programs.virt-manager.enable = true;

  environment.systemPackages = [pkgs.distrobox];
  users.users.emzy.extraGroups = ["docker"];
}
