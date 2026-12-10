function X0 = init_state(p)
%INIT_STATE Initial state X0 = [S0; E0; I0; R0] for the SEIR model.
%   S0 = 3% of p.N; E0 and I0 about 5.17e-5 and 5.14e-5 of p.N (at least 1
%   each); everyone else starts in R, so S0 + E0 + I0 + R0 = p.N.
S0 = 0.03*p.N;
E0 = max(1, round(5.17e-5*p.N));
I0 = max(1, round(5.14e-5*p.N));
R0 = p.N - S0 - E0 - I0;
X0 = [S0; E0; I0; R0];
end

