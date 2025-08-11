# SciPaperReview

PRL-style LaTeX template + CI that audits manuscripts with [`eqnlint`](https://pypi.org/project/eqnlint/).

## Quick start
```bash
python -m pip install --upgrade pip
pip install eqnlint
bash scripts/run_audits.sh
make
open paper.pdf
# SciPaperReview

![Build PDF](https://github.com/tambotitree/SciPaperReview/actions/workflows/latex.yml/badge.svg)
![eqnlint](https://github.com/tambotitree/SciPaperReview/actions/workflows/eqnlint.yml/badge.svg)
