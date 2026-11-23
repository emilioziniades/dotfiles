[
  (final: prev: {
    # TODO: Remove once nixpkgs includes the NVIDIA EGL startup crash fix.
    # Monitor https://github.com/NixOS/nixpkgs/issues/587731
    mutter = prev.mutter.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [
        (final.fetchpatch2 {
          url = "https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/5470.patch";
          hash = "sha256-owZpXpWlK5pQ1vAfcFgq7I0xyxw3249ZjRdeH9MM5mE=";
        })
      ];
    });

    cw = final.callPackage ../pkgs/cw/package.nix { };
    huaweicloud-cli = final.callPackage ../pkgs/huaweicloud-cli/package.nix { };
  })
]
