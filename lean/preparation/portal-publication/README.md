# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Beyer–Uola–Luoma–Strunz conjecture on the optimal visibility bound for joint quantum work measurements

## Original statement

    Let $d\ge 2$ and $0<\lambda,\gamma<1$. On $\mathbb{C}^d$, let $E_{aa}=|a\rangle\langle a|$ be the standard rank-one projectors, with outcomes indexed by $J=\{0,\ldots,d-1\}$. Define the initial and final white-noise effects and the rotated final effects by
    $$
    A_a=\lambda E_{aa}+\frac{1-\lambda}{d}I,\qquad
    B_b=\gamma E_{bb}+\frac{1-\gamma}{d}I,\qquad B_b^U=U^\dagger B_bU .
    $$
    The unitary $U$ ranges over all $d\times d$ unitaries, so this includes every relative choice of the two measurement bases.
    
    Suppose that for every $U$ there is a POVM $(W_{ab}^U)_{a,b\in J}$, meaning $W_{ab}^U\succeq 0$ for all $a,b$ and $\sum_{a,b}W_{ab}^U=I$, with these two properties.
    
    1. **Average condition (i).** For all real energy assignments $f,g:J\to\mathbb{R}$,
       $$
       \sum_{a,b}(g(b)-f(a))W_{ab}^U=\sum_b g(b)B_b^U-\sum_a f(a)A_a.
       $$
    2. **Fluctuation condition (ii).** For every density matrix $\rho$ diagonal in the initial basis and all $a,b\in J$, the joint probabilities agree with those of the Lüders sequential measurement.
       $$
       \operatorname{Tr}(W_{ab}^U\rho)
       =\operatorname{Tr}\!\left(B_b^U\sqrt{A_a}\,\rho\,\sqrt{A_a}\right).
       $$
    
    Prove the necessity of the visibility bound
    $$
    \gamma\le\frac{2\kappa}{d+2\kappa-d\kappa},\qquad
    \kappa=2\sqrt{\lambda+\frac{1-\lambda}{d}}\sqrt{\frac{1-\lambda}{d}}
    +(d-2)\frac{1-\lambda}{d}.
    $$

## Source or original work

    Konstantin Beyer, Roope Uola, Kimmo Luoma and Walter T. Strunz, Joint measurability in non-equilibrium quantum thermodynamics, arXiv:2111.02854v2, Physical Review E 106, L022101 (2022), DOI 10.1103/PhysRevE.106.L022101. arXiv:2111.02854v2, p. 4, “A model for a joint observable of unsharp energies,” paragraph beginning “The ansatz for the effects” after Eqs. (8)–(9). Model (5) and the following Lüders-instrument sentence are on p. 4. Conditions (i) and (ii) are on p. 3.

## Definitions and assumptions

    The system has dimension $d\ge 2$ and the initial and final visibilities satisfy $0<\lambda<1$ and $0<\gamma<1$. The initial measurement uses the Lüders instrument. A diagonal input state is a positive semidefinite matrix of trace one, diagonal in the initial measurement basis.
