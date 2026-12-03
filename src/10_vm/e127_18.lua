-- entry 127  key [18]  Function  source lines 41237-41327  3075 chars  91 lines
__vm[18] = function(I, L, L, L, L, L) return function(L, L) local u = L[1];
    local j = L[2];
    local D = L[3];
      return function() local L, m, z, g, X, J, S, a, T, e, f, d, p, W, l = 2;
        while true do
          if L <= 5 then
            if L <= 2 then
            local G, V;
              if L <= 0 then
              local K = m[1];
              L, m = 3, K;
              elseif L <= 1 then
              G = I[62](X + 1, 255);
              V = I[62](J + e[G], 255);
              e[G], e[V] = e[V], e[G];
              local K = e[I[62](e[G] + e[V], 255)];
              I[4](f, z,(I[27](I[92](S, a + z), K)));
              L, X, J = 7, G, V;
              else
              local K, h = u[4][u[6]], j[4][j[6]];
              local u, j, w, y = I[83](K) - h;
              j, G, V, w, y = D[4][D[6]], 0, 0, I[23](u), u - u % 4;
              local D, G = y - 1, 4 + 0;
              local V, i = 0 - G;
              i, L = { V, m, nil, G, D + 0 }, 9;
              m, X, J, S, a, T, e, f, d = i, 0, 0, K, h, u, j, w, y;
            end;
            elseif L <= 3 then
            return f;
            elseif L <= 4 then
            local u = I[62](g + e[W], 255);
            e[W], e[u] = e[u], e[W];
            local j;
            g, L, j = I[47](e[I[62](e[W] + e[u], 255)], 16), 8, I[62](W + 1, 255);
            W, l = j, u + e[j];
            else
            local u, j = T - 1, 1 + 0;
            local D = d - j;
            local T = { m, nil, j, u + 0, D };
            L, m = 7, T;
          end;
          elseif L <= 8 then
            if L <= 6 then
            local u = I[62](J, 255);
            local j = I[62](g + e[u], 255);
            e[u], e[j] = e[j], e[u];
            local D;
            J, L, g, D = I[47](e[I[62](e[u] + e[j], 255)], 8), 4, j, I[62](u + 1, 255);
            W = D;
            elseif L <= 7 then
            local u, j, D = m[5], m[3], m[4];
            local T, d = u + j, j <= 0;
            j, u = T >= D, T <= D;
            D = d and j or not d and u;
            m[5] = T;
              if D then
              L, z = 1, T;
              else
              L = 0;
            end;
            else
            local u = I[62](l, 255);
            e[W], e[u] = e[u], e[W];
            local j = I[41](z, X, J, g,(I[47](e[I[62](e[W] + e[u], 255)], 24)));
            I[90](f, p,(I[27](I[67](S, a + p), j)));
            L, z, g, X, J = 9, W, u, W, u;
          end;
          elseif L <= 9 then
          local u, j, D = m[1], m[4], m[5];
          local S, a = u + j, j <= 0;
          u, j = S >= D, S <= D;
          D = a and u or not a and j;
          m[1] = S;
            if D then
            L, p = 10, S;
            else
            L = 11;
          end;
          elseif L <= 10 then
          local u, j = 0, I[62](X + 1, 255);
          local D = I[62](J + e[j], 255);
          e[j], e[D] = e[D], e[j];
          L, z, g, X, J = 6, u, D, I[47](e[I[62](e[j] + e[D], 255)], 0), j + 1;
          else
          local I = m[2];
          L, m = 5, I;
        end;
      end;
    end;
  end;
  end
