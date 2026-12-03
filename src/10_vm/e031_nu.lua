-- entry 031  key nu  Function  source lines 672-697  718 chars  26 lines
__vm.nu = function(I, L, u, j, D, m, z, g, X, J, S, a) if X <= 115 then
    if X <= 113 then
    local T = J[4];
    j[a] = u;
    return 122, T, S, D, u, m, z;
    elseif X <= 114 then
    local j = S - 128;
    return 155, J, 128 * D + j, 2, u, m, z;
    else
    local j, T = D - 1, 1 + 0;
    local e = L - T;
    return 52, { j + 0, J, T, nil, e }, S, D, u, m, z;
  end;
  elseif X <= 116 then
  local L, j = 3 *(m - 1), I[92](g, u);
  return 128 > j and 165 or 89, J, S, D, u, L, j;
  elseif X <= 117 then
  local L, j = I[31](D), 1 + 0;
  local g = 1 - j;
  return 72, { nil, j, D + 0, J, g }, S, D, L, m, z;
  else
  local L = D + 1;
  local j = I[92](a, L);
  return j >= 128 and 142 or 85, J, L, j, u, m, z;
end;
  end
