# secrets/secrets.nix
let
  monad = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMObm6G5QNf7AnZcxXHsQP1eEds4Wg7c0hS9nUQdCiXc";
  nexus = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMObm6G5QNf7AnZcxXHsQP1eEds4Wg7c0hS9nUQdCiXc";
  
  systems = [
    # insert ssh-keys for host machines here
    nexus
  ];
  
  all = [
    monad
    # nexus
  ];
in
{
  "primary-email.age".publicKeys = all ++ systems; 
  "fastmail-imap.age".publicKeys = all ++ systems;
  "fastmail-smtp.age".publicKeys = all ++ systems;
  "github-token.age".publicKeys = all ++ systems ;
  "openai-api-key.age".publicKeys = all ++ systems;

  # "example-password.age".publicKeys = all;
  # "ssh-private-key.age".publicKeys = all;
}
