-- entry 167  key Eu  Function  source lines 41734-41751  482 chars  18 lines
__vm.Eu = function(I, L, u, j, D, m, z, g, X, J, S) if m <= 88 then
    if m <= 87 then
    return 138, 1 + J, z, j, D, u;
    else
    return 97, J, z, j + 1, D, u;
  end;
  elseif m <= 89 then
  local a = I[92](g, 1 + j);
  return a >= 128 and 2 or 170, J, z, j, a, u;
  elseif m <= 90 then
  local m, a = I[90], I[67](L, S + J);
  m(g, S,(I[27](I.Oy[z], X, a)));
  return 26, J, I.gy[z], j, D, u;
  else
  local L = I[92](g, 1 + j);
  return L < 128 and 56 or 93, J, z, j, D, L;
end;
  end
