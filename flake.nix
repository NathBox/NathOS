   # ====== NathOS 3.0 ====== #
{
  description = "NathOS 3.0 :D";

  inputs = {

    # ====== Nixpkgs Official Channels ====== #
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    # nixpkgs-old.url = "nixpkgs/nixos-25.11";
    # nixpkgs-master.url = "nixpkgs/master";
    
 
    # ====== Disko & Preservation ====== #
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    preservation.url = "github:nix-community/preservation";     
    

    # ====== Dendritic Trinity ====== #
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url= "github:vic/import-tree";
    wrappers.url = "github:BirdeeHub/nix-wrapper-modules";

       
    # ====== Packages ====== #
    davinci.url = "git+https://git.voidarc.co.uk/voidarc/nixos.davinci"; 
    helium = {
      url = "github:AlvaroParker/helium-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
   
  # ====== Recursive Nix File Import ====== # 
  outputs = inputs: let
    inherit (inputs.nixpkgs) lib;
    inherit (lib.fileset) toList fileFilter;

    isNixModule = file:
      file.hasExt "nix"
      && file.name != "flake.nix"
      && !lib.hasPrefix "_" file.name;

    importTree = path:
      toList (fileFilter isNixModule path);

    mkFlake = inputs.flake-parts.lib.mkFlake {inherit inputs;};
   in
    mkFlake {imports = importTree ./.;}; 
}
