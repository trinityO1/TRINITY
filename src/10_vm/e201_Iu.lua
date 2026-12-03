-- entry 201  key Iu  Function  source lines 41965-41991  704 chars  27 lines
__vm.Iu = function(I, L, u, j, D, m, z, g, X, J, S) if g <= 23 then
    if g <= 22 then
    local a = I[92](X, 3 + S);
    local I, X, T, e, f = 2097152 *(D - 128),(j - 128) * 16384, J - 128, 128 *(a % 128), a % 128;
    local j = 2097152 *(a - f);
    a = I + e + T +(X + j);
    return 13, u, S + 4, m, L, a, z;
    else
    return 1, u[5], S, m, L, D, z;
  end;
  elseif g <= 24 then
  local I = L - 128;
  local j = D * 128 + I;
  return 21, u, S, m + 2, j, D, z;
  else
  local I, j, g = u[3], u[2], u[1];
  local X, J = I + j, j <= 0;
  j, I = X >= g, X <= g;
  g = J and j or not J and I;
  u[3] = X;
    if g then
    return 16, u, S, m, L, D, X;
    else
    return 23, u, S, m, L, D, z;
  end;
end;
  end
