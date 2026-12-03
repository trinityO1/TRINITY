-- hub step 53  90_run#1  (e107_91.lua line 32599, 12138 chars)
S("90_run#1", function() local I = { Mutate = true, Bloom = true, Combat = true, Machine = true, Banjo = true, Skyfall = true, Storm = true, Crossing = true, Tundra = true, TundraForge = true, TundraThaw = true, Lab = true };
    for L, L in ipairs(Iu) do
      if I[L.name] then
      L.vis = true;
    end;
  end;
    local function I(L) local u = D[20];
    return u.rank[L.name] or L.pri or 9;
  end;
    local function L(u) local j, m = pcall(u.on);
    return j and m;
  end;
      local function u() table.sort(Iu, function(j, m) local z, g = j.mover and I(j) or 99, m.mover and I(m) or 99;
        if z ~= g then
        return z < g;
      end;
      return j.i < m.i;
    end);
  end;
  local j, m = D[20], D[20];
    j.order = function() local j = D[20];
      if j.unblock then
      local j = D[20];
      j.unblock();
    end;
    u();
  end;
  m.rank2 = I;
  u();
    local function u(j) local m = D[20];
    local z, g = m.lock;
      if z then
      m = D[20];
      g = m.lock();
      else
      g = z;
    end;
    return g ~= nil and j.name ~= g;
  end;
    local function j() local m = D[20];
      if m.invisBusy then
      local z, g = D[20], D[20];
      z.busyAt = g.busyAt or os.clock();
      z, g = D[20], os.clock() - D[20].busyAt;
        if g > 20 then
        local z, g = D[20], D[20];
        z.invisBusy = false;
        g.busyAt = nil;
      end;
      else
      local z = D[20];
      z.busyAt = nil;
    end;
    m = D[20];
    local z, g = m.invisBusy;
      if z then
      g = z;
      else
      m = nil;
      m, g = D[20], os.clock() <(D[20].invisSettle or 0);
    end;
    return g;
  end;
  local m = D[20];
    m.needVis = function(m, z) local g = m.vis;
    return(if type(g) == "function" then
    g(z)
    else
    g) == true;
  end;
    local function m(z) return z.rank or I(z);
  end;
  local I = D[20];
    I.better = function(I) local z = D[20];
      for g, g in ipairs(z.queue or { }) do
        if g ~= I then
          if not(g.aux) then
          return m(g) < math.max(I.erank or 0, m(I));
        end;
      end;
    end;
    return false;
  end;
    local function I(z, g, X) local S = D[20];
      if S.lagoonGate then
      local a = D[20];
        if not(a.lagoonGate(z, X)) then
        return false;
      end;
    end;
    S = D[20];
      if S.caveGate then
      local a = D[20];
        if not(a.caveGate(z, X)) then
        return false;
      end;
    end;
    S = D[20];
      if S.tundraGate then
      local a = D[20];
        if not(a.tundraGate(z, X)) then
        return false;
      end;
    end;
    S = D[20];
      if S.labGate then
      local a = D[20];
        if not(a.labGate(z, X)) then
        return false;
      end;
    end;
    S = D[20];
    local a = S.needVis(z, g);
      if a then
      g = D[20];
        if g.invisible() then
        z.flipped = true;
        S = D[20];
          if not(S.body(false)) then
          return false;
        end;
      end;
    end;
      if not(a) then
      S = D[20];
        if S.invisWant() then
        g = D[20];
          if not(g.invisible()) then
            if z.name ~= "Steal" then
            local z = D[20];
            z.body(true);
          end;
        end;
      end;
    end;
    return X();
  end;
    local function z(g, X) local S = D[4];
      if S then
      uu(S);
      local a = os.clock();
        while true do
        local T = S.busy and D[56];
          if not(T and os.clock() - a < 10) then
          break;
        end;
        task.wait();
      end;
        if S.busy then
        S.busy = false;
          if D[4] == S then
          D[4] = nil;
        end;
      end;
    end;
    local S = { };
    D[4], g.busy, g.t0, g.plan, g.idle, g.erank = g, true, os.clock(), X, nil, m(g);
    g.capped = nil;
    g.rid = S;
    g.beat = nil;
    local a = g.tok;
      local function T() local W = D[56] and g.tok == a and L(g) and G() and not u(g) and not j();
      return W;
    end;
        task.spawn(function() local a, W = pcall(function() if not(I(g, X, T)) then
        return "prep";
      end;
      return g.run(X, T);
    end);
    g.acted = a and W == true;
      if not(a) then
      local I = D[11];
      I(g.name .. ": " .. tostring(W):sub(1, 60), "err");
    end;
      if W == "prep" then
      g.at = math.max(g.at, os.clock() + 2);
    end;
      if g.flipped then
        if not(g.acted) then
          if os.clock() - g.t0 < 8 then
          g.at = math.max(g.at, os.clock() + 2);
        end;
      end;
    end;
      if g.rid ~= S then
      return;
    end;
    g.flipped = nil;
    W = D[8];
    local I, X = W(), D[15];
    W = X();
      if I then
        if I.PlatformStand then
        a = D[20];
          if a.lock then
          X = D[20];
            if not(X.lock()) then
            I.PlatformStand = false;
          end;
          else
          I.PlatformStand = false;
        end;
      end;
    end;
      if W then
        if not(W.Anchored) then
        X = D[33];
        W.AssemblyLinearVelocity = X;
      end;
    end;
    a, I = D[20], D[20];
    g.busy, g.idle, g.plan, a.mvEnd = false, nil, nil, os.clock();
    I.lastMV = g;
      if D[4] == g then
      D[4] = nil;
    end;
  end);
end;
  local function I(g) if g.ready then
  local X, S = pcall(g.ready);
  return X and S;
end;
return g.lastWant ~= false;
end;
  local function g(X, S) local a, T = m(X), m(S);
    if a ~= T then
    return a < T;
  end;
  return X.i < S.i;
end;
  local function X() local S, a = { }, D[20];
  a.schedTok = S;
    while true do
    local T, W = D[56];
      if T then
      a = D[20];
      W = a.schedTok == S;
      else
      W = T;
    end;
      if not W then
      break;
    end;
      T, W = xpcall(function() local S, a, l, V = os.clock(), { }, { }, ipairs;
        for K, h in V(Iu) do
          if h.mover then
            if h ~= D[4] then
              if S >=(h.benchTo or 0) then
                if h.on then
                  if L(h) then
                  K = I(h);
                  h.inq = K and true or nil;
                    if K then
                    h.rank = type(K) == "number" and K or nil;
                    a[#a + 1], l[#l + 1] = h, h;
                    elseif not(h.ready) then
                      if S >= h.at then
                      h.rank = nil;
                      l[#l + 1] = h;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
      table.sort(a, g);
      table.sort(l, g);
      local I, g = D[20], D[20];
      I.queue = a;
      g.queueAt = S;
      a = D[4];
        if a then
          if a.maxRun then
          I, g = true, a.maxRun;
            if type(g) == "function" then
            I, g = pcall(g);
            else
          end;
          V = I and tonumber(g) and S -(a.beat or a.t0 or S) - g;
            if V then
              if V > 0 then
                if not(a.capped) then
                a.capped, a.benchTo = true, S + 60;
                local K = D[11];
                K("Task time limit reached, next task", "warn");
                uu(a);
              end;
            end;
          end;
            if V then
              if V > 10 then
                if a.busy then
                  if D[4] == a then
                  a.busy = false;
                  a.idle = nil;
                  a.plan = nil;
                  D[4] = nil;
                end;
              end;
            end;
          end;
        end;
      end;
      I = j();
      if if I then
      not I
      else
        G() then
        a = ipairs;
          for j, G in a(l) do
          g, V = D[4], u(G);
          local u, K = not V;
            if V then
            K = u;
            else
            local V, h = not g;
              if g then
              local w, y = g.soft or g.idle;
                if w then
                y = w;
                else
                local w, i = G.preempt;
                  if w then
                  i = w;
                  else
                  local k, C = G.name == "Steal";
                    if k then
                    j = D[20];
                    C = j.dawnNow;
                    else
                    C = k;
                  end;
                    if C then
                    k = D[20];
                    i = k.dawnNow();
                    else
                    i = C;
                  end;
                end;
                  if i then
                  local k, C = g.hold;
                    if k then
                    w = D[21];
                    C =(w());
                    else
                    C = k;
                  end;
                  y = not C;
                  else
                  y = i;
                end;
              end;
              h = y and m(G) < g.erank;
              else
              h = V;
            end;
            K = h or G.urgent and not g.hold;
          end;
            if K then
              if not(G.aux) then
              u = D[20];
                if u.stealDawn then
                j = D[20];
                  if j.stealDawn(m(G)) then
                  break;
                end;
              end;
            end;
              if S < G.at then
                if G.inq then
                break;
              end;
              continue;
              elseif G.busy then
                if G.inq then
                break;
              end;
              continue;
            end;
            G.at = S + G.gap;
            local u, j = pcall(G.want);
              if u then
                if j == "wait" then
                break;
              end;
            end;
            G.lastWant = u and j ~= nil and j ~= false;
              if G.lastWant then
                if D[4] == g then
                z(G, j);
                break;
              end;
            end;
          end;
        end;
      end;
      l = ipairs;
        for u, u in l(Iu) do
        a, I = D[56] and not u.mover;
          if a then
          g = u.busy;
          I = if g then
          S -(u.bAt or S) > 30
          else
          not g;
          else
          I = a;
        end;
          if I then
            if S >= u.at then
              if u.on then
                if L(u) then
                u.at = S + u.gap;
                u.bAt = S;
                u.busy = true;
                  task.spawn(function() pcall(u.fn);
                  u.busy = false;
                end);
              end;
            end;
          end;
        end;
      end;
    end, debug.traceback);
      if not T then
      local I = D[20];
      I.schedErr = W;
      I = D[11];
      I("Scheduler: " .. tostring(W):sub(1, 60), "err");
    end;
    task.wait(0.25);
  end;
end;
  local function I() local L, u = xpcall(X, debug.traceback);
    if not(L) then
    local L = D[20];
    L.schedErr = "outer: " .. tostring(u);
  end;
end;
task.spawn(I);
  d(e, function() if D[56] then
  local L, L = D[20], os.clock() -(D[20].queueAt or os.clock());
    if L > 15 then
    local L, L = D[20], os.clock() -(D[20].schedAt or 0);
      if L > 15 then
      local L = D[20];
      L.schedAt = os.clock();
      L = D[11];
      L("Scheduler restarted", "warn");
      task.spawn(I);
    end;
  end;
end;
end);
local I = Lu({ name = "Guard", gap = 0.5 });
  I.on = function() local L, u = D[4] ~= nil and D[4].name ~= "Treadmill";
    if L then
    local j = D[20];
    u =(j.hold or 0) == 0;
    else
    u = L;
  end;
  L = nil;
    if u then
    local j = D[20];
    L = not j.lock();
    else
    L = u;
  end;
  return L;
end;
  I.fn = function() local L = D[15];
  local u = L();
    if u then
      if u.Anchored then
      I.n =(I.n or 0) + 1;
        if I.n >= 2 then
        I.n = 0;
          D[13](function() return true;
        end);
      end;
      else
      I.n = 0;
    end;
    else
    I.n = 0;
  end;
end;
local I = Lu({ name = "Info", gap = 1 });
  I.on = function() return true;
end;
  I.fn = function() local I = D[20];
    if I.tick then
    local I = D[20];
    O("tick", I.tick);
  end;
end;
end)
