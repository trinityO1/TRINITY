-- entry 190  key Ou  Function  source lines 41891-41913  488 chars  23 lines
__vm.Ou = function(I, L, u, j, D, m, z, g, X) if z <= 51 then
  local J = I[92](L, D + 2);
    if J >= 128 then
    return 129, L, J, m;
    else
    return 64, J, X, m;
  end;
  elseif z <= 52 then
  local D, z, J = j[5], j[3], j[1];
  local S, a = D + z, z <= 0;
  z, D = S >= J, S <= J;
  J = a and z or not a and D;
  j[5] = S;
    if J then
    return 96, L, X, S;
    else
    return 164, L, X, m;
  end;
  else
  local j = I[92](g, 2 + u);
  return j < 128 and 16 or 150, L, j, m;
end;
  end
