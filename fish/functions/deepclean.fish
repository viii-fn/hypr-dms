function deepclean --wraps='~/.local/bin/deepclean' --wraps='sudo nix-collect-garbage -d' --description 'alias deepclean=sudo nix-collect-garbage -d'
    sudo nix-collect-garbage -d && nix-collect-garbage -d && sudo nixos-rebuild boot --option substitute false --flake /etc/nixos#nixos-btw $argv
end
