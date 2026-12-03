-- entry 008  key w  Function  source lines 400-423  635 chars  24 lines
__vm.w = function(I, L, u, j, D, m, z, g, X, J, S, a) if m <= 152 then
    if m <= 151 then
    local T = I[92](D, L + 1);
    return 128 <= T and 56 or 80, g, a, L, j, z, u, X, T;
    else
    local T = I[92](D, 1 + L);
    return T < 128 and 153 or 14, g, a, L, j, z, T, X, J;
  end;
  elseif m <= 153 then
  local T = z - 128 + 128 * u;
  return 74, g, a, 2 + L, j, T, u, X, J;
  elseif m <= 154 then
  local m = I[92](D, L);
  return m >= 128 and 9 or 26, g, a, L, j, z, u, m, J;
  else
  local I;
  local D = g[7];
    if S == 2 then
    return 135, g, D, L, j, z, u, X, J;
    else
    return 46, I, a, L, D, z, u, X, J;
  end;
end;
  end
