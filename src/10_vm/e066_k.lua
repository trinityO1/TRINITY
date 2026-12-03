-- entry 066  key k  Function  source lines 1088-1121  803 chars  34 lines
__vm.k = function(I, L, u, j, D, m, z, g, X, J) if g <= 158 then
    if g <= 156 then
    local S, a = I[67](J, X), 4 + X;
    local I = S / 2;
      if 0 ~= S % 2 then
      return 114, z, m, a, L, I, u;
      else
      return 8, z, m, a, L, D, I;
    end;
    elseif g <= 157 then
    X[L] = j;
    return 87, z, m, X, L, D, u;
    else
    local I, J, S = z[4], z[1], z[2];
    local a, T = I + J, J <= 0;
    I, J = a >= S, a <= S;
    S = T and I or not T and J;
    z[4] = a;
      if S then
      return 156, z, m, X, L, D, a;
      else
      return 22, z, m, X, L, D, u;
    end;
  end;
  elseif g <= 159 then
  return 101, z, 1 + X, X, L, D, u;
  elseif g <= 160 then
  local I = L - 128;
  local g = j * 128 + I;
  return 77, z, m, 2 + X, g, D, u;
  else
  return 104, z[3], m, X, L, D, u;
end;
  end
