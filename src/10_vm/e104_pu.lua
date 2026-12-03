-- entry 104  key pu  Function  source lines 6537-6551  361 chars  15 lines
__vm.pu = function(I, L, u, j, D, m, z, g) if m <= 27 then
    if m <= 26 then
    local X, J = g - 128, 128 *(L - 128);
    local S = X +(16384 * z + J);
    return 21, D, u + 3, S, L;
    else
    return 15, D + 1, u, g, L;
  end;
  elseif m <= 28 then
  local m = I[92](j, 1 + D);
  return m < 128 and 3 or 7, D, u, g, m;
  else
  return 21, D, u + 1, g, L;
end;
  end
