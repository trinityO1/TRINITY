-- entry 232  key Gu  Function  source lines 46066-46085  468 chars  20 lines
__vm.Gu = function(I, L, u, j, D, m) if D <= 121 then
  local z, g = I[31](3 * u), 1 + 0;
  local X = 1 - g;
  return 147, { g, nil, j, u + 0, X }, z, L;
  elseif D <= 122 then
  local D, z, g = j[4], j[2], j[5];
  local X, J = D + z, z <= 0;
  z, D = X >= g, X <= g;
  g = J and z or not J and D;
  j[4] = X;
    if g then
    return 117, j, u, X;
    else
    return 24, j, u, L;
  end;
  else
  local L = I[92](m, 1 + u);
  return L >= 128 and 105 or 103, j, u, L;
end;
  end
