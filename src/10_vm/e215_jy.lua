-- entry 215  key jy  Function  source lines 42134-42156  660 chars  23 lines
__vm.jy = function(I, L, u, j, D, m, z, g, X, J, S) if j <= 170 then
    if j <= 168 then
    local a = u - 128 +(128 *(m - 128) + 16384 * X);
    return 161, L, D + 3, a, z, S, m, X;
    elseif j <= 169 then
    local a = m - 128 + 128 * S;
    return 70, L, D, u, 2 + z, a, m, X;
    else
    local a = X - 128;
    local T = 128 * J + a;
    return 160, L, D, u, z, S, m + 2, T;
  end;
  elseif j <= 171 then
  local J = I[92](S, D + 2);
  return J >= 128 and 157 or 135, L, D, u, z, S, J, X;
  elseif j <= 172 then
  return 68, L[3], D, u, z, S, m, X;
  else
  local j = 1 + u;
  local u = I[92](g, j);
  return 128 <= u and 11 or 69, L, j, u, z, S, m, X;
end;
  end
