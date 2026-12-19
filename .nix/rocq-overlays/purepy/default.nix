{ mkRocqDerivation, rocq-core, stdlib, read-file, parseque, python314, fetchurl, version ? null }:
let
  fixtures = import ../../../test/fixtures.nix { inherit fetchurl; };
in mkRocqDerivation {
  pname = "purepy";
  inherit version;
  defaultVersion = null;
  useDune = true;
  nativeBuildInputs = with rocq-core.ocamlPackages; [ ocaml findlib ];
  buildInputs = [ rocq-core.ocamlPackages.zarith ];
  propagatedBuildInputs = [ stdlib read-file parseque ];
  doCheck = true;
  nativeCheckInputs = [ python314 ];
  postCheck = ''
    dune runtest
    rocq check -silent -Q _build/default/theories PurePy PurePy.Correctness PurePy.Importer
    PYTHONPATH="${fixtures}" python3 test/conformance.py
  '';
  postInstall = ''
    test -s "$out"/lib/coq/*/user-contrib/PurePy/Correctness.vo
    PYTHONPATH="${fixtures}" python3 test/cli.py "$out/bin/rocq-purepy"
  '';
  meta.description = "Rocq syntax and executable semantics for PurePy";
}
