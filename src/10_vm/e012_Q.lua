-- entry 012  key Q  Function  source lines 449-469  657 chars  21 lines
__vm.Q = function(I, L, u, j, D, m, z, g, X, J, S) if S <= 26 then
    if S <= 25 then
    local a = D - 128 + 128 * X;
    return 137, g, L, m + 2, z, a, j;
    else
    return 4, g, L, m + 1, z, D, j;
  end;
  elseif S <= 27 then
  local a = I[92](J, m + 2);
  return 128 <= a and 75 or 40, g, L, m, z, D, a;
  elseif S <= 28 then
  local S, a, T = g - 128, 128 *(L - 128), 16384 * u;
  return 101, a + S + T, m + 3, m, z, D, j;
  else
  local u = I[92](J, 3 + L);
  local I, J, S, a, T = 2097152 *(z - 128),(D - 128) * 16384, X - 128, u % 128 * 128, u % 128;
  local z =(u - T) * 2097152;
  u = a + S +(I + J + z);
  return 157, g, 4 + L, m, u, D, j;
end;
    end
