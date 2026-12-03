-- entry 116  key Qu  Function  source lines 39827-39840  491 chars  14 lines
__vm.Qu = function(I, L, u, j, D, m, z, g, X, J, S, a) if g <= 40 then
  I[90](I.Cy, L,(I[27](I[67](z, S + L), I.Oy[D], u)));
  local L, L = I.gy[D], I.Cy;
  local z, S = I[70](L, m), I[70](L, 4);
  return 94, I[71](z, S), D, j;
  elseif g <= 41 then
  return 95 < D and 111 or 118, u, D, j;
  else
  local L = I[92](X, 3 + D);
  local I, m, z, g = 2097152 *(j - 128), 16384 *(a - 128), J - 128, 128 *(L % 128);
  local j =(L - L % 128) * 2097152 + g + m +(z + I);
  return 55, u, D + 4, j;
end;
  end
