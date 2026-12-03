-- entry 075  key dy  Function  source lines 6087-6099  342 chars  13 lines
__vm.dy = function(I, L, u, j) local D, m, z = 0, j, u;
            while true do
              if D <= 0 then
              u = m[- 2][z];
              j = I:fy(L[1][u], L[2], u, m[- 1]);
              m[z] = j;
              D, m = 1, j;
              else
              return 1, m;
            end;
          end;
          return 0;
          end
