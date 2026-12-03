-- entry 111  key z  Function  source lines 39782-39800  500 chars  19 lines
__vm.z = function(I, I, L, u, j, D, m, z, g, X, J, S) if J <= 122 then
    if J <= 121 then
    m[z] = S;
    return 16, L, j, u, I, X;
    else
    local m, z = X - 128,(g - 128) * 128;
    local S = D * 16384 +(m + z);
    return 74, L, j, u, 3 + I, S;
  end;
  elseif J <= 123 then
  return 101, L, j - 128 + u * 128, I + 2, I, X;
  elseif J <= 124 then
  return 140, L[5], j, u, I, X;
  else
  local D, m = I - 128,(X - 128) * 128;
  local I = D + 16384 * g + m;
  return 51, L, j, u + 3, I, X;
end;
  end
