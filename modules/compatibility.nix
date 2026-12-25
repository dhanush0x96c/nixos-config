_: {
  # Upstream pykeepass 4.2.0 test fixtures use OTP secrets shorter than 80 bits,
  # which fails under pyotp 2.12.5 during unittestCheckPhase.
  nixpkgs.overlays = [
    (_: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (_: pyPrev: {
          pykeepass = pyPrev.pykeepass.overridePythonAttrs (_: {
            doCheck = false;
          });
        })
      ];
    })
  ];
}
