-- entry 132  key b  Function  source lines 41327-41347  619 chars  21 lines
__vm.b = function(I, L, u, j, D, m, z, g, X, J, S, a, T) if m <= 132 then
    if m <= 131 then
    local e = I[92](J, T);
    return 128 <= e and 44 or 70, a, T, e, z, u, g;
    else
    local e = g - 128;
    local f =(L - 128) * 128 +(16384 * X + e);
    return 121, a, 3 + T, j, z, u, f;
  end;
  elseif m <= 133 then
  local L = I[92](J, T + 1);
  return 128 <= L and 68 or 37, a, T, j, z, L, g;
  elseif m <= 134 then
  local L, m, X = z - 128, 128 *(D - 128), 16384 * S;
  local D = m + L + X;
  return 154, a, 3 + T, j, D, u, g;
  else
  local L = I[92](J, T);
  return L < 128 and 108 or 10, L, T, j, z, u, g;
end;
  end
