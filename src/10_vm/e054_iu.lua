-- entry 054  key iu  Function  source lines 999-1013  291 chars  15 lines
__vm.iu = function(I, I, L, u, j) if L <= 0 then
  local L, D, m = u[2], u[5], u[3];
  local z, g = L + D, D <= 0;
  L, D = z >= m, z <= m;
  m = g and L or not g and D;
  u[2] = z;
    if m then
    return 47, z;
    else
    return 109, j;
  end;
  else
  return 98 < I and 46 or 41, j;
end;
    end
