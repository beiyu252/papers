"""Test loss of history in the spatial limit.

The cutoff computations use exact matrices. The claims for all local
controls, the completed C*-algebra and the spatial integral are Lean
theorems. Install requirements.txt, build formal/SymmetryOrder and run
python check_limit.py --lean for the complete check.
"""

from __future__ import annotations

import argparse
from collections import Counter
import contextlib
import io
from pathlib import Path
import tempfile

import sympy as sp

import check_channel as base
from check_channel import (
    HERE,
    FORMAL,
    PROJECT,
    ProofPlan,
    require,
    inventory,
    check_axioms,
    lean_call,
    term_graph,
    paths,
)


def calculations():
    counts = Counter()

    def check(part, residual):
        seq = list(residual) if isinstance(residual, sp.MatrixBase) else [residual]
        for r in seq:
            require(sp.expand(r) == 0, f"{part} failed with error {r}")
        counts[part] += len(seq)

    # n adjacent exchanges, plus two unused sites to catch boundary errors.
    for n in range(1, 10):
        d = n + 3
        eye = sp.eye(d)
        e = [eye[:, j] for j in range(d)]

        def pair(i, j):
            return e[i] * e[j].T

        def swap(j):
            v = e[j] - e[j + 1]
            return eye - v * v.T

        path = eye
        for j in range(n):
            s = swap(j)
            check("edge gates", s * s - eye)
            check("edge gates", s.H - s)
            # cos(q)=3/5, sin(q)=4/5 in a continuously driven pulse.
            rot = (3 * eye + 4 * sp.I * s) / 5
            check("edge gates", rot.H * rot - eye)
            path *= s

        check("cycle", path.H * path - eye)
        check("cycle", path * e[n] - e[0])
        for j in range(n):
            check("cycle", path * e[j] - e[j + 1])
        for j in range(n + 1, d):
            check("cycle", path * e[j] - e[j])
        for i in range(n):
            for j in range(n):
                check("local limit", path * pair(i, j) * path.H - pair(i + 1, j + 1))

        z = eye - 2 * pair(n, n)
        first = path * z * path.H
        check("phase response", first - (eye - 2 * pair(0, 0)))
        check("phase response", z.H * z - eye)
        block = pair(0, 0) + pair(1, 1)
        transposition = swap(0)
        for lam in (sp.Rational(1, 7), sp.Rational(1, 2), sp.S.One):
            probe = lam * transposition + (1 - lam) * eye
            bracket = probe * first - first * probe
            check("phase response", bracket.H * bracket - 4 * lam**2 * block)
            check("phase response", (probe - (1 - lam) * eye) ** 2 - lam**2 * eye)

        rho = []
        for sign in (1, -1):
            v = e[0] + sign * e[1]
            start = v * v.T / 2
            end = path.H * start * path
            expected = e[n] + sign * e[0]
            check("two states", end - expected * expected.T / 2)
            check("two states", end * end - end)
            check("two states", sp.trace(end) - 1)
            check("two states", sp.trace(start * transposition) - sign)
            check("two states", sp.trace(start * pair(0, 0)) - sp.Rational(1, 2))
            # Source moments of the measured register only.
            # The pulse generators and their clock are not in this density.
            a = sp.Rational(n + 1, 3)
            z0 = eye - 2 * pair(0, 0)
            density = (3 * eye + z0) / a**2
            for state in (start, end):
                mean = sp.trace(state * density)
                check("density and pressure", mean - 3 / a**2)
                check(
                    "density and pressure",
                    sp.trace(state * density**2) - mean**2 - 1 / a**4,
                )
                check(
                    "density and pressure", sp.trace(state * (-density / 3)) + 1 / a**2
                )
                check("density and pressure", 2 * a**3 * mean - 6 * a)
            rho.append(end)
        diff = rho[0] - rho[1]
        check("two states", sp.trace(rho[0] * rho[1]))
        read = path.H * transposition * path
        check("two states", sp.trace(diff * read) - 2)

        # Fixed access to sites 0,...,k-1, with a scalar on the complement.
        # The difference vanishes on that whole subalgebra when n >= k.
        for k in range(1, d + 1):
            check("restricted scores", sp.trace(diff[k:, k:]))
            if n >= k:
                check("restricted scores", diff[:k, :k])
                score = sp.zeros(d)
            else:
                score = pair(n, 0) + pair(0, n)
            gain = (
                sp.trace(diff * score) / 2 - sp.trace((rho[0] + rho[1]) * score**2) / 4
            )
            expected_gain = sp.Rational(int(n < k), 2)
            check("restricted scores", gain - expected_gain)
            for price in (sp.S.Zero, sp.Rational(3, 7), sp.Integer(4)):
                sym = gain / (1 + price)
                order = price * gain / (1 + price)
                check("two optima", sym + order - expected_gain)

        # On a finite tensor product, averaging the four Pauli controls
        # removes the outside qubit, including every off-diagonal entry.
        ident = sp.eye(2)
        flip = sp.Matrix([[0, 1], [1, 0]])
        sign = sp.diag(1, -1)
        ops = [sp.kronecker_product(eye, m) for m in (ident, sign, flip, flip * sign)]
        a = sp.Matrix(2 * d, 2 * d, lambda i, j: (2 * i + j * j + 3 * n * i * j) % 17)
        local = sp.Matrix(
            d, d, lambda i, j: (a[2 * i, 2 * j] + a[2 * i + 1, 2 * j + 1]) / 2
        )
        mixed = sum((op.H * a * op for op in ops), sp.zeros(2 * d)) / 4
        check("exterior average", mixed - sp.kronecker_product(local, ident))

    for name, size in counts.items():
        print(f"  {name}: {size}")
    require(counts == EXPECTED, "Exact check inventory")
    print(f"Passed {len(counts)} groups and {sum(counts.values())} scalar checks.")


EXPECTED = {
    "edge gates": 12420,
    "cycle": 1272,
    "local limit": 30048,
    "phase response": 5088,
    "two states": 2616,
    "restricted scores": 969,
    "two optima": 216,
    "exterior average": 2544,
    "density and pressure": 144,
}

NS = PROJECT + "SpatialLimit."
ROOTS = """
Approx.inverse Approx.local_test Approx.sharp Approx.criterion
Boxes.criterion Boxes.lightcone Local.isolation Scan.whole
Regions.criterion Protocol.history Protocol.survey
Shift.shift Shift.fixed Shift.expected Shift.zero_phase Shift.counterexample Shift.saturation Shift.stress
""".split()

# Distinguish a dependency from coincidence of numeric outputs.
GATES = """
ClosedChannel.Exposure.Record.bijective ClosedChannel.Exposure.Record.conserved
ClosedChannel.Exposure.Record.product ClosedChannel.Exposure.Record.transported
ClosedChannel.Exposure.Record.unit ClosedChannel.Exposure.Record.shrink
""".split()
READOUT = base.CALIBRATION + [
    "ClosedChannel.value",
    "ClosedChannel.receive",
    "ClosedChannel.recovery",
]
DUAL = [
    "Rate.Margin.dual",
    "Rate.Tomography.necessary",
    "Reaction.Joint.formulas",
]
NEED = {
    "Approx.sharp": ["Rate.Margin.dual"],
    "Approx.criterion": DUAL,
    "Boxes.criterion": DUAL,
    "Local.isolation": GATES + base.OBSERVATION,
    "Scan.whole": READOUT,
    "Regions.criterion": DUAL,
    "Protocol.history": GATES + base.OBSERVATION,
    "Protocol.survey": GATES + READOUT,
    "Shift.counterexample": GATES
    + base.OBSERVATION
    + [
        "ClosedChannel.Pulse.end_gate",
        "ClosedChannel.Pulse.finite",
        "Rate.Tomography.invisible",
        "Rate.Experiment.bounds",
    ],
    "Shift.saturation": GATES + ["ClosedChannel.Pulse.finite"],
}

NO_READOUT = base.NO_MASS + [
    "ClosedChannel.receive",
    "ClosedChannel.Exposure.Record.full_chain",
    "SpatialLimit.Scan.whole",
    "SpatialLimit.Protocol.survey",
]
NO_IDENTIFICATION = NO_READOUT + [
    "Rate.Tomography.determines",
    "Rate.Test.law",
    "SpatialLimit.Approx.preserved",
    "ClosedChannel.gains",
    "ClosedChannel.value",
]
NO_LIMIT = NO_IDENTIFICATION + [
    "SpatialLimit.Approx.result",
    "SpatialLimit.Approx.gap",
    "SpatialLimit.Approx.covered",
]

EXCLUDE = {
    "Approx.covered": NO_IDENTIFICATION
    + ["SpatialLimit.Approx.result", "SpatialLimit.Approx.gap"],
    "Approx.separation": NO_IDENTIFICATION,
    "Approx.sharp": NO_IDENTIFICATION,
    "Approx.criterion": NO_READOUT,
    "Boxes.tight": NO_LIMIT,
    "Local.support": NO_LIMIT + ["ClosedChannel.Exposure.Record.bijective"],
    "Local.circuit": NO_READOUT,
    "Regions.averaging": NO_LIMIT,
    "Regions.signal": NO_LIMIT,
    "Regions.consistent": NO_LIMIT,
    "Regions.criterion": NO_READOUT,
    "Protocol.common": NO_LIMIT,
    "Protocol.bounded": NO_LIMIT,
    "Protocol.history": NO_READOUT
    + [
        "SpatialLimit.Regions.criterion",
        "SpatialLimit.Approx.criterion",
        "SpatialLimit.Boxes.transfer",
    ],
    "Shift.misses": NO_IDENTIFICATION,
    "Shift.counterexample": NO_READOUT
    + [
        "SpatialLimit.Approx.sharp",
        "SpatialLimit.Approx.witness",
        "SpatialLimit.Regions.criterion",
    ],
    "Shift.saturation": NO_READOUT,
    "Shift.stress": NO_READOUT
    + [
        "SpatialLimit.Shift.terminal_gain",
        "SpatialLimit.Shift.initial",
        "SpatialLimit.Shift.counterexample",
    ],
}

LIMIT = ProofPlan(
    HERE / "SpatialLimit.lean",
    NS,
    "spatial",
    759,
    {**base.CHANNEL.expected, ("spatial", "def"): 113, ("spatial", "thm"): 229},
    126,
    "b457295426e2c4a736e589670fff7d0becd988fe25b0dfbd0c0ebd57d2d31201",
    ROOTS,
    NEED,
    EXCLUDE,
    379,
    "c7c27f8feef256ddde68d8e21e30f9fe9899c95848aa28505be641fcd348a927",
)


def controls(names, graph, kinds, report):
    def rejects(action, part):
        try:
            with contextlib.redirect_stdout(io.StringIO()):
                action()
        except ValueError as error:
            require(part in str(error), "Unexpected control result " + str(error))
        else:
            raise ValueError("A corrupted spatial audit was accepted")

    rejects(
        lambda: check_axioms(names, report.replace("propext", "sorryAx", 1)),
        "Axiom report",
    )
    wrong = dict(kinds)
    wrong[NS + "Approx.sharp"] = ("library", "thm")
    rejects(lambda: paths(names, graph, wrong, LIMIT), "Wrong owner")
    cut = dict(graph)
    cut[NS + "Protocol.survey"] = []
    rejects(lambda: paths(names, cut, kinds, LIMIT), "Missing proof link")
    for hypothesis, conclusion in (
        ("Regions.averaging", PROJECT + "Intrinsic.Operator.Geometry.total"),
        ("Regions.signal", PROJECT + "Rate.Tomography.determines"),
        ("Protocol.common", NS + "Approx.gap"),
    ):
        extra = dict(graph)
        at = NS + hypothesis
        extra[at] = graph[at] + [conclusion]
        rejects(lambda: paths(names, extra, kinds, LIMIT), "Invalid exclusion")
    print(
        "Six fault controls detected an extra axiom, wrong owner, a cut path "
        "and three forbidden dependencies."
    )


def verify(names):
    require(
        (FORMAL / ".lake/build/lib/lean/SymmetryOrder.olean").is_file(),
        "Build SymmetryOrder with lake first.",
    )
    with tempfile.TemporaryDirectory(prefix="symmetry-limit-") as tmp:
        obj = Path(tmp)
        print("Compiling ClosedChannel.lean from source.", flush=True)
        first = lean_call(
            "-R", "..", "-o", str(obj / "ClosedChannel.olean"), "../ClosedChannel.lean"
        )
        with contextlib.redirect_stdout(io.StringIO()):
            check_axioms(inventory(), first)
        print(
            "Validated 117 short-step axiom reports. Compiling SpatialLimit.lean.",
            flush=True,
        )
        reports = lean_call(
            "-R",
            "..",
            "-o",
            str(obj / "SpatialLimit.olean"),
            "../SpatialLimit.lean",
            folder=tmp,
        )
        check_axioms(names, reports)
        print("Replaying both supplements and all local imports.", flush=True)
        out = lean_call(
            "--run", "../ChannelAudit.lean", "--limit", "--list", folder=tmp
        )
        graph, kinds = term_graph(out, LIMIT)
        paths(names, graph, kinds, LIMIT)
        controls(names, graph, kinds, reports)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", action="store_true", help="compile and replay Lean")
    args = parser.parse_args()
    calculations()
    names = inventory(LIMIT)
    print(f"Checked the inventory of {len(names)} named spatial theorems.")
    if args.lean:
        verify(names)
    else:
        print("Source and finite checks only. Pass --lean for the formal proofs.")


if __name__ == "__main__":
    main()
