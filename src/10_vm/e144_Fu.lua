-- entry 144  key Fu  Function  source lines 41451-41471  564 chars  21 lines
__vm.Fu = function(I, L, u, j, D, m, z, g, X, J) if g <= 33 then
    if g <= 32 then
    local S = 1 + j;
    local a = I[92](L, S);
    return 128 <= a and 25 or 87, S, a, L, z;
    else
    local S = j - 128;
    local a =(D - 128) * 128 +(z * 16384 + S);
    return 43, X + 3, a, L, z;
  end;
  elseif g <= 34 then
  local D = I[92](m, 1);
  return D < 128 and 114 or 136, X, D, L, z;
  elseif g <= 35 then
  local D = j - 128;
  return 97, X,(u - 128) * 128 + J * 16384 + D, L, 3 + z;
  else
  local L = I[92](u, j);
  return L >= 128 and 54 or 4, X, j, L, z;
end;
  end
