-- entry 043  key my  Function  source lines 728-754  651 chars  27 lines
__vm.my = function(I, L, u, j, D, m, z, g, X) if L <= 33 then
    if L <= 32 then
    local J =(X + m * g) % 256;
    local S =(g * J + X) % 256;
    local a =(X + g * S) % 256;
    local T, e, f =(a * g + X) % 256, I.Oy, 256 * S;
    e[m] = 65536 * a +(f + 16777216 * T) + J;
    I.gy[m] = T;
    return 28, j, g, X, u, z;
    else
    return 21, j[4], g, X, u, z;
  end;
  elseif L <= 34 then
  u[z] = D;
  return 10, j, g, X, u, z;
  elseif L <= 35 then
  local L = I[92](g, X + 1);
    if L < 128 then
    return 2, j, L, X, u, z;
    else
    return 23, j, g, X, u, L;
  end;
  else
  local I = u - 128 + z * 128;
  return 11, j, g, X + 2, I, z;
end;
  end
