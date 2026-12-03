-- entry 225  key d  Function  source lines 46025-46050  696 chars  26 lines
__vm.d = function(I, L, u, j, D, m, z, g, X, J, S) if j <= 51 then
    if j <= 50 then
    local a = I[92](J, L);
    return 128 > a and 115 or 126, m, D, L, u, a, g;
    else
    local a, T, e = I[31](L), I[31](L), 1 + 0;
    return 87, { e, nil, 1 - e, L + 0, m }, D, a, T, S, g;
  end;
  elseif j <= 52 then
  return 100, m, D - 128 + 128 * X, L + 2, u, S, g;
  elseif j <= 53 then
  local j = I[92](J, z);
  return 128 > j and 67 or 118, m, D, L, u, j, g;
  else
  local I, j, z = m[3], m[2], m[1];
  local X, J = I + j, j <= 0;
  I, j = X >= z, X <= z;
  z = J and I or not J and j;
  m[3] = X;
    if z then
    return 31, m, D, L, u, S, X;
    else
    return 5, m, D, L, u, S, g;
  end;
end;
  end
