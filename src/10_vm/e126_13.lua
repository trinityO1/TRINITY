-- entry 126  key [13]  Function  source lines 40104-41237  42747 chars  1134 lines
__vm[13] = function(I, L, u, j, D, m, z, g, X, J, S, a, T, e, f) local f, d, p, W, l, G, V, K, h, w, y, i, k, C, v, N, q = I[31], I[105], I[47], I[27], I[62], I[66], I.Uy, I[92], I[90], I[67], I[4], I[114], I[43], I[118], I[16], I[97], I.Qy;
    local function t(Y, c, c, c, c, n, s, s) local s, E, o, Q, U, A, H, x, R, M, O, B, _, Z, P, F, b = f, d, p, W, l, G, V, K, h, w, y, i, k, C, v, N, q;
      local function f(...) local d, p, W = Y, n, s;
      local l, G, V, K, h, w, y, i, k, C = W(z), T, X;
      local z, X, T, v, N, q, Y, n, s, r, Iu, Lu, uu, ju = _, F, B, o, Q, U, A, H, x, R, M, O, Z, P;
        local o, Q, U, A, H = E(function(...) local E, x, R, M, O, B, _;
          if V == 2 then
            while true do
            local Z = g[G];
              if Z >= 14 then
                if Z < 21 then
                  if Z < 17 then
                    if Z < 15 then
                    B, E = u[G] + 1, D[G];
                    local P = G;
                      for F = 1, J[P], 1 do
                      E = q(N(E,(v(E, 13))), 536870911);
                      E = N(E,(Y(E, 13)));
                      E = q(N(E,(v(E, 14))), 536870911);
                      J[B] = N(J[B],(q(Y(E, 0), 127)));
                      D[B] = N(D[B],(q(Y(E, 7), 127)));
                      u[B] = N(u[B],(q(Y(E, 14), 127)));
                      g[B] = N(g[B],(q(Y(E, 21), 127)));
                      B = B + 1;
                    end;
                    g[G] = 18;
                    else
                      if Z ~= 16 then
                      l[D[G]] = J[G];
                      else
                      l[D[G]] = a[G] .. l[J[G]];
                    end;
                  end;
                  else
                    if Z < 19 then
                      if not(Z == 18) then
                      l[D[G]] = c[J[G]][l[u[G]]];
                    end;
                    elseif Z == 20 then
                    l[J[G]] = n[S[G]][a[G]];
                    else
                    V = D[G];
                    G = u[G] + 1;
                    break;
                  end;
                end;
                else
                  if Z >= 24 then
                    if Z < 26 then
                      if Z ~= 25 then
                      l[J[G]][a[G]] = S[G];
                      l[J[G + 1]][a[G + 1]] = S[G + 1];
                      l[J[G + 2]][a[G + 2]] = S[G + 2];
                      G += 2;
                      else
                      B, E = J[G] + 1, N(D[G],(q(N(d,(q(Y(d, 29), 7))), 536870911)));
                      local P = G;
                        for F = 1, u[P], 1 do
                        E = q(N(E,(v(E, 13))), 536870911);
                        E = N(E,(Y(E, 13)));
                        E = q(N(E,(v(E, 14))), 536870911);
                        J[B] = N(J[B],(q(Y(E, 0), 127)));
                        D[B] = N(D[B],(q(Y(E, 7), 127)));
                        u[B] = N(u[B],(q(Y(E, 14), 127)));
                        g[B] = N(g[B],(q(Y(E, 21), 127)));
                        B = B + 1;
                      end;
                      g[G] = 18;
                    end;
                    else
                      if Z == 27 then
                      G = if l[J[G]] then
                      D[G]
                      else
                      u[G];
                      else
                      B = J[G];
                      l[B], l[B + 1] = l[u[G]], l[D[G]];
                    end;
                  end;
                  else
                    if Z >= 22 then
                      if Z == 23 then
                      B, E, x, M = D[G], u[G], N(p, q(Y(p, 14), 262143),(q(Y(p, 28), 15))), J[G];
                      R = E < 16384 and 7 or(E < 2097152 and 14 or 21);
                      O, _ = q(E, v(1, R) - 1), Y(E, R);
                      local P = G;
                      g[P] = N(_, 62,(q(Y(x, 21), 127)));
                      P = G;
                      D[P] = N(B, 12,(q(Y(x, 7), 127)));
                      P = G;
                      u[P] = N(O, 24,(q(Y(x, 14), 127)));
                      P = G;
                      J[P] = N(M, 65,(q(x, 127)));
                      G -= 1;
                      else
                      B, E = J[G] + 1, N(D[G],(q(N(p,(q(Y(p, 29), 7))), 536870911)));
                      local P = G;
                        for F = 1, u[P], 1 do
                        E = q(N(E,(v(E, 13))), 536870911);
                        E = N(E,(Y(E, 13)));
                        E = q(N(E,(v(E, 14))), 536870911);
                        J[B] = N(J[B],(q(Y(E, 0), 127)));
                        D[B] = N(D[B],(q(Y(E, 7), 127)));
                        u[B] = N(u[B],(q(Y(E, 14), 127)));
                        g[B] = N(g[B],(q(Y(E, 21), 127)));
                        B = B + 1;
                      end;
                      g[G] = 18;
                    end;
                    else
                    l[J[G]][a[G]] = S[G];
                  end;
                end;
              end;
              else
                if Z < 7 then
                  if Z >= 3 then
                    if Z < 5 then
                      if Z == 4 then
                      l[J[G]] = l[D[G]] .. l[u[G]];
                      else
                      G = l[u[G]];
                    end;
                    elseif Z ~= 6 then
                    local P, F, Du = J[G], N(D[G],(q(N(p,(q(Y(p, 29), 7))), 536870911))), j[6];
                    local mu = N(Du[P], 233644010);
                    Du[P] = mu;
                    Du, P = j[5], mu + 1;
                    mu = s(Du, P);
                    local zu, gu;
                      if mu < 128 then
                      zu, gu = mu, P + 1;
                      else
                      local Xu = s(Du, P + 1);
                        if Xu < 128 then
                        zu, gu = mu - 128 + Xu * 128, P + 2;
                        else
                        local Ju = s(Du, P + 2);
                          if Ju < 128 then
                          zu, gu = mu - 128 +(Xu - 128) * 128 + Ju * 16384, P + 3;
                          else
                          local Su = s(Du, P + 3);
                          zu, gu =(mu - 128) * 2097152 +(Xu - 128) * 16384 +(Ju - 128) + Su % 128 * 128 +(Su - Su % 128) * 2097152, P + 4;
                        end;
                      end;
                    end;
                    mu, P = F * 16843009, gu + zu;
                    local Xu = P - zu % 4;
                      for zu = gu, Xu - 1, 4 do
                      r(Du, zu,(N(Iu(Du, zu), mu)));
                    end;
                      for zu = Xu, P - 1, 1 do
                      Lu(Du, zu,(N(s(Du, zu), F)));
                    end;
                    P, gu, mu = G, G, G;
                    J[G] = 98;
                    D[P] = 47;
                    u[gu] = 103;
                    g[mu] = 18;
                    else
                    l[J[G]] = { };
                  end;
                  else
                    if Z < 1 then
                    B, E = { ... }, D[G];
                    T(B, 1, J[G], E, l);
                    else
                      if Z == 2 then
                      local P;
                      local F, Du, mu, zu, gu = J[G], S[G], a[G], k, C;
                      local Xu, Ju, Su = mu[- 2];
                        if Xu then
                        local au = #Xu / 3;
                          if au > 0 then
                          P, Ju, Su = { }, zu, gu;
                            for Tu = 1, au, 1 do
                            local au =(Tu - 1) * 3;
                            local eu, fu = Xu[au + 3], Xu[au + 2];
                              if eu == 0 then
                              Ju = Ju or { };
                              local du = Ju[fu];
                                if du then
                                else
                                du = {[6] = fu,[4] = l };
                                Ju[fu] = du;
                              end;
                              P[Tu] = du;
                              else
                                if eu == 3 then
                                P[Tu] = l[fu];
                                else
                                  if eu == 2 then
                                  P[Tu] = c[fu];
                                  else
                                    if eu == 1 then
                                    Su = Su or { };
                                    local eu = Su[fu];
                                      if eu then
                                      else
                                      eu = {[4] = l,[5] = Xu[au + 1],[6] = fu };
                                      Su[fu] = eu;
                                    end;
                                    P[Tu] = eu;
                                    else
                                  end;
                                end;
                              end;
                            end;
                          end;
                          else
                          Ju, Su = zu, gu;
                        end;
                        else
                        Ju, Su = zu, gu;
                      end;
                      Xu = mu[- 1];
                      mu[Xu] = P;
                      zu = Du(z(mu, 1, mu[0]));
                      mu[Xu] = nil;
                      l[F] = zu;
                      k, C = Ju, Su;
                      else
                      l[u[G]] = n[e[G]];
                    end;
                  end;
                end;
                else
                  if Z < 10 then
                    if Z >= 8 then
                      if Z ~= 9 then
                      l[J[G]] = c[u[G]];
                      else
                      B, E, x = J[G], { ... }, u[G];
                      T(E, 1, B - 1, x, l);
                      l[x + B - 1] = uu(ju(B, ...));
                    end;
                    else
                    local P, F, ju = J[G], D[G], j[6];
                    local Du = N(ju[P], 233644010);
                    ju[P] = Du;
                    ju, P = j[5], Du + 1;
                    Du = s(ju, P);
                    local j, mu;
                      if Du < 128 then
                      j, mu = Du, P + 1;
                      else
                      local zu = s(ju, P + 1);
                        if zu < 128 then
                        j, mu = Du - 128 + zu * 128, P + 2;
                        else
                        local gu = s(ju, P + 2);
                          if gu < 128 then
                          j, mu = Du - 128 +(zu - 128) * 128 + gu * 16384, P + 3;
                          else
                          local Xu = s(ju, P + 3);
                          j, mu =(Du - 128) * 2097152 +(zu - 128) * 16384 +(gu - 128) + Xu % 128 * 128 +(Xu - Xu % 128) * 2097152, P + 4;
                        end;
                      end;
                    end;
                    Du, P = F * 16843009, mu + j;
                    local zu = P - j % 4;
                      for gu = mu, zu - 1, 4 do
                      r(ju, gu,(N(Iu(ju, gu), Du)));
                    end;
                      for r = zu, P - 1, 1 do
                      Lu(ju, r,(N(s(ju, r), F)));
                    end;
                    ju, j, zu = G, G, G;
                    J[G] = 2;
                    D[ju] = 207;
                    u[j] = 20;
                    g[zu] = 18;
                  end;
                  else
                    if Z >= 12 then
                      if Z == 13 then
                      l[J[G]] = l[u[G]](S[G]);
                      else
                      l[D[G]] = e[G];
                    end;
                    else
                      if Z ~= 11 then
                      G = u[G];
                      else
                      B, E, x = u[G], J[G], D[G];
                      M, R, O = B + x - 1, B + E, uu(l[B](z(l, B + 1, B + E)));
                      T(O, 1, x, B, l);
                    end;
                  end;
                end;
              end;
            end;
            G += 1;
          end;
          else
        end;
          if V == 241 then
            while true do
            local j = u[G];
              if j >= 12 then
                if j < 18 then
                  if j >= 15 then
                    if j >= 16 then
                      if j == 17 then
                      l[J[G]] = D[G];
                      else
                      B, E, x = J[G], D[G], g[G];
                      M, R, O = B + x - 1, B + E, uu(l[B](z(l, B + 1, B + E)));
                      T(O, 1, x, B, l);
                    end;
                    else
                      if k then
                      local s, Z = k, D[G];
                      local P = s[Z];
                        if P then
                        P[4] = P;
                        P[5] = l[Z];
                        P[6] = 5;
                        s[Z] = nil;
                      end;
                      s, Z = k, g[G];
                      P = s[Z];
                        if P then
                        P[4] = P;
                        P[5] = l[Z];
                        P[6] = 5;
                        s[Z] = nil;
                      end;
                      P, s = k, J[G];
                      Z = P[s];
                        if Z then
                        Z[4] = Z;
                        Z[5] = l[s];
                        Z[6] = 5;
                        P[s] = nil;
                      end;
                    end;
                  end;
                  else
                    if j >= 13 then
                      if j ~= 14 then
                      l[J[G]] = d;
                      else
                      G = D[G];
                    end;
                    else
                    l[D[G]] = l[g[G]] == e[G];
                  end;
                end;
                else
                  if j < 21 then
                    if j < 19 then
                    B, E = J[G] + 1, D[G];
                    local s = G;
                      for Z = 1, g[s], 1 do
                      E = q(N(E,(v(E, 13))), 536870911);
                      E = N(E,(Y(E, 13)));
                      E = q(N(E,(v(E, 14))), 536870911);
                      J[B] = N(J[B],(q(Y(E, 0), 127)));
                      D[B] = N(D[B],(q(Y(E, 7), 127)));
                      g[B] = N(g[B],(q(Y(E, 14), 127)));
                      u[B] = N(u[B],(q(Y(E, 21), 127)));
                      B = B + 1;
                    end;
                    u[G] = 5;
                    else
                      if j == 20 then
                      G = l[J[G]];
                      else
                      l[D[G]] = l[g[G]];
                    end;
                  end;
                  else
                    if j < 22 then
                    B = D[G];
                    l[B], l[B + 1] = l[g[G]], l[J[G]];
                    else
                      if j ~= 23 then
                        if l[J[G]] ~= L[G] then
                        G = D[G];
                      end;
                      else
                      G = if l[g[G]] then
                      J[G]
                      else
                      D[G];
                    end;
                  end;
                end;
              end;
              else
                if j < 6 then
                  if j >= 3 then
                    if j < 4 then
                    l[D[G]] = n[e[G]];
                    l[D[G + 1]] = l[J[G + 1]](l[g[G + 1]]);
                    G += 1;
                    elseif j ~= 5 then
                    l[D[G]] = n[e[G]];
                  end;
                  else
                    if j < 1 then
                    l[D[G]] = n[e[G]];
                    l[D[G + 1]](e[G + 1]);
                    G += 1;
                    else
                      if j == 2 then
                        if k then
                        local s, Z = k, D[G];
                        local P = s[Z];
                          if P then
                          P[4] = P;
                          P[5] = l[Z];
                          P[6] = 5;
                          s[Z] = nil;
                        end;
                        Z, P = k, g[G];
                        s = Z[P];
                          if s then
                          s[4] = s;
                          s[5] = l[P];
                          s[6] = 5;
                          Z[P] = nil;
                        end;
                      end;
                      else
                      B, E = J[G] + 1, N(D[G],(q(N(d,(q(Y(d, 29), 7))), 536870911)));
                      local s = G;
                        for Z = 1, g[s], 1 do
                        E = q(N(E,(v(E, 13))), 536870911);
                        E = N(E,(Y(E, 13)));
                        E = q(N(E,(v(E, 14))), 536870911);
                        J[B] = N(J[B],(q(Y(E, 0), 127)));
                        D[B] = N(D[B],(q(Y(E, 7), 127)));
                        g[B] = N(g[B],(q(Y(E, 14), 127)));
                        u[B] = N(u[B],(q(Y(E, 21), 127)));
                        B = B + 1;
                      end;
                      u[G] = 5;
                    end;
                  end;
                end;
                else
                  if j >= 9 then
                    if j >= 10 then
                      if j ~= 11 then
                      l[g[G]] = l[J[G]](S[G]);
                      else
                      local s;
                      local Z, P, F, r, Iu = D[G], L[G], e[G], k, C;
                      local Lu, ju, Du = F[- 2];
                        if Lu then
                        local mu = #Lu / 3;
                          if mu > 0 then
                          s, ju, Du = { }, r, Iu;
                            for zu = 1, mu, 1 do
                            local mu =(zu - 1) * 3;
                            local gu, Xu = Lu[mu + 3], Lu[mu + 2];
                              if gu == 0 then
                              ju = ju or { };
                              local Ju = ju[Xu];
                                if Ju then
                                else
                                Ju = {[6] = Xu,[4] = l };
                                ju[Xu] = Ju;
                              end;
                              s[zu] = Ju;
                              else
                                if gu == 3 then
                                s[zu] = l[Xu];
                                else
                                  if gu == 2 then
                                  s[zu] = c[Xu];
                                  else
                                    if gu == 1 then
                                    Du = Du or { };
                                    local gu = Du[Xu];
                                      if gu then
                                      else
                                      gu = {[4] = l,[5] = Lu[mu + 1],[6] = Xu };
                                      Du[Xu] = gu;
                                    end;
                                    s[zu] = gu;
                                    else
                                  end;
                                end;
                              end;
                            end;
                          end;
                          else
                          ju, Du = r, Iu;
                        end;
                        else
                        ju, Du = r, Iu;
                      end;
                      Lu = F[- 1];
                      F[Lu] = s;
                      Iu = P(z(F, 1, F[0]));
                      F[Lu] = nil;
                      l[Z] = Iu;
                      k, C = ju, Du;
                    end;
                    else
                    B, E = J[G] + 1, N(D[G],(q(N(p,(q(Y(p, 29), 7))), 536870911)));
                    local s = G;
                      for Z = 1, g[s], 1 do
                      E = q(N(E,(v(E, 13))), 536870911);
                      E = N(E,(Y(E, 13)));
                      E = q(N(E,(v(E, 14))), 536870911);
                      J[B] = N(J[B],(q(Y(E, 0), 127)));
                      D[B] = N(D[B],(q(Y(E, 7), 127)));
                      g[B] = N(g[B],(q(Y(E, 14), 127)));
                      u[B] = N(u[B],(q(Y(E, 21), 127)));
                      B = B + 1;
                    end;
                    u[G] = 5;
                  end;
                  else
                    if j < 7 then
                    B, E, x, M = J[G], D[G], g[G], N(p, q(Y(p, 14), 262143),(q(Y(p, 28), 15)));
                    R = x < 16384 and 7 or(x < 2097152 and 14 or 21);
                    O, _ = Y(x, R), q(x, v(1, R) - 1);
                    local p = G;
                    J[p] = N(B, 59,(q(M, 127)));
                    p = G;
                    D[p] = N(E, 3,(q(Y(M, 7), 127)));
                    p = G;
                    u[p] = N(O, 115,(q(Y(M, 21), 127)));
                    p = G;
                    g[p] = N(_, 91,(q(Y(M, 14), 127)));
                    G -= 1;
                    else
                      if j ~= 8 then
                      l[g[G]] = l[D[G]] == J[G];
                      else
                      V = D[G];
                      G = J[G] + 1;
                      break;
                    end;
                  end;
                end;
              end;
            end;
            G += 1;
          end;
          else
        end;
          if V == 178 then
            while true do
            local j = u[G];
              if j >= 12 then
                if j >= 18 then
                  if j >= 21 then
                    if j < 23 then
                      if j == 22 then
                      local p;
                      local s, Z, P, F, r = D[G], L[G], e[G], k, C;
                      local L, Iu, Lu = P[- 2];
                        if L then
                        local ju = #L / 3;
                          if ju > 0 then
                          p, Iu, Lu = { }, F, r;
                            for Du = 1, ju, 1 do
                            local ju =(Du - 1) * 3;
                            local mu, zu = L[ju + 3], L[ju + 2];
                              if mu == 0 then
                              Iu = Iu or { };
                              local gu = Iu[zu];
                                if gu then
                                else
                                gu = {[6] = zu,[4] = l };
                                Iu[zu] = gu;
                              end;
                              p[Du] = gu;
                              else
                                if mu == 3 then
                                p[Du] = l[zu];
                                else
                                  if mu == 2 then
                                  p[Du] = c[zu];
                                  else
                                    if mu == 1 then
                                    Lu = Lu or { };
                                    local mu = Lu[zu];
                                      if mu then
                                      else
                                      mu = {[4] = l,[5] = L[ju + 1],[6] = zu };
                                      Lu[zu] = mu;
                                    end;
                                    p[Du] = mu;
                                    else
                                  end;
                                end;
                              end;
                            end;
                          end;
                          else
                          Iu, Lu = F, r;
                        end;
                        else
                        Iu, Lu = F, r;
                      end;
                      L = P[- 1];
                      P[L] = p;
                      F = Z(z(P, 1, P[0]));
                      P[L] = nil;
                      l[s] = F;
                      k, C = Iu, Lu;
                      else
                      B, E, x, M = J[G], N(d, q(Y(d, 14), 262143),(q(Y(d, 28), 15))), g[G], D[G];
                      R = B < 16384 and 7 or(B < 2097152 and 14 or 21);
                      O, _ = Y(B, R), q(B, v(1, R) - 1);
                      local L = G;
                      u[L] = N(O, 21,(q(Y(E, 21), 127)));
                      L = G;
                      g[L] = N(x, 67,(q(E, 127)));
                      L = G;
                      J[L] = N(_, 45,(q(Y(E, 7), 127)));
                      L = G;
                      D[L] = N(M, 49,(q(Y(E, 14), 127)));
                      G -= 1;
                    end;
                    else
                    G = if j ~= 24 then
                    l[D[G]]
                    else
                    D[G];
                  end;
                  else
                    if j >= 19 then
                      if j ~= 20 then
                      l[g[G]] = J[G];
                    end;
                    else
                    B, E = J[G] + 1, g[G];
                    local L = G;
                      for p = 1, D[L], 1 do
                      E = q(N(E,(v(E, 13))), 536870911);
                      E = N(E,(Y(E, 13)));
                      E = q(N(E,(v(E, 14))), 536870911);
                      g[B] = N(g[B],(q(Y(E, 0), 127)));
                      J[B] = N(J[B],(q(Y(E, 7), 127)));
                      D[B] = N(D[B],(q(Y(E, 14), 127)));
                      u[B] = N(u[B],(q(Y(E, 21), 127)));
                      B = B + 1;
                    end;
                    u[G] = 20;
                  end;
                end;
                else
                  if j >= 15 then
                    if j >= 16 then
                      if j ~= 17 then
                        if l[g[G]] ~= J[G] then
                        G = D[G];
                      end;
                      else
                      l[D[G]] = c[J[G]];
                    end;
                    else
                    l[D[G]] = #l[J[G]];
                  end;
                  elseif j >= 13 then
                    if j ~= 14 then
                    l[g[G]] = uu(l[D[G]](l[J[G]]));
                    elseif not(J[G] < l[D[G]]) then
                    G = g[G];
                  end;
                  else
                  local L, p = k, C;
                    if L then
                      for s in X, L, nil do
                      local Z = L[s];
                        if Z then
                        Z[4] = Z;
                        Z[5] = l[s];
                        Z[6] = 5;
                        L[s] = nil;
                      end;
                    end;
                  end;
                    if p then
                      for s, Z in X, p, nil do
                      L = Z[5];
                        if p then
                        Z = p[s];
                          if Z then
                          local P, F = s + L - 1, W(L);
                          T(l, s, P, 1, F);
                          Z[4] = F;
                          Z[6] = 1;
                          p[s] = nil;
                        end;
                      end;
                    end;
                  end;
                  return false, false;
                end;
              end;
              else
                if j < 6 then
                  if j < 3 then
                    if j < 1 then
                    l[D[G]] = e[G];
                    else
                      if j ~= 2 then
                      B, E = g[G] + 1, N(J[G],(q(N(d,(q(Y(d, 29), 7))), 536870911)));
                      local L = G;
                        for p = 1, D[L], 1 do
                        E = q(N(E,(v(E, 13))), 536870911);
                        E = N(E,(Y(E, 13)));
                        E = q(N(E,(v(E, 14))), 536870911);
                        g[B] = N(g[B],(q(Y(E, 0), 127)));
                        J[B] = N(J[B],(q(Y(E, 7), 127)));
                        D[B] = N(D[B],(q(Y(E, 14), 127)));
                        u[B] = N(u[B],(q(Y(E, 21), 127)));
                        B = B + 1;
                      end;
                      u[G] = 20;
                      else
                      G = if l[D[G]] then
                      g[G]
                      else
                      J[G];
                    end;
                  end;
                  else
                    if j < 4 then
                    l[D[G]] = not l[J[G]];
                    elseif j ~= 5 then
                    l[D[G]] = n[e[G]];
                    else
                    l[J[G]][l[D[G]]] = l[g[G]];
                  end;
                end;
                else
                  if j < 9 then
                    if j < 7 then
                    l[J[G]] = c[g[G]][l[D[G]]];
                    elseif j == 8 then
                    V = D[G];
                    G = g[G] + 1;
                    break;
                    else
                    l[D[G]] = l[g[G]](e[G]);
                  end;
                  elseif j < 10 then
                  local L, p = k, C;
                    if L then
                      for s in X, L, nil do
                      local Z = L[s];
                        if Z then
                        Z[4] = Z;
                        Z[5] = l[s];
                        Z[6] = 5;
                        L[s] = nil;
                      end;
                    end;
                  end;
                    if p then
                      for s, Z in X, p, nil do
                      L = Z[5];
                        if p then
                        Z = p[s];
                          if Z then
                          local P = W(L);
                          T(l, s, s + L - 1, 1, P);
                          Z[4] = P;
                          Z[6] = 1;
                          p[s] = nil;
                        end;
                      end;
                    end;
                  end;
                  L = l[g[G]];
                  return false, true, uu(L);
                  elseif j ~= 11 then
                  l[D[G]] = n[e[G]];
                  l[D[G + 1]] = l[J[G + 1]](l[g[G + 1]]);
                  G += 1;
                  else
                  l[g[G]] = N(l[D[G]], J[G]);
                end;
              end;
            end;
            G += 1;
          end;
          else
        end;
          if V == 179 then
            while true do
            local L = g[G];
              if L >= 19 then
                if L < 28 then
                  if L >= 23 then
                    if L >= 25 then
                      if L < 26 then
                      h += y;
                      B = if y <= 0 then
                      h >= w
                      else
                      h <= w;
                        if B then
                        l[J[G]] = h;
                        G = D[G];
                        else
                        G = u[G];
                      end;
                      else
                        if L ~= 27 then
                        l[J[G]] = l[D[G]] * u[G];
                        else
                        G = l[u[G]];
                      end;
                    end;
                    else
                      if L == 24 then
                      l[D[G]](l[J[G]], z(l[u[G]], 1, l[u[G]].n));
                      else
                      l[J[G]] = c[u[G]][l[D[G]]];
                    end;
                  end;
                  else
                    if L < 21 then
                      if L == 20 then
                      K = {[5] = w,[8] = h,[6] = i,[7] = y,[9] = K };
                      B = u[G];
                      y = l[B + 2] + 0;
                      w = l[B + 1] + 0;
                      h = l[B] - y;
                      G = J[G];
                      else
                      G = J[G];
                    end;
                    else
                      if L == 22 then
                      l[D[G]] = l[u[G]] / l[J[G]];
                      else
                      l[D[G]] = l[u[G]] % l[J[G]];
                    end;
                  end;
                end;
                else
                  if L < 33 then
                    if L < 30 then
                      if L ~= 29 then
                      B, E = D[G] + 1, N(u[G],(q(N(d,(q(Y(d, 29), 7))), 536870911)));
                      local j = G;
                        for p = 1, J[j], 1 do
                        E = q(N(E,(v(E, 13))), 536870911);
                        E = N(E,(Y(E, 13)));
                        E = q(N(E,(v(E, 14))), 536870911);
                        D[B] = N(D[B],(q(Y(E, 0), 127)));
                        u[B] = N(u[B],(q(Y(E, 7), 127)));
                        J[B] = N(J[B],(q(Y(E, 14), 127)));
                        g[B] = N(g[B],(q(Y(E, 21), 127)));
                        B = B + 1;
                      end;
                      g[G] = 32;
                      else
                      l[u[G]] = #l[D[G]];
                    end;
                    else
                      if L < 31 then
                      l[J[G]] = l[D[G]] % u[G];
                      elseif L ~= 32 then
                        if not(J[G] <= l[u[G]]) then
                        G = D[G];
                      end;
                    end;
                  end;
                  else
                    if L >= 35 then
                      if L < 36 then
                      l[u[G]] = N(l[J[G]], S[G]);
                      elseif L == 37 then
                      l[u[G]] = n[S[G]][e[G]];
                      else
                      l[D[G]] = J[G];
                    end;
                    else
                      if L ~= 34 then
                      B = J[G];
                      E, x, M, R = l[B], l[B + 1], l[B + 2], l[B + 3];
                      l[B] = E(x, M, R);
                      else
                      l[J[G]] = { };
                    end;
                  end;
                end;
              end;
              else
                if L < 9 then
                  if L < 4 then
                    if L >= 2 then
                      if L ~= 3 then
                      l[J[G]] = S[G];
                      else
                      local j, S = k, C;
                        if j then
                          for p in X, j, nil do
                          local V = j[p];
                            if V then
                            V[4] = V;
                            V[5] = l[p];
                            V[6] = 5;
                            j[p] = nil;
                          end;
                        end;
                      end;
                        if S then
                          for p, V in X, S, nil do
                          j = V[5];
                            if S then
                            V = S[p];
                              if V then
                              local K, h = p + j, W(j);
                              T(l, p, K - 1, 1, h);
                              V[4] = h;
                              V[6] = 1;
                              S[p] = nil;
                            end;
                          end;
                        end;
                      end;
                      return false, false;
                    end;
                    elseif L == 1 then
                    l[J[G]] = l[D[G]](l[u[G]]);
                    else
                    l[D[G]] = n[e[G]];
                  end;
                  else
                    if L >= 6 then
                      if L >= 7 then
                        if L == 8 then
                        B = D[G];
                        l[B], l[B + 1] = J[G], a[G];
                        else
                        local j, S = k, C;
                          if j then
                            for e in X, j, nil do
                            local p = j[e];
                              if p then
                              p[4] = p;
                              p[5] = l[e];
                              p[6] = 5;
                              j[e] = nil;
                            end;
                          end;
                        end;
                          if S then
                            for e, p in X, S, nil do
                            j = p[5];
                              if S then
                              p = S[e];
                                if p then
                                local V, K = e + j, W(j);
                                T(l, e, V - 1, 1, K);
                                p[4] = K;
                                p[6] = 1;
                                S[e] = nil;
                              end;
                            end;
                          end;
                        end;
                        S = l[u[G]];
                        return false, true, uu(S);
                      end;
                      else
                      l[J[G]] = D[G] ^ l[u[G]];
                    end;
                    else
                      if L == 5 then
                      l[D[G]] = J[G];
                      l[D[G + 1]] = J[G + 1];
                      G += 1;
                      else
                      l[J[G]][l[u[G]]] = l[D[G]];
                    end;
                  end;
                end;
                else
                  if L < 14 then
                    if L >= 11 then
                      if L >= 12 then
                        if L ~= 13 then
                        local j, S = k, C;
                          if j then
                            for e in X, j, nil do
                            local p = j[e];
                              if p then
                              p[4] = p;
                              p[5] = l[e];
                              p[6] = 5;
                              j[e] = nil;
                            end;
                          end;
                        end;
                          if S then
                            for e, p in X, S, nil do
                            j = p[5];
                              if S then
                              p = S[e];
                                if p then
                                local V, K = e + j - 1, W(j);
                                T(l, e, V, 1, K);
                                p[4] = K;
                                p[6] = 1;
                                S[e] = nil;
                              end;
                            end;
                          end;
                        end;
                        j, S = J[G], l[u[G]];
                        return true, true, j, uu(S);
                        else
                        B, E, x = J[G], u[G], D[G];
                        M, R, O = B + x - 1, B + E, uu(l[B](z(l, B + 1, B + E)));
                        T(O, 1, x, B, l);
                      end;
                      else
                      B, E, x, M = N(d, q(Y(d, 14), 262143),(q(Y(d, 28), 15))), u[G], D[G], J[G];
                      R = E < 16384 and 7 or(E < 2097152 and 14 or 21);
                      O, _ = q(E, v(1, R) - 1), Y(E, R);
                      local j = G;
                      J[j] = N(M, 74,(q(Y(B, 14), 127)));
                      j = G;
                      g[j] = N(_, 65,(q(Y(B, 21), 127)));
                      j = G;
                      D[j] = N(x, 22,(q(B, 127)));
                      j = G;
                      u[j] = N(O, 98,(q(Y(B, 7), 127)));
                      G -= 1;
                    end;
                    else
                      if L ~= 10 then
                      B, E = D[G], l[J[G]];
                      l[B + 1] = E;
                      l[B] = E[a[G]];
                      l[D[G + 1]] = l[u[G + 1]];
                      G += 1;
                      else
                      l[D[G]] = l[u[G]];
                    end;
                  end;
                  else
                    if L < 16 then
                      if L == 15 then
                      B, E = u[G] + 1, D[G];
                      local j = G;
                        for S = 1, J[j], 1 do
                        E = q(N(E,(v(E, 13))), 536870911);
                        E = N(E,(Y(E, 13)));
                        E = q(N(E,(v(E, 14))), 536870911);
                        D[B] = N(D[B],(q(Y(E, 0), 127)));
                        u[B] = N(u[B],(q(Y(E, 7), 127)));
                        J[B] = N(J[B],(q(Y(E, 14), 127)));
                        g[B] = N(g[B],(q(Y(E, 21), 127)));
                        B = B + 1;
                      end;
                      g[G] = 32;
                      else
                      l[D[G]] = l[u[G]] + l[J[G]];
                    end;
                    else
                      if L < 17 then
                      l[D[G]] = l[J[G]] + u[G];
                      elseif L == 18 then
                      G = if l[u[G]] then
                      D[G]
                      else
                      J[G];
                      else
                      l[D[G]] = l[u[G]] - J[G];
                    end;
                  end;
                end;
              end;
            end;
            G += 1;
          end;
        end;
      end, ...);
        if o then
          if Q then
            if U then
            return l[A](z(H, 1, H.n));
            else
            return l[A](z(l, A + 1, H));
          end;
          elseif A then
            if U then
            return z(A, 1, A.n);
            else
            return z(l, A, H);
          end;
        end;
        else
        local L, u = k, C;
          if L then
            for j in X, L, nil do
            local D = L[j];
              if D then
              D[4] = D;
              D[5] = l[j];
              D[6] = 5;
              L[j] = nil;
            end;
          end;
        end;
          if u then
            for j, D in X, u, nil do
            L = D[5];
              if u then
              D = u[j];
                if D then
                local z, g = j + L - 1, W(L);
                T(l, j, z, 1, g);
                D[4] = g;
                D[6] = 1;
                u[j] = nil;
              end;
            end;
          end;
        end;
        b(I, Q, G, m);
      end;
    end;
    return f;
  end;
  return t;
    end
