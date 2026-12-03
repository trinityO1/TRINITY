-- entry 211  key Hy  Function  source lines 42068-42095  691 chars  28 lines
__vm.Hy = function(I, L, u, j, D, m, z, g, X) if D <= 10 then
    if D <= 9 then
    local J = m - 128;
    local S =(X - 128) * 128 +(16384 * j + J);
    return 5, g, 3 + u, S, m, X, L;
    else
    local J, S, a = g[2], g[1], g[5];
    local T, e = J + S, S <= 0;
    S, J = T >= a, T <= a;
    a = e and S or not e and J;
    g[2] = T;
      if a then
      return 24, g, j, u, m, T, L;
      else
      return 33, g, j, u, m, X, L;
    end;
  end;
  elseif D <= 11 then
  local D = m - 2558;
  local J = I[31](D);
  z[6] = J;
  local z = 1 + 0;
  return 10, { z, 1 - z, nil, g, D + 0 }, j, u, J, X, L;
  else
  local L = I[92](j, 2 + u);
  return L < 128 and 17 or 30, g, j, u, m, X, L;
end;
  end
