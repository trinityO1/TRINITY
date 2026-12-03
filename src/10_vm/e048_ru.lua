-- entry 048  key ru  Function  source lines 790-810  545 chars  21 lines
__vm.ru = function(I, L, u, j, D, m, z, g, X) if u <= 124 then
  local J = I[92](X, z + 3);
  local I, X, S, a, T =(m - 128) * 2097152, 16384 *(L - 128), D - 128, J % 128 * 128, J % 128;
  local D = 2097152 *(J - T);
  J, T = S +(I + X +(a + D)), 4 + z;
  return 5, J, j;
  elseif u <= 125 then
  local I, u, D = g[4], g[3], g[1];
  local m, X = I + u, u <= 0;
  I, u = m >= D, m <= D;
  D = X and I or not X and u;
  g[4] = m;
    if D then
    return 156, z, m;
    else
    return 10, z, j;
  end;
  else
  return L <= 176 and 1 or 50, z, j;
end;
  end
