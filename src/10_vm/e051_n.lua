-- entry 051  key n  Function  source lines 811-829  547 chars  19 lines
__vm.n = function(I, L, u, j, D, m, z, g, X, J, S) if X <= 97 then
    if X <= 96 then
    local a = I[92](j, z + 1);
    return 128 > a and 93 or 146, L, u, S, m, a, J;
    else
    local z = J - 128 + 128 * D;
    return 131, L, u, S + 2, m, g, z;
  end;
  elseif X <= 98 then
  return 109, L[4], u, S, m, g, J;
  elseif X <= 99 then
  local D = I[92](j, 2);
  return D >= 128 and 102 or 65, L, u, S, D, g, J;
  else
  local j = u - 30681;
  local u, D, m = I[31](j), I[31](j), 1 + 0;
  return 17, { 1 - m, m, nil, L, j + 0 }, u, S, D, g, J;
end;
    end
