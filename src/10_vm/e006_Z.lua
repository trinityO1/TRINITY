-- entry 006  key Z  Function  source lines 390-400  294 chars  11 lines
__vm.Z = function(I, L, u, j, D, m, z, g) if L <= 78 then
  local X = I[92](m, 2 + D);
  return X >= 128 and 38 or 15, D, X, u, z;
  elseif L <= 79 then
  local L = I[92](m, 2 + D);
  return L >= 128 and 2 or 92, D, g, L, z;
  else
  local I = z - 128 + j * 128;
  return 121, 2 + D, g, u, I;
end;
  end
