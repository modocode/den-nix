{self, inputs, ...}:


{

  flake.nixosConfigurations.nebula = inputs.nixpkgs.lib.nixosSystem {
    modules =  [
      # Define Modules For User

      #Media
      #self.nixos.modules.jellyfin


      # AI
      # self.nixos.modules.ollama
      # self.nixos.modules.librechat
      
    ];



  };

}
