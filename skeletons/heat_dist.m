function U = heat_dist(I,t)
[row,col] = find(I > 0);
v = (1:length(row))';
G = zeros(size(I));
for i = 1:length(row)
    G(row(i),col(i)) = v(i);
end
D = delsq(G);
N = sum(G(:)>0); 
rhs = ones(N,1); % right-hand side = 1
u = (t*D+speye(N))\rhs; 
U = G;
U(G>0) = u(G(G>0));
[Ux,Uy] = gradient(U);
g = sqrt(Ux.*Ux+Uy.*Uy);
Ux = Ux./g;
Uy = Uy./g; 
div = -divergence(Ux,Uy);
w = D\div(G>0);
U(G>0) = w(G(G>0));
end
