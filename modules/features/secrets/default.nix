# modules/features/secrets/default.nix
{ inputs, ... }:

{
  flake.nixosModules.secrets =
    { config, ... }:
    {
      imports = [
        inputs.agenix.nixosModules.default
      ];

      age.identityPaths = [
        "/etc/ssh/ssh_host_ed25519_key"
      ];
      
      age.secrets = {
        github-token.file =
          inputs.self + "/secrets/github-token.age";

        fastmail-imap = {
          file = inputs.self + "/secrets/fastmail-imap.age";
          owner = "monad";
          mode = "0400";
        };
        fastmail-smtp = {
          file = inputs.self + "/secrets/fastmail-smtp.age";
          owner = "monad";
          mode = "0400";
        };
        openai-api-key = {
          file = inputs.self + "/secrets/openai-api-key.age";
          owner = "monad";
          mode = "0400";
        };
        # example-password.file =
        #   inputs.self + "/secrets/example-password.age";

        # ssh-private-key = {
        #   file = inputs.self + "/secrets/ssh-private-key.age";
        #   owner = "monad";
        #   mode = "0600";
        # };
      };
    };
}
