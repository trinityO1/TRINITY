-- entry 039  key Tu  Function  source lines 697-711  596 chars  15 lines
__vm.Tu = function(I, L, u, j, D, m, z) if u <= 143 then
  local g, X, J = 1 + j, 125, 191;
  local S, a = 0,((m + 181) % 256 * X + J) % 256;
  return 134, z, g, 181, X, J, S, a, I[4], I.Cy, I[92](L, g + S), I[27];
  elseif u <= 144 then
  local u, g, X, J = I[7],(102 + m) % 256, I[23](j), j - j % 4;
  local S, a = J - 1, 4 + 0;
  local T = 0 - a;
  return 26, { z, S + 0, nil, T, a }, j, g, 102, u, 125, 191, X, 1717986918, J, D;
  else
  local u, D, g = 1 + j, 125, 191;
  local j, X = 0,(g +(221 + m) % 256 * D) % 256;
  return 71, z, u, 221, D, g, j, X, I[4], I.Cy, I[92](L, u + j), I[27];
end;
  end
