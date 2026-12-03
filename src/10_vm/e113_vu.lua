-- entry 113  key vu  Function  source lines 39801-39819  492 chars  19 lines
__vm.vu = function(I, L, u, j, D, m, z, g, X, J, S, a) if D <= 12 then
    if D <= 11 then
    local T = a[3];
    L[7] = I:Dy(L);
    local e, f, d = I:Fy(L, X);
    local p = I[92](X, d);
    return 128 > p and 27 or 28, T, e, f, d, p, J;
    else
    return 13, a, L, m, g + 1, j, J;
  end;
  elseif D <= 13 then
  local D, T = I[92](X, g), g + 1;
  I[93](S, j + z, D, u);
  return 20, a, L, m, g, j, J;
  else
  local u = I[92](S, 2 + z);
  return u < 128 and 26 or 10, a, L, m, g, j, u;
end;
  end
