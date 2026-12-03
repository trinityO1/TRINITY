-- entry 202  key X  Function  source lines 41991-42008  433 chars  18 lines
__vm.X = function(I, L, u, j, D, m, z, g, X, J, S) if X <= 31 then
    if X <= 30 then
    local a = D - 128;
    local T = 128 *(S - 128) +(a + J * 16384);
    return 157, g + 3, z, T, J;
    else
    L[m] = j;
    return 54, g, z, D, J;
  end;
  elseif X <= 32 then
  local L = I[92](u, z + 1);
  return 128 > L and 25 or 113, g, z, D, L;
  elseif X <= 33 then
  return 137, g, 1 + z, D, J;
  else
  return 128, g, z + 1, D, J;
end;
    end
