-- entry 188  key ty  Function  source lines 41865-41887  540 chars  23 lines
__vm.ty = function(I, L, u, j, D, m) if D <= 23 then
    if D <= 22 then
    local z = I[92](j, m + 2);
    return z < 128 and 15 or 7, j, z, u;
    else
    local z = I[92](j, 2 + m);
      if 128 > z then
      return 9, z, L, u;
      else
      return 6, j, z, u;
    end;
  end;
  elseif D <= 24 then
  local z = I[92](j, m);
  return z < 128 and 19 or 26, j, z, u;
  elseif D <= 25 then
  local D = I[92](j, m + 1);
  return 128 > D and 20 or 0, j, D, u;
  else
  local u = I[92](j, m + 1);
  return 128 <= u and 12 or 27, j, L, u;
end;
    end
