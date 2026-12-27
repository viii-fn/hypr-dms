function build --description 'rebuild NixOS and clean up'
    sudo nixos-rebuild switch --flake '/etc/nixos#nixos-btw' $argv
    and sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +2
    and sudo nix-collect-garbage
    and nix-collect-garbage -d
end
