-- entry 141  key K  Function  source lines 41434-41451  530 chars  18 lines
__vm.K = function(I, L, u, j, D, m, z, g, X) if m <= 4 then
    if m <= 3 then
    local J = g - 128 + X * 128;
    return 15, u + 2, J, X, j;
    else
    local J = I[92](L, u + 1);
    return 128 <= J and 19 or 9, u, g, X, J;
  end;
  elseif m <= 5 then
  local m = I[92](z, 1 + D);
  return m < 128 and 24 or 14, u, g, m, j;
  else
  local D = I[92](L, 3 + u);
  local I, L, m, z = 2097152 *(g - 128),(X - 128) * 16384, j - 128, D % 128 * 128;
  local g = 2097152 *(D - D % 128) + L + I +(z + m);
  return 15, 4 + u, g, X, j;
end;
  end
