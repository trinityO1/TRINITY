-- entry 023  key Wu  Function  source lines 566-593  747 chars  28 lines
__vm.Wu = function(I, L, u, j, D, m, z, g, X) if m <= 104 then
    if m <= 102 then
    local J = 1 + L;
    local S = I[92](z, J);
    return S >= 128 and 3 or 133, J, S, X, z, D, g, j;
    elseif m <= 103 then
    local J = X - 128;
    local S = z * 128 + J;
    return 36, u, 2 + L, S, z, D, g, j;
    else
    local J = L - 128;
    return 97, u, g * 128 + J, X, z, 2 + D, g, j;
  end;
  elseif m <= 105 then
  local J = I[92](g, L + 2);
  return 128 <= J and 162 or 95, u, L, X, z, J, g, j;
  elseif m <= 106 then
  return j == 8 and 137 or 62, u, L, X, z, D, g, j;
  else
  local D, m = 0, u[5];
  local J, S = I[92](m, L), 1 + L;
    if 89 < J then
    return 126, D, L, X, m, J, g, j;
    else
    return 166, u, L, X, z, D, m, J;
  end;
end;
  end
