# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bengtsson–Grassl conjecture on the X-overlap of almost flat SIC fiducials

## Original statement

    Let $d$ be a positive odd integer and let $v=(v_r)_{r\in\mathbb{Z}/d\mathbb{Z}}\in\mathbb{C}^d$ satisfy the almost flat ansatz below. Suppose that $\Psi=Nv$ is a Weyl–Heisenberg symmetric informationally complete (SIC) fiducial.
    
    Bengtsson and Grassl conjecture that for every $j\in\mathbb{Z}/d\mathbb{Z}$ with $j\ne 0$,
    $$
    \langle v,X^{-2j}v\rangle
    =\sum_{r\in\mathbb{Z}/d\mathbb{Z}}\overline{v_r}\,v_{r+2j}
    =(\sqrt{d+1}+1)\,v_j^2.
    $$

## Source or original work

    Ingemar Bengtsson and Markus Grassl, A Conjecture on Almost Flat SIC-POVMs, arXiv:2512.13201v1 (15 December 2025). §1, p. 3, Eq. (8) and the paragraph immediately after it beginning “We will refer to either of these equations (7) and (8) as the X-overlap equation.” The shift is in Eq. (1) on p. 1. The Weyl operators, SIC condition, and ansatz are in Eqs. (2)–(5) on p. 2.

## Definitions and assumptions

    The almost flat ansatz fixes the phase of the zeroth component and the positive normalization factor via
    $$
    v_0=i\sqrt{2+\sqrt{d+1}},\qquad
    |v_j|^2=1,\quad v_{-j}=-\overline{v_j}\quad (j\ne 0),\qquad
    N=(d+1+\sqrt{d+1})^{-1/2}.
    $$
    Use the standard basis and Weyl operators
    $$
    X|r\rangle=|r+1\rangle,\qquad Z|r\rangle=\omega^r|r\rangle,\qquad
    D_{a,b}=\tau^{ab}X^aZ^b,\qquad
    \omega=e^{2\pi i/d},\quad \tau=-e^{\pi i/d}.
    $$
    The SIC condition on $\Psi$ is
    $$
    \|\Psi\|_2=1,\qquad
    |\langle\Psi,D_{a,b}\Psi\rangle|=\frac{1}{\sqrt{d+1}}
    \quad\text{for }(a,b)\ne(0,0).
    $$
    All indices and shifts are modulo $d$. In the Lean formulation the unit scalar factor $\tau^{ab}$ is omitted inside the absolute value. The cyclic character there is $\omega^{br}$ at the residue $br$.
