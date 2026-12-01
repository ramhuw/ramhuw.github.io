+++
title = "Hecke Algebras"
+++

# Hecke Algebras

\begin{definition}
    Let $G$ be a locally profinite group with a fixed left Haar measure, a locally constant complex valued function with compact support is called a **test function** or **Schwartz function**. The space of these functions is denoted by $\cH(G)$, namely the **Hecke algebra**. It is a rng with multiplication given by convolution
    $$
        f_1 * f_2 (x) \coloneqq \int_G f_1(y) f_2(y^{-1} x) \dd x
    $$
    we shall fix this notation for later use. There is no identity unless $G$ is compact.
\end{definition}
\begin{proof}
    We show that this convolution is associative. Interchange of integrals is possible since every integral can be written as a finite sum.
    \begin{aligned*}
        (f_1 *f_2)* f_3(x) &= \int_G (f_1* f_2)(y) f_3(y^{-1} x) \dd y\\
        &= \int_G \left(\int_G f_1(z) f_2(z^{-1} y) \dd z\right) f_3(y^{-1} x) \dd y\\
        &= \int_G f_1(z) \left(\int_G f_2(z^{-1}y) f_3(y^{-1} x) \dd y\right) \dd z\\
        &= \int_G f_1(z) \left(\int_G f_2(y) f_3(y^{-1} z^{-1} x) \dd y\right) \dd z\\
        &= \int_G f_1(z) (f_2 *f_3)(z^{-1}x \dd z)\\
        &= f_1 * (f_2 * f_3) (x)
    \end{aligned*}
\end{proof}

\begin{remark}
    For a finite group with discrete topology and counting measure, the Hecke algebra is just the group algebra $\C[G]$.
\end{remark}

\begin{definition}
    Let $(\pi, V)$ be a smooth representation of $G$, then $\cH(G)$ acts on $V$ by
    $$
        \pi(f) \cdot v \coloneqq \int_G f(g) \pi(g) \cdot v \dd g, \quad v \in V, f \in \cH(G)
    $$
    since both $f$ and $\pi$ are locally constant, the integral is just a finite sum. We have
    $$
        \pi(f_1) \pi(f_2) = \pi(f_1 * f_2).
    $$
\end{definition}

\begin{proof}
    \begin{aligned*}
        \pi(f_1) \pi(f_2) \cdot v &= \int_G f_1(x) \pi(x) \pi(f_2) \cdot v \dd x\\
        &= \int_G f_1(x) \pi(x) \int_G f_2(y) \pi(y) \cdot v \dd y \dd x\\
        &= \int_G \left(\int_G f_1(x) f_2(x^{-1}y) \dd x\right) \pi(x) \pi(x^{-1}y) \cdot v \dd y\\
        &= \int_G (f_1* f_2)(y) \pi(y) \cdot v \dd y \\
        &= \pi(f_1 *f_2) \cdot v
    \end{aligned*}
\end{proof}

Let $K$ be an open compact subgroup
