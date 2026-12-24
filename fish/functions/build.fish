function build --wraps='sudo nixos-rebuild switch' --description 'alias build=sudo nixos-rebuild switch'
    sudo nixos-rebuild switch $argv
end
