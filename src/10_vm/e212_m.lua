-- entry 212  key m  Function  source lines 42095-42121  692 chars  27 lines
__vm.m = function(I, L, u, j, D, m, z, g, X, J, S) if D <= 6 then
    if D <= 5 then
    return 147, J[4], u, L, m, X, z;
    else
    local a, T, e = J[2], J[1], J[3];
    local f, d = a + T, T <= 0;
    T, a = f >= e, f <= e;
    e = d and T or not d and a;
    J[2] = f;
      if e then
      return 45, J, z, L, m, X, f;
      else
      return 91, J, z, L, m, X, g;
    end;
  end;
  elseif D <= 7 then
  local a = m - 30681;
  local T, e, f = I[31](a), I[31](a), 1 + 0;
  return 6, { f, 1 - f, a + 0, J, nil }, z, L, T, e, g;
  elseif D <= 8 then
  j[g] = u - u % 1;
  return 147, J, z, L, m, X, g;
  else
  local L = I[92](S, 1 + z);
  return L >= 128 and 21 or 19, J, z, L, m, X, g;
end;
  end
