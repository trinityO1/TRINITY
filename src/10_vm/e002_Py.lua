-- entry 002  key Py  Function  source lines 328-343  330 chars  16 lines
__vm.Py = function(I, I, L, u, j, D, m) if u <= 27 then
  local u = L - 128 + 128 * D;
  return 34, 2 + I, m, u;
  else
  local u, D, z = j[1], j[2], j[3];
  local g, X = u + D, D <= 0;
  D, u = g >= z, g <= z;
  z = X and D or not X and u;
  j[1] = g;
    if z then
    return 32, I, g, L;
    else
    return 3, I, m, L;
  end;
end;
  end
