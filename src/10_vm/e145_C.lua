-- entry 145  key C  Function  source lines 41471-41489  506 chars  19 lines
__vm.C = function(I, L, u, j, D, m, z, g, X, J) if D <= 56 then
    if D <= 55 then
    local S = I[92](J, u + 2);
    return S >= 128 and 64 or 110, z, S, X, j;
    else
    local u = I[92](J, 2 + z);
    return u < 128 and 132 or 145, z, L, X, u;
  end;
  elseif D <= 57 then
  local u = I[92](J, 1);
  return u < 128 and 107 or 99, u, L, X, j;
  elseif D <= 58 then
  return 7, 1 + z, L, X, j;
  else
  local I, u = X - 128, 128 *(m - 128);
  local D = 16384 * g +(I + u);
  return 49, 3 + z, L, D, j;
end;
  end
