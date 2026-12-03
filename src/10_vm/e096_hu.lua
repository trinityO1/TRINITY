-- entry 096  key hu  Function  source lines 6476-6496  534 chars  21 lines
__vm.hu = function(I, L, u, j, D, m, z, g, X, J, S, a) if g <= 93 then
    if g <= 92 then
    local T = j - 128;
    local e, f = 128 * z + T, a + 2;
    return 2, 5, e, m, D;
    else
    local T = I[92](S, 2 + z);
    return 2, T < 128 and 66 or 42, a, m, T;
  end;
  elseif g <= 94 then
  return 1;
  elseif g <= 95 then
  local g, T = m - 128, 128 *(j - 128);
  local e = z * 16384 +(g + T);
  return 2, 36, 3 + a, e, D;
  else
  local g =(L + m * X) % 256;
  I[4](S, J,(I[27](g, z,(I[92](j, u + J)))));
  return 2, 52, a, g, D;
end;
  end
