-- entry 098  key eu  Function  source lines 6496-6515  673 chars  20 lines
__vm.eu = function(I, L, u, j, D, m, z, g, X, J, S, a, T) if u <= 127 then
  local e, f, d =(9 + X) % 256, I[23](j), j - j % 4;
  local p, W = d - 1, 4 + 0;
  local l = 0 - W;
  return 125, { p + 0, nil, W, l, D }, j, e, 9, J, 125, 191, f, 151587081, d;
  elseif u <= 128 then
  local u, e = I[92](z, j), j + 1;
    if u > 27 then
    return 14, D, u, X, S, e, g, m, z, L, T;
    else
    return 18, D, e, X, S, J, g, m, z, L, T;
  end;
  else
  local u = I[92](S, X + 3);
  local I, S, e, f, d = 2097152 *(J - 128),(a - 128) * 16384, g - 128, 128 *(u % 128), u % 128;
  local a =(u - d) * 2097152;
  d = I + S +(e +(f + a));
  return 70, D, j, 4 + X, d, J, g, m, z, L, T;
end;
  end
