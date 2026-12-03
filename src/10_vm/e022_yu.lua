-- entry 022  key yu  Function  source lines 538-566  682 chars  29 lines
__vm.yu = function(I, L, u, j, D, m, z, g, X) if L <= 28 then
    if L <= 26 then
    local J, S, a = X[4], X[5], X[2];
    local T, e = J + S, S <= 0;
    J, S = T >= a, T <= a;
    a = e and J or not e and S;
    X[4] = T;
      if a then
      return 90, m, z, g, T;
      else
      return 158, m, z, g, D;
    end;
    elseif L <= 27 then
    return 36, m, 1 + z, g, D;
    else
    local X = z - 128 + 128 * g;
    return 161, 2 + m, X, g, D;
  end;
  elseif L <= 29 then
  local X = I[92](u, 2 + m);
  return X >= 128 and 58 or 33, m, z, X, D;
  elseif L <= 30 then
  local I = z - 128;
  local L = 128 * j + I;
  return 138, m + 2, L, g, D;
  else
  return 155, m, 1, g, D;
end;
  end
