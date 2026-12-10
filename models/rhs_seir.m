function dx = rhs_seir(t, x, p)
%   deterministic model
%   changing transmission rate due to school terms
%   recruitment delay p.tau (4 yrs): people enter S (or R if vaccinated
%   at birth) at age tau, so the birth rate and vaccine coverage are taken
%   at t - p.tau. N counts only people aged >= tau (under-4s are not
%   modelled). with constant births and population this is an exact fixed
%   delay; births use the current N rather than N(t - tau), which would
%   only matter if the population changed over time. no separate infant
%   contact rate.
%   after vaccine/recovery, not susceptible again
%   set v(t) for vaccinations, set 0 for pre vaccine era
%   
    S = x(1); E = x(2); I = x(3); R = x(4);
    N = S + E + I + R;

    B = school_term_forcing(t,p);
    mu_b = p.mu_b_fun(t - p.tau, p);
    v = p.v_fun(t - p.tau, p);
    lambda = B*I/N;

    dS = mu_b*N*(1-v) - lambda*S - p.mu*S;
    dE = lambda*S - (p.sigma+p.mu)*E;
    dI = p.sigma*E - (p.gamma + p.mu)*I;
    dR = p.gamma*I - p.mu*R + mu_b*N*v;

    dx = [dS; dE; dI; dR];
end

