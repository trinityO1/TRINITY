-- entry 053  key qu  Function  source lines 981-999  448 chars  19 lines
__vm.qu = function(I, L, u, j, D, m, z, g, X) if j <= 146 then
  local J = I[92](m, D);
  return J < 128 and 39 or 91, L, X, J;
  elseif j <= 147 then
  local I, j, D = L[5], L[1], L[4];
  local m, J = I + j, j <= 0;
  I, j = m >= D, m <= D;
  D = J and I or not J and j;
  L[5] = m;
    if D then
    return 116, L, m, z;
    else
    return 172, L, X, z;
  end;
  else
  local I, j = u - 1, 1 + 0;
  return 21, { L, j, nil, g - j, I + 0 }, X, z;
end;
  end
