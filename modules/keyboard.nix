{ ... }:

{
  services.kanata = {
    enable = true;

    keyboards.default = {
      # Empty means all detected keyboard.
      devices = [];

      extraDefCfg = ''
        process-unmapped-keys yes
      '';

      config = ''
        (defsrc caps)

	(deflayermap (base)
	  caps (tap-dance 220 (
	    (tap-hold-press 0 180 XX lctl)
	    esc
	  ))
	)
      '';
    };
  };
}
