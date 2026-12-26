{
  role,
  user,
  ...
}@presets:
{
  config,
  inputs,
  pkgs,
  ...
}:
let
  inherit (builtins) elem;
  inherit (inputs.nixpkgs.lib) mkIf;
  inherit (inputs.nixpkgs.lib.lists) optionals;
  inherit (inputs.self.lib) brokenOn;
in
{
  config = mkIf (elem role config.extra.user."${user}".roles) {
    age.secrets = {
      binaryninja-license = {
        rekeyFile = inputs.self + "/secrets/original/binaryninja-license.age";
        owner = user;
      };
    };

    home-manager.users."${user}" = {
      home.packages =
        with pkgs;
        [
          aflplusplus
          # FIXME: Broken due to angr.
          (brokenOn true angr-management)
          apktool
          ascii
          bettercap
          binaryninja-personal
          # FIXME: Broken due to uefi-firmware-parser.
          (brokenOn true binwalk)
          biodiff
          bkcrack
          burpsuite
          bytecode-viewer
          capstone
          checksec
          coreboot-utils
          (brokenOn true (
            cutter.withPlugins (
              p: with p; [
                jsdec
                rz-ghidra
                sigdb
              ]
            )
          ))
          delsum
          dex2jar
          diffoscope
          dig
          dnscrypt-proxy
          elfutils
          ettercap
          exiftool
          exploitdb
          # FIXME: Upgrade to ffmpeg-full again.
          ffmpeg
          flashrom
          freerdp
          frida-tools
          fuzzdb
          gdb
          ghex
          (ghidra.withExtensions (
            p: with p; [
              findcrypt
              # FIXME: Broken due to Ghidra upgrade.
              (brokenOn true ghidra-delinker-extension)
              # FIXME: Broken due to Ghidra upgrade.
              (brokenOn true ghidra-firmware-utils)
              ghidra-golanganalyzerextension
              # FIXME: Broken due to binwalk.
              (brokenOn true ghidraninja-ghidra-scripts)
              kaiju
              ret-sync
              # FIXME: Broken due to Ghidra upgrade.
              (brokenOn true wasm)
            ]
          ))
          hashcat
          hashcat-utils
          honggfuzz
          hopper
          httptunnel
          iaito
          ida-free
          imagemagick
          imhex
          insomnia
          jadx
          jq
          lldb
          loadlibrary
          ltrace
          minimodem
          mitmproxy
          nasm
          nmap
          ngrok
          packer
          pahole
          payloadsallthethings
          proxychains-ng
          (python3.withPackages (
            p: with p; [
              # FIXME: Broken due to dependencies.
              (brokenOn true angr)
              ropper
              standard-telnetlib
            ]
          ))
          radare2
          # FIXME: keystone configuration fails
          (brokenOn true retdec)
          rizin
          ropgadget
          scanmem
          seclists
          shadowsocks-rust
          shadowsocks-v2ray-plugin
          sleuthkit
          socat
          strace
          tcpdump
          traceroute
          uefitool
          udp2raw
          udptunnel
          udp-over-tcp
          unrar
          upx
          usbtop
          v2ray
          valgrind
          vbindiff
          vim.xxd
          volatility2-bin
          volatility3
          wget
          whois
          winetricks
          wineWow64Packages.staging
          wireguard-tools
          wireshark
          wstunnel
          xournalpp
          yt-dlp
        ]
        ++ optionals (!config.nixpkgs.config.contentAddressedByDefault) (
          with pkgs;
          [
            # Something, something, "heat death of the universe".
            chromium
            # Something, something, "heat death of the universe" (via electron).
            # FIXME: Broken due to npm-lockfile-fix.
            (brokenOn true drawio)
            # Conflicts with itself for whatever reason.
            file
          ]
        );

      home.extraDependencies = with pkgs; [
        binaryninja-free
        cloudflare-warp
        detect-it-easy
        remmina
      ];
    };
  };
}
