-- entry 160  key mu  Function  source lines 41624-41655  849 chars  32 lines
__vm.mu = function(I, L, u, j, D, m, z, g, X, J, S, a, T) if j then
    if X <= 15 then
    local j = I[92](S, T + 3);
    local e, f, d, p, W =(a - 128) * 2097152, 16384 *(D - 128), u - 128, 128 *(j % 128), j % 128;
    local u = 2097152 *(j - W);
    j = p +(d + e) +(f + u);
    return 160, z, J, T + 4, L, j;
    elseif X <= 16 then
    local u, j = J - 128, 128 *(g - 128);
    local D = u + a * 16384 + j;
    return 127, z + 3, D, T, L, a;
    else
    T[L] = I[27](z, L * g);
    return 72, z, J, T, L, a;
  end;
  elseif X <= 18 then
  local u;
  m[g], u = I[67](S, J), J + 4;
  return 149, z, u, T, L, a;
  elseif X <= 19 then
  local u = I[92](L, J + 2);
    if 128 <= u then
    return 124, z, J, T, L, u;
    else
    return 6, z, J, T, u, a;
  end;
  else
  local I = J - 128;
  local u = 128 * T + I;
  return 144, z + 2, u, T, L, a;
end;
  end
