This UFO-Model implements the Standard Model in Feynman gauge with additional operators of the Higgs Effective Field Theory (HEFT) relevant for (multi-)Higgs production in gluon-fusion with an optional additional jet. The relevant part of the Lagrangian reads

$ cal(L) supset & - (v y_t)/sqrt(2) (sum_(n = 1) c_(t t (n h)) h^n / v^n) overline(t) t \
  &- (m_h^2 ) / (2 v)c_(h h h) h^3 - (m_h^2 )/(8 v^2)c_(h h h h) h^4 - sum_(n = 5) c_((n h)) h^n \
  &+ alpha_s / (8 pi) (sum_(n = 1) c_(g g (n h)) h^n / v^n) G_(mu nu)^a G^(a, mu nu) \
  &+ alpha_s / (8 pi) (sum_(n = 1) tilde(c)_(g g (n h)) h^n / v^n) G_(mu nu)^a tilde(G)^(a, mu nu) \
  &+ g_s^3 / (8 pi) (sum_(n = 1) c_(g g g (n h)) h^n / v^n) f^(a b c) G_mu^(a, nu) G_(nu)^(b, rho) G_rho^(c, mu) \
  &+ g_s^3 / (8 pi) (sum_(n = 1) tilde(c)_(g g g (n h)) h^n / v^n) f^(a b c) tilde(G)_mu^(a, nu) G_(nu)^(b, rho) G_rho^(c, mu)
$

where $c_(t t (n h))$ and $c_((n h))$ are part of $cal(L)_2$ and all other couplings are part of $cal(L)_4$. The model currently contains all operators up to $n = 3$, but it can be extended straightforwardly to higher $n$ if necessary. Therefore this model currently contains $5$ $cal(L)_2$ couplings and $12$ $cal(L)_4$ couplings. The default values of all couplings are chosen such, that the Standard Model is reproduced exactly.

In order to consistently track the loop-order in calculations with `GoSam`, the couplings orders $"NP" = "QL" = 0$ and $"NP" = "QL" = 1$ are assigned to $cal(L)_2$ and $cal(L)_4$ couplings, respectively.
