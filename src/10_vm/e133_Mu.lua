-- entry 133  key Mu  Function  source lines 41347-41363  675 chars  17 lines
__vm.Mu = function(I, L, u, j, D, m, z, g, X, J, S, a, T, e, f) if e <= 160 then
  local d, p, W = I[62](3, X), I[66](X, 2), 4675;
    if d ~= 1 then
    return 38, J, u, j, g, d, p, m, W, f, T, D;
    else
    return 146, J, u, j, g, d, p, m, S, f, T, D;
  end;
  elseif e <= 161 then
  local e, d, p, W = I[7],(102 + j) % 256, I[23](u), u - u % 4;
  local l, G = W - 1, 4 + 0;
  return 0, { nil, 0 - G, l + 0, J, G }, u, j, d, 102, e, 125, 191, p, 1717986918, W;
  else
  local e, d, p, W = I[92](z, 3 + u), 2097152 *(j - 128),(a - 128) * 16384, g - 128;
  local I = 128 *(e % 128) +(W +((e - e % 128) * 2097152 + d + p));
  return 36, J, u + 4, I, g, X, L, m, S, f, T, D;
end;
  end
