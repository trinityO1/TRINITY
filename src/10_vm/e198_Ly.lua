-- entry 198  key Ly  Function  source lines 41951-41965  522 chars  15 lines
__vm.Ly = function(I, L, u, j, D, m, z, g) if m <= 29 then
  return 5, D + 1, u, z, L;
  elseif m <= 30 then
  local m = I[92](D, u + 3);
  local X, J, S, a, T = 2097152 *(L - 128),(g - 128) * 16384, j - 128, 128 *(m % 128), m % 128;
  local j =(m - T) * 2097152;
  T = a +(X +(J + S)) + j;
  return 34, D, 4 + u, z, T;
  else
  local j = I[92](D, 3 + u);
  local I, m, X, J = 2097152 *(z - 128), 16384 *(L - 128), g - 128, j % 128 * 128;
  local z = m +(2097152 *(j - j % 128) + X) +(I + J);
  return 16, D, u + 4, z, L;
end;
  end
