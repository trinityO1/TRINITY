-- entry 024  key J  Function  source lines 593-608  362 chars  16 lines
__vm.J = function(I, I, L, u, j, D, m, z) if j <= 15 then
  local j, g = D - 128,(u - 128) * 128;
  return 100, I * 16384 +(g + j), 3 + z, m;
  else
  local I, u, j = L[2], L[5], L[1];
  local g, X = I + u, u <= 0;
  I, u = g >= j, g <= j;
  j = X and I or not X and u;
  L[2] = g;
    if j then
    return 66, D, z, g;
    else
    return 161, D, z, m;
  end;
end;
  end
