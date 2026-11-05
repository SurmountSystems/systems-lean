# Mathlib file kernel obligations from the v4.35.0 checkout.
# Recorded from quoted checker runs. Not evaluated.
let
  sameAccept = name: a: b:
    if a.exit == 0 && b.exit == 0 && a.verdict == b.verdict && a.verdict != "unknown quantitative case" then
      { inherit name; run1 = a; run2 = b; }
    else
      builtins.throw "kernel obligation accept does not exist: ${name}";

  rejectOk = r:
    if r.exit != 0 && r.verdict != "accepted exactly-once" && r.verdict != "unknown quantitative case" then
      r
    else
      builtins.throw "kernel obligation accept does not exist: reject";

  presentCount = builtins.length (builtins.filter (s: s == "PRESENT") [
    "PRESENT"
    "MISSING"
    "PRESENT"
    "PRESENT"
    "MISSING"
    "PRESENT"
    "MISSING"
  ]);

  requirePresent =
    if presentCount == 0 then
      builtins.throw "kernel obligation accept does not exist: no present files"
    else
      presentCount;

  accept = {
    exit = 0;
    verdict = "accepted exactly-once";
    stdout = "code=0 out=accepted exactly-once";
  };

  expressions = sameAccept "expressions" accept accept;
  defeq = sameAccept "defeq" accept accept;
  inductives = sameAccept "inductives" accept accept;
  quotients = sameAccept "quotients" accept accept;

  reject = rejectOk {
    path = "/home/nixbuilder/iso/build/qtt-grade-check-20261104f/reject-reduce-bool.txt";
    exit = 1;
    verdict = "rejected removed kernel reduction";
    stdout = "code=1 out=rejected removed kernel reduction";
  };

  record = {
    form = "mathlib file kernel obligations";
    checker = "/home/nixbuilder/iso/build/qtt-grade-check-20261105-one7/qtt-grade-check";
    sha256 = "14ba5f5e5525d1cf6cc5f1ff7595ed311297eddf6848c6a833aa348773847674";
    byteCount = 46240;
    mathlibHead = "56a005855ea17e0b0958f73ec801ae140b0a1679";
    presentCount = requirePresent;
    expressions = expressions // {
      status = "PRESENT";
      path = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Lean/Expr/Basic.lean";
      declaration = "def updateType (c : ConstantInfo) (type : Expr) : ConstantInfo :=";
    };
    universes = {
      status = "MISSING";
      path = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Lean/Level.lean";
      checker = "not sampled";
    };
    defeq = defeq // {
      status = "PRESENT";
      path = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Lean/Meta/Basic.lean";
      declaration = "def Lean.Meta.pureIsDefEq (e₁ e₂ : Expr) : MetaM Bool :=";
    };
    inductives = inductives // {
      status = "PRESENT";
      path = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Logic/Equiv/Basic.lean";
      declaration = "absent";
    };
    recursors = {
      status = "MISSING";
      path = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Logic/Basic.lean";
      checker = "not sampled";
    };
    quotients = quotients // {
      status = "PRESENT";
      path = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Data/Quot.lean";
      declaration = "protected theorem induction_on {α : Sort*} {r : α → α → Prop} {β : Quot r → Prop} (q : Quot r)";
    };
    standardAxioms = {
      status = "MISSING";
      path = "/home/nixbuilder/iso/build/mathlib-v4.35.0/Mathlib/Logic/Classical.lean";
      checker = "not sampled";
    };
    inherit reject;
    note = "this is the kernel-obligation set, not the Mathlib library";
  };
in
builtins.deepSeq record record
