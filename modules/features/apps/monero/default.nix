{ self, ... }:

{
  flake.nixosModules.monero =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        monero-cli # Provides monero-wallet-cli and monerod
        monero-gui # Provides monero-wallet-gui
        feather
      ];

      services.monero = {
        enable = true;
        prune = true; 
        dataDir = "/var/lib/monero";
        
        rpc = {
          address = "127.0.0.1";
          port = 18081;
        };

        
        # Optional: Add raw bitmonero.conf flags if needed
        extraConfig = ''
           enable-dns-blocklist=1
           out-peers =16      
           in-peers=32
            
           '';       
      };
    };
}
