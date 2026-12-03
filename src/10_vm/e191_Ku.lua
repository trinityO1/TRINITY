-- entry 191  key Ku  Function  source lines 41913-41933  583 chars  21 lines
__vm.Ku = function(I, L, u, j, D, m, z, g, X, J, S) if S <= 164 then
    if S <= 163 then
    return m > 230 and 101 or 32, X, z, u, J, j, m, L;
    else
    local a, T, e, f = X[2], D(g), I[37], z + u;
    local D = I[92](j, f);
      if D < 128 then
      return 110, a, T, e, f, D, m, L;
      else
      return 98, a, T, e, f, j, D, L;
    end;
  end;
  elseif S <= 165 then
  return 160, X, z, u, J, j, m + 1, L;
  elseif S <= 166 then
  return L <= 30 and 99 or 112, X, z, u, J, j, m, L;
  else
  local L = I[92](g, 2 + m);
  return 128 <= L and 79 or 35, X, z, u, J, j, m, L;
end;
  end
