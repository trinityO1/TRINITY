-- entry 021  key D  Function  source lines 518-538  650 chars  21 lines
__vm.D = function(I, L, u, j, D, m, z, g, X, J, S, a, T, e) if m then
    if S <= 35 then
    local m = X - 128 +(128 *(z - 128) + e * 16384);
    return 137, D, 3 + a, m, j;
    else
    local m = I[92](T, 1 + J);
    return m < 128 and 11 or 55, D, m, X, j;
  end;
  elseif S <= 37 then
  local m = j - 128;
  local z = u * 128 + m;
  return 49, D, a + 2, X, z;
  elseif S <= 38 then
  local u = I[92](T, 3 + a);
  local m, z, J, S, e =(D - 128) * 2097152,(L - 128) * 16384, g - 128, 128 *(u % 128),(u - u % 128) * 2097152;
  return 100, m + S + e +(z + J), a + 4, X, j;
  else
  local L = I[92](T, a);
  return 128 <= L and 32 or 33, D, a, L, j;
end;
  end
