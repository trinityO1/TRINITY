-- entry 213  key py  Function  source lines 42121-42134  529 chars  14 lines
__vm.py = function(I, L, u, j, D, m, z) if z <= 6 then
  local g = I[92](L, 3 + D);
  local X, J, S, a =(u - 128) * 2097152, 16384 *(j - 128), m - 128, g % 128 * 128;
  local T = S +(X + 2097152 *(g - g % 128)) +(a + J);
  return 5, D + 4, T, u, j;
  elseif z <= 7 then
  local z, g, X, J = I[92](L, 3 + D), 2097152 *(u - 128), 16384 *(j - 128), m - 128;
  local m = z % 128 * 128 +(z - z % 128) * 2097152 +(J +(g + X));
  return 11, L, D + 4, m, j;
  else
  local j = I[92](L, D + 1);
  return 128 > j and 36 or 22, L, D, u, j;
end;
  end
