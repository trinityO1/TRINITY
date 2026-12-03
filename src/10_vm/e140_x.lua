-- entry 140  key x  Function  source lines 41413-41434  513 chars  22 lines
__vm.x = function(I, L, u, j, D, m, z, g, X, J) if z <= 127 then
    if z <= 126 then
    local S = I[92](X, 1 + m);
    return 128 > S and 97 or 89, X, m, D, S, g;
    else
    local S = I[92](X, 1 + m);
    return S >= 128 and 71 or 160, X, m, S, L, g;
  end;
  elseif z <= 128 then
  j[u] = J;
  return 6, X, m, D, L, g;
  elseif z <= 129 then
  local u = I[92](X, m + 1);
    if u < 128 then
    return 105, u, m, D, L, g;
    else
    return 81, X, m, D, L, u;
  end;
  else
  return 49, X, 1 + m, D, L, g;
end;
  end
