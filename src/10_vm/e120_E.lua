-- entry 120  key E  Function  source lines 39876-39887  243 chars  12 lines
__vm.E = function(I, L, u, j, D, m) if j <= 81 then
  local j = I[92](L, 2 + m);
    if 128 > j then
    return 144, j, u, D;
    else
    return 84, L, u, j;
  end;
  else
  local u = I[92](L, 1 + m);
  return u < 128 and 94 or 27, L, u, D;
end;
  end
