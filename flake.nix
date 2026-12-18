{
    description = "Jay WM Flake";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

        jay = {
            url = "github:mahkoh/jay";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        zen-browser = {
            url = "github:youwen5/zen-browser-flake";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        mcsr-nixos = {
            url = "https://git.uku3lig.net/uku/mcsr-nixos/archive/main.tar.gz";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        mcsr-nixos-jude = {
            url = "git+https://git.uku3lig.net/luvvlyjude/mcsr-nixos?ref=tmpfs-symlink";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        ninjabrain-bot-xwayland = {
            url = "github:Ktrompfl/ninjabrain-bot-xwayland";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        bedrock-on-linux = {
            url = "github:Wyze3306/BedrockOnLinux";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        waywall = {
            # url = "github:tesselslate/waywall";
            url = "git+https://codeberg.org/me-nx/waywall";
            flake = false;
        };

        nixpkgs-unstable.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    };

    outputs = { self, nixpkgs, jay, zen-browser, bedrock-on-linux, ... }@inputs: {
        nixosConfigurations.snow = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = {
                inherit inputs;
                pkgs-unstable = import inputs.nixpkgs-unstable {
                    system = "x86_64-linux";
                    config.allowUnfree = true;
                };
            };
            modules = [
                ./configuration.nix
                ./modules/mcsr.nix
                jay.nixosModules.default
                {
                    programs.jay.enable = true;
                    environment.systemPackages = [
                        zen-browser.packages.x86_64-linux.default
                        bedrock-on-linux.packages.x86_64-linux.default
                    ];
                }
            ];
        };
    };
}
