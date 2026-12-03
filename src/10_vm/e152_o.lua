-- entry 152  key o  Function  source lines 41550-41569  640 chars  20 lines
__vm.o = function(I, L, u, j, D, m, z, g, X, J, S, a) if g <= 102 then
    if g <= 101 then
    local T = I[92](u, D);
    return 128 <= T and 36 or 142, u, T, j, J, a;
    else
    local D = I[92](u, 3);
    local T, e, f, d =(S - 128) * 2097152, 16384 *(j - 128), m - 128, D % 128 * 128;
    return 155, u, d +((D - D % 128) * 2097152 + e +(T + f)), 4, J, a;
  end;
  elseif g <= 103 then
  local D = J - 128;
  local m = 128 *(L - 128) +(16384 * z + D);
  return 77, u, S, 3 + j, m, a;
  elseif g <= 104 then
  local L = I[92](u, j);
  return 128 > L and 58 or 138, u, S, j, J, L;
  else
  return 62, X - 128 + 128 * u, S, 2 + j, J, a;
end;
  end
