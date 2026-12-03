-- entry 108  key Pu  Function  source lines 39729-39748  543 chars  20 lines
__vm.Pu = function(I, L, u, j, D, m, z, g, X) if z <= 6 then
    if z <= 5 then
    return 61, D, j, X;
    else
    local J, S = u - 128,(m - 128) * 128;
    local a, T = X * 16384 + S + J, 3 + D;
    return 5, a, j, X;
  end;
  elseif z <= 7 then
  local J, S, a = 1 + D,(j + 10) % 256, 0;
  I[90](I.Cy, 0,(I[27](168430090, I[67](u, J + 0), I.Oy[S])));
  J = I.gy[S];
  return 94, D, I[67](I.Cy, g), X;
  elseif z <= 8 then
  return 94, D, g + D * 4294967296, X;
  else
  local u = I[92](L, 1 + m);
  return u < 128 and 104 or 167, D, j, u;
end;
  end
