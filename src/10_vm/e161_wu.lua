-- entry 161  key wu  Function  source lines 41655-41676  570 chars  22 lines
__vm.wu = function(I, L, u, j, D, m, z, g, X, J, S) if X <= 149 then
  local a, T, e = L[1], L[4], L[2];
  local f, d = a + T, T <= 0;
  T, a = f >= e, f <= e;
  e = d and T or not d and a;
  L[1] = f;
    if e then
    return 128, m, J, f;
    else
    return 75, m, J, g;
  end;
  elseif X <= 150 then
  local L = I[92](D, 3 + m);
  local D, X, a, T = 2097152 *(J - 128), 16384 *(g - 128), S - 128, L % 128 * 128;
  local J = 2097152 *(L - L % 128) +(T + D +(a + X));
  return 127, 4 + m, J, g;
  else
  local L;
  z[g], L = I[67](j, u), u + 4;
  return 149, m, L, g;
end;
  end
