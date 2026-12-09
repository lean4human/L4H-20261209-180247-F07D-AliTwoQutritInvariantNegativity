# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ali’s time-invariant entanglement conjecture for two qutrits under collective dephasing

## Original statement

    Let $\Phi_{\Gamma,t}$ be Ali’s collective dephasing evolution on two qutrits, and let $N$ be the negativity. Consider any real dephasing rate $\Gamma>0$ and any initial density matrix $\rho_0$ on $\mathbb{C}^3\otimes\mathbb{C}^3$. Suppose $N(\rho_0)>0$ and the following equality holds for every real $t\ge0$.
    $$N(\Phi_{\Gamma,t}(\rho_0))=N(\rho_0).$$
    Must the state be stationary, so that the following equality holds for every real $t\ge0$?
    $$\Phi_{\Gamma,t}(\rho_0)=\rho_0.$$

## Source or original work

    Mazhar Ali, Freezing dynamics of entanglement and nonlocality for qutrit-qutrit (3 ⊗ 3) quantum systems, arXiv:1810.01123v1 (2 October 2018). Published in Modern Physics Letters A 34, 1950102 (2019), DOI 10.1142/s0217732319501025. §V, p. 6 (PDF p. 6), final paragraph before Acknowledgements, right column, “we conjecture that under current dynamics, this feature of time-invariant entanglement may not exist for qutrit-qutrit systems.” See §I, p. 1 (time invariance), §II, p. 2, Eq. (3) (evolution), and §III.A, p. 3 (negativity).

## Definitions and assumptions

    The initial matrix is positive semidefinite with trace one. The computational basis is ordered as $(00,01,02,10,11,12,20,21,22)$. In that order the three Kraus matrices and the evolution are given by
    $$
    \begin{aligned}
    \gamma &=e^{-\Gamma t/2},&
    \omega_1 &=\sqrt{1-\gamma^2},\\
    \omega_2 &=-\gamma^2\sqrt{1-\gamma^2},&
    \omega_3 &=(1-\gamma^2)\sqrt{1+\gamma^2},\\
    D_1 &=\operatorname{diag}(\gamma,1,1,1,\gamma,1,1,1,\gamma),\\
    D_2 &=\operatorname{diag}(\omega_1,0,0,0,\omega_2,0,0,0,\omega_2),\\
    D_3 &=\operatorname{diag}(0,0,0,0,\omega_3,0,0,0,\omega_3),\\
    \Phi_{\Gamma,t}(\rho)&=\sum_{k=1}^{3}D_k^\dagger\rho D_k .
    \end{aligned}
    $$
    The negativity is $N(\rho)=(\|\rho^{T_B}\|_1-1)/2$, where $(\rho^{T_B})_{ij,kl}=\rho_{il,kj}$ transposes the second factor in this basis and $\|X\|_1=\operatorname{Tr}\sqrt{X^\dagger X}$ is the trace norm.
