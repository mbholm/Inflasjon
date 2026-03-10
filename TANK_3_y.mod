var y cw ck omega winfl infl i r u g;
varexo inf_ dem_;

parameters beta kappa_p kappa_w lambda_p lambda_w lambda rhou phi DTI gamma rhog eta;

kappa_p     = 0.10;
kappa_w     = 0.05;
lambda_p    = 0.01;
lambda_w    = 0.05;
eta         = 0.05; // EIS 
lambda      = 0.50; // share of workers
phi         = 0.50;
DTI         = 2.50;
beta        = 0.99;
gamma       = 0.30; // relative weight on output
rhou        = 0.50;
rhog        = 0.50;

model(linear);
y       = (1-lambda)*ck + lambda*cw;
cw      = omega - i*DTI; 
ck      = ck(+1)-eta*r; 
infl    = beta*infl(+1) + kappa_p*y + lambda_p*omega + u;
winfl   = beta*winfl(+1) + kappa_w*y - lambda_w*omega;
omega   = omega(-1) + winfl - infl;
u       = rhou*u(-1) + inf_;
g       = rhog*g(-1) + dem_;
r       = i - infl(+1);
end;

shocks;
var inf_;
stderr 0.035;
var dem_;
stderr 0.00;
end;



// Optimal policy under discretion
planner_objective gamma*y^2;
steady;
discretionary_policy(instruments=(i), planner_discount=beta, irf=40, nograph);

