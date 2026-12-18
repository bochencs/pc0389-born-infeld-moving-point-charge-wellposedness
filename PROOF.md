# A moving Born–Infeld charge with initially separated radiation

## 1. Statement and conventions

A physically natural preparation is a charge in uniform flight with a smooth radiation packet initially some distance away. We prove local well-posedness for these data. The main issue is to exclude spontaneous changes of the motion or of the singular field before the packet arrives. The competing solutions can have unknown trajectories and unknown angular profiles at the charge. In particular we derive the required energy identity from the equations with **only spatial momentum balance** as the particle law.

Use space coordinates unchanged, time \(t=c t_{\rm phys}\), and all four fields divided by the positive Born–Infeld field scale \(b\). Write \(e=e_{\rm phys}/b\ne0\), \(m=4\pi m_b c^2/b^2\ne0\), and \(v=\dot q\). Thus energy is multiplied by \(4\pi/b^2\), momentum by \(4\pi c/b^2\), and the speed bound is one. With \(U=(D,B)\) put
\[
 P=D\times B,\qquad
 h=\sqrt{1+|D|^2+|B|^2+|P|^2},\qquad \eta=h-1.
\]
The constitutive law is
\[
 E=h_D=\frac{(1+|B|^2)D-(D\cdot B)B}{h},\qquad
 H=h_B=\frac{(1+|D|^2)B-(D\cdot B)D}{h}.
\]
Write \(\gamma(v)=(1-|v|^2)^{-1/2}\). We solve
\[
 \begin{aligned}
 D_t&=\operatorname{curl}H-4\pi e v\,\delta_q,&
 B_t&=-\operatorname{curl}E,\\
 \operatorname{div}D&=4\pi e\delta_q,&\operatorname{div}B&=0,\\
 \frac{d}{dt}\left(m\gamma(v)v+\int_{\mathbb R^3}P\,dx\right)&=0,&\dot q&=v.
 \end{aligned}                                                    \tag{1}
\]

**Solution class.** Take \(q\in C^2,\ |v|<1\), and fields \(C^1\) off the charge curve, with the given initial traces. Require distributional Maxwell equations, the momentum law in (1), locally in time bounded total field energy \(\int\eta\), and the following continuous traces, uniformly on compact time intervals and on the unit sphere,
\[
 r^2D(t,q(t)+r n)\longrightarrow d(t,n),\qquad
 B(t,q(t)+r n)\longrightarrow \beta(t,n)\qquad(r\downarrow0).       \tag{2}
\]
These are regularity conditions at the Coulomb scale. Neither trace is prescribed. In particular there is no isotropy, parity or vanishing dipole condition. The estimate \(|P|\le\eta\) follows from \(|D|^2+|B|^2\ge 2|P|\). The field equations are meaningful since (2) gives \(D,H=O(r^{-2})\) and \(B,E=O(1)\). We will see directly that the field momentum is continuously differentiable for the solutions obtained.

For \(|w|<1\) and \(y\ne0\) define
\[
 \begin{gathered}
 A_w=(1-|w|^2)I+w\otimes w,\quad s_w(y)=(y\cdot A_w y)^{1/2},
 \quad \kappa_w=e(1-|w|^2),\\
 g_w(Z)=\sqrt{1+Z\cdot A_w Z},\qquad
 D_w(y)=\kappa_w\,y/s_w(y)^3,\quad G_w(y)=g_w(D_w(y)),\\
 B_w(y)=w\times D_w(y)/G_w(y),\qquad U_w=(D_w,B_w).
 \end{gathered}                                                     \tag{3}
\]

**Theorem.** Fix either sign of \(m\ne0\) and \(0<u_*<1\). For sufficiently large \(a\) and sufficiently small \(\epsilon>0\), take all initial positions \(q_0\), velocities \(0<|u|<u_*\), and data
\[
 U(0,x)=U_u(x-q_0)+f(x-q_0),\qquad
 f=(f_D,f_B)\in H^\star(\mathbb R^3;\mathbb R^6),\quad
 \|f\|_{H^5}<\epsilon,                                             \tag{4}
\]
where both components are divergence free and \(f=0\) on \(|y|<4a\). Here \(H^\star=\bigcap_{k\ge0}H^k\) with its Sobolev seminorms. There is a common \(T>0\) on which (1) has a unique solution in the above class. On this interval
\[
 q(t)=q_0+ut,\qquad U(t,x)=U_u(x-q(t))+F(t,x-q_0),
 \qquad F\in C([0,T];H^\star).
\]
The map from \((q_0,u,f)\) to \((q,v,F)\) is continuous in the indicated topologies, with \(C^2\) for the path and \(C^1\) for the velocity. Also the fields vary continuously in \(C_t L^1_{\rm loc}\), and both \(\eta\) and \(P\) in \(C_t L^1(\mathbb R^3)\). The total field momentum is constant.

The class has independent infinite-dimensional radiation data. For example let \(n\) be a unit vector and choose unit vectors \(d_0,b_0\) with \(d_0\times b_0=-n\). Take \(f_D\) and \(f_B\) to be the curls of
\[
 \tfrac{\alpha}{2}\chi(z)\,d_0\times z\quad\text{and}\quad
 \tfrac{\alpha}{2}\chi(z)\,b_0\times z,\qquad z=y-\rho n ,
\]
where \(\chi\) is a smooth compactly supported cutoff equal to one near zero. The norms can be made small by decreasing \(\alpha>0\), independently of \(\rho\). Near \(y=\rho n\) the perturbations are \(\alpha d_0,\alpha b_0\). Hence for large \(\rho\) the full initial field has inward energy flux there, since the profile is \(O(\rho^{-2})\) and \(P=-\alpha^2 n+O(\rho^{-2})\). One may vary the vector potentials freely subject to support and smallness.

The separation is an exact preparation condition. The theorem uses the physically natural class alternative and makes no openness claim under changes of the initial near field. It proves uniqueness against competitors satisfying (2) even if they do not have the displayed form of the solution. It does not address the time of impact or subsequent acceleration.

## 2. The travelling profile and a sharp supporting inequality

The flux of \(D_w\) through each ellipsoid \(s_w=\rho\) is \(4\pi e\). Indeed the substitution \(y=A_w^{-1/2}z\) multiplies the flux of \(\kappa_w z/|z|^3\) by \((\det A_w)^{-1/2}=(1-|w|^2)^{-1}\). Away from zero its divergence vanishes by homogeneity of the scalar factor. Integration on shrinking ellipsoids gives the delta in (1). The field \(B_w\) is a scalar function of \(s_w\) times \(w\times y\), so has zero divergence even at the origin by boundedness. Direct substitution gives
\[
 G_w=\sqrt{1+\kappa_w^2/s_w^4},\quad
 h(U_w)=(1+|D_w|^2)/G_w,\quad H(U_w)=w\times D_w,\quad E(U_w)=D_w/G_w.
\]
In particular
\[
 E(U_w)+w\times B_w=A_w D_w/G_w=\nabla\phi_w,\qquad
 \phi_w(y)=\int_0^{s_w(y)}\frac{\kappa_w}{\sqrt{z^4+\kappa_w^2}}\,dz.       \tag{5}
\]
This bounded Lipschitz potential vanishes at zero. Its gradient identity holds distributionally. Using
\(\operatorname{curl}(w\times Z)=w\operatorname{div}Z-(w\cdot\nabla)Z\)
proves both distributional evolutions for \(U_w(x-q_0-wt)\). Both \(\eta\) and \(P\) are \(O(|y|^{-2})\) at zero and \(O(|y|^{-4})\) at infinity. Their space integrals are translation invariant. The profile therefore solves (1) and satisfies (2), with \(d\cdot n=\kappa_w/s_w(n)^3\) bounded away from zero in absolute value.

We will use the following pointwise inequality for arbitrary fields. For every test velocity \(w\) and vector \(S\),
\[
 h(D,B)-w\cdot P\ \ge\ g_w(D)\ \ge\
 \frac{1+D\cdot A_w S}{g_w(S)}.                                       \tag{6}
\]
The first equality holds exactly for \(B=(w\times D)/g_w(D)\), the second exactly for \(D=S\). To see the first, fix \(D\) and write
\(h=\sqrt{1+|D|^2+B\cdot M B}\), \(M=(1+|D|^2)I-D\otimes D>0\).
This is strictly convex in \(B\), as follows by Cauchy–Schwarz after adjoining the fixed nonzero coordinate \(\sqrt{1+|D|^2}\) to \(M^{1/2}B\). At the stated minimizer \(h=(1+|D|^2)/g_w(D)\) and \(h_B=w\times D\). Subtracting the linear form \((w\times D)\cdot B\) gives the asserted minimum. The second step is Cauchy–Schwarz on \((1,A_w^{1/2}D)\) and \((1,A_w^{1/2}S)\), with equality forcing identical vectors.

Set \(b_w(y)=G_w(y)^{-1}-1\). The residual
\[
 j(w,U,y)=\eta(U)-w\cdot P(U)-\nabla\phi_w(y)\cdot D-b_w(y)             \tag{7}
\]
is nonnegative and vanishes exactly for \(U=U_w(y)\). For fields with charge at \(q\) and a travelling profile outside some ball, put
\[
 J(w,U,q)=\int_{\mathbb R^3} j(w,U(x),x-q)\,dx.
\]
This is finite. Moreover
\[
 J(w,U,q)=\int(\eta-w\cdot P)\,dx-C(w),                                \tag{8}
\]
where \(C(w)\) is independent of the field and the center. Indeed replace \(D\) in the gradient pairing by \(D_w(x-q)\). Their difference has zero divergence, is \(O(|x-q|^{-2})\) at the center and \(O(|x|^{-2})\) at infinity. In integration by parts the inner boundary term vanishes since \(\phi_w=O(|x-q|)\). At infinity subtract the constant \(\lim_{|y|\to ∞}\phi_w(y)\) from the boundary value, using the zero flux of the difference. The remaining potential is \(O(|x|^{-1})\). Thus the replacement is exact. Its integral and that of \(b_w\) are translation invariant. This proves (8) without any regularization of the global field energy.

## 3. Energy balance at a moving singularity

Off the charge the local laws are
\[
 \eta_t+\operatorname{div}P=0,\qquad P_t+\operatorname{div}T=0,\qquad
 T=(E\cdot D+H\cdot B-\eta)I-E\otimes D-H\otimes B.                     \tag{9}
\]
Here divergence acts on the second matrix index. Indeed \(E\times H=P\) by the constitutive formulas and
\(\eta_t=E\cdot\operatorname{curl}H-H\cdot\operatorname{curl}E\).
For the second law,
\[
 (P_t)_i=(B\cdot\nabla)H_i+(D\cdot\nabla)E_i
           -B\cdot\partial_i H-D\cdot\partial_i E.
\]
The last two terms give \(-\partial_i(E\cdot D+H\cdot B-\eta)\).
The matrix \(T\) is symmetric by substitution. In particular
\[
 P-v\eta-Tv+v(v\cdot P)=(E+v\times B)\times(H-v\times D),              \tag{10}
\]
by expansion of the two cross products.

We prove energy conservation on any compact time interval where \(|d(t,n)\cdot n|\) is bounded below by a positive constant. The lower bound holds for a short time starting at any profile slice by (2). No exterior profile is needed for this step. To control the flux at large distances observe that
\[
 E\otimes D+H\otimes B=
 \frac{D\otimes D+B\otimes B+|P|^2 I-P\otimes P}{h}
\]
is positive semidefinite, with trace at most \(2(h^2-1)/h\le4\eta\). Thus \(\|T\|\le 9\eta\) and \(|P|\le\eta\).

First we claim
\[
 r^2(H-v\times D)(t,q(t)+rn)\longrightarrow 0                           \tag{11}
\]
uniformly. For \(z\ne0\) denote \(\lambda^2D(t,q(t)+\lambda z)\) by \(D^\lambda\) and define \(H^\lambda\) likewise. On compact annuli the first tends uniformly to \(|z|^{-2}d(t,z/|z|)\). The second has limit \(|z|^{-2}\) times
\[
 h_0(t,n)=
 \frac{|d|^2\beta-(d\cdot\beta)d}{\sqrt{|d|^2+|d\times\beta|^2}} .
\]
The formula follows by multiplying numerator and denominator by the respective powers of \(\lambda\), using \(|d|>0\). In particular \(d\cdot h_0=0\). The moving-coordinate Ampère equation is
\[
 \operatorname{curl}_z(H^\lambda-v\times D^\lambda)
           =\lambda\,\partial_t D^\lambda .
\]
The right side tends to zero distributionally in space-time by local boundedness, with no derivative estimate at the singularity. Hence
\[
 W(z)=|z|^{-2}\big(h_0(t,n)-v(t)\times d(t,n)\big),\qquad n=z/|z|,
\]
is curl free for each fixed \(t\), by continuity in time. Homogeneity of degree \(-2\) and vanishing curl give
\(\nabla_z(z\cdot W)=W+(z\cdot\nabla_z)W=-W\)
as distributions on punctured space. Since \(W\) is continuous the scalar function \(z\cdot W\) is \(C^1\) there, as is also seen by local mollification. At a maximum or minimum of its restriction to the sphere the vector \(W(n)\) is parallel to \(n\). But \(W(n)\cdot d(t,n)=0\) and \(n\cdot d(t,n)\ne0\), so both extreme values vanish. Homogeneity and the gradient identity give \(W=0\), proving (11).

Integrate (9) on the complement of the moving radius-\(r\) ball. The derivatives of the exterior energy and momentum are respectively
\[
 \int_{|x-q|=r}(P-v\eta)\cdot n\,dS,\qquad
 \int_{|x-q|=r}(Tn-(v\cdot n)P)\,dS,                                  \tag{12}
\]
where \(n\) points away from the charge. To justify the differentiation, first integrate between any two times with a spatial cutoff equal to one for \(|x|\le N\), vanishing for \(|x|\ge 2N\) and with gradient \(O(N^{-1})\). Its derivative terms are bounded by \(C/N\) times the time integral of the field energy. The endpoint integrals converge by absolute integrability. Thus (12) holds in integrated form and hence pointwise by continuity of the surface integrals. By (2) and the constitutive formulas, \(r^2\eta,r^2 P,r^2 T\) have continuous uniform limits since \(|d|>0\). The exterior integrals converge uniformly to the full integrals, with errors \(O(r)\). Thus the integrated identities give continuous derivatives of the full integrals. By (10), (11) and boundedness of \(E,B\), the first derivative is \(v\) dotted with the second. Since
\(\frac{d}{dt}(m\gamma(v))=v\cdot\frac{d}{dt}(m\gamma(v)v)\),
(1) gives
\[
 \frac d{dt}\left(m\gamma(v)+\int\eta\,dx\right)=0.                     \tag{13}
\]
In particular (13) follows from spatial momentum balance on the indicated interval.

**Force in terms of the trace.** The same argument determines what the particle can feel on such an interval. In the scaled units of (1) it gives
\[
 \frac{d}{dt}(m\gamma(v)v)
   =\int_{\mathbb S^2}\frac{A_v d(t,n)}{s_v(d(t,n))}
               \big(d(t,n)\cdot n\big)\,d\Omega(n).                    \tag{13a}
\]
In fact let \(p_0=d\times\beta\), \(\ell(d,\beta)=\sqrt{|d|^2+|p_0|^2}\).
The limits of \(E\) and \(r^2H\) are \(E_0=\partial_d\ell\) and \(h_0=\partial_\beta\ell\).
By (11), \(h_0=v\times d\). Hence \(\beta\) minimizes the convex function
\(\ell(d,\cdot)-v\cdot(d\times\cdot)\).
Its minimum is \(s_v(d)\), by taking the large-field limit in (6) with \(D\) a positive multiple of \(d\), or by substitution of \((v\times d)/s_v(d)\) at equality.
Holding \(\beta\) fixed and differentiating the nonnegative difference
\(\ell(z,\beta)-v\cdot(z\times\beta)-s_v(z)\) at its zero \(z=d\) gives
\(E_0+v\times\beta=A_v d/s_v(d)\).
Now \(E_0\cdot d=\ell\) by homogeneity, and the vector triple product gives
\[
 (v\cdot p_0)I=(v\times d)\otimes\beta
              +(\beta\times v)\otimes d+p_0\otimes v .
\]
Consequently \(r^2(T-P\otimes v)\) tends to
\(-(E_0+v\times\beta)\otimes d\). The negative of the second flux in (12) gives (13a).

This formula illustrates why trace regularity alone does not impose zero force. At one time consider the constraints with \(D=e(1+\sigma\,a_0\cdot n)n/r^2\), \(B=B_v(rn)\), \(0<\sigma<1\), and \(a_0\) a unit vector. The radial flux is \(4\pi e\), the energy is finite, and the traces obey (11) since the magnetic trace is \((v\times d)/s_v(d)\). The right side of (13a) is
\[
 |e|\sigma A_v\left(\int_{\mathbb S^2}\frac{n\otimes n}{s_v(n)}\,d\Omega\right)a_0\ne0
\]
by positive definiteness of both matrices. This is a check on the constraints and leading traces only. Existence from these anisotropic data is outside the theorem.

## 4. Local comparison away from the charge

Use the symmetric matrices \(M_j\) defined by
\[
 M(\xi)=\sum_j\xi_j M_j,\qquad
 M(\xi)(X,Y)=(\xi\times Y,-\xi\times X).
\]
Their symbol has norm at most \(|\xi|\). The vacuum evolution is \(U_t=\sum_j M_j h''(U)\partial_j U\). We record a domain of dependence argument valid even where \(h''\) fails to be positive definite.

Let \(U\) be the reference field and \(\widetilde U\) any other solution, both \(C^1\) and divergence free componentwise on a closed truncated cone. Put
\[
 l=P(U)/h(U),\qquad S=h''(U)-\sum_i l_i P_i''(U).
\]
At each state \(S>0\). Indeed for an increment \(Z\) with linearized momentum \(P'[Z]\),
\[
 Z\cdot SZ=\frac{|Z|^2+|P'[Z]|^2-(h'[Z])^2}{h}.
\]
The derivative \(h'[Z]\) is the projection of \((0,Z,P'[Z])\) on the unit vector \((1,U,P)/h\). Strict positivity for \(Z\ne0\) follows from the nonzero first coordinate of the latter.

For \(Y=\widetilde U-U\), subtract the two equations, keeping the principal coefficients of the reference and placing
\(\sum_j M_j(h''(\widetilde U)-h''(U))\partial_j\widetilde U\)
in a remainder bounded by \(C|Y|\) on the cone. The principal part from the subtracted Hessian of \(l\cdot P\) contributes \(-(l\cdot\nabla)Y\) by the curl identity in §2, with \(l\) frozen at each point and both divergences of \(Y\) zero. We obtain
\[
 Y_t=\sum_j(M_j S-l_j I)\partial_jY+O(|Y|).
\]
The matrices \(S M_j S-l_j S\) are symmetric. On a ball shrinking with constant speed \(L\), differentiating \(\int Y\cdot SY\) and integrating by parts gives a volume contribution bounded above by \(C\int Y\cdot SY\). The boundary contribution is at most
\[
 \int_{\partial{\rm ball}}(\|S\|+|l|-L)\,Y\cdot SY\,dS .
\]
Thus if \(L\) dominates \(\|S\|+|l|\) throughout the cone, equality at its base implies equality throughout by Gronwall and continuity. One can take a limit to the vertex. Only the reference values determine the required speed. On a region where these values are bounded, a common finite \(L\ge1\) suffices for all such compact cones. No uniform derivative bound on the competing field at infinity is needed.

## 5. Rigidity of a single moving charge

We now show that pure profile data permit no other motion in the solution class, for either sign of the mass. Let \(Q=q_0+ut\), \(\bar U=U_u(x-Q)\), and let \(U,q\) be a competing solution starting from this pure profile. For each fixed small \(R>0\), there is a positive interval on which
\[
 U(t,x)=\bar U(t,x)\qquad\text{if }|x-Q(t)|\ge R.                     \tag{14}
\]
Indeed the reference values are bounded when \(|x-Q|\ge R/2\). Choose the speed \(L_R\ge1\) of §4 there. For \((L_R+2)t<R/2\) each backwards cone from the indicated exterior stays in this region and avoids both trajectories, since both speeds are at most one. Its base has identical data. We may shorten the interval to ensure the trace lower bound in §3 and \(|v|\le u'<1\) for some fixed \(u'>|u|\). The choice of \(u'\) is independent of \(R\).

By (1), (8), (13) and invariance of the reference integrals,
\[
 J(w,U,q)-J(w,\bar U,Q)
  =-m\big[\gamma(v)(1-w\cdot v)-\gamma(u)(1-w\cdot u)\big].           \tag{15}
\]
The function \(\psi(w)=\sqrt{1-|w|^2}\) has Hessian
\(-\gamma(w)I-\gamma(w)^3w\otimes w\le-I\).
Consequently
\[
 \gamma(z)(1-w\cdot z)-\psi(w)
 =\psi(z)+\nabla\psi(z)\cdot(w-z)-\psi(w)\ \ge\ \tfrac12|z-w|^2 .       \tag{16}
\]
For \(m>0\), take \(w=u\) in (15). The reference residual is zero. By (16) the nonnegative residual of the competitor is at most \(-m|v-u|^2/2\). Thus \(v=u\), \(q=Q\), and equality in (6) gives \(U=\bar U\) off the trajectory.

For \(m<0\), write \(M=|m|\) and use \(w=v\) at the time under consideration. By (15)–(16),
\[
 J(v,U,q)-J(v,\bar U,Q)
 =-M[\gamma(u)(1-v\cdot u)-\psi(v)]\le-\tfrac M2|v-u|^2.             \tag{17}
\]
To bound the same difference from below we split the integral at \(|y|=R\), where \(y=x-Q\). In the interior the competitor residual is nonnegative, whereas
\[
 \int_{|y|<R}j(v,U_u(y),y)\,dy\ \le\ C R |v-u|^2,\quad 0<R\le1.        \tag{18}
\]
Indeed the integrand as a function of \(w\) is nonnegative and zero at \(u\), so its first derivative there vanishes. The second derivatives for \(|w|\le u'\) are bounded by \(C(1+|y|^{-2})\). To see this directly write
\[
 \nabla\phi_w(y)=\frac{\kappa_w A_w y}{s_w(y)\sqrt{s_w(y)^4+\kappa_w^2}},
 \qquad b_w(y)=\frac{s_w(y)^2}{\sqrt{s_w(y)^4+\kappa_w^2}}-1 .
\]
For \(y=r n\) the two functions extend smoothly in \((r,n,w)\) down to \(r=0\) on this parameter set. In the residual only the gradient term is multiplied by \(D_u=O(r^{-2})\), and the other field terms are affine in \(w\). Integration of Taylor's bound yields (18) with \(C\) independent of \(R\).

In the exterior the fields agree by (14). Put \(\delta=q-Q\) and define
\[
 \mathcal F_R(w,z)=\int_{|y|\ge R}j(w,U_u(y),y-z)\,dy .
\]
It is nonnegative, vanishes at \((u,0)\) and is \(C^2\) for \(|z|<R/2,\ |w|<1\). On compact parameter subsets, \(\nabla\phi_w(y-z)\) and its derivatives through order two in \((w,z)\) are \(O(|y|^{-2})\) at infinity. The corresponding bounds for \(b_w\) are \(O(|y|^{-4})\), by rationalizing the difference from 1. These integrable product bounds justify differentiation, the finite annulus being separated from the pole. In particular \(\partial_z\mathcal F_R(u,0)=0\). The mean value estimate for \(\partial_z\mathcal F_R\) gives
\[
 \mathcal F_R(v,\delta)-\mathcal F_R(v,0)
 \ge-C_R(|v-u|+|\delta|)|\delta|,\qquad |\delta|\le R/4.              \tag{19}
\]
Combining (17)–(19) gives
\[
 (M/2-CR)|v-u|^2\le C_R(|v-u|+|\delta|)|\delta| .
\]
Choose \(R\) first so \(CR\le M/4\), then shorten time as required by (14) and \(|\delta|\le R/4\). The inequality implies \(|\dot\delta|=|v-u|\le C'_R|\delta|\) by absorption of the mixed term. Since \(\delta(0)=0\), Gronwall gives \(\delta=0\). Equation (15) at \(w=u\) and the strict equality condition again yield the identical field.

For either sign this local argument restarts at any time slice with identical profile and particle data. Equality up to a limiting time implies equality there by continuity off the curve and continuity of the path and velocity. Thus the supremum of the times of agreement cannot be an interior stopping time. Rigidity holds throughout the common interval of existence. This step explains why no lifespan estimate for arbitrary near-source perturbations is needed.

## 6. Smooth exterior evolution

For completeness we prove the smooth local result used to construct the radiation field. For all sufficiently small \(H^5\) data in \(H^\star\), the curl evolution
\[
 U_t=\sum_j M_j\partial_j h'(U)                                      \tag{20}
\]
has a small solution in \(C([0,T_0];H^\star)\), continuously dependent in that topology, with a common \(T_0>0\). The divergences stay at their initial values by taking divergence in (20). In this construction they are allowed to be nonzero in the region that will be discarded.

Here are the estimates and the approximation argument. Since \(h''(0)=I\), the map \(V=h'(U)\) has a smooth inverse \(U=\mathcal U(V)\) near zero, with \(A(V)=\mathcal U'(V)\) symmetric and uniformly positive. Work in a small closed ball inside this neighborhood, say with \(a_0I\le A\le a_1 I\). Then
\[
 A(V)V_t=\sum_jM_j\partial_j V .
\]
Use the orthogonal Fourier projection \(\Pi_N\) onto \(|\xi|\le N\) and solve in its range
\[
 \Pi_N(A(V_N)\partial_t V_N)=\sum_j M_j\partial_j V_N,\qquad
 V_N(0)=\Pi_N V(0).                                                  \tag{21}
\]
This is a locally Lipschitz ordinary differential equation in the band-limited \(L^2\) space while the values remain in the neighborhood. Indeed the compressed multiplication operator has inverse norm at most \(a_0^{-1}\) by self-adjointness and coercivity, and on this space derivatives and the sup norm are controlled by the \(L^2\) norm with constants depending on \(N\). Picard iteration thus gives solutions, continuable while the norm stays bounded and the range stays in the interior.

Write \(V\) temporarily for \(V_N\). Use the energy
\[
 \mathcal E_k=\sum_{|\alpha|\le k}\int
 \partial^\alpha V\cdot A(V)\partial^\alpha V\,dx
 \asymp\|V\|_{H^k}^2 .
\]
We give details of uniformity in \(N\). Use the sup norm bound by \(H^2(\mathbb R^3)\), which follows from Cauchy–Schwarz in Fourier inversion since \((1+|\xi|^2)^{-1}\) is square integrable. While \(\|V\|_{H^5}\le K\) for a fixed small \(K\), derivatives of \(A(V)\) of orders 1 through 3 are bounded in sup norm, and those of orders 1 through 5 have \(L^2\) bounds \(C_K\|V\|_{H^5}\). The chain rule gives these bounds by putting one highest derivative in \(L^2\) and the rest in sup norm. The same estimates apply to changes of variables near zero, subtracting the value at zero for the undifferentiated term.

Differentiating (21) to order \(j\le4\) and applying the compressed inverse gives successively
\(\|V_t\|_{H^4}\le C_K\|V\|_{H^5}\).
In detail, the leading right side uses \(j+1\) spatial derivatives of \(V\). Each commutator product has \(i\ge1\) derivatives on \(A\) and \(j-i\) on \(V_t\). For \(i\le3\) use the sup bound on the coefficient and the previous step for \(V_t\). For \(i=4\) use the \(H^2\) bound already obtained for \(V_t\). At \(j=0\) only the leading term occurs.

In differentiating \(\mathcal E_5\), the projection drops out against each band-limited \(\partial^\alpha V\), and the principal term integrates to zero by symmetry of \(M_j\). The commutators through order 5 have the same bounds, now using \(V_t\) and its first derivatives in sup norm for \(i=4,5\). Also \(A_t\) is bounded. Hence \(|\mathcal E_5'|\le C_K\mathcal E_5\). Choosing \(K\) to ensure the range condition by Sobolev embedding, then taking the initial norm sufficiently small, gives by continuity a common positive time \(T_0\) with \(\|V_N\|_{H^5}<K\) for every \(N\).

Inductively let \(k\ge6\) and assume uniform bounds for \(V\) in \(H^{k-1}\) and \(V_t\) in \(H^{k-2}\). The spatial derivatives of \(A\) through order \(k-3\) are bounded in sup norm and the positive orders through \(k\) in \(L^2\) by \(C(1+\|V\|_{H^k})\). In each chain-rule term at most one factor can have order \(\ge k-2\), since \(2(k-2)>k\). Apply the inverse in (21) at order \(k-1\) to obtain
\(\|V_t\|_{H^{k-1}}\le C(1+\|V\|_{H^k})\).
For both this estimate and the energy at order \(k\), terms with \(i\ge k-2\) derivatives on \(A\) use at most two on \(V_t\) in sup norm, available from \(H^{k-2}\). The remaining commutator terms use sup bounds on \(A\)'s derivatives. We get \(|\mathcal E_k'|\le C(1+\mathcal E_k)\). This closes the induction on the same time interval, uniformly also for families of initial data bounded in every \(H^k\).

Finally the unprojected equation has residual
\((I-\Pi_N)(A(V_N)\partial_t V_N)\)
of \(L^2\) norm \(O(N^{-1})\) by the uniform first-derivative bound on the product. Subtract two unprojected equations, keeping \(A(V_N)\) on the left. The coefficient difference times the other time derivative has \(L^2\) norm bounded by \(C\|V_N-V_M\|_{L^2}\). The energy calculation at order zero and Gronwall therefore bound the squared difference uniformly in time by a constant times its initial square plus \(N^{-2}+M^{-2}\). This gives convergence in \(C_t L^2\), hence in every \(C_t H^k\) by Fourier interpolation with the higher uniform bounds. The equations pass to the limit, for example by weak convergence of the time derivatives against compactly supported tests and uniform convergence of the coefficients. The limiting equation then gives a continuous time derivative in every \(H^k\). The same difference estimate with zero residual proves uniqueness in this small smooth class and convergence in \(C_t L^2\) for convergent data. Interpolation as above and the smooth changes of variables give the stated continuity. This proves the exterior existence assertion.

## 7. Construction, uniqueness and dependence for separated data

Write \(y=x-q_0\), \(Q=q_0+ut\), and \(\bar U(t,x)=U_u(x-Q)\). Choose a smooth radial cutoff \(\chi_a(y)=\chi(y/a)\) equal to zero on \(|y|\le a\) and one on \(|y|\ge2a\). Apply §6 in the \(y\) coordinates with initial data
\[
 \chi_a(y)U_u(y)+f(y).
\]
This is possible uniformly for (4). Indeed at distances at least one the derivatives of \(U_u\) of order \(j\) are bounded by \(C_j |y|^{-2-j}\) uniformly for \(|u|\le u_*\), by (3). The same bounds hold after a velocity derivative. Thus \(\|\chi_a U_u\|_{H^5}\le C a^{-1/2}\) for \(a\ge1\). First choose \(a\) large, then \(\epsilon\) small. Denote the resulting smooth evolution by \(U^{\rm ext}(t,y)\). It satisfies both divergence constraints with zero right side throughout \(|y|>2a\).

Choose \(L\ge1\) as in §4 for the bounded values of the smooth evolution, uniformly for the data under consideration. Reduce time to \(0<T\le T_0\) with \(LT<a/4\). On
\[
 5a/2\le |y|\le 7a/2
\]
we have \(U^{\rm ext}(t,y)=\bar U(t,x)\) through \(T\). In fact the backwards cones remain in \(2a<|y|<4a\), avoid the charge and have identical data at their bases. Define \(U^{\rm sol}\) by \(\bar U\) for \(|y|\le3a\) and \(U^{\rm ext}\) for \(|y|>3a\). The agreement on an open annulus means all the Maxwell equations hold distributionally, with their only source on \(Q(t)\). The trace condition and energy bounds hold by §§2 and 6.

The integral of \(P(U^{\rm sol})-P(\bar U)\) is constant. Indeed the difference vanishes inside the matching annulus and its interior, and satisfies the smooth momentum conservation law with flux the difference of the stresses elsewhere. At large distances both fields are uniformly bounded and have bounded \(L^2\) norms there. Since \(T(U)=O(|U|^2)\) on bounded field sets, the integral of the absolute stress difference is uniformly bounded. Testing against cutoffs equal to one on the radius-\(N\) ball and zero outside radius \(2N\), with gradient \(O(N^{-1})\), and integrating between two times gives the assertion by letting \(N\) increase. The reference momentum is constant. Hence the field momentum is continuously differentiable, with derivative zero, and \(q=Q\) satisfies the particle equation. This verifies existence for the coupled system.

Now take an arbitrary competitor \(\widetilde U,\widetilde q\) in the solution class on a common interval. On \(|y|\ge5a/2\) it agrees with \(U^{\rm ext}\) by the same cone estimate. The base lies in \(|y|>2a\), where the initial data match, and the competitor's subluminal trajectory stays inside \(|y|\le T\). Replace its field on \(|y|>3a\) by \(\bar U\), keeping its entire particle trajectory. This gives a solution with pure profile data. Indeed the replacement matches on an annulus, preserves the regularity and constraints, and changes the integrated momentum by precisely the constant integral just computed, with reversed sign. No time-dependent force has been discarded. Section 5 forces this modified solution to equal the travelling profile with \(\widetilde q=Q\). Restoring the exterior proves uniqueness on the full common interval.

Finally let \(\theta\) be a smooth function of \(y\) equal to zero for \(|y|\le5a/2\) and one for \(|y|\ge7a/2\). The remainder in the theorem is
\[
 F(t,y)=\theta(y)\big[U^{\rm ext}(t,y)-U_u(y-ut)\big].
\]
Its continuity in \(C_t H^\star\) follows from §6 and the profile bounds away from zero. The path is explicit. For the additional physical norms, work first in the \(y\) coordinates. The solution agrees near the pole with the translated profile, whose fields, energy and momentum on bounded sets are bounded by \(C(1+|y-ut|^{-2})\). Excision of balls of radius \(\rho\) about the poles costs \(O(\rho)\) in the stated integral norms, uniformly in time and for nearby parameters. On the remaining bounded region the profile formulas and smooth dependence just proved imply convergence. In the far exterior, \(H^\star\) convergence gives \(L^2\) convergence with uniform sup bounds. On bounded field sets,
\[
 |\eta(U)-\eta(V)|+|P(U)-P(V)|
 \le C(|U|+|V|)|U-V|,
\]
so Cauchy–Schwarz gives convergence of both densities in the full exterior integral. These estimates also give continuity in time. Translations by \(q_0\) preserve these conclusions by strong translation continuity, uniform on the compact time image of any one limiting solution. This proves all the dependence claims.

Thus separated radiation and a nonzero initial velocity give a local Cauchy theory with the original momentum-balance self-force, for either sign of nonzero bare mass. The vanishing of the force over the interval is a consequence of rigidity and separation. No trajectory or field boundary value was imposed on competitors. \(\square\)
