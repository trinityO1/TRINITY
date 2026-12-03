-- entry 081  key Cu  Function  source lines 6134-6155  695 chars  22 lines
__vm.Cu = function(I, L, u, j, D, m, z, g, X, J, S, a, T, e) if a <= 66 then
      if a <= 65 then
      local f = I[92](z, 3 + J);
      local z, d, p, W = 2097152 *(T - 128), 16384 *(g - 128), j - 128, 128 *(f % 128);
      local j = z +(f - f % 128) * 2097152 + p + d + W;
      return 161, D, 4 + J, j, g, X;
      else
      local j, z, f = X - 128,(m - 128) * 128, 16384 * u;
      local u = z + j + f;
      return 55, D, J, T, g + 3, u;
    end;
    elseif a <= 67 then
    local u, j = D[1], I[92](e, g);
    return j < 128 and 31 or 34, u, j, T, g, X;
    elseif a <= 68 then
    L[- 1] = S;
    L[- 2] = T;
    return 149, D, J, g, g, X;
    else
    return 161, D, J + 1, T, g, X;
  end;
  end
