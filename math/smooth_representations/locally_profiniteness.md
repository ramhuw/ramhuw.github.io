+++
title = "Locally Profiniteness"
+++


[↑ Smooth Representations](/math/smooth_representations/)

# 1. Locally Profiniteness

In this section we introduce locally profinite spaces,
their topological properties enables us to study smooth representations.

\toc

## Locally Profinite Spaces

\begin{lemma}
Compact subset $K$ in a Hausdorff space $X$ is closed.
\end{lemma}

\begin{proof}
Let $x \in X \setminus K$, for each $y \in K$, there are $U_y \ni x, V_y \ni y$ disjoint open neighborhoods. The open cover $\{V_y\}_{y \in K}$ has a finite subcover $\{V_y\}_{y \in I}$, and $U \coloneqq \bigcap_{y \in I} U_y$ is an open neighborhood of $x$ that is disjoint from $K$. Thus $X \setminus K$ is open.
\end{proof}

\begin{definition}
A Hausdorff space $X$ is called a **locally profinite space** (or $l$-space) if it is

1. endowed with a basis of open compact sets
or  equivalently
2. locally compact and totally disconnected
\end{definition}

\begin{proof}
($1 \Rightarrow 2$) Locally compactness is immediate. For any $x \ne y$, we may find a compact open $V \ni x$ that does not contain $y$, since $X$ is Hausdorff, $V$ is also closed. Therefore no connected subspace may contain both $x$ and $y$.

($2 \Rightarrow 1$) Let $x \in X$ and $K$ a compact neighborhood, $U$ an open neighborhood. We need to prove that there is an open compact neighborhood of $x$ contained in $U$.
Let $Q_x$ be the intersection of all clopen subset of $K$ (in the subspace topology) that contain $x$. We show that $Q_x$ is connected and thus a singleton.
Since $Q_x$ is closed in $K$, it is compact. Assume $Q_x = A \sqcup B$ where $A, B$ are open in $Q_x$ and $x \in A$. Both $A, B$ are closed in $Q_x$ and thus compact. Fix $a \in A$ and consider $b \in B$, in the $K$ topology there are open disjoint neighborhoods $U_b \ni a, W_b \ni b$, where $\{W_b\}_{b \in B}$ is an open cover of $B$, thus there is a finite subcover $\{W_{b_i}\}_{i = 1, \dots, n}$, define
$$
U_a = \bigcap_{i=1}^n U_{b_i}, \quad W_a = \bigcup_{i=1}^n W_{b_i}
$$
and $\{U_a\}_{a \in A}$ is an open cover of $A$, with finite subcover $\{U_{a_j}\}_{j = 1, \dots, m}$, define
$$
V_A = \bigcup_{j = 1}^m U_{a_j}, \quad V_B = \bigcap_{j=1}^m W_{a_j}
$$
here $V_A, V_B$ are disjoint open neighborhoods of $A, B$.
For each $y \in K \setminus (V_A \cup V_B)$, there is a $C_y$ clopen in $K$ and does not contain $y$. All the $K \setminus C_y$ form an open cover of $K \setminus (V_A \cup V_B)$, thus has a finite subcover indexed by $y_1, \dots, y_n$. Then $D \coloneqq K \setminus \bigcup_{i=1}^n (K \setminus C_{y_i}) = \bigcap_{i=1}^n C_{y_i}$ is a clopen subset of $V_A \cup V_B$ that contains $x$. $D \cap V_A$ being clopen means it contains $Q_x$, but it is disjoint with $B$. Hence $B = \varnothing$.
Now we have $Q_x = \{x\}$, given any $x \ne y \in K$, there is a clopen subset $C_y$ of $K$ such that $x \in C_y$ and $y \not\in C_y$. Recall that we want an open compact subset of the open neighborhood $W$, it suffices to find an open compact subset $C$ of $K$ that is contained in $W \cap K^\circ$ ($K^\circ$ being the interior). Now $K \setminus C_y$ for all $y \in K \setminus W$ gives an open cover for $K \setminus W$, and has a finite cover, that means $C \coloneqq C_{y_1} \cap \dots \cap C_{y_n} \subseteq W$.
\end{proof}

\begin{remark}
A **profinite space** is the projective limit of the diagram of some finite discrete spaces, over a small category index. It is equivalent to being Hausdorff, compact, and totally disconnected. We see that a profinite space the same thing as a compact locally profinite space.
\end{remark}

\begin{lemma}
If $X$ is a locally profinite space and $Y \subseteq X$ is locally closed subset, then $Y$ is itself locally profinite.
\end{lemma}

\begin{proof}
Any clopen set intersects $Y$ is clopen in $Y$.
\end{proof}

\begin{lemma}
Let $K$ be a compact subset of a locally profinite space $X$, then any open cover of $K$ has a finite refinement of pairwise disjoint open compact subsets of $X$.
\end{lemma}

\begin{proof}
Only the disjoint part needs attention. Start with a finite covering $C_1, \dots, C_n$ of open compact subsets. Keep $C_1$ and for $C_k$ we remove the part already in $C_1, \dots, C_{k-1}$, and we're done. Note that every subset we considered is clopen.
\end{proof}

## Locally Profinite Groups

\begin{definition}
A **locally profinite group** is a topological group that is also a locally profinite space. Or equivalently, it is a topological group with a basis of identity given by open compact subgroups.
\end{definition}

\begin{proof}
We prove that the first definition implies the second. Let $C$ be an open compact neighborhood of $e$, then for each $c \in C$, there are open neighborhoods $V_c \ni e, W_c \ni c$ such that $V_c W_c \subseteq C$. These $W_c$ covers $C$, and thus have finite subcover $W_{c_1}, \dots, W_{c_n}$. Write $V = \bigcap_{i=1}^n V_{c_i}$ and we have $VC \subseteq C$. Define $N = V \cap V^{-1}$ and
$$
H = \{g \in G: gC = C\}
$$
clearly $N \subseteq N$, for each $h \in H$ we know that $h \in hN \subseteq H$, thus $H = \bigcup_{h \in H} hN$ is an open subgroup. It is closed since the union of other $H$-cosets are open, thus compact.
\end{proof}

\begin{example}
Let $F$ be a non-archimedean local field, with ring of integers $\cO$ and uniformizer $\varpi$, then $\GL_n(F)$ is a locally profinite group with basis of $1$ given by
$$
    K_m = 1 + \varpi^n \M_n(\cO), \quad m \geq 1
$$
and all of these are contained in $K_0 = \GL_n(\cO)$
\end{example}

\begin{example}
Let $F$ be a non-archimedean local field, then the Weil group $W_F$ is locally profinite, by definition, the open subgroups of $I_F$ form a basis of neighborhoods of the identity. Since $I_F$ is compact, we have a basis of compact open subgroups.
\end{example}

## Smooth and Admissible Representations

\begin{definition}
    Let $G$ be a locally profinite group, an abstract complex representation $(\pi, V)$ is said to be **smooth** if the stablizer of each $v \in V$ is open. It is said to be **admissible** if for each compact open subgroup $K$, the space of fixed vectors $V^K$ is finite-dimensional.
\end{definition}

[→ Hecke Algebras](/math/smooth_representations/hecke_algebras)

## References

* \biblabel{BeZe76}{[BeZe76]}  Bernshtein, I N, and Zelevinskii, A V, REPRESENTATIONS OF THE GROUP GL ( n , F ) WHERE F IS A NON-ARCHIMEDEAN LOCAL FIELD, Russian Mathematical Surveys 31 no. 3 (1976) 1–68.
