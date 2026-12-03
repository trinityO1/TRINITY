-- entry 101  key q  Function  source lines 6521-6536  560 chars  16 lines
__vm.q = function(I, L, u, j, D, m, z, g) if D <= 148 then
  local X = I[92](L, 1 + g);
  return 128 <= X and 86 or 123, X, g, j;
  elseif D <= 149 then
  local D = I[92](L, 3 + g);
  local X, J, S, a = 2097152 *(j - 128), 16384 *(z - 128), u - 128, 128 *(D % 128);
  local u = S +(J + 2097152 *(D - D % 128)) +(a + X);
  return 74, m, g + 4, u;
  else
  local u = I[92](L, 3 + m);
  local I, L, D, X, J =(g - 128) * 2097152,(j - 128) * 16384, z - 128, u % 128 * 128, u % 128;
  local z = 2097152 *(u - J);
  u = L + X +(I + D + z);
  return 51, m + 4, u, j;
end;
  end
