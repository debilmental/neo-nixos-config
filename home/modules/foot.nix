{ ... }:

{
  # Based on https://git.symlinx.net/daccfiles/tree/.config/foot/foot.ini
  # The original font (caelusevka) is a customized Iosevka; we use JetBrainsMono Nerd Font.
  programs.foot = {
    enable = true;

    settings = {
      main = {
        term = "foot";
        title = "foot";
        font = "JetBrainsMono Nerd Font:size=16";
        pad = "8x8";
        dpi-aware = "yes";
      };

      csd.preferred = "none";

      # foot >= 1.28 uses separate sections for light and dark themes.
      colors-dark = {
        alpha = "1";
        background = "0f0f0f";
        foreground = "f4decd";

        regular0 = "0f0f0f";
        bright0 = "3b403c";

        regular1 = "f16e65";
        bright1 = "ef968f";

        regular2 = "7ec97e";
        bright2 = "a4daa4";

        regular3 = "ef934d";
        bright3 = "f4b585";

        regular4 = "71b4d6";
        bright4 = "b0d4e8";

        regular5 = "e28dc6";
        bright5 = "ebadd6";

        regular6 = "7ec9a3";
        bright6 = "abd4bf";

        regular7 = "d9cdb5";
        bright7 = "f4decd";
      };
    };
  };
}
