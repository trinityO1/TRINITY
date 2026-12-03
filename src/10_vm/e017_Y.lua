-- entry 017  key Y  Function  source lines 490-506  451 chars  17 lines
__vm.Y = function(I, L, u, j, D, m, z, g, X) if j <= 66 then
    if j <= 65 then
    local J, S = D - 128,(g - 128) * 128;
    return 155, u, J + 16384 * z + S, 3, m, X;
    else
    local z = I[92](L, g);
    return z < 128 and 63 or 151, u, D, g, m, z;
  end;
  elseif j <= 67 then
  return 157, u + 1, D, g, m, X;
  elseif j <= 68 then
  local j = I[92](L, g + 2);
  return j < 128 and 59 or 41, u, D, g, j, X;
  else
  return 155, u, D, 1, m, X;
end;
  end
