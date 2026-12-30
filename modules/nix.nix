{ ... }:

{
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  # Dedup identical files in /nix/store.
  nix.optimise.automatic = true;
}
