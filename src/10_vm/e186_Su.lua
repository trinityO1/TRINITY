-- entry 186  key Su  Function  source lines 41842-41865  505 chars  24 lines
__vm.Su = function(I, L, u, j, D, m, z, g) if z <= 98 then
    if z <= 97 then
    local X = I.i;
      if 0 < m then
      return 121, m, g, j;
      else
      return 68, X, g, j;
    end;
    else
    local X = I[92](g, 1 + L);
      if X >= 128 then
      return 51, m, g, X;
      else
      return 169, m, X, j;
    end;
  end;
  elseif z <= 99 then
  return 8 < u and 45 or 106, m, g, j;
  elseif z <= 100 then
  return 79 >= u and 82 or 23, m, g, j;
  else
  return 235 > D and 102 or 7, m, g, j;
end;
  end
