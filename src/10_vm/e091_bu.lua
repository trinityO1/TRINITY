-- entry 091  key bu  Function  source lines 6317-6329  405 chars  13 lines
__vm.bu = function(I, L, u, j, D, m, z, g) if m <= 135 then
  local X, J = L - 128, 128 *(g - 128);
  local S = D * 16384 +(J + X);
  return 138, 3 + z, S, g;
  elseif m <= 136 then
  local m = I[92](j, 2);
  return m < 128 and 153 or 81, z, L, m;
  else
  local j, m, m = 1 + L, 0,((170 + g) % 256 * 125 + 191) % 256;
  I[4](I.Cy, 0,(I[27](m, I[92](u, j + 0), 170)));
  return 94, z, L,(I[92](I.Cy, D));
end;
  end
