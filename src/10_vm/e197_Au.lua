-- entry 197  key Au  Function  source lines 41933-41951  686 chars  19 lines
__vm.Au = function(I, L, u, j, D, m, z, g, X, J, S, a, T) if T <= 78 then
  local e, f, d, p = X + 1,(u + 18) % 256, 303174162, 0;
  local W, l, G = I[90], I.Cy, I[67](j, p + e);
  W(l, p,(I[27](I.Oy[f], d, G)));
  return 119, e, f, d;
  elseif T <= 79 then
  local T = I[92](m, z + 3);
  local e, f, d, p =(X - 128) * 2097152, 16384 *(D - 128), a - 128, T % 128 * 128;
  return 97,(T - T % 128) * 2097152 +(p + e +(d + f)), u, 4 + z;
  else
  a(L, j,(g(S, m, X)));
  local L, j = I.gy[u], 8;
  local u, m, g = I[90], I.Cy, I[67](D, J + j);
  u(m, j,(I[27](I.Oy[L], X, g)));
  u, j = I.gy[L], I.Cy;
  m, L, g = I[70](j, z), I[70](j, 4), I[70](j, 8);
  return 94, X, I[122](m, L, g), z;
end;
  end
