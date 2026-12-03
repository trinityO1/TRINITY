-- entry 079  key F  Function  source lines 6118-6126  357 chars  9 lines
__vm.F = function(I, L, u, j, D, m, z) if m <= 20 then
        local m, g, X, J = I[92](L, 3 + j),(u - 128) * 2097152,(z - 128) * 16384, D - 128;
        local z = 128 *(m % 128) +(J + 2097152 *(m - m % 128) +(X + g));
        return 4, 4 + j, z, D;
        else
        local D = I[92](L, j + 2);
        return D >= 128 and 20 or 111, j, u, D;
      end;
      end
