-- entry 139  key iy  Function  source lines 41399-41413  376 chars  15 lines
__vm.iy = function(I, L, u, j, D, m, z, g) if u <= 19 then
    if u <= 18 then
    local X = 1 + 0;
    return 28, { 0 - X, X, 255 + 0, z, nil }, 125, 191, D, L;
    else
    return 34, z, m, g + 1, D, L;
  end;
  elseif u <= 20 then
  local u = L - 128 + 128 * j;
  return 16, z, m, 2 + g, D, u;
  else
  local L = I[92](m, g);
  return 128 <= L and 25 or 13, z, m, g, 5, L;
end;
  end
