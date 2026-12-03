-- entry 040  key su  Function  source lines 711-727  513 chars  17 lines
__vm.su = function(I, L, u, j, D, m, z, g, X, J) if J <= 109 then
    if J <= 108 then
    local S = I[92](z, X + 2);
    return 128 <= S and 65 or 168, g, m, L, D, z, S;
    else
    return 57, g[4], m, L, D, z, u;
  end;
  elseif J <= 110 then
  return 70, g, m, L + 1, D, z, u;
  elseif J <= 111 then
  local X, J, S, a = 1 + m,(120 + L) % 256, 2021161080, 0;
  I[90](I.Cy, a,(I[27](I[67](j, X + a), I.Oy[J], S)));
  return 40, g, X, S, I.gy[J], 4, u;
  else
  return 78 >= u and 141 or 100, g, m, L, D, z, u;
end;
  end
