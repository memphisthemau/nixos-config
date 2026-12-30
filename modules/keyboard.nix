{ ... }:

{
  services.kanata = {
    enable = true;

    keyboards.default = {
      # Empty means Kanata auto-detects keyboard.
      devices = [ ];

      extraDefCfg = ''
        process-unmapped-keys yes
      '';

      config = ''
                (defsrc caps)

        	;; Hold CapsLock: Ctrl
        	;; Double tap CapsLock: Esc
        	;; Single tap CapsLock: No action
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
