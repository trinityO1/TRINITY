-- entry 001  key s  Function  source lines 310-328  474 chars  19 lines
__vm.s = function(I, I, L, u, j, D, m, z, g, X, J) if I <= 92 then
    if I <= 91 then
    return 117, g[4], z, D, X, j;
    else
    local S, a = X - 128, 128 *(m - 128);
    local m = 16384 * u +(a + S);
    return 136, g, z, D + 3, m, j;
  end;
  elseif I <= 93 then
  local u = D - 128;
  local m = 128 * L + u;
  return 51, g, 2 + z, m, X, j;
  elseif I <= 94 then
  local I = j - 128 + J * 128;
  return 128, g, z, D + 2, X, I;
  else
  return 51, g, z + 1, D, X, j;
end;
  end
