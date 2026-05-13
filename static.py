from ase.calculators.vasp import Vasp
from ase.io import read
import sys
import os

name = sys.argv[1]

project_dir = os.path.dirname(os.path.abspath(__file__))
relaxed_file = os.path.join(project_dir, f"{name}_relaxed.vasp")
calc_dir = os.path.join(project_dir, "vasp", name, "static")

print(f"Looking for: {relaxed_file}")
print(f"Calc dir: {calc_dir}")

os.chdir(calc_dir)

atoms = read(relaxed_file)

atoms.calc = Vasp(
    xc="PBE",
    ivdw=0,
    encut=520,
    kspacing=0.3,
    ibrion=-1,
    nsw=0,
    isif=0,
    prec="accurate",
    ediff=1e-6,
    algo="all",
    ismear=0,
    sigma=0.05,
    lwave=True,
    lcharg=True,
    lorbit=11,
    lasph=True,
    gga_compat=False,
    ncore=4,
)

atoms.set_initial_magnetic_moments([0] * len(atoms))
atoms.get_potential_energy()
print(f"Static SCF done: {name}")