-- entry 163  key e  Function  source lines 41687-41705  570 chars  19 lines
__vm.e = function(I, L, u, j, D, m, z, g, X, J) if J <= 117 then
    if J <= 116 then
    local S = I[92](g, 2 + z);
    return S < 128 and 24 or 47, m, j, L, z, D, S, u;
    else
    local S, a, T = I[67](g, z), 4 + z, 1 + 0;
    local e = 1 - T;
    return 158, { T, S + 0, m, e, nil }, j, L, a, D, 1, { };
  end;
  elseif J <= 118 then
  local S = I[92](g, j + 1);
  return 128 <= S and 90 or 85, m, j, L, z, S, X, u;
  elseif J <= 119 then
  local J = I[92](g, 0);
  return 128 > J and 69 or 57, m, nil, J, z, D, X, u;
  else
  return 154, m, j, L, 1 + z, D, X, u;
end;
  end
