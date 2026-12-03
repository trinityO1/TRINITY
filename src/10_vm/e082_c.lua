-- entry 082  key c  Function  source lines 6155-6175  603 chars  21 lines
__vm.c = function(I, L, u, j, D, m, z, g, X, J, S, a) if z <= 71 then
    if z <= 70 then
    return 136, g, 1 + D, u, S, J, a, L;
    else
    local T = I[92](m, 2 + D);
    return 128 <= T and 143 or 103, g, D, u, S, J, T, L;
  end;
  elseif z <= 72 then
  local m = L - 128 + 128 * X;
  return 7, g, 2 + D, u, S, J, a, m;
  elseif z <= 73 then
  local m = J - 128;
  local z =(a - 128) * 128 +(m + j * 16384);
  return 131, g, 3 + D, u, S, z, a, L;
  else
  local j = u - 30681;
  local u, m, z = I[31](j), I[31](j), 1 + 0;
  local I = 1 - z;
  return 18, { j + 0, nil, I, z, g }, D, u, m, J, a, L;
end;
  end
