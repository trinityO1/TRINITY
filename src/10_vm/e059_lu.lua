-- entry 059  key lu  Function  source lines 1045-1062  424 chars  18 lines
__vm.lu = function(I, L, u, j, D, m, z) if z <= 21 then
  local z, g, X = m[4], m[2], m[5];
  local J, S = z + g, g <= 0;
  g, z = J >= X, J <= X;
  X = S and g or not S and z;
  m[4] = J;
    if X then
    return 140, J, u;
    else
    return 67, D, u;
  end;
  else
  local m, z, g = D + 1,(u + 94) % 256, 0;
  I[90](I.Cy, 0,(I[27](1583242846, I[67](j, m + 0), I.Oy[z])));
  m = I.gy[z];
  return 94, D,(I[70](I.Cy, L));
end;
  end
