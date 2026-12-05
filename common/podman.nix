{
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    dockerSocket.enable = true;
  };

  networking.firewall.trustedInterfaces = [ "podman0" ];
}
