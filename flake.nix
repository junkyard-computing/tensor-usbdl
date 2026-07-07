{
  description = "tensor-usbdl — serve bootloader stages over USB to a Google Tensor Pixel in Exynos USB Boot / 'Pixel ROM Recovery' mode (USB 18d1:4f00, /dev/ttyACM0)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      packages.${system}.default = pkgs.buildGoModule {
        pname = "tensor-usbdl";
        version = "0.2.0";
        src = ./.;
        subPackages = [ "cmd/tensor-usbdl" ];

        # The go.bug.st/serial dependency pulls in cgo (goselect); buildGoModule
        # provides a C toolchain in the build sandbox, so CGO builds out of the box.

        vendorHash = "sha256-dZd4CuCwtKmneyOEmrA3HCCi1t1ZNM993zIuQ2b9d3g=";

        meta = {
          description = "USB downloader for Tensor Pixels bricked into Pixel ROM Recovery (18d1:4f00)";
          homepage = "https://github.com/JoshuaDoes/tensor-usbdl";
          license = pkgs.lib.licenses.agpl3Only;
          mainProgram = "tensor-usbdl";
        };
      };

      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.go pkgs.gcc ];
      };

      apps.${system}.default = {
        type = "app";
        program = "${self.packages.${system}.default}/bin/tensor-usbdl";
      };
    };
}
