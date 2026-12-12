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

    Konstantin Beyer, Roope Uola, Kimmo Luoma and Walter T. Strunz, Joint measurability in non-equilibrium quantum thermodynamics, arXiv:2111.02854v2, Physical Review E 106, L022101 (2022), DOI 10.1103/PhysRevE.106.L022101. On page four, the conjecture is in the right column of the section “A model for a joint observable of unsharp energies”. In the discussion after equations eight and nine, it immediately follows the sentence beginning “The ansatz for the effects”. Equation five and the following text give the white-noise model and the Lüders instrument. Page three defines the average and fluctuation conditions.

## Definitions and assumptions

    The system has dimension $d\ge 2$ and the initial and final visibilities satisfy $0<\lambda<1$ and $0<\gamma<1$. The initial measurement uses the Lüders instrument. A diagonal input state is a positive semidefinite matrix of trace one, diagonal in the initial measurement basis.

## Source attribution

Authors: Konstantin Beyer, Roope Uola, Kimmo Luoma, Walter T. Strunz

Location: On page four, the conjecture is in the right column of the section “A model for a joint observable of unsharp energies”. In the discussion after equations eight and nine, it immediately follows the sentence beginning “The ansatz for the effects”. Equation five and the following text give the white-noise model and the Lüders instrument. Page three defines the average and fluctuation conditions.

Beyer, Uola, Luoma and Strunz prove sufficiency on page four using equations six through nine. The supplement gives the fluctuation calculation on page six and the sufficient bound on page seven. They conjecture optimality. The fixed Trureturing theorem at lines 313 through 350 proves necessity for the same white-noise model.

Previous manuscript commit: `334c653b26b4e8b55755177b7f24cbb0e7da93b2`

## 中文题面

设 $d\ge 2$，且 $0<\lambda,\gamma<1$。在 $\mathbb{C}^d$ 上，令 $E_{aa}=|a\rangle\langle a|$ 为标准秩一投影，测量结果的指标集为 $J=\{0,\ldots,d-1\}$。定义初始和末次测量的白噪声效应，以及经演化后的末次测量效应
$$
A_a=\lambda E_{aa}+\frac{1-\lambda}{d}I,\qquad
B_b=\gamma E_{bb}+\frac{1-\gamma}{d}I,\qquad B_b^U=U^\dagger B_bU .
$$
酉矩阵 $U$ 遍历全部 $d\times d$ 酉矩阵，因而涵盖两组测量基的所有相对取向。

假设对每个 $U$，都存在满足下列两个条件的联合正算子值测度（POVM）$(W_{ab}^U)_{a,b\in J}$，其中每个 $W_{ab}^U\succeq 0$，且 $\sum_{a,b}W_{ab}^U=I$。

1. **平均条件 (i)。** 对任意实值能量赋值 $f,g:J\to\mathbb{R}$，有
   $$
   \sum_{a,b}(g(b)-f(a))W_{ab}^U=\sum_b g(b)B_b^U-\sum_a f(a)A_a.
   $$
2. **涨落条件 (ii)。** 对每个在初始测量基下对角的密度矩阵 $\rho$ 和任意 $a,b\in J$，联合概率满足 Lüders 顺序测量给出的等式
   $$
   \operatorname{Tr}(W_{ab}^U\rho)
   =\operatorname{Tr}\!\left(B_b^U\sqrt{A_a}\,\rho\,\sqrt{A_a}\right).
   $$

证明如下可见度界是必要的
$$
\gamma\le\frac{2\kappa}{d+2\kappa-d\kappa},\qquad
\kappa=2\sqrt{\lambda+\frac{1-\lambda}{d}}\sqrt{\frac{1-\lambda}{d}}
+(d-2)\frac{1-\lambda}{d}.
$$

## 中文来源说明

Konstantin Beyer、Roope Uola、Kimmo Luoma 与 Walter T. Strunz，《Joint measurability in non-equilibrium quantum thermodynamics》，arXiv:2111.02854v2，Physical Review E 106, L022101（2022），DOI 10.1103/PhysRevE.106.L022101。第四页右栏，“A model for a joint observable of unsharp energies”一节。式八和式九之后，定位以“The ansatz for the effects”起首的一句及紧接其后的猜想。式五及其后的文字给出白噪声模型与 Lüders 仪器。第三页定义平均条件和涨落条件。
