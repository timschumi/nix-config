[
  (final: prev: {
    mtkclient = prev.mtkclient.overrideAttrs (old: {
      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
        final.python3Packages.pyprojectVersionPatchHook
      ];
    });
  })
]
