-- entry 156  key S  Function  source lines 41609-41624  335 chars  16 lines
__vm.S = function(I, L, u, j, D, m, z) if m <= 86 then
  local m = I[92](u, D + 2);
  return m < 128 and 28 or 43, m, L;
  else
  local I, u, D = z[3], z[1], z[4];
  local m, g = I + u, u <= 0;
  u, I = m >= D, m <= D;
  D = g and u or not g and I;
  z[3] = m;
    if D then
    return 53, j, m;
    else
    return 124, j, L;
  end;
end;
  end
