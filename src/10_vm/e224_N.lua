-- entry 224  key N  Function  source lines 46006-46025  487 chars  20 lines
__vm.N = function(I, L, u, j, D, m, z, g, X, J, S, a, T) if D <= 137 then
    if D <= 136 then
    local e = I[92](S, T);
    return e >= 128 and 3 or 120, a, g, T, e, J;
    else
    j[m] = X;
    return 18, a, g, T, u, J;
  end;
  elseif D <= 138 then
  local m = I[92](S, 1 + T);
  return m < 128 and 72 or 116, a, g, T, u, m;
  elseif D <= 139 then
  return 74, a, g, 1 + T, u, J;
  else
  j[- 2] = T;
  j[- 1] = { };
  I[120](j, z);
  return 141, I[a](I, nil, j, nil), L, g, u, J;
end;
  end
