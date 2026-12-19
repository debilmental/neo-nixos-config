{ ... }:

{
  services.syncthing = {
    enable = true;
    settings = {
      devices = {
        "phone" = {
          id = "NTEHUIE-ZQ3FTMA-PIYNKLL-HF6TJFK-YRXIBSS-O7HF7AZ-5WGNI3C-LXC7LQ7";
        };
      };
      folders = {
        "photos" = {
          label = "Photos (from phone)";
          path = "/run/media/neo/hd1000/hentai/Photos";
          devices = [ "phone" ];
          ignorePerms = true;
          type = "receiveonly";
        };
        "videos" = {
          label = "Videos (from phone)";
          path = "/run/media/neo/hd1000/hentai/Videos";
          devices = [ "phone" ];
          ignorePerms = true;
          type = "receiveonly";
        };
      };
    };
  };
}
