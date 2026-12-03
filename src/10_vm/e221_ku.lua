-- entry 221  key ku  Function  source lines 45986-46005  571 chars  20 lines
__vm.ku = function(I, L, u, j, D, m, z, g, X, J, S, a, T) if m <= 153 then
    if m <= 152 then
    local e, f = j[3], u(a);
    D[L] = f;
    return 94, e, z, X, f, S;
    else
    local u = z - 128;
    return 155, j, 128 *(X - 128) + L * 16384 + u, 3, L, S;
  end;
  elseif m <= 154 then
  local u = I[92](D, z + 2);
  return 128 <= u and 63 or 77, j, z, X, L, u;
  elseif m <= 155 then
  local u, D = I[31](z), 1 + 0;
  return 149, { 1 - D, z + 0, j, D, nil }, z, X, u, S;
  else
  I[90](g, T,(I[27](I[67](S, T + z), I.Oy[L], J)));
  return 125, j, z, X, I.gy[L], S;
end;
  end
