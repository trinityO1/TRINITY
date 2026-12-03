-- entry 154  key Zu  Function  source lines 41569-41595  701 chars  27 lines
__vm.Zu = function(I, L, u, j, D, m, z, g) if g <= 83 then
    if g <= 81 then
    local X = I[92](j, 3);
    local J, S, a, T, e = 2097152 *(D - 128),(z - 128) * 16384, u - 128, 128 *(X % 128), X % 128;
    local f, d = 2097152 *(X - e), T +(a +(J + S));
    return 155, d + f, 4, u;
    elseif g <= 82 then
    local X = L[u];
      if X then
      return 94, D, z, X;
      else
      return 173, D, z, u;
    end;
    else
    local L = z - 128;
    local X = 128 * u + L;
    return 43, 2 + D, X, u;
  end;
  elseif g <= 84 then
  local L = I[92](j, m);
  return L >= 128 and 9 or 88, D, L, u;
  elseif g <= 85 then
  return 144, 1 + D, z, u;
  else
  return 2147483648 > z and 8 or 59, D, z, u;
end;
  end
