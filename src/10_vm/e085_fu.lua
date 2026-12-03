-- entry 085  key fu  Function  source lines 6307-6317  322 chars  11 lines
__vm.fu = function(I, L, u, j, D, m, z, g, X) if L <= 59 then
  return 8, j, m - 4294967296, z, u, X;
  elseif L <= 60 then
  local L, J = X - 128, 128 *(g - 128);
  local g = L + 16384 * D + J;
  return 160, j, m, z, u + 3, g;
  else
  local L, D = I[31](z), 1 + 0;
  return 122, { j, D, nil, 1 - D, z + 0 }, m, L, u, X;
end;
  end
