-- entry 052  key [102]  Function  source lines 829-981  5248 chars  153 lines
__vm[102] = function(I, L, L, L, L) return function(L) local u = L[1];
    local j = L[2];
      return function(L, D, m) local z, g = 25;
      local X, J, S, a, T, e, f, d, p, W, l, G = L, D, m;
        while true do
        D = nil;
          if z <= 14 then
            if z <= 6 then
              if z <= 2 then
                if z <= 0 then
                m = I[92](a, T + 3);
                z, e, T = 7,(e - 128) * 2097152 +(f - 128) * 16384 +(d - 128) + m % 128 * 128 +(m - m % 128) * 2097152, T + 4;
                elseif z <= 1 then
                z, f, S = 15, f - 128 + d * 128, S + 2;
                else
                L = g[4];
                X[7] = I[56](X);
                local m, V, K = I:Fy(X, p);
                local h = I[92](p, K);
                z, g, X, J, S, e = h < 128 and 14 or 10, L, m, V, K, h;
              end;
              elseif z <= 4 then
                if z <= 3 then
                local L = I[92](a, T + 2);
                z, d = L < 128 and 5 or 0, L;
                else
                z, e, T = 7, e - 128 + f * 128, T + 2;
              end;
              elseif z <= 5 then
              z, e, T = 7, e - 128 +(f - 128) * 128 + d * 16384, T + 3;
              else
              z, e, S = 8, e - 128 + f * 128, S + 2;
            end;
            elseif z <= 10 then
              if z <= 8 then
                if z <= 7 then
                local L, m = 177, 39;
                D =(S + J) % 256;
                local V, K, h = I[23](e), S * 16843009, e - e % 4;
                local w, y = h - 1, 4 + 0;
                local i = 0 - y;
                local k = { w + 0, nil, i, y, g };
                z, g, J, f, d, p, W, l = 20, k, D, L, m, V, K, h;
                else
                local L = I[92](p, S);
                z, f = L < 128 and 27 or 9, L;
              end;
              elseif z <= 9 then
              local L = I[92](p, S + 1);
              z, d = L < 128 and 1 or 18, L;
              else
              local L = I[92](p, S + 1);
              z, f = L < 128 and 6 or 22, L;
            end;
            elseif z <= 12 then
              if z <= 11 then
              local L = I[92](a, T + 1);
              z, f = L < 128 and 4 or 3, L;
              else
              local L = I[92](p, S + 3);
              z, f, S = 15,(f - 128) * 2097152 +(d - 128) * 16384 +(W - 128) + L % 128 * 128 +(L - L % 128) * 2097152, S + 4;
            end;
            elseif z <= 13 then
            z, S = 8, S + 3;
            else
            z, S = 8, S + 1;
          end;
          elseif z <= 22 then
            if z <= 18 then
              if z <= 16 then
                if z <= 15 then
                local L, m = I[92](p, S), S + 1;
                I[93](a, T + e, L, f);
                z = 28;
                else
                local L, m = e - 1, 1 + 0;
                local V = l - m;
                local l = { L + 0, nil, m, g, V };
                z, g = 17, l;
              end;
              elseif z <= 17 then
              local L, m, l = g[5], g[3], g[1];
              local V, K = L + m, m <= 0;
              L, m = V >= l, V <= l;
              l = K and L or not K and m;
              g[5] = V;
                if l then
                z, e = 21, V;
                else
                z = 2;
              end;
              else
              local L = I[92](p, S + 2);
              z, W = L < 128 and 23 or 12, L;
            end;
            elseif z <= 20 then
              if z <= 19 then
              local L = I[92](p, S + 3);
              z, e, S = 8,(e - 128) * 2097152 +(f - 128) * 16384 +(d - 128) + L % 128 * 128 +(L - L % 128) * 2097152, S + 4;
              else
              local L, m, l = g[3], g[4], g[1];
              local V, K = L + m, m <= 0;
              m, L = V >= l, V <= l;
              l = K and m or not K and L;
              g[3] = V;
                if l then
                z, G = 24, V;
                else
                z = 26;
              end;
            end;
            elseif z <= 21 then
            D =(f * J + d) % 256;
            I[4](p, e,(I[27](I[92](a, T + e), S, D)));
            z, J = 17, D;
            else
            local L = I[92](p, S + 2);
            z, d = L < 128 and 30 or 19, L;
          end;
          elseif z <= 26 then
            if z <= 24 then
              if z <= 23 then
              z, f, S = 15, f - 128 +(d - 128) * 128 + W * 16384, S + 3;
              else
              local L, m, l = I[90], I[67](a, T + G), u[4][u[6]][J];
              L(p, G,(I[27](m, l, W)));
              D = j[4][j[6]][J];
              z, J = 20, D;
            end;
            elseif z <= 25 then
            local L, u = X[6][J], X[5];
            local j = L + 1;
            L = I[92](u, j);
            z, a, T, e = L < 128 and 29 or 11, u, j, L;
            else
            local I = g[5];
            z, g = 16, I;
          end;
          elseif z <= 28 then
            if z <= 27 then
            z, S = 15, S + 1;
            else
            return X, J;
          end;
          elseif z <= 29 then
          z, T = 7, T + 1;
          else
          z, e = 13, e - 128 +(f - 128) * 128 + d * 16384;
        end;
      end;
    end;
  end;
  end
