-- entry 207  key uu  Function  source lines 42040-42057  551 chars  18 lines
__vm.uu = function(I, L, u, j, D, m, z, g, X, J, S) if D <= 19 then
    if D <= 18 then
    local a, T = z - 128,(g - 128) * 128;
    local e = j * 16384 +(a + T);
    return 2, 15, J, S, m + 3, e, g, j, u, X, L;
    else
    local X = I[92](u, m + 2);
    return 2, 128 > X and 17 or 22, J, S, m, z, g, j, u, X, L;
  end;
  elseif D <= 20 then
  return 1;
  else
  local L, u, j, D =(S + m) % 256, I[23](z), 16843009 * m, z - z % 4;
  local I, g = D - 1, 4 + 0;
  local X = 0 - g;
  return 2, 25, { I + 0, g, X, nil, J }, L, m, z, 125, 191, u, j, D;
end;
  end
