-- entry 057  key uy  Function  source lines 1027-1045  457 chars  19 lines
__vm.uy = function(I, L, u, j, D, m, z, g, ...) if D <= 1 then
    if D <= 0 then
    local X = I[92](g, 2 + u);
    return 128 > X and 14 or 31, j, g, u, z, m, X;
    else
    return 11, j, g, u + 1, z, m, L;
  end;
  elseif D <= 2 then
  local D = m - 128;
  local X = 128 * g + D;
  return 5, j, u + 2, X, z, m, L;
  else
  local u = j[4];
  I.v = ...;
  local j, D = I.v, I[65];
  local m = I[92](j, D);
  return 128 > m and 1 or 8, u, j, D, { }, m, L;
end;
  end
