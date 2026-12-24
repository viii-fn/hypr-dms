function deepclean --wraps='~/.local/bin/deepclean' --wraps='sudo nix-collect-garbage -d' --description 'alias deepclean=sudo nix-collect-garbage -d'
    sudo nix-collect-garbage -d $argv
end
