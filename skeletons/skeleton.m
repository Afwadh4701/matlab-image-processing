function S = skeleton(D, T_lo, T_hi)
    % gradient magnitude computation
    [Dx, Dy] = gradient(D);
    G = sqrt(Dx.*Dx + Dy.*Dy);

    % Notmalisation
    G = G ./ max(G(:));

    % Inversion
    G_inv = 1 - G;

    % preserve pixel in the shape
    G_inv = G_inv .* (D > 0);

    S = hysthresh(G_inv, T_hi, T_lo);

    S = bwmorph(S, 'skel', Inf);

    %preserve pixel in shape
    S = S & (D > 0);

end
