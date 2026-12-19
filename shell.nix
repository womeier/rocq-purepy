# Use the build's dependencies. Toolbox's optional editor plugin targets
# an older Rocq and cannot load into this compiler.
{ bundle ? null }:
import ./default.nix { inherit bundle; inNixShell = false; }
