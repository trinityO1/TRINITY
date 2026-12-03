-- entry 147  key ay  Function  source lines 41489-41519  750 chars  31 lines
__vm.ay = function(I, L, u, j, D, m, z, g, X, J) if z <= 14 then
    if z <= 13 then
    return 16, D, J + 1, j, L, m;
    else
    local S, a = L - 128,(m - 128) * 128;
    local T = 16384 * X +(a + S);
    return 16, D, 3 + J, j, T, m;
  end;
  elseif z <= 15 then
  local S, a = j - 128,(L - 128) * 128;
  local T = m * 16384 + S + a;
  return 11, D, J + 3, T, L, m;
  elseif z <= 16 then
  local z = I[23](L);
  I[24](z, 0, D, J, L);
  local S = J + L;
  u[j] = z;
  local z, a = I[92](D, S), 1 + S;
  u[4] = 0 ~= z;
  z = I[92](D, a);
    if z >= 128 then
    return 35, D, a, z, L, m;
    else
    return 29, a, z, j, L, m;
  end;
  else
  local I, u = m - 128,(X - 128) * 128;
  local m = g * 16384 +(I + u);
  return 34, D, J + 3, j, L, m;
end;
    end
