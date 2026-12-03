-- entry 026  key L  Function  source lines 634-645  402 chars  12 lines
__vm.L = function(I, L, u, j, D, m, z, g) if L <= 2 then
  local X = I[92](D, g + 3);
  local J, S, a, T, e = 2097152 *(z - 128), 16384 *(m - 128), u - 128, X % 128 * 128, 2097152 *(X - X % 128);
  return 1, J + T +(e + a + S), u, j;
  elseif L <= 3 then
  local L = I[92](D, 1 + g);
  return 128 <= L and 88 or 106, z, L, j;
  else
  local L = I[92](D, g);
  return 128 <= L and 133 or 130, z, u, L;
end;
  end
