function deepclean --wraps='~/.local/bin/deepclean' --wraps='sudo nix-collect-garbage -d' --description 'alias deepclean=sudo nix-collect-garbage -d'
    sudo nix-collect-garbage -d && nix-collect-garbage -d && sudo nixos-rebuild boot --option susbstitute false $argv
end
