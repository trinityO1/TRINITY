-- entry 063  key G  Function  source lines 1069-1088  506 chars  20 lines
__vm.G = function(I, L, u, j, D, m, z, g, X) if m <= 107 then
    if m <= 106 then
    local J = z - 128;
    local S = 128 * L + J;
    return 154, g, u, X + 2, D, S;
    else
    local L = u - 128;
    return 155, g, X * 128 + L, 2, D, z;
  end;
  elseif m <= 108 then
  return 100, g, u, 1 + X, D, z;
  elseif m <= 109 then
  local L = I[92](j, X);
  return 128 > L and 139 or 152, g, u, X, L, z;
  else
  local I = u - 128;
  local L =(X - 128) * 128 +(D * 16384 + I);
  return 76, 3 + g, L, X, D, z;
end;
  end
