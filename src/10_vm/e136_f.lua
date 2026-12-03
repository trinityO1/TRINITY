-- entry 136  key f  Function  source lines 41373-41394  678 chars  22 lines
__vm.f = function(I, L, u, j, D, m, z, g, X, J, S, a) if a <= 46 then
    if a <= 45 then
    local T = I[92](g, z);
    return T >= 128 and 82 or 34, S, z, j, D, L, T;
    else
    return u == 1 and 60 or 141, S, z, j, D, L, J;
  end;
  elseif a <= 47 then
  local u = I[92](g, 3 + z);
  local g, T, e, f, d =(L - 128) * 2097152,(m - 128) * 16384, X - 128, 128 *(u % 128), u % 128;
  local m =(u - d) * 2097152;
  u = f + e +(g + T + m);
  return 7, S, z + 4, j, D, u, J;
  elseif a <= 48 then
  return 77, S, z + 1, j, D, L, J;
  else
  local u = j - 30681;
  local j, D, m = I[31](u), I[31](u), 1 + 0;
  local I = 1 - m;
  return 16, { u + 0, I, S, nil, m }, z, j, D, L, J;
end;
  end
