-- entry 004  key r  Function  source lines 352-375  664 chars  24 lines
__vm.r = function(I, L, u, j, D, m, z, g, X, J) if j <= 112 then
    if j <= 111 then
    local S = z - 128 +((D - 128) * 128 + m * 16384);
    return 4, J, g, 3 + X, S, u, L;
    else
    local D = I[92](g, X);
      if D >= 128 then
      return 129, J, g, X, z, D, L;
      else
      return 61, J, D, X, z, u, L;
    end;
  end;
  elseif j <= 113 then
  local D = I[92](g, 2 + X);
  return 128 <= D and 23 or 35, J, g, X, D, u, L;
  elseif j <= 114 then
  local j, D = I[67](g, X), X + 4;
  local m, S, a, T = I[67](g, D), D + 4, u - u % 1, 1 + 0;
  D = a - T;
  return 54, { j + 0, T, D, J, nil }, g, j, z, m, S;
  else
  return 131, J, g, 1 + X, z, u, L;
end;
    end
