#!/usr/bin/env python3
"""Run the independent SMT-LIB challenges through two arithmetic solvers."""
from pathlib import Path
import subprocess

import cvc5

SOURCE = Path(__file__).resolve().with_suffix(".smt2")
EXPECTED = ["unsat"] * 6 + ["sat"] * 2


def run_cvc5():
    solver = cvc5.Solver()
    for option in ("incremental", "produce-proofs", "check-proofs", "check-models"):
        solver.setOption(option, "true")
    parser = cvc5.InputParser(solver)
    parser.setFileInput(cvc5.InputLanguage.SMT_LIB_2_6, str(SOURCE))
    symbols = parser.getSymbolManager()
    answers = []
    while True:
        cmd = parser.nextCommand()
        if cmd.isNull():
            break
        out = cmd.invoke(solver, symbols).strip()
        if cmd.getCommandName() == "check-sat":
            answers.append(out)
        elif out and cmd.getCommandName() != "echo":
            raise RuntimeError(out)
    return answers


def z3(*args):
    return subprocess.check_output(["z3", *args], text=True).strip()


def main():
    print(z3("--version"))
    print("cvc5", cvc5.__version__, "with proof and model checking")
    result = z3(str(SOURCE)).splitlines()
    other = run_cvc5()
    if result[1::2] != EXPECTED or other != EXPECTED:
        raise RuntimeError((result, other))
    for label, a, b in zip(result[::2], result[1::2], other):
        print(f"Z3 {a:5}  cvc5 {b:5}  {label}")
    print("PASS  six challenges excluded and two controls feasible")


if __name__ == "__main__":
    main()
