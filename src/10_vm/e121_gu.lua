-- entry 121  key gu  Function  source lines 39887-39908  646 chars  22 lines
__vm.gu = function(I, L, u, j, D, m, z, g, X, J, S, a) if j <= 55 then
    if j <= 54 then
    local T = I[92](z, g + 1);
    return T < 128 and 92 or 19, L, a, g, T, m;
    else
    return 38, L, a, g, u, 1 + m;
  end;
  elseif j <= 56 then
  local z = m - 128;
  local T = 128 * D + z;
  return 55, L, a, g, 2 + u, T;
  elseif j <= 57 then
  local j, D = g - 1, 1 + 0;
  local z = S - D;
  return 132, { D, nil, L, j + 0, z }, a, g, u, m;
  else
  local j = I[92](X, 3 + a);
  local I, D, z, X = 2097152 *(g - 128), 16384 *(J - 128), u - 128, 128 *(j % 128);
  local g = z +(2097152 *(j - j % 128) + I) + D + X;
  return 43, L, 4 + a, g, u, m;
end;
  end
