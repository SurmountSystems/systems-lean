let
  checkerPath = "/home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check";
  requiredSha256 = "14ba5f5e5525d1cf6cc5f1ff7595ed311297eddf6848c6a833aa348773847674";
  commit = "56a005855ea17e0b0958f73ec801ae140b0a1679";
  selectionQuote = ''
    cd /home/nixbuilder/iso/build/mathlib-v4.35.0
    git grep -n -E '^[ \t]*axiom[ \t]+[A-Za-z_][.A-Za-z0-9_'"'"']*[ \t]+(:|\{)' -- 'Mathlib/*.lean' 'Mathlib/**/*.lean'
    stdout:
    (empty)
    GIT_GREP_EXIT:1
    sha256sum /home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check
    14ba5f5e5525d1cf6cc5f1ff7595ed311297eddf6848c6a833aa348773847674  /home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check
    wc -c /home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check
    46240 /home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check
    git -C /home/nixbuilder/iso/build/mathlib-v4.35.0 rev-parse HEAD
    56a005855ea17e0b0958f73ec801ae140b0a1679
  '';
  # Missing on purpose. The selection printed no axiom file, so the checker was not run.
  runQuote = null;
  axiomFilesRun = [];
  bothExitsNamed = false;
  rejectExitNamed = false;
in
if runQuote == null
  || axiomFilesRun == []
  || bothExitsNamed == false
  || rejectExitNamed == false
then
  throw "run quote is missing; the kernel-declaration set is empty; no axiom file was run; both exits for each file and the reject exit are absent"
else {
  inherit checkerPath requiredSha256 commit selectionQuote runQuote axiomFilesRun;
}
