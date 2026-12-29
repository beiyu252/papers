"""Reproduce the short-step supplement with SymPy and the Lean kernel.

Run from verification. See CHANNEL.md or CHANNEL.en.md for the physical
hypotheses. The symbolic checks use finite examples. The Lean theorems
are recompiled from source and audited from their binary proof terms.
"""

from __future__ import annotations

import argparse
import hashlib
from dataclasses import dataclass
from collections import Counter, deque
from pathlib import Path
import os
import re
import subprocess
import tempfile

import sympy as sp

HERE = Path(__file__).resolve().parent
FORMAL = HERE / "formal"
PROJECT = "SymmetryOrder."
NS = PROJECT + "ClosedChannel."
SOURCE = HERE / "ClosedChannel.lean"
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}


def require(predicate, failure):
    if not predicate:
        raise ValueError(failure)


def calculations():
    """Compute with matrix entries, optimization and derivatives independently."""
    rows = Counter()
    part = "local"

    def zero(value):
        values = list(value) if isinstance(value, sp.MatrixBase) else [value]
        for item in values:
            residual = sp.simplify(item)
            require(residual == 0, f"Residual in {part}: {residual}")
        rows[part] += len(values)

    def norm2(M):
        return sp.simplify((M.H * M)[0, 0])

    def apply(W, M):
        return sum((w.H * M * w for w in W), sp.zeros(M.rows))

    def kick(W, M):
        return (
            apply(W, M.H * M)
            - apply(W, M.H) * M
            - M.H * apply(W, M)
            + M.H * apply(W, sp.eye(M.rows)) * M
        )

    E = sp.eye(2)
    X = sp.Matrix([[0, 1], [1, 0]])
    Y = sp.Matrix([[0, -sp.I], [sp.I, 0]])
    Z = sp.diag(1, -1)
    M = sp.Matrix([[1 + sp.I, 3], [1 - sp.I, -2]])
    Q = sp.Rational
    # The first instrument can lose probability. The second is unital.
    for W in ([E / 2, (X + sp.I * E) / 3], [3 * E / 5, 4 * Z / 5]):
        f = apply(W, M)
        loss = E - apply(W, E)
        require(loss.is_positive_semidefinite, "sign of the short probability loss")
        residuals = [M * w - w * f for w in W]
        commutators = [M * w - w * M for w in W]
        V = apply(W, M.H * M) - f.H * f
        zero(V - apply(residuals, E) - f.H * loss * f)
        zero(kick(W, M) - apply(commutators, E))
        zero(kick(W, M) - V - (f - M).H * (f - M) + M.H * loss * M)
        zero(apply(W, M.H) - f.H)
        require(V.applyfunc(sp.expand).is_positive_semidefinite, "Schwarz defect")

    part = "composition"
    H = [3 * E / 5, 4 * Z / 5]
    K = [12 * E / 13, 5 * X / 13]
    hk = [b * a for a in H for b in K]

    def spread(W, M):
        return apply(W, M.H * M) - apply(W, M).H * apply(W, M)

    zero(apply(hk, M) - apply(H, apply(K, M)))
    zero(spread(hk, M) - apply(H, spread(K, M)) - spread(H, apply(K, M)))
    t = sp.symbols("t", real=True)
    n = sp.symbols("n", positive=True, integer=True)
    for order in (1, 2):
        zero(sp.limit(n * (t / n) ** order, n, sp.oo) - (t if order == 1 else 0))

    part = "two-way coupling"
    tensor = sp.kronecker_product
    gate = sp.diag(1, 1, X)
    G, D = tensor(E, Z), tensor(X, E)
    U = Q(3, 5) * sp.eye(4) + sp.I * Q(4, 5) * gate
    for op in (G, D):
        zero(apply([U], op) - apply([3 * U / 5, 4 * U / 5], op))
        zero(spread([U], op))
    zero(U.H * U - sp.eye(4))
    zero(apply([sp.I * gate], G) - tensor(Z, Z))
    zero(apply([sp.I * gate], D) - tensor(X, X))
    require(apply([sp.I * gate], G) != G, "the two equal clock windows must differ")

    part = "correlated readout"
    # An entangled pure state and noncommuting correlated probes.
    psi = sp.Matrix([1, 2, 1, sp.I]) / sp.sqrt(7)
    zero(norm2(psi) - 1)
    A = 2 * sp.eye(4) + G
    T = D + tensor(X, X)

    def ev(B):
        return sp.expand((psi.H * B * psi)[0, 0])

    require(A * T != T * A, "commuting control")
    require(ev(A * T + T * A) != 2 * ev(A) * ev(T), "zero covariance")
    I0 = Q(7, 32)
    i, j = sp.symbols("i j", positive=True)
    B = sp.zeros(4)
    estimate = 0
    for a in (-1, 1):
        for ell in (-1, 1):
            C = A + a * sp.eye(4) + ell * T
            cost = ev(C**2) + Q(2, 7)
            S = j / (1 + cost)
            order = cost * j / (1 + cost)
            zero(S + order - j)
            estimate += i * a / (8 * S)
            B += a * C**2 / 8
    zero(B - A)
    zero(estimate - i * ev(A) / j)

    part = "pure dephasing"
    q, d = sp.symbols("q d", positive=True)

    def phi(q, N):
        return sp.expand(((1 + q) * N + (1 - q) * Z * N * Z) / 2)

    zero(phi(q, phi(d, M)) - phi(q * d, M))
    zero(phi(q, E) - E)
    zero(phi(q, X) - q * X)
    zero(phi(q, Y) - q * Y)
    zero(phi(q, Z) - Z)
    zero(phi(1 / q, phi(q, M)) - M)
    zero(phi(1 / q, (E + X) / 2).det() - (1 - 1 / q**2) / 4)
    zero(phi(q, X**2) - phi(q, X) ** 2 - (1 - q**2) * E)
    short = (phi(q, X**2) - phi(q, X) * X - X * phi(q, X) + E).subs(q, sp.exp(-t))
    zero(short.diff(t).subs(t, 0) - 2 * E)
    zero(sp.limit((1 - sp.exp(-t)) / (2 * t), t, 0, dir="+") - Q(1, 2))

    part = "optimal scores"
    z = Q(3, 4)
    R = sp.sqrt(7) / 4
    rho = (E + R * (3 * X + 4 * Y) / 5 + z * Z) / 2
    zero(rho**2 - rho)
    a0, a1, a2, a3 = pars = sp.symbols("a0:4", real=True)
    score = a0 * E + a1 * X + a2 * Y + a3 * Z
    plus, minus = phi(q, rho), phi(q, Z * rho * Z)
    risk = sp.expand(sp.trace(plus * (E - score) ** 2 + minus * (E + score) ** 2) / 2)
    H = sp.hessian(risk, pars)
    require(H.is_positive_definite, "score curvature")
    grad = sp.Matrix([sp.diff(risk, a) for a in pars])
    opt = -H.inv() * grad.subs(dict.fromkeys(pars, 0))
    sol = dict(zip(pars, opt, strict=True))
    zero(grad.subs(sol))
    information = sp.simplify((1 - risk.subs(sol)) / 2)
    zero(information - q**2 * I0)
    purity = 2 * sp.trace(plus**2) - 1
    zero(purity - 2 * information - z**2)
    zero((1 - 2 * information) - z**2 - 2 * I0 * (1 - q**2))

    part = "closed geometry"
    a = sp.symbols("a", positive=True)
    g = sp.Function("g", real=True)(a)
    K = g * (3 * E + Z)
    density = K / a**3
    pressure = -sp.diff(K, a) / (3 * a**2)
    speed2 = Q(5, 4) * g / a - 1
    accel = sp.diff(speed2, a) / 2
    for state in (rho, plus, minus):
        zero(sp.trace(state * density) - 3 * (1 + speed2) / a**2)
        zero(sp.trace(state * pressure) + (2 * a * accel + 1 + speed2) / a**2)
        zero(
            sp.trace(state * density**2)
            - sp.trace(state * density) ** 2
            - (1 - z**2) * g**2 / a**6
        )
        zero(sp.trace(state * K) - 3 * a * (1 + speed2))
    # Two logically distinct errors. Mixing times in the four-gain formula
    # multiplies the reading by q^(-2). Mixing purity and information biases z.
    zero(estimate.subs({i: I0, j: information}) - ev(A) / q**2)
    zero((purity - 2 * I0) - z**2 + 2 * I0 * (1 - q**2))
    for title, count in rows.items():
        print(f"  {title}: {count}")
    print(
        f"Symbolic checks passed: {len(rows)} groups, {sum(rows.values())} exact scalar residuals."
    )


# Every reachable named theorem of the supplement is checked for these
# proof roots. Additional endpoints in the parent library are listed below.
ROOTS = """
Exposure.branches
Exposure.Record.conserved
Exposure.Record.unit
Exposure.Record.transported
Exposure.Record.past
Exposure.Record.exact_test
Exposure.Record.full_chain
Pulse.two_way
Pulse.run
criterion
speed
probability_iff
complete_test
Evolution.stationary
Dephasing.impossible
Fringe.deficient
Fringe.output
Fringe.injective
Fringe.symmetry
Fringe.strict_loss
Fringe.motion
Fringe.witness
""".split()

OBSERVATION = """
Rate.Test.iff_all Rate.Tomography.necessary Reaction.Joint.formulas
""".split()
CALIBRATION = (
    OBSERVATION
    + """
Rate.Tomography.signal Reaction.Joint.transfer Reaction.Coherent.expect
Intrinsic.Operator.mass_nn Intrinsic.scan Intrinsic.Operator.Geometry.static
Intrinsic.Operator.Geometry.stopped Intrinsic.Operator.Geometry.rigid
""".split()
)
LIBRARY = {
    "Exposure.Record.past": ["Rate.Test.iff_all", "Rate.Tomography.necessary"],
    "Exposure.Record.exact_test": OBSERVATION,
    "Exposure.Record.full_chain": CALIBRATION,
    "Evolution.stationary": CALIBRATION,
    "complete_test": OBSERVATION,
    "Pulse.run": OBSERVATION,
    "Pulse.two_way": ["Reaction.Kick.recoil", "Reaction.Kick.source_to_geometry"],
    "Fringe.strict_loss": ["Reaction.sum", "Reaction.mixed"],
    "Fringe.motion": ["Reaction.Spectrum.Radius.spinD"],
    "Fringe.witness": [
        "Reaction.sum",
        "Reaction.mixed",
        "Reaction.Spectrum.Radius.exist",
        "Reaction.Spectrum.Radius.active",
        "Reaction.Spectrum.Radius.field",
        "Reaction.Spectrum.Radius.calibrated",
        "Reaction.Spectrum.Radius.measured",
    ],
}

# These are proof-graph exclusions, including types and generated declarations.
# They are distinct from an interpretation of the physical hypotheses.
NO_MASS = """
Intrinsic.Operator.Geometry.total Intrinsic.Operator.mass_nn
Intrinsic.Operator.Geometry.static Reaction.Joint.transfer
Reaction.Spectrum.Radius.calibrated
""".split()
NO_PROPAGATOR = [
    "Reaction.Coherent.Motion.isometry",
    "Reaction.Coherent.Motion.normDeriv",
    "ClosedChannel.Evolution.product",
    "ClosedChannel.Evolution.stationary",
]
EXCLUDE = {
    "Exposure.Record.conserved": NO_MASS + NO_PROPAGATOR,
    "Exposure.Record.transported": NO_MASS + NO_PROPAGATOR,
    "Exposure.Record.past": NO_MASS + NO_PROPAGATOR,
    "Exposure.Record.exact_test": NO_MASS + NO_PROPAGATOR,
    "Exposure.Record.full_chain": NO_PROPAGATOR,
    "Pulse.run": NO_MASS + NO_PROPAGATOR,
    "complete_test": NO_MASS,
    "criterion": NO_MASS,
    "Fringe.rate": NO_MASS,
    "Fringe.motion": NO_MASS,
}


def digest(lines):
    return hashlib.sha256(("\n".join(lines) + "\n").encode()).hexdigest()


@dataclass(frozen=True)
class ProofPlan:
    source: Path
    ns: str
    owner: str
    modules: int
    expected: dict
    named: int
    fingerprint: str
    roots: list
    dependencies: dict
    exclusions: dict
    local_count: int
    paths_digest: str


CHANNEL = ProofPlan(
    SOURCE,
    NS,
    "supplement",
    758,
    {
        ("library", "def"): 4562,
        ("library", "thm"): 10659,
        ("supplement", "def"): 80,
        ("supplement", "thm"): 231,
    },
    117,
    "172af3d48b544a1101c0d7112b2302b31121df41c6ce3ca0b90a601f851c43ec",
    ROOTS,
    LIBRARY,
    EXCLUDE,
    356,
    "aef6665a5411a1d71259e2a4a0697adefd5bff4eb4508f5f44caa708cceaa517",
)


def inventory(plan=CHANNEL):
    """Track the actual names of all public supplement theorems."""
    src = plan.source.read_text(encoding="utf-8")
    text = re.sub(r"/-.*?-/", "", src, flags=re.S)
    require(
        not re.search(r"\b(sorry|admit|axiom|native_decide|unsafe)\b", text),
        "Forbidden proof shortcut",
    )
    names = []
    reports = []
    namespace = []
    for row in text.splitlines():
        if row.startswith(("namespace ", "section ")):
            namespace.append(row.split()[1] if row.startswith("namespace ") else "")
        elif row.startswith("end "):
            namespace.pop()
        elif row.startswith("theorem "):
            names.append(".".join(filter(None, [*namespace, row.split()[1]])))
        elif row.startswith("#print axioms "):
            reports.append(row.split()[2])
    require(
        not namespace and len(names) == len(set(names)) == plan.named,
        "Theorem inventory",
    )
    require(reports == names, "Missing or misordered axiom requests")
    require(
        digest(names) == plan.fingerprint,
        "Unexpected theorem name",
    )
    return names


def check_axioms(names, result):
    reports = []
    for row in result.splitlines():
        if not row.strip():
            continue
        no_deps = re.fullmatch(r"'([^']+)' does not depend on any axioms", row)
        if no_deps:
            reports.append(no_deps[1])
            continue
        m = re.fullmatch(r"'([^']+)' depends on axioms: \[([^\]]+)\]", row)
        require(m and set(m[2].split(", ")) <= AXIOMS, "Axiom report: " + row)
        reports.append(m[1])
    require(reports == names, "Mismatch between axiom reports and theorem inventory")
    print(result.strip())
    print(f"All {len(reports)} named theorems have individual axiom reports.")


def term_graph(output, plan=CHANNEL):
    graph, kinds, notes = {}, {}, []
    for row in output.splitlines():
        if not row.startswith("NODE\t"):
            if row.strip():
                notes.append(row)
            continue
        _, group, kind, name, *edges = row.split("\t")
        require(name not in graph, "Duplicate declaration " + name)
        graph[name] = sorted(edges)
        kinds[name] = (group, kind)
    require(all(q in graph for edges in graph.values() for q in edges), "Orphan edge")
    require(
        Counter(kinds.values()) == plan.expected,
        f"Term inventory {Counter(kinds.values())}",
    )
    count = sum(plan.expected.values())
    proved = sum(n for (_, kind), n in plan.expected.items() if kind == "thm")
    require(
        notes
        and notes[0] == f"Read {plan.modules} project modules, {count} declarations"
        and notes[-1] == "AUDIT OK",
        "Incomplete declaration replay",
    )
    require(
        f"Kernel replay passed: {count} declarations ({proved} theorem constants)"
        in notes,
        "Unexpected replay totals",
    )
    require(
        "Transitive axioms: #[Classical.choice, Quot.sound, propext]" in notes,
        "Transitive axiom set changed",
    )
    require(
        len(notes) == 5
        and notes[1] == "Identical upstream theorems replayed with fresh names: 1",
        "Unexpected replay output",
    )
    print("\n".join(notes))
    return graph, kinds


def routes(graph, root):
    result = {root: (root,)}
    queue = deque([root])
    while queue:
        at = queue.popleft()
        for node in graph[at]:
            if node not in result:
                result[node] = (*result[at], node)
                queue.append(node)
    return result


def paths(names, graph, kinds, plan=CHANNEL):
    for name in names:
        require(
            kinds.get(name) == (plan.owner, "thm"), "Wrong owner or kind for " + name
        )
    local, required = [], []

    def short(s):
        return s.removeprefix(plan.ns).removeprefix(PROJECT)

    for name in plan.roots:
        start = plan.ns + name
        seen = routes(graph, start)
        targets = sorted(n for n in names if n in seen and n != start)
        local.extend(name + " " + short(n) for n in targets)
        targets.extend(PROJECT + key for key in plan.dependencies.get(name, ()))
        print(f"\n{name} ({len(targets)} checked paths)")
        for n in targets:
            require(
                n in seen and kinds[n][1] == "thm", f"Missing proof link {start} -> {n}"
            )
            path = seen[n]
            require(all(v in graph[u] for u, v in zip(path, path[1:])), "Non-edge")
            required.append((name, n))
            print("  " + " -> ".join(map(short, path)))
    require(
        len(local) == plan.local_count and digest(sorted(local)) == plan.paths_digest,
        "Named dependencies of the supplement changed",
    )
    covered = {plan.ns + n for n in (*plan.roots, *" ".join(local).split())}
    require(covered == set(names), "Theorem outside the named checks")
    excluded = 0
    for name, absent in plan.exclusions.items():
        seen = routes(graph, plan.ns + name)
        for n in absent:
            key = PROJECT + n
            require(
                key in graph and key not in seen, f"Invalid exclusion {name} -> {n}"
            )
            excluded += 1
        print(f"Excluded from {name}: " + ", ".join(absent))
    print(
        f"Proof audit passed: {len(plan.roots)} roots, {len(required)} paths "
        f"({len(local)} local and {len(required) - len(local)} to the library), "
        f"{len(plan.exclusions)} groups of {excluded} exclusions."
    )


def lean_call(*args, folder=None):
    env = os.environ.copy()
    if folder:
        env["LEAN_PATH"] = os.pathsep.join(
            filter(None, (str(folder), env.get("LEAN_PATH")))
        )
    run = subprocess.run(
        ["lake", "env", "lean", "-DwarningAsError=true", *args],
        cwd=FORMAL,
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        encoding="utf-8",
        check=False,
    )
    if run.returncode:
        print(
            "\n".join(s for s in run.stdout.splitlines() if not s.startswith("NODE\t"))[
                -8000:
            ]
        )
        run.check_returncode()
    return run.stdout


def audit_controls(names, graph, kinds, reports):
    """Deliberately damage copies. Each change must be detected."""
    import contextlib
    import io

    def reject(action, reason):
        try:
            with contextlib.redirect_stdout(io.StringIO()):
                action()
        except ValueError as error:
            require(reason in str(error), f"Wrong rejection for {reason}: {error}")
        else:
            raise ValueError(f"Accepted invalid input: {reason}")

    reject(
        lambda: check_axioms(names, reports.replace("propext", "sorryAx", 1)),
        "Axiom report",
    )
    reject(lambda: check_axioms(names, reports.split("\n", 1)[1]), "Mismatch")
    cut = dict(graph)
    cut[NS + "Exposure.Record.full_chain"] = []
    reject(lambda: paths(names, cut, kinds), "Missing proof link")
    extra = dict(graph)
    name = NS + "Exposure.Record.exact_test"
    extra[name] = graph[name] + [PROJECT + "Intrinsic.Operator.Geometry.total"]
    reject(lambda: paths(names, extra, kinds), "Invalid exclusion")
    print(
        "Four audit controls rejected an extra axiom, a missing report, a cut path "
        "and a spurious dependence on total mass."
    )


def verify(names):
    require(
        (FORMAL / ".lake/build/lib/lean/SymmetryOrder.olean").is_file(),
        "First run lake build SymmetryOrder from verification/formal.",
    )
    print("Compiling ClosedChannel.lean with warnings as errors.", flush=True)
    with tempfile.TemporaryDirectory(prefix="closed-channel-") as tmp:
        obj = Path(tmp) / "ClosedChannel.olean"
        reports = lean_call("-R", "..", "-o", str(obj), "../ClosedChannel.lean")
        check_axioms(names, reports)
        require(obj.is_file(), "Missing proof object")
        print("Replaying the supplement and all imported project modules.", flush=True)
        output = lean_call("--run", "../ChannelAudit.lean", "--list", folder=tmp)
        graph, kinds = term_graph(output)
        paths(names, graph, kinds)
        audit_controls(names, graph, kinds, reports)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--lean", action="store_true", help="recompile and replay with Lean"
    )
    args = parser.parse_args()
    calculations()
    names = inventory()
    print(f"Checked the source inventory of {len(names)} named theorems.")
    if args.lean:
        verify(names)
    else:
        print("Source and symbolic checks only. Pass --lean to check proofs.")


if __name__ == "__main__":
    main()
