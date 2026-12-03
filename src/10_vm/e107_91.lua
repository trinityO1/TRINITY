-- entry 107  key [91]  Function  source lines 6583-39729  977621 chars  33147 lines
__vm[91] = function(I, L, L, u, u, u) return function(u, j) local j = u[1];
      return function() local D = { };
      pcall(makefolder, "ChilliLibrary");
      local m, z, g = 48, 0, 0;
      local X, J = os.clock(), { };
        local function S(a, T) pcall(writefile, "ChilliLibrary/SAE_LoadPart.txt", a);
          local e, f = xpcall(T, function(T) return tostring(T) .. " | " .. tostring(debug.traceback()):sub(1, 400);
        end);
          if not(e) then
          J[#J + 1] = a .. ": " .. tostring(f);
        end;
        z += 1;
        e = math.floor(z / m * 9);
          if e > g then
          g = e;
          pcall(getgenv().ChilliHubLoadStep, e);
          X = os.clock();
        end;
          if os.clock() - X > 0.05 then
          task.wait();
          X = os.clock();
        end;
      end;
      local m = game;
        local function z(g) return m:GetService(g);
      end;
      local g = z("Players");
      local X = z("ReplicatedStorage");
      local a = z("RunService");
      D[61] = a;
      local a = z("TeleportService");
      local T = z("HttpService");
      local e = g.LocalPlayer;
      D[1] = e;
      local e = X:WaitForChild("Packages"):WaitForChild("Networking");
      D[39] = e;
      local e = Vector3.new;
      D[28] = e;
      local e = CFrame.new;
      D[27] = e;
      local e = Vector3.new(0.0, 0.0, 0.0);
      D[33] = e;
      local e = D[61].Heartbeat;
      local f = getgenv and getgenv() or _G;
        if f.ChilliHubSaeCleanup then
        pcall(f.ChilliHubSaeCleanup);
      end;
        local d, p, W = true, { }, { cleanup = { }, agFlash = function()
      end
      };
      D[56] = d;
      D[20] = W;
        local function d(W, l) local G = W:Connect(l);
        p[#p + 1] = G;
        return G;
      end;
        D[23] = function() return e:Wait();
      end;
        local function W(l, G) local V = Instance.new(l);
        V.Name = T:GenerateGUID(false):gsub("-", ""):sub(1, 14);
          for l, K in next, G, nil do
            if l ~= "Parent" then
            V[l] = K;
          end;
        end;
        V.Parent = G.Parent;
        return V;
      end;
      local l = { Egg = "Client.EggState", Assets = "Data.Assets", Mut = "Shared.Modules.Mutations", Save = "Shared.Save", Cycle = "Shared.Util.AreaEggCycle", Wall = "Client.AreaEggResetWall", Plot = "Client.PlotState", Rec = "Shared.Util.EggRecords", Fuse = "Shared.Util.FuseKernel", Bases = "Data.Bases", Tread = "Data.Treadmills", Trails = "Data.Trails", Gears = "Data.Gears", Areas = "Data.Areas", Wisp = "Data.WispQuests", Cat = "Shared.Modules.ButterflyCatalog", Fmt = "Packages.FormatNumber.Simple" };
        local G = setmetatable({ }, { __index = function(V, K) local h = X;
          for w in l[K]:gmatch("[^.]+") do
          h = h and(h:FindFirstChild(w));
        end;
        local l, w = pcall(require, h);
          if l then
            if w then
            rawset(V, K, w);
            return w;
          end;
        end;
      end
      });
      D[34] = G;
        D[9] = function(l, ...) local G = D[39];
        local V = G:FindFirstChild(l);
          if not V then
          return false;
        end;
        local l = coroutine.running();
        local G = table.pack(...);
        local K, h;
        local w = false;
          local function y(i) if K then
          return;
        end;
        K = i or { false, "timeout", n = 2 };
          if i then
            if h then
            task.cancel(h);
          end;
        end;
          if w then
          task.spawn(l);
        end;
      end;
        task.spawn(function() y(table.pack(pcall(V.InvokeServer, V, table.unpack(G, 1, G.n))));
      end);
        if not K then
        h, w = task.delay(15, y), true;
        coroutine.yield();
        else
      end;
      local l, G, V = table.unpack, K, K.n;
      return l(G, 1, V);
    end;
      local function l(G, ...) local V = D[39];
      local K = V:FindFirstChild(G);
        if K then
        pcall(K.FireServer, K, ...);
      end;
    end;
      D[22] = function(G, V, ...) local K = D[34];
      local h = K[G];
        if h then
          if not(h[V]) then
          return nil;
        end;
        else
        return nil;
      end;
      local G, K, w = pcall(h[V], ...);
        if G then
        return K, w;
      end;
      return nil;
    end;
      D[8] = function() local G = D[1];
      local V, K = G.Character;
        if V then
        G = D[1];
        K = G.Character:FindFirstChildOfClass("Humanoid");
        else
        K = V;
      end;
      return K;
    end;
      D[15] = function() local G = D[1];
      local V, K = G.Character;
        if V then
        G = D[1];
        K = G.Character:FindFirstChild("HumanoidRootPart");
        else
        K = V;
      end;
      return K;
    end;
      local function G() local V = D[8];
      local K = V();
      local V, h = K ~= nil and K.Health > 0;
        if V then
        K = D[15];
        h = K() ~= nil;
        else
        h = V;
      end;
      return h;
    end;
      local function V() return workspace:GetServerTimeNow();
    end;
      D[32] = function() local K, K, K, h = D[1], D[1], pcall(D[1].GetNetworkPing, D[1]);
      return K and math.clamp(tonumber(h) or 0.2, 0, 1) or 0.2;
    end;
    local K;
    D[13] = K;
      D[26] = function(K) local h = D[15];
      local w = h();
        if w then
          if w.Anchored then
          h = D[20];
            if(h.hold or 0) == 0 then
              if not(D[13](function() local w = D[56];
              return w;
              end)) then
              return;
            end;
          end;
        end;
        else
        return;
      end;
      h = D[15];
      local w = h();
        if not w then
        return;
      end;
        pcall(function() w.CFrame = K;
        local K = D[33];
        w.AssemblyLinearVelocity = K;
        K = D[33];
        w.AssemblyAngularVelocity = K;
      end);
    end;
      D[44] = function() local K = D[8];
      local h = K();
      return math.max(h and h.WalkSpeed or 16, 16);
    end;
      D[54] = function(...) local K, h = { ... }, workspace:FindFirstChild("World") or workspace:FindFirstChild("__OBJECTS");
        for w, w in ipairs(K) do
        h = h and(h:FindFirstChild(w));
      end;
      return h;
    end;
    local K;
      D[24] = function() if not(K and K.Parent) then
      local h = D[54];
      local w = h("Areas", "SeparationLine");
      K = w and w:IsA("BasePart") and w or nil;
    end;
    local h, w = K and K.Position;
      if h then
      w = h;
      else
      local K = D[28];
      w =(K(552.2, 67.67, 0));
    end;
    return w;
  end;
    D[47] = function() local K = D[54];
    local h = K("Machines", "RiftMachine", "Rift", "Meshes/VoidPortal_Cube.003");
    local w, y = h and(h:IsA("BasePart"));
      if w then
      K = nil;
      K, y = D[28], h.CFrame:PointToWorldSpace(D[28](- 26.776, 1.75, 18.665));
      else
      y = w;
    end;
    K = nil;
      if y then
      K = y;
      else
      w = D[28];
      K =(w(528.7, 70.57, - 364.11));
    end;
    return K;
  end;
    D[16] = function(K) local h, h = D[24], K.X < D[24]().X and K.Y < 1000;
    return h;
  end;
    D[66] = function() local K = D[22];
    local h = K("Plot", "ResolvePlot");
      if type(h) == "table" then
        if h.PlotFolder then
        return h;
      end;
    end;
  end;
    local function K(h, w) pcall(firetouchinterest, h, w, 0);
    pcall(firetouchinterest, h, w, 1);
  end;
    D[29] = function() local h, h = D[1], tonumber(D[1]:GetAttribute("RagdollEndTime")) or 0;
    return h > V();
  end;
    D[75] = function(h, ...) local w = D[9];
    local y, i = w(h, ...);
    return y and i ~= false;
  end;
    local function h(w) w = math.max(math.floor(w), 0);
    return w >= 3600 and("%dh %02dm"):format(w // 3600, w % 3600 // 60) or("%dm %02ds"):format(w // 60, w % 60);
  end;
  local w, y = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Cosmic", "Secret", "Eternal", "Divine" }, { };
    for i = #w, 1, - 1 do
    y[#y + 1] = w[i];
  end;
  local i, k = { Scrambled = "Scrambled", Golden = "Golden", Rainbow = "Rainbow", Silver = "Silver", Sakura = "Bloom", GreatBloom = "Spirit Bloom", Boss = "Fractured", Enchanted = "Enchanted", Monstrous = "Parasite", Nitro = "Nitro", Spectral = "Spectral", Alien = "Abducted", Musical = "Musical", DarkMatter = "Dark Matter", Thunderous = "Thunderous", Blacklisted = "Blacklisted", Copper = "Copper", Maple = "Maple", Arctic = "Arctic", Frostbite = "Frostbite", Aurora = "Aurora" }, { "K", "M", "B", "T", "Qa", "Qi" };
    local function C(v) v = tonumber(v) or 0;
    local N = 0;
      while v >= 1000 and N < #k do
      v, N = v / 1000, N + 1;
    end;
    local q, t = N == 0 and tostring(math.floor(v));
      if q then
      t = q;
      else
      local q, Y = string.format, v < 10 and "%.2f" or v < 100 and "%.1f";
      t = q(Y or "%.0f", v);
    end;
    return t ..(k[N] or "");
  end;
    local function v(N) local q = D[34];
    local t = q.Assets;
    return t and t.Directory and t.Directory[N];
  end;
    local function N(q) local t = v(q);
    q = t and t.Rarity;
    return q and tonumber(q.RarityNumber or q.Rank) or 0;
  end;
    D[74] = function(q) local t = v(q);
    return t and t.DisplayName or tostring(q);
  end;
    local function q(t) local Y, c = { }, { };
      local function n(s) if type(s) == "string" then
        if s ~= "" then
          if s ~= "Normal" then
            if s ~= "None" then
              if not(c[s]) then
              c[s] = true;
              Y[#Y + 1] = s;
            end;
          end;
        end;
      end;
    end;
  end;
  n(t.BaseMutation);
    if type(t.Mutations) == "table" then
      for s, E in next, t.Mutations, nil do
      n(type(s) == "string" and E == true and s or E);
    end;
  end;
  return Y, c;
end;
  local function t(Y, c, n) local s = v(Y);
    if not(s) then
    return 0;
  end;
  c = tonumber(c) or 1;
  local E, o = c > 5 and(c / 5) ^ 1.2 * 19.637875755794113 or c ^ 1.85, D[34];
  local c = o.Mut;
    o, Y = pcall(function() return c.EarningsFor(n or { });
  end);
  return(tonumber(s.EarningRate) or 0) * E *(o and tonumber(Y) or 1);
end;
  local function Y(c, n) n = n or c.AssetCategory or c.Category;
  local s, E = q(c);
  local o = c.AssetScale or c.Scale;
  local Q, U = { cat = n, r = N(n), v = t(n, o, s), s = tonumber(o) or 1, m = s, ms = E }, D[74];
  Q.n = U(n);
  Q.a = c.AreaId;
  return Q;
end;
local c = { };
I:ly(c, 0, Color3.fromRGB(190, 196, 220), Color3.fromRGB(120, 230, 140), Color3.fromRGB(110, 170, 255), Color3.fromRGB(190, 130, 255), Color3.fromRGB(255, 200, 90), Color3.fromRGB(255, 120, 150), Color3.fromRGB(110, 235, 255), Color3.fromRGB(240, 240, 255), Color3.fromRGB(255, 150, 90), Color3.fromRGB(255, 230, 140));
  local function n(s) local E = v(s);
  local o = E and E.Rarity and E.Rarity.Color;
  return(typeof(o) == "Color3" and select(3, o:ToHSV()) or 0) > 0.55 and o or c[math.clamp(N(s), 1, 10)];
end;
local s = { money = "rbxassetid://119640363267627", night = "rbxassetid://123238464128459", egg = "rbxassetid://97499770821177", pet = "rbxassetid://112223455192501", scrambled = "rbxassetid://91260564167870", tread = "rbxassetid://137134884810647", essence = "rbxassetid://114750647204247", net = "rbxassetid://131116540264095", Golden = "rbxassetid://98126365702697", Purple = "rbxassetid://121235713836098", Blue = "rbxassetid://89995151383384", Green = "rbxassetid://107744695034799", star = "rbxassetid://79133579432887", timer = "rbxassetid://132534369464516", check = "rbxassetid://104873662023098", arrow = "rbxassetid://94178052551280", trap = "rbxassetid://113747761726323", pin = "rbxassetid://74684257299345", wisp = "rbxassetid://115565045229337", wisp3 = "rbxassetid://135449361680117", potion = "rbxassetid://98847011195862", luck = "rbxassetid://108988481469824", x2 = "rbxassetid://128234882192727", medal = "rbxassetid://116272961700800", trophy = "rbxassetid://119210375463488", spectral = "rbxassetid://108054256583165", fractured = "rbxassetid://74755693699202", scramble = "rbxassetid://134710848063255", nitro = "rbxassetid://134287739122547" };
  D[67] = function() local E = D[34];
  local o = E.Save;
    local E, Q = pcall(function() return o.Peek();
  end);
  return E and type(Q) == "table" and Q or nil;
end;
local E = { k = 1000, m = 1000000, b = 1000000000, t = 1000000000000, qa = 1000000000000000, qi = 1000000000000000000, sx = 1.0E21, sp = 1.0E24, oc = 1.0E27, no = 1.0E30, dc = 1.0E33 };
  local function o(Q) local U = D[1];
  local A = U:FindFirstChild("leaderstats");
  U = A and(A:FindFirstChild(Q));
  U = U and U.Value;
    if type(U) ~= "string" then
    return tonumber(U);
  end;
  Q, A = U:gsub("[^%w%.]", ""):match("^([%d%.]+)(%a*)");
  return tonumber(Q) and tonumber(Q) *(A == "" and 1 or E[A:lower()] or 0);
end;
    D[18] = function() local E, Q = pcall(function() local U = D[34];
    return U.Egg.ReadFieldEggs();
  end);
  return E and type(Q) == "table" and Q.Records or { };
end;
  local function E() local Q = D[1];
  return Q:FindFirstChildOfClass("Backpack");
end;
    local function Q() local U, A = pcall(function() local H, x = D[34], D[1];
    return H.Egg.ReadOwnerEggs(x.UserId);
  end);
  return U and type(A) == "table" and A or { };
end;
local U, A = 0, 99;
  local function H() local x = os.clock();
    if x - U < 0.2 then
    local R, M = A, x - U;
    return R - M;
  end;
  local R = V();
  U = x;
  x = D[22];
    if x("Cycle", "IsNightPhase", R) then
    A = 0;
    return 0;
    else
    local U = D[22];
      if U("Wall", "IsSealed") then
      A = 0;
      return 0;
    end;
  end;
  x = D[22];
  local U = x("Cycle", "NextResetTime", R);
  A = U and U - 10 - R or 99;
  R = A;
  return R;
end;
local U = { "None" };
  for A, A in next, i, nil do
  U[#U + 1] = A;
end;
  table.sort(U, function(A, x) return A == "None" or x ~= "None" and A < x;
end);
  local function A(x, R) if x then
    if #x == 0 then
    return nil;
  end;
  else
  return nil;
end;
local M = { };
  for O, O in ipairs(x) do
  M[R and R[O] or O] = true;
end;
return M;
end;
local x, R = { }, { None = "None" };
  for M, O in ipairs(w) do
  x[O] = M;
end;
  for M, O in next, i, nil do
  R[O] = M;
end;
  D[70] = function(M, O) if M.rar then
    if not(M.rar[O.r]) then
    return false;
  end;
end;
  if M.sp then
  local B, _, Z = M.sp, O.n;
    if _ then
    Z = _;
    else
    local _ = D[74];
    Z = _(O.cat);
  end;
    if not(B[Z]) then
    return false;
  end;
end;
  if M.no then
  local B, _, Z = M.no, O.n;
    if _ then
    Z = _;
    else
    local _ = D[74];
    Z = _(O.cat);
  end;
    if B[Z] then
    return false;
  end;
end;
local B = M.rmin and M.rmin[O.r];
  if O.v <(B or M.minV or 0) then
  return false;
  elseif M.maxV then
    if O.v >= M.maxV then
    return false;
  end;
end;
  if M.mut then
    if #O.m == 0 then
    return M.mut.None == true;
  end;
    for B, B in ipairs(O.m) do
      if M.mut[B] then
      return true;
    end;
  end;
  return false;
end;
return true;
end;
local M = j.Window({ Title = "TRINITY", Game = m.GameId ~= 0 and m.GameId or m.PlaceId, Key = Enum.KeyCode.LeftControl });
  f.ChilliHubSaeCleanup = function() D[56] = false;
  local O = D[20];
    for B, B in ipairs(O.cleanup) do
    pcall(B);
  end;
    for O, O in ipairs(p) do
    pcall(O.Disconnect, O);
  end;
  pcall(M.Destroy, M);
  f.ChilliHubSaeCleanup = nil;
end;
  S("00_core#1", function() local O, B, _ = { }, { }, { };
    for Z, P in next, i, nil do
    B[P] = Z;
  end;
    for Z, P in ipairs(w) do
    _[P] = Z;
  end;
    local function Z(P) if O[P] == nil then
    local F = X:FindFirstChild("Assets") and X.Assets:FindFirstChild("UI") and X.Assets.UI:FindFirstChild("RarityGradients");
    local b = F and(F:FindFirstChild(P));
    O[P] = b and(b:IsA("UIGradient") and b or b:FindFirstChild("RarityGradient") or b:FindFirstChildWhichIsA("UIGradient", true)) or false;
  end;
  return O[P] or nil;
end;
  function M.OptStyle(O, P) local F = tostring(O):gsub("^%d+ %- ", ""):gsub("%s*%b()$", "");
  P = tostring(P or ""):lower();
    if P:find("zone") then
    return;
    elseif P:find("area") then
    return;
    elseif P:find("spot") then
    return;
    elseif P:find("snowflake") then
    return;
  end;
    if _[F] then
    return { grad = Z(F), col = c[_[F]] };
  end;
  local c, _ = B[F];
    if c then
    F = D[22];
    _ =(F("Mut", "Get", c));
    else
    _ = c;
  end;
  O = type(_) == "table" and(_.IconAssetId and "rbxassetid://" .. tostring(_.IconAssetId) or _.EggIcon);
    if O then
    return { img = O };
  end;
end;
end);
local c = { };
  local function O(B, _) c[B] = _;
end;
  d(e, function() if next(c) then
  local B = c;
  c = { };
    for c, c in next, B, nil do
    pcall(c);
  end;
end;
end);
  D[20].press = function(c) return c.UserInputType == Enum.UserInputType.MouseButton1 or c.UserInputType == Enum.UserInputType.Touch;
end;
D[20].log = { };
  D[11] = function(c, B) local _, Z = D[20], D[20];
  _.noteAt = os.clock();
  Z.status = c;
  Z = D[20];
    if Z.lastNote ~= c then
    _ = D[20];
    _.lastNote = c;
    local P, F = D[20];
    F, P.log[#D[20].log + 1] = D[20],("%.1f %s"):format(os.clock(), tostring(c));
    F = D[20];
      if #F.log > 40 then
      table.remove(D[20].log, 1);
    end;
  end;
  Z, _ = D[20], D[20];
  Z.warned = _.warned or { };
    if B == "warn" or B == "err" then
      if not(M.open) then
      Z, _ = D[20], os.clock() -(D[20].warned[c] or - 1000000000);
        if _ > 60 then
        local B = D[20];
        B.warned[c] = os.clock();
        j.Notify("TRINITY", c);
      end;
    end;
  end;
end;
  local function c(B, _) j.Notify(B, _);
end;
      local function B(_, Z) return function(P) O(_, function() Z:Set(P);
    end);
  end;
end;
      local function _(Z, P, F) O(Z, function() for Z, b in next, F, nil do
      P:Set(Z, b);
    end;
  end);
end;
  local function Z() local P = D[20];
    if P.poke then
    local P = D[20];
    P.poke();
  end;
end;
  S("00_core#2", function() local P = { };
    pcall(function() local F = D[34];
      for b, r in next, F.Assets.Directory, nil do
      b = type(r) == "table" and r.Rarity;
      r = b and tonumber(b.RarityNumber or b.Rank);
        if r then
        P[r] = P[r] or tostring(b.DisplayName or b._id or r);
      end;
    end;
  end);
    if not(next(P)) then
      for F, b in ipairs(w) do
      P[F] = b;
    end;
  end;
  local F = D[20];
  F.AREAS = { "Forest", "Desert", "Snow", "Lake", "Jungle", "Volcano", "Prehistoric", "Stormlands", "Cosmic", "Abyss Ocean", "Cherry Blossom", "Light Dark", "Titan Temple", "Enchanted Forest", "Alien", "Tundra" };
  local b = D[20];
    b.allAreas = function(b) local r = D[20];
      for Iu, Iu in ipairs(r.AREAS) do
        if Iu ~= "Alien" then
          if Iu ~= "Stormlands" then
            if Iu ~= "Tundra" then
              if not(table.find(b, Iu)) then
              return false;
            end;
          end;
        end;
      end;
    end;
    return true;
  end;
  local b, r, Iu = D[20], D[20], D[20];
  b.RANY = { "Any" };
  r.RNUM = { };
  Iu.RIDX = { };
  F = #w + 2;
    for Lu = 1, F, 1 do
      if P[Lu] then
      Iu, b = D[20];
      b, Iu.RANY[#D[20].RANY + 1] = D[20], P[Lu];
      local b, Iu = D[20];
      Iu, b.RNUM[#D[20].RNUM + 1] = D[20], Lu .. " - " .. P[Lu];
      r = D[20];
      r.RIDX[P[Lu]] = Lu;
      Iu = D[20];
      Iu.RIDX[Lu .. " - " .. P[Lu]] = Lu;
    end;
  end;
  local P;
  local b = D[20];
    b.eggList = function() if P then
    local b = P;
    return b;
  end;
  local b, r = { }, { };
    pcall(function() local Iu = D[34];
      for Lu, uu in next, Iu.Assets.Directory, nil do
      local Iu = type(uu) == "table" and uu.Rarity;
      local ju = Iu and tonumber(Iu.RarityNumber or Iu.Rank);
        if ju then
        b[#b + 1] = { n = tostring(uu.DisplayName or Lu), r = ju, rn = tostring(Iu.DisplayName or Iu._id or ju), c = tostring(Lu) };
      end;
    end;
  end);
    table.sort(b, function(Iu, Lu) return Iu.r > Lu.r or Iu.r == Lu.r and Iu.n < Lu.n;
  end);
  P = { };
    for Iu, Lu in ipairs(b) do
    Iu = Lu.n .. " [" .. Lu.rn .. "]";
    Iu = if r[Iu] then
    Iu .. " (" .. Lu.c .. ")"
    else
    Iu;
    r[Iu] = true;
    Lu = P;
    Lu[#Lu + 1] = Iu;
  end;
  r = P;
  return r;
end;
F = D[20];
  F.nostat = { Set = function()
  end, Icon = function()
end
};
local P = D[20];
  P.minRar = function(P) local F = D[20];
  local b = F.RIDX[tostring(P)];
    if not(b) then
    return nil;
  end;
  F = { };
    for P = b, 12, 1 do
    F[P] = true;
  end;
  return F;
end;
local P = D[20];
  P.maxRar = function(P) local F = D[20];
  local b = F.RIDX[tostring(P)];
    if not(b) then
    return nil;
  end;
  F = { };
    for P = 1, b, 1 do
    F[P] = true;
  end;
  return F;
end;
local P = D[20];
  P.names = function(P) local F;
    for b, b in ipairs(type(P) == "table" and P or { }) do
    F = F or { };
    F[tostring(b):gsub(" %(.-%)$", ""):gsub(" %[[^%]]*%]$", "")] = true;
  end;
  return F;
end;
end);
local P = { };
D[25] = P;
  local function P(F, b, r, Iu, Lu, uu, ju) local Du = D[25];
  Du[r] = Iu or false;
    local function Du(mu) local zu = D[25];
    zu[r] = mu;
      if Lu then
      Lu(mu);
    end;
    Z();
  end;
  return F:Toggle(b, Iu, Du, uu, ju);
end;
  local function F(b, r, Iu, Lu, uu, ju, Du, mu, zu) local gu = D[25];
  gu[Iu] = uu;
    local function gu(Xu) local Ju = D[25];
    Ju[Iu] = Xu;
      if ju then
      ju(Xu);
    end;
    Z();
  end;
  return b:Dropdown(r, Lu, uu, gu, Du, mu, zu);
end;
    local function b(r, Iu, Lu) local function uu(ju, Du) if not(ju) then
    return nil;
  end;
  local mu, zu = pcall(ju, Du);
  return mu and zu or nil;
end;
  return r, function(r) if r then
    local ju, Du = setmetatable, { __index = function(mu, mu) return uu(Iu, mu);
  end
  };
  r.Icons = ju({ }, Du);
    if Lu then
      ju, Du = setmetatable, { __index = function(Iu, Iu) return uu(Lu, Iu);
    end
    };
    r.Notes = ju({ }, Du);
  end;
end;
return r;
end;
end;
  local function r(Iu, Lu, uu, ju, Du, mu, zu, gu, Xu, Ju, Su) local au = D[25];
  au[uu] = zu == "log" and j.s2v(mu) or mu;
    local function au(Tu) local eu = D[25];
    eu[uu] = Tu;
      if Xu then
      Xu(Tu);
    end;
  end;
  return Iu:Slider(Lu, ju, Du, mu, au, zu, gu, Ju, Su);
end;
local Iu, Lu = { };
D[4] = Lu;
  local function Lu(uu) uu.at, uu.tok, uu.i = uu.at or 0, 0, #Iu + 1;
  Iu[uu.i] = uu;
  return uu;
end;
    D[20].poke = function() for uu, uu in ipairs(Iu) do
      if uu.info then
        if not(uu.busy) then
        uu.at = 0;
      end;
    end;
  end;
end;
  local function uu(ju) ju.tok = ju.tok + 1;
  ju.at = 0;
end;
local ju = os.clock();
  d(D[1].CharacterAdded, function() ju = os.clock();
end);
local Du, mu = { on = false }, { stolen = 0, last = "-", placed = 0, hatched = 0 };
D[46] = mu;
  D[21] = function(mu) local zu, gu = Du.on;
    if zu then
    local Xu, Ju = mu == nil;
      if Xu then
      local Su = D[20];
      Ju = not Su.rag;
      else
      Ju = Xu;
    end;
    gu = Ju or Du.uid == mu;
    else
    gu = zu;
  end;
  return gu;
end;
  task.spawn(function() local mu = D[34];
  local zu = mu.Egg;
    if zu then
      if zu.CarryChanged then
        d(zu.CarryChanged, function(mu) if type(mu) == "table" then
        Du.on = mu.IsCarrying == true;
        Du.uid = mu.Uid;
      end;
    end);
  end;
end;
end);
  D[53] = function(Du, mu, zu) local gu = D[20];
    if gu.ready then
    local Xu = D[20];
    Xu.ready(mu);
  end;
    if zu then
    else
    gu = D[44];
    zu = gu() * 0.92;
  end;
  gu = D[15];
  local Xu, Ju = gu(), D[20];
    if Ju.hideTread then
      if Xu then
      gu = D[47];
        if(Du - gu()).Magnitude < 30 then
        local Su = D[20];
        Su.hideTread((Du - Xu.Position).Magnitude / zu + 2);
      end;
    end;
  end;
  Ju, Xu = os.clock, 1 / 0;
  local Su, au, Tu = Ju(), false, 0.016666666666666666;
    while mu() do
    gu = D[15];
    Ju = gu();
      if not Ju then
      return false;
    end;
      if Ju.Anchored then
        if not(D[13](mu)) then
        return false;
      end;
    end;
    local mu = Du - Ju.Position;
      if mu.Magnitude < 3 then
      local gu, eu = D[26], D[27];
      gu(eu(Du) * Ju.CFrame.Rotation);
      return true;
    end;
      if mu.Magnitude < Xu - 3 then
      Xu, Su = mu.Magnitude, os.clock();
      else
      local Du, gu = os.clock() - Su > 4;
        if Du then
        local Xu = D[20];
        gu = Xu.respawn;
        else
        gu = Du;
      end;
        if gu then
        local gu, gu = D[20], os.clock() -(D[20].respawnAt or - 99);
          if gu < 10 then
          return false;
        end;
        gu = D[11];
        gu("Stuck in place, resetting the character");
        gu = D[20];
        gu.respawn();
        return false;
        elseif os.clock() - Su > 1 then
          if au then
          else
          Du = D[9];
          Du("RF/Treadmill/AskDoff");
          local Du, gu, Xu = D[26], D[27], D[47];
          Du(gu(Xu() + D[28](0, 3, 0)));
          au = true;
        end;
        else
      end;
    end;
    local Du, gu = D[26], D[27];
    Du(gu(Ju.Position + mu.Unit * math.min(zu * Tu, mu.Magnitude)) * Ju.CFrame.Rotation);
    mu = nil;
    mu, Tu = D[23], math.clamp(D[23](), 0.004166666666666667, 0.05);
  end;
  return false;
end;
    D[13] = function(Du) for mu = 1, 4, 1 do
    mu = D[15];
    local zu = mu();
      if not zu then
      return false;
    end;
      if not(zu.Anchored) then
      mu = D[20];
        if not(mu.onAdmin) then
        return true;
      end;
    end;
    mu = D[20];
    local gu, Xu = mu.onAdmin, D[9];
    local Ju, Su, au = Xu("RF/Treadmill/AskDoff");
    mu = D[20];
    mu.onAdmin = false;
      if gu and not zu.Anchored then
      mu = os.clock() + 0.4;
        while os.clock() < mu and(Du()) do
        Xu = D[23];
        Xu();
      end;
      return Du();
    end;
      if Ju then
        if Su == false then
          if not(tostring(au):lower():find("wait")) then
            pcall(function() zu.Anchored = false;
          end);
        end;
      end;
    end;
    Xu, Su = D[32], os.clock() + 0.6 + D[32]() * 2;
      while zu.Parent and zu.Anchored and os.clock() < Su and(Du()) do
      mu = D[23];
      mu();
    end;
      if not(Du()) then
      return false;
    end;
  end;
  Du = D[15];
  local mu = Du();
  return mu ~= nil and not mu.Anchored;
end;
  D[14] = function(Du, mu) local zu = D[20];
    if zu.inFuse then
    local gu = D[20];
      if gu.inFuse() then
      local gu = D[20];
        if not(gu.leaveFuse()) then
        return false;
      end;
    end;
  end;
  zu = D[1];
  local gu = zu:GetAttribute("InEnchantedTree");
  zu = nil;
    if gu then
    local Xu = D[20];
    zu = Xu.leaveTree;
    else
    zu = gu;
  end;
    if zu then
    gu = D[11];
    gu("Leaving the Enchanted Tree");
    local Xu = D[20];
    Xu.leaveTree();
    Xu = os.clock() + 3;
      while true do
      local Ju, Su = os.clock() < Xu and Du();
        if Ju then
        local Xu = D[1];
        Su =(Xu:GetAttribute("InEnchantedTree"));
        else
        Su = Ju;
      end;
        if not Su then
        break;
      end;
      Ju = D[23];
      Ju();
    end;
  end;
  zu = D[15];
  local Xu, Ju = zu(), D[47];
  zu = Ju();
    if not(Xu) then
    return false;
  end;
  Ju = D[20];
    if Ju.hideTread then
      if not(mu) then
      gu = D[16];
        if gu(Xu.Position) then
        local Su = D[20];
        Su.hideTread(3);
      end;
    end;
  end;
  gu, Ju = not mu;
    if mu then
    Ju = gu;
    else
    local Su = D[16];
    Ju = Su(Xu.Position);
  end;
    if Ju and(Xu.Position - zu).Magnitude > 69 then
    gu = D[11];
    gu("Moving to the safe zone");
    local gu, Ju = D[53], D[28];
      if not(gu(zu + Ju(0, 3, 0), Du, 250)) then
      return false;
    end;
    gu = os.clock() + 0.25;
      while os.clock() < gu and(Du()) do
      mu = D[15];
      Xu = mu();
        if Xu then
        Ju = D[33];
        Xu.AssemblyLinearVelocity = Ju;
      end;
      local Du = D[23];
      Du();
    end;
  end;
  return true;
end;
  local function Du(mu, zu) if not(D[13](zu)) then
  return false;
end;
local gu = D[15];
local Xu = gu();
  if not(Xu) then
  return false;
end;
gu = D[16];
  if gu(Xu.Position) then
  local Ju = D[16];
    if not(Ju(mu)) then
    local Ju = D[14];
      if not(Ju(zu)) then
      return false;
    end;
  end;
  else
    if Xu.Position.Y > 1000 then
    local Ju = D[14];
      if not(Ju(zu)) then
      return false;
    end;
    else
    local Ju = D[1];
      if Ju:GetAttribute("InEnchantedTree") then
      local Ju = D[14];
        if not(Ju(zu)) then
        return false;
      end;
    end;
  end;
  local Ju = D[15];
  Xu = Ju();
    if Xu then
    Ju = D[16];
      if not(Ju(Xu.Position)) then
      local Ju = D[16];
        if Ju(mu) then
        local Ju = D[47];
        local Su, Su = D[28], Ju() + D[28](0, 3, 0);
          if(Xu.Position - Su).Magnitude > 1500 then
            if H() > 0 then
            Ju = D[21];
              if not(Ju()) then
              local Xu = D[20];
                if Xu.ragTo then
                local Xu = D[20];
                Xu.ragTo(Su, zu);
              end;
            end;
          end;
        end;
        Ju = D[53];
          if not(Ju(Su, zu, 400)) then
          return false;
        end;
      end;
    end;
  end;
end;
gu = D[53];
return gu(mu, zu);
end;
  local function mu() local zu, gu = V(), D[22];
    if gu("Cycle", "IsNightPhase", zu) then
    local Xu = D[22];
    local Ju, Su = Xu("Cycle", "NextResetTime", zu), D[20];
    local au, Tu = Ju and Ju + 5;
      if au then
      Tu = au;
      else
      Xu = D[20];
      Tu = Xu.fieldAt;
    end;
    Su.fieldAt = Tu;
  end;
  gu = D[22];
    if gu("Wall", "IsSealed") then
    local Xu = D[20];
    return math.max((Xu.fieldAt or zu) - zu, 0.3);
  end;
  gu = D[20];
  local Xu =(gu.fieldAt or 0) - zu;
  return Xu > 0 and Xu or 0;
end;
  local function zu() local gu = workspace:GetAttribute("AdminBoost_Treadmill");
    if type(gu) == "number" then
      if gu > 1 then
      return true;
    end;
  end;
  gu = D[1];
  local Xu = gu:FindFirstChild("PlayerGui");
  gu = Xu and(Xu:FindFirstChild("BottomUI"));
  gu = gu and(gu:FindFirstChild("BottomFrame"));
  gu = gu and(gu:FindFirstChild("Holder"));
  gu = gu and(gu:FindFirstChild("List"));
  gu = gu and(gu:FindFirstChild("AdminTreadmill"));
  return gu ~= nil and gu:IsA("GuiObject") and gu.Visible;
end;
  D[17] = function(gu, Xu, Ju) local Su, au = false;
    while gu() do
    local Tu = mu();
      if Tu <= 0 then
        if Su then
        local mu = os.clock() +(Ju or 5);
          while os.clock() < mu do
            if not(gu()) then
            return false;
          end;
          local mu = D[23];
          mu();
        end;
      end;
      return true;
    end;
    Su = true;
    local mu = D[15];
    local gu = mu();
      if gu then
      au = au or gu.Position;
        if(gu.Position - au).Magnitude > 4 then
        local Ju, Su = D[26], D[27];
        Ju(Su(au));
        else
        mu = D[33];
        gu.AssemblyLinearVelocity = mu;
      end;
      else
    end;
    mu = D[11];
    mu((Xu or "Waiting") .. " - field opens in " .. math.ceil(Tu) .. "s");
    gu = D[23];
    gu();
  end;
  return false;
end;
  local function mu(gu) local Xu = D[54];
  local Ju = Xu("Areas", "GuardAreas", tostring(gu), "Guard");
  gu = Ju and(Ju:FindFirstChild("HumanoidRootPart", true));
  return gu and gu:IsA("BasePart") and gu or nil;
end;
  local function gu(Xu, Ju) local Su = D[1];
  local au, Tu, eu = "FirstAreaEgg_" .. Su.UserId, pairs, D[18];
  Su = I[118](eu());
  local fu, du;
    for pu, Wu in Tu(I:Vy(Su)) do
    eu = type(Wu) == "table" and(Wu.Uid or pu);
    pu = type(eu) == "string" and not Ju[eu] and typeof(Wu.BottomCFrame) == "CFrame" and(Wu.State == nil or Wu.State == "Slot" or Wu.State == "Dropped");
      if pu then
      local Ju = eu:sub(1, #au) == au;
      local Su = if eu:sub(1, 13) == "FirstAreaEgg_" then
      Ju and eu:match("_([%w ]+:Slot_%d+)$")
      else
        if type(Wu.AreaId) == "string" then
          if type(Wu.NestId) == "string" then
          Wu.AreaId .. ":" .. Wu.NestId
          else
          nil
          else
          nil;
          local au = Ju and Su and Su:match("^([%w ]+):Slot_%d+$");
          local Tu = Su and(mu(Wu.AreaId) or au and mu(au) or Ju and(mu("Forest")));
            if Tu then
            Ju, au = Wu.BottomCFrame.Position, D[28];
            local mu = au(Ju.X - Xu.X, 0, Ju.Z - Xu.Z).Magnitude;
            if mu <= 600 and(if fu then
            mu < fu
            else
              not fu) then
              fu, du = mu, { uid = eu, slot = Su, guard = Tu, at = Ju };
              else
            end;
            else
          end;
          else
        end;
      end;
      return du;
    end;
      local function mu(Xu, Ju) local Su = D[39];
      local au, Tu = Su:FindFirstChild("RE/GuardPatrol/ForestStrike"), D[15];
      Su = Tu();
        if au then
          if Su then
          Tu = D[34];
            if Tu.Egg then
            local eu = D[21];
              if eu() then
              return false;
              else
              local eu = D[29];
                if eu() then
                return false;
              end;
            end;
            else
            return false;
          end;
          else
          return false;
        end;
        else
        return false;
      end;
        local eu = type(Xu) == "function" and Xu or function() return Xu;
      end;
        if not(D[13](Ju)) then
        return false;
      end;
      local Xu, fu = { }, D[20];
      fu.rag = true;
      Tu = nil;
        for du = 1, 3, 1 do
        du = D[15];
        fu = gu((du() or Su).Position, Xu);
          if fu then
            if not(Ju()) then
            break;
          end;
          else
          break;
        end;
        du = 0;
          while true do
          local gu = D[21];
          local pu = gu(fu.uid);
          if not((if pu then
          not pu
          else
            du < 2.5) and Ju()) then
            break;
          end;
          gu = D[15];
          pu = gu();
          gu = nil;
            if pu then
            local Wu = pu.Anchored;
              if Wu then
              gu = Wu;
              else
              local Wu = D[20];
              gu = Wu.onAdmin;
            end;
            else
            gu = pu;
          end;
            if gu then
              if not(D[13](Ju)) then
              pu = D[20];
              pu.rag = false;
              return false;
            end;
          end;
          gu, pu = D[26], D[27];
          gu(pu(fu.at + D[28](0, 3, 0)));
          local pu, pu, pu, Wu = D[34], pcall(D[34].Egg.CarryFieldEgg, fu.uid, fu.slot);
            if pu ~= true then
              if type(Wu) == "string" then
                if Wu:lower():find("full") then
                gu = D[20];
                gu.rag = false;
                return false;
              end;
            end;
          end;
            if pu ~= true then
              if type(Wu) == "string" then
                if du > 0.4 then
                  if not(Wu:lower():find("closer")) then
                  break;
                end;
              end;
            end;
          end;
          gu = D[23];
          du += gu();
        end;
        du = D[21];
          if du(fu.uid) then
          Tu = fu;
          break;
        end;
        Xu[fu.uid] = true;
      end;
        if not Tu then
        fu = D[20];
        fu.rag = false;
        return false;
      end;
      local gu, fu = false, D[1];
        local du, pu, Wu, lu = fu:GetAttributeChangedSignal("RagdollEndTime"):Connect(function() if gu then
        return;
        else
        local Gu = D[29];
          if not(Gu()) then
          return;
        end;
      end;
      local Gu = eu();
        if Gu then
        gu = true;
        local Vu, Ku = D[26], D[27];
        Vu(Ku(Gu));
      end;
    end), pcall, au.FireServer, { EggUid = Tu.uid };
    lu.GuardCFrame = Tu.guard.CFrame;
    pu(Wu, au, lu);
    lu = 0;
      while true do
      Su = not gu and lu < 3;
        if not(Su and Ju()) then
        break;
      end;
      Wu = D[23];
      lu += Wu();
    end;
    du:Disconnect();
    fu = D[21];
      if fu(Tu.uid) then
      au = D[22];
      au("Egg", "DropFieldEgg", "PlayerRequest");
    end;
    Su = D[20];
    Su.rag = false;
      if gu then
      Wu = D[20];
        if Wu.burst then
        Tu = D[20];
        Tu.burst();
      end;
        task.spawn(function() local Su = D[8];
        local au, Tu, fu = Su(), os.clock() + 1.5, {[Enum.HumanoidStateType.Freefall] = true,[Enum.HumanoidStateType.Physics] = true,[Enum.HumanoidStateType.Ragdoll] = true,[Enum.HumanoidStateType.FallingDown] = true,[Enum.HumanoidStateType.None] = true };
          while au and au.Parent and os.clock() < Tu do
            if fu[au:GetState()] then
            pcall(au.ChangeState, au, Enum.HumanoidStateType.GettingUp);
          end;
            if au.PlatformStand then
              if not D[4] then
              au.PlatformStand = false;
            end;
          end;
          Su = D[23];
          Su();
        end;
      end);
    end;
    lu, Xu = eu(), D[15];
    Ju = Xu();
    pu = gu and lu ~= nil and Ju ~= nil and(Ju.Position - lu).Magnitude <= 30;
    return pu;
  end;
  D[20].ragTo = mu;
    local function gu(Xu, Ju, Su, au, Tu) local eu = D[20];
      if eu.ready then
      local fu = D[20];
      fu.ready(Ju);
    end;
    local fu, du, pu = os.clock() +(au or 30), os.clock, 1 / 0;
    au, eu = du(), 1;
      while Ju() and os.clock() < fu do
      du = D[15];
      local fu = du();
        if not(fu) then
        return false;
      end;
        if fu.Anchored then
          if not(D[13](Ju)) then
          return false;
        end;
      end;
      local Wu = D[28];
      local lu = Wu(Xu.X - fu.Position.X, 0, Xu.Z - fu.Position.Z);
        if lu.Magnitude <=(Su or 6) then
        Wu = D[33];
        fu.AssemblyLinearVelocity = Wu;
        return true;
      end;
        if fu.Anchored then
        D[13](Ju);
      end;
        if lu.Magnitude < pu - 5 then
        pu, au = lu.Magnitude, os.clock();
        else
      end;
      Wu = lu.Unit;
        if os.clock() - au > 2 then
        local Ju = D[8];
        local Su = Ju();
          if Su then
          Su.Jump = true;
        end;
        Ju = D[28];
        Wu =(Wu + Ju(- Wu.Z, 0, Wu.X) * eu).Unit;
          if os.clock() - au > 3.5 then
          au, eu =(os.clock()), - eu;
          else
        end;
        else
      end;
      local Ju, Su;
      Ju, Su, fu.AssemblyLinearVelocity = D[44], D[28], Wu * math.min(D[44]() *(Tu or 0.95), lu.Magnitude / 0.05) + D[28](0, fu.AssemblyLinearVelocity.Y, 0);
      Su = D[23];
      Su();
    end;
    du = D[15];
    Xu = du();
      if Xu then
      Tu = D[33];
      Xu.AssemblyLinearVelocity = Tu;
    end;
    return false;
  end;
  local Xu = { };
    local function Ju(Su, au, Tu) if Xu[Su] then
    Xu[Su]:Disconnect();
    Xu[Su] = nil;
  end;
    if au then
    Xu[Su] = d(au, Tu);
  end;
end;
local Xu, Su, au = { }, { }, { { "Farm", nil, { "+Auto Steal", "Auto Progression", "Auto Mutation", "Auto Place Egg", "Auto Treadmill", "Auto Hatch & Equip", "Keep Eggs", "Auto Sell", "Auto Fuse Machine", "Auto Favorite", "Priority Rotation", "Priority" } }, { "Event", nil, { "Tundra", "Alien Biome", "Shooting Star", "Skyfall", "Black Market", "Butterfly Bloom" } }, { "Admin Abuse", "Right", { "Capture The Egg", "Admin Treadmill", "Instant Steal V3", "Frozen Crossing", "Minigame Eggs", "Cursed Island Wars" } }, { "Player", nil, { "ESP", "+Movement", "+Character", "+Combat" } }, { "Predictor", nil, { "Discord Webhook", "+Egg Predictor", "Fuse Predictor" } }, { "Server", nil, { "+Server" } }, { "Misc", nil, { "+Performance", "+Utility" } }, { "Auto Hop", nil, { "+Egg Finder" } }, { "Discord", "Right", { "+Community" } }, { "Venyx", "Right", { "+Venyx" } } };
  for Tu, eu in ipairs(au) do
  x = M:Tab(eu[1], eu[2]);
  Su[eu[1]] = x;
    for au, au in ipairs(eu[3]) do
    Tu = au:sub(1, 1) == "+";
    au = Tu and au:sub(2) or au;
    Xu[au] = x:Section(au, Tu);
  end;
end;
  local function au(Tu) return M.open and M.Cur == Su[Tu];
end;
  S("02_admin#1", function() local Tu = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold);
  local eu, fu, du, pu, Wu, lu, Gu, Vu, Ku, hu = Font.new("rbxassetid://12187365977", Enum.FontWeight.Bold), 0.7, 2.1, 5.6, 0.95, 0.0909, 1.35, "#9AA3B5", "rbxassetid://116524274262912", 3.3;
  local wu, yu = { live = { "LIVE", "#4DFF7A" }, active = { "ACTIVE", "#4DFF7A" }, wait = { "WAITING", "#FFC24D" }, off = { "OFF", Vu } }, { Treadmill = "rbxassetid://84421204509494",["Sci-FiTreadmill"] = "rbxassetid://81563639782445", FlameTreadmill = "rbxassetid://103122274001487", CelebrityTreadmill = "rbxassetid://75188836342954", GoldenTreadmill = "rbxassetid://99555941892079",["The FreezeTreadmill"] = "rbxassetid://97611802500180",["Lucky BlockTreadmill"] = "rbxassetid://85546442623094", HackerTreadmill = "rbxassetid://114661675379027", DemonicTreadmill = "rbxassetid://99849961715962", AngelicTreadmill = "rbxassetid://104277706019985", AstralTreadmill = "rbxassetid://118444572497588" };
    local function iu(ku) return workspace:GetAttribute(ku);
  end;
    local function ku(Cu) local vu = game;
      if not(Cu:IsDescendantOf(vu)) then
      return false;
    end;
      while Cu do
        if Cu:IsA("GuiObject") then
          if not(Cu.Visible) then
          return false;
        end;
      end;
        if Cu:IsA("LayerCollector") then
        return Cu.Enabled;
      end;
      Cu = Cu.Parent;
    end;
    return false;
  end;
    local function Cu(vu) local Nu = vu.Set;
      vu.Set = function(qu) local tu;
        for Yu, cu in next, qu, nil do
          if vu.Spec[Yu] ~= cu then
          tu = tu or { };
          tu[Yu] = cu;
          else
        end;
      end;
        if tu then
        Nu(tu);
      end;
    end;
    return vu;
  end;
    local function vu(Nu) return(tostring(Nu):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"));
  end;
    local function Nu(qu, tu) local Yu, cu, nu, su, Eu, ou, Qu, Uu, Au, Hu, xu, Ru, Mu, Ou, Bu;
      local function _u() local Zu, Pu = math.max(1, Hu - hu - 0.5), Mu and Ou;
      local Fu = Pu and math.max(1, Zu - Gu - 0.3) or Zu;
      su.Set({ Visible = Mu });
      local bu, ru = Eu.Set, { Visible = Mu };
      ru.Width = math.max(1, Zu - pu - 0.3);
      bu(ru);
      ru, bu = ou.Set, { Visible = Mu };
      bu.X = hu + Zu - pu;
      ru(bu);
      Uu.Set({ Visible = Mu, Width = Fu });
      ru = nil;
        if Pu then
        local bu, Im, Lm, um = math.min, Uu.Get().TextBounds.X, math.max, xu;
        ru = hu + bu(Fu, Im / Lm(um / math.max(Hu, 1), 1)) + 0.25;
        else
        ru = hu;
      end;
      Au.Set({ Visible = Pu, X = ru });
      Zu = 0.2 +(Mu and 2.6 or 0) + 0.15;
      cu.Set({ Width = Hu, Height = Zu });
      nu.Set({ Height = Zu });
        if Zu ~= Ru then
        Ru = Zu;
        Yu:SetContentLines(Zu);
      end;
    end;
      local function Ru() local Zu, Pu, Fu, bu, ru, Im = tu();
      local tu, Lm = wu[Fu], Im ~= nil;
      nu.Set({ Background = tu[2] });
      su.Set({ Image = bu, StrokeColor = tu[2] });
      Fu, bu = Eu.Set, { };
      bu.Text = "<b>" .. vu(Zu) .. "</b>";
      Fu(bu);
      ou.Set({ StrokeColor = tu[2] });
      bu, Zu = Qu.Set, { Text = vu(ru or tu[1]) };
      Zu.Color = Color3.fromHex(tu[2]);
      bu(Zu);
      bu, Fu = Uu.Set, { };
      Fu.Text = "<font color=\"" .. Vu .. "\">" .. vu(Pu) .. "</font>";
      bu(Fu);
        if Lm then
        Au.Set({ Image = Im });
      end;
        if Ou ~= Lm then
        Ou, Mu, Bu = Lm, true, true;
        elseif Lm then
        Ou, Mu, Bu = Lm, true, true;
        elseif not(Mu) then
        Ou, Mu, Bu = Lm, true, true;
      end;
    end;
      qu:Surface({ Name = "Status", ShowTitle = false, Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 2, MaxLines = 24, BackgroundTransparency = 0.5, TextColor = Color3.new(1, 1, 1), TextStrokeTransparency = 0.7 }, Build = function(wu) Yu = wu;
      cu = Cu(wu:Frame({ Width = 1, Height = 2, Corner = 0.35 }));
      nu = Cu(wu:Frame({ Parent = cu, Width = 0.22, Height = 2, Corner = 0.11, Background = Vu }));
      su = Cu(wu:Image({ Parent = cu, X = fu, Y = 0.45, Width = du, Height = du, Corner = 0.35, BackgroundTransparency = 0.45, StrokeThickness = lu, Visible = false }));
      Eu = Cu(wu:Text({ Parent = cu, X = hu, Y = 0.5, Height = 1.1, Scale = 1.05, Wrap = false, Font = Tu, TextStrokeTransparency = 1, Visible = false }));
      ou = Cu(wu:Frame({ Parent = cu, Y = 0.55, Width = pu, Height = Wu, Corner = 0.3, BackgroundTransparency = 0.35, StrokeThickness = lu, Visible = false }));
      Qu = Cu(wu:Text({ Parent = ou, Width = pu, Height = Wu, Scale = 0.78, Wrap = false, Align = "Center", VAlign = "center", Font = eu, TextStrokeTransparency = 1 }));
      Uu = Cu(wu:Text({ Parent = cu, X = hu, Y = 1.5999999999999999, Height = 1, Scale = 0.92, Wrap = false, Visible = false }));
      Au = Cu(wu:Image({ Parent = cu, Y = 1.5999999999999999 +(1 - Gu) / 2, Width = Gu, Height = Gu, Corner = 0.25, Visible = false }));
      Eu.Get().TextTruncate = Enum.TextTruncate.AtEnd;
      Uu.Get().TextTruncate = Enum.TextTruncate.AtEnd;
        wu:OnResize(function(Tu, eu, fu) if eu ~= xu then
        Tu = nil;
        Tu, xu = eu / math.max(fu, 1), eu;
        Hu, Bu = Tu, true;
      end;
    end);
  end
  });
  local Tu = 1;
    d(e, function(eu) if Yu then
      if not(ku(Yu:Root())) then
      return;
    end;
    else
    return;
  end;
  Tu += eu;
    if Tu >= 0.5 then
    Tu = 0;
    pcall(Ru);
  end;
    if Bu then
    Bu = false;
    pcall(_u);
  end;
end);
end;
  local function Tu() local eu = iu("AdminBoost_Treadmill");
  return type(eu) == "number" and eu > 1 and "x" .. eu or nil;
end;
  Nu(Xu["Capture The Egg"], function() local eu = D[25];
  local fu, du = eu.capture;
    if fu then
    eu = D[20];
    du = eu.capSt or "Waiting for Capture The Egg";
    else
    du = fu;
  end;
  fu = du or "Off";
  return "Capture The Egg", fu == "Off" and "Turn on Capture The Egg below to join the event" or fu,(iu("Event_CaptureTheEgg") or iu("Event_CaptureTheEggGameplay")) and "live" or fu == "Off" and "off" or "wait", Ku;
end);
  Nu(Xu["Admin Treadmill"], function() local eu, fu, du, pu, Wu = Tu(), workspace:FindFirstChild("AdminTreadmill"), D[25];
    if du.adminTread then
    if if eu then
    not eu
    else
      not fu then
      pu, Wu = "Waiting for the Admin Treadmill", "wait";
      else
      local lu = D[20];
        if lu.onAdmin then
        pu, Wu = "Running on the Admin Treadmill " ..(eu or "on"), "active";
        else
        pu, Wu = "Going to the Admin Treadmill " ..(eu or "on"), "live";
      end;
    end;
    else
    pu, Wu = "Turn on Use Admin Treadmill below", "off";
  end;
  du = yu.AngelicTreadmill;
    for eu, eu in ipairs(fu and fu:GetChildren() or { }) do
      if yu[eu.Name] then
      du = yu[eu.Name];
      break;
    end;
  end;
  return "Admin Treadmill", pu, Wu, du;
end);
  Nu(Xu["Instant Steal V3"], function() local eu, fu = Tu(), D[25];
  local Tu = fu.adminSteal;
  local du, pu =(if Tu then
  not Tu
  else
  "Toggle is off") or(if eu then
  not eu
  else
  "Needs Admin Treadmill to work");
    if du then
    pu = du;
    else
    Tu = D[25];
    fu = Tu.steal;
    pu = if fu then
    not fu
    else
    "Turn on Auto Steal in the Farm tab";
  end;
  fu, du = pu or "Ready, waiting for an egg, " .. eu, D[25];
    if du.adminSteal then
      if eu ~= nil then
      Tu = D[25];
        if Tu.steal == true then
        return "Instant Steal V3", fu, "active", s.tread, utf8.char(128994) .. " ACTIVE";
      end;
    end;
  end;
  Tu = D[25];
  return "Instant Steal V3", fu, "off", s.tread, utf8.char(128308) .. " INACTIVE", Tu.adminSteal and not eu and s.tread or nil;
end);
  Nu(Xu["Minigame Eggs"], function() local Tu, eu = iu("Event_RedLightGreenLight") == true and "Red Light Green Light" or iu("Event_TrexRun") == true and "T-Rex Run", D[20];
  local fu, du, pu = eu.mgSt or "Off", Tu or "Minigame Egg", D[25];
  local eu, Wu = pu.minigame and fu or "Turn on Auto Steal Minigame Egg below", D[25];
  pu = Wu.minigame;
  return du, eu,(if pu then
  not pu
  else
  "off") or(fu == "Carrying the egg home" or fu:find("^Going for")) and "active" or Tu and "live" or "wait", Ku;
end);
end);
local Tu, eu = { links = { }, rig = 0, body = 0, at = 0 }, { };
D[3] = Tu;
D[5] = eu;
D[5][Enum.HumanoidStateType.Running] = true;
D[5][Enum.HumanoidStateType.RunningNoPhysics] = true;
D[5][Enum.HumanoidStateType.Landed] = true;
local Tu = { };
I:ly(Tu, 0, Enum.HumanoidStateType.FallingDown, Enum.HumanoidStateType.Ragdoll, Enum.HumanoidStateType.Physics);
  D[6] = function(eu) workspace.CurrentCamera.CameraSubject = eu;
    pcall(function() local fu;
    fu, require(D[1].PlayerScripts.PlayerModule):GetControls().humanoid = D[1], eu;
  end);
  local eu = D[1];
  local fu, du = eu.Character;
    if fu then
    eu = D[1];
    du = eu.Character:FindFirstChild("Animate");
    else
    du = fu;
  end;
    if du then
      task.spawn(function() du.Enabled = false;
      task.wait();
      du.Enabled = true;
    end);
  end;
end;
  D[7] = function() local eu = D[3];
    for fu, fu in ipairs(eu.links) do
    fu:Disconnect();
  end;
  table.clear(D[3].links);
  local eu, fu = D[3], D[3];
  eu.o = nil;
  fu.c = nil;
end;
  D[2] = function() local eu = D[3];
  local fu, du = eu.c ~= nil;
    if fu then
    local eu, pu = D[3];
    pu, du = D[1], eu.c.Parent == D[1].Character;
    else
    du = fu;
  end;
  return du;
end;
  local function eu() local fu = D[3];
  local du, pu = fu.o, D[3];
  local Wu, lu = pu.c, D[1];
  fu, pu = lu.Character, D[7];
  pu();
    if du then
      if Wu then
        if fu then
          if Wu.Parent == fu then
          du.Parent = fu;
          lu = D[6];
          lu(du);
          Wu:Destroy();
        end;
      end;
    end;
  end;
end;
local fu = I:Jy(1, 2, {[1] = D,[2] = D,[3] = D,[4] = D,[5] = D,[6] = D,[7] = D }, L, u, nil);
  local function du(pu) local Wu = ipairs;
    for lu, Gu in Wu(Tu) do
    local Tu, Vu, Ku = pcall, pu.SetStateEnabled, D[25];
    local hu, wu = Ku.god;
      if hu then
      wu = hu;
      else
      lu = D[20];
      wu = lu.godHunt;
    end;
    Tu(Vu, pu, Gu, not wu);
  end;
  Wu = D[25];
    if Wu.god then
      if pu.Health > 0 then
        if pu.Health < pu.MaxHealth then
        pu.Health = pu.MaxHealth;
      end;
    end;
  end;
end;
  S("05_swap#1", function() local Tu, pu = false, false;
    local function Wu(lu) Tu = false;
      if not(lu) then
      return;
    end;
      local function Gu(Vu) if Vu:IsA("Humanoid") then
        Vu.Died:Once(function() Tu = true;
      end);
    end;
  end;
    for Vu, Vu in ipairs(lu:GetChildren()) do
    Gu(Vu);
  end;
  lu.ChildAdded:Connect(Gu);
end;
local lu = D[1];
Wu(lu.Character);
lu = D[1];
  d(lu.CharacterRemoving, function() pu = not Tu;
end);
lu = D[1];
  d(lu.CharacterAdded, function(Tu) local Gu = D[7];
  Gu();
  Wu(Tu);
  local Tu, Wu, Gu, Vu = D[3], D[3], D[3], pu;
  Tu.gate, Wu.body, Gu.at = Vu, os.clock(), os.clock() + 1;
  pu = false;
end);
lu = D[39];
local Tu = lu:FindFirstChild("RE/RigSync/Refresh");
  if Tu then
    d(Tu.OnClientEvent, function() local Tu = D[3];
    Tu.rig = os.clock();
  end);
end;
end);
  local function Tu() local pu = D[20];
  local Wu, lu = pu.invisBusy;
    if Wu then
    lu = Wu;
    else
    pu = D[25];
    local Gu = pu.moveTo == "Teleport";
      if Gu then
      local Vu = D[25];
      lu = Vu.steal;
      else
      lu = Gu;
    end;
  end;
  pu = nil;
    if lu then
    pu = lu;
    else
    Wu = D[20];
    local lu = Wu.realHum ~= nil;
      if lu then
      local Wu = D[20];
      pu = Wu.realHum();
      else
      pu = lu;
    end;
  end;
  return pu;
end;
  D[20].ready = function(pu, Wu) local lu = os.clock() +(Wu or 1.5);
    while true do
    Wu = D[2];
    local Gu = Wu();
    if not((if Gu then
    not Gu
    else
      not Tu()) and os.clock() < lu and pu()) then
      break;
    end;
    fu();
    Gu = D[2];
      if Gu() then
      return true;
    end;
    Gu = D[23];
    Gu();
  end;
  return true;
end;
local pu = Lu({ name = "Shield", gap = 0.25 });
  pu.on = function() return true;
end;
  pu.fn = function() local pu = D[20];
    if pu.agBusy then
    return;
  end;
    O("swap", function() if Tu() then
    local Tu = D[2];
      if Tu() then
      eu();
    end;
    else
    fu();
  end;
  local Tu = D[8];
  local fu = Tu();
    if fu then
    du(fu);
  end;
end);
end;
  D[20].tzTundra = function(Tu, fu) local pu = D[1];
  local Wu = fu:gsub("%.txt$", "_" .. pu.UserId .. ".txt");
    task.delay(6, function() if isfile then
      if isfile(Wu) then
      return;
    end;
  end;
  local fu, fu = D[25], table.clone(D[25].tpZones or { });
    if not(table.find(fu, "Tundra")) then
    fu[#fu + 1] = "Tundra";
    local pu = D[25];
    pu.tpZones = fu;
      pcall(function() Tu:Set(fu);
    end);
  end;
  pcall(writefile, Wu, "1");
end);
return Tu;
end;
local Tu = Lu({ name = "Steal", mover = true, gap = 0.5, pri = 2, hold = true });
  Tu.on = function() local fu = D[25];
  local pu, Wu = fu.steal;
    if pu then
    Wu = pu;
    else
    fu = D[20];
    local pu = fu.wispSteals ~= nil;
      if pu then
      local fu = D[20];
      Wu = fu.wispSteals();
      else
      Wu = pu;
    end;
  end;
  return Wu;
end;
  S("10_steal#1", function() local fu = { };
  local pu, Wu = 0, D[39];
  fu[48] = pu;
  local pu = Wu:FindFirstChild("RE/EggWorld/FieldEggRedeemVerdict");
    if pu then
      d(pu.OnClientEvent, function(lu) fu[48] = os.clock();
      local Gu = D[46];
      Gu.stolen = Gu.stolen + 1;
        if Tu.cv then
        Gu = D[46];
          if Tu.cv >(Gu.best or 0) then
          local Vu, Ku = D[46], D[46];
          Vu.best, Ku.bestCat = Tu.cv, type(lu) == "table" and lu.AssetCategory or nil;
        end;
      end;
      local Vu, Ku, hu = D[46], type(lu) == "table";
        if Ku then
        Gu = lu.DisplayName;
          if Gu then
          hu = Gu;
          else
          local wu = D[74];
          hu = wu(lu.AssetCategory);
        end;
        else
        hu = Ku;
      end;
      Vu.last = hu or "Egg";
      Gu = D[46];
      Gu.lastCat = type(lu) == "table" and lu.AssetCategory or nil;
      Vu = D[20];
        if Vu.onSteal then
        hu = D[20];
        hu.onSteal(lu);
      end;
    end);
  end;
  local lu, Gu, Vu, Ku = D[25], D[25], D[25], D[25];
  lu.runK = 1.14;
  Gu.pullSpd = 3300;
  Vu.thief = true;
  Ku.carryK = 1;
  pu, lu = Xu["Auto Steal"], D[20];
  lu.stealSec = pu;
  local hu = D[20];
    hu.stopSteal = function() local hu, wu = D[4] == Tu and Tu.plan, D[20];
    local yu = wu.curUid or type(hu) == "table" and not hu.carry and hu.Uid;
      if yu then
      hu = D[20];
      hu.skip[yu] = true;
    end;
    uu(Tu);
    yu = D[20];
    yu.curUid = nil;
  end;
  local hu = D[20];
    hu.retarget = function() local hu = D[20];
    hu.fresh();
    hu = D[20];
      if hu.curUid then
      local hu = D[21];
        if not(hu()) then
        uu(Tu);
        local hu = D[20];
        hu.curUid = nil;
      end;
    end;
  end;
  Wu = D[20];
    Wu.autoSteal = P(pu, "Auto Steal", "steal", false, function(hu) if hu then
    local wu = D[20];
      if wu.unblock then
      local wu = D[20];
      wu.unblock();
    end;
    else
    uu(Tu);
    local wu = D[20];
    wu.curUid = nil;
    table.clear(D[20].pick);
  end;
  hu = D[20];
    if hu.hud then
    local hu = D[20];
    hu.hud.Sync();
    hu = D[20];
    hu.hud.Refresh();
  end;
end);
local hu, wu = A({ "Tundra", "Alien", "Enchanted Forest", "Light Dark", "Titan Temple" }), D[20];
  wu.cmode = function(wu) local yu = D[25];
    if yu.moveTo == "Teleport" then
    local iu = D[20];
      if iu.tpNow then
      return wu and "Teleport" or "Tween";
    end;
  end;
  wu = D[20];
    if wu.lagoonSteal then
    yu = D[25];
      if yu.moveTo ~= "Teleport" then
      local wu = D[25];
      local iu, ku = wu.insDel == "Fast Tween";
        if iu then
        ku = iu;
        else
        wu = D[25];
        ku = wu.insDel == "Instant Steps";
      end;
      return ku and "Instant steps" or "Tween";
    end;
  end;
  yu = D[25];
  local wu, iu = yu.insDel == "Fast Tween" and "Fast tween";
    if wu then
    iu = wu;
    else
    yu = D[25];
    iu = yu.insDel == "Instant Steps" and "Instant steps";
  end;
  return iu or "Tween";
end;
Ku = D[20];
Ku.TZ = { "Prehistoric", "Cosmic", "Cherry Blossom", "Titan Temple", "Light Dark", "Enchanted Forest", "Alien", "Tundra" };
Vu = D[20];
Vu.TPM = { "Walk", "Quick Steps", "Fast Tween" };
local wu = D[20];
  wu.tpDel = function() local wu = D[20];
  local yu, iu = wu.tpOv;
    if yu then
    iu = yu;
    else
    wu = D[25];
    iu = wu.tpDel;
  end;
  return iu;
end;
local wu = D[20];
  wu.tpCodium = function() local wu = D[20];
  local yu, iu = wu.tpDel() == "Quick Steps";
    if yu then
    iu = yu;
    else
    wu = D[20];
    iu = wu.tpDel() == "Fast Tween";
  end;
  return iu;
end;
local wu = D[20];
  wu.tpRapid = function() local wu = D[20];
  return wu.tpDel() == "Fast Tween";
end;
      function M.pre(wu) local function yu(iu) for ku, Cu in next, wu, nil do
      ku = type(Cu) == "table" and Cu["Auto Steal"];
      Cu = type(ku) == "table" and ku[iu];
        if type(Cu) == "table" then
        return Cu, ku;
      end;
    end;
  end;
  local wu, iu = yu("Instant Steal V2");
    if wu then
      if wu.Value == true then
      iu["Instant Steal"], iu.Delivery = { Value = true }, { Value = "Fast Tween" };
    end;
  end;
  local ku, Cu, Cu = yu("Fast Delivery"), yu("Instant Steal");
    if ku then
      if ku.Value == true then
        if Cu then
          if not(Cu.Delivery) then
          Cu.Delivery = { Value = "Fast Tween" };
        end;
      end;
    end;
  end;
  Cu = yu("V2 Tween Speed");
    if Cu then
      if iu then
        if not(iu["Fast Tween Speed"]) then
        iu["Fast Tween Speed"] = Cu;
      end;
    end;
  end;
  iu, ku = yu("Tween Speed");
    if iu then
    Cu = tonumber(iu.Value);
      if Cu then
        if Cu > 120 then
        ku["Fast Tween Speed"] = ku["Fast Tween Speed"] or iu;
      end;
    end;
  end;
  ku, wu = yu("Carry Speed");
    if ku then
    wu["Delivery Speed"] = wu["Delivery Speed"] or ku;
  end;
  iu, ku = yu("Instant Steal Steps");
    if iu then
    ku["Step Count"] = ku["Step Count"] or iu;
  end;
  iu, ku = yu("Instant Steal");
    if ku and iu.Value ~= true then
    ku.Delivery = { Value = "Walk" };
    elseif ku then
      if not(ku.Delivery) then
      ku.Delivery = { Value = "Instant Steps" };
    end;
  end;
  Cu, ku = yu("Delivery");
    if Cu and(Cu.Value == "Codium Steps" or Cu.Value == "Quick Steps") then
    ku["Teleport Delivery"] = ku["Teleport Delivery"] or { Value = "Quick Steps" };
    Cu.Value = "Walk";
  end;
    if Cu then
      if Cu.Value == "Tween" then
      Cu.Value = "Walk";
    end;
  end;
  Cu = yu("Teleport Delivery");
    if Cu then
      if Cu.Value == "Rapid Carry" then
      Cu.Value = "Fast Tween";
    end;
  end;
end;
    local function wu(yu) return function(iu) return iu == yu;
  end;
end;
Ku = F(pu, "Move To Egg", "moveTo", { "Walk", "Teleport" }, "Walk");
local yu, iu = F(pu, "Delivery", "insDel", { "Walk", "Instant Steps", "Fast Tween" }, "Walk"):When(Ku,(wu("Walk"))), F(pu, "Teleport Delivery", "tpDel", { "Walk", "Quick Steps", "Fast Tween" }, "Walk"):When(Ku,(wu("Teleport")));
  pcall(function() iu.row.lb.Text = "Delivery";
end);
Gu = D[20];
Gu.tzTundra(F(pu, "Teleport Zones", "tpZones", D[20].TZ, { "Titan Temple", "Light Dark", "Enchanted Forest", "Alien", "Tundra" }, nil, true):When(Ku,(wu("Teleport"))), "ChilliLibrary/SAE_tzTundra.txt");
  pu:Slider("Delivery Speed", 80, 110, 100, function(iu) local ku = D[25];
  ku.carryK = iu / 100;
end, "%", 1):When(yu,(wu("Walk")));
r(pu, "Step Count", "stepsN", 1, 6, 3, nil, 1):When(yu,(wu("Instant Steps")));
r(pu, "Fast Tween Speed", "pullSpd", 3000, 4500, 3300, nil, 50):When(yu,(wu("Fast Tween")));
local iu, ku = { }, D[20];
ku.stealFilter = iu;
local Cu, vu = {["Best Rarity"] = "Best rarity",["Biggest Weight"] = "Biggest",["Best Mutation"] = "Best mutation",["Highest Value"] = "Best value",["Lowest Value"] = "Lowest value" }, D[25];
vu.order = "Best value";
  pu:Dropdown("Steal Priority", { "Best Rarity", "Biggest Weight", "Best Mutation", "Highest Value", "Lowest Value" }, "Highest Value", function(Nu) local qu = D[25];
  qu.order = Cu[Nu] or "Best value";
  Z();
end);
wu = D[20];
  Gu, Ku, yu = wu.AREAS, D[20], function(Ku) local Cu = D[25];
  Cu.zones = nil;
  Cu = D[20];
    if not(Cu.allAreas(Ku)) then
    local Cu = ipairs;
      for Nu, Nu in Cu(Ku) do
      local Ku, Cu = D[25], D[25];
      Ku.zones = Cu.zones or { };
      Cu = D[25];
      Cu.zones[Nu:gsub("%s", "")] = true;
    end;
    local Ku, Cu = D[25], D[25];
    Ku.zones = Cu.zones or { };
  end;
  Z();
end;
pu:Dropdown("Target Areas", Gu, D[20].AREAS, yu, true);
Vu = D[20];
  local function Ku(Cu) local Nu = D[20];
  iu.rar = Nu.minRar(Cu);
  Z();
end;
pu:Dropdown("Min Rarity", Vu.RANY, "Any", Ku, false);
  pu:Slider("Min Steal Value", 0, 0, 0, function(Cu) iu.minV = Cu > 0 and Cu or nil;
  Z();
end, "log");
local Cu, Nu, qu = { }, { }, D[20];
Vu = #qu.RANY;
  for tu = 2, Vu, 1 do
  wu = D[20];
  qu, Ku, ku = D[20], wu.RIDX[D[20].RANY[tu]] or 0, D[20];
    if Ku >=(ku.RIDX.Cosmic or 7) then
    lu = nil;
    lu, Nu[#Nu + 1] = D[20], D[20].RANY[tu];
  end;
end;
  yu, vu = pu:Dropdown("Rarity Min Value", Nu, Nu[#Nu], function()
end, false, "Pick a rarity to set its own min value"), ipairs;
  for ku, ku in vu(Nu) do
    lu, Ku, Vu = ku .. " Min Value", function(Nu) local qu = D[20];
    Cu[qu.RIDX[ku]] = Nu > 0 and Nu or nil;
    iu.rmin = next(Cu) and Cu or nil;
    Z();
    end, function(Cu) return Cu == ku;
  end;
  pu:Slider(lu, 0, 0, 0, Ku, "log", nil, "0 = use Min Steal Value"):When(yu, Vu);
end;
vu = D[20];
  local function ku(Cu) local Nu = D[20];
  iu.sp = Nu.names(Cu);
  Z();
end;
pu:Dropdown("Target Specific Eggs", vu.eggList, { }, ku, true);
P(pu, "Steal Missing Index Eggs", "index", false);
Wu = Xu["Instant Steal V3"];
Wu:Text("Instant Steal V3 Note", "Needs Admin Treadmill");
P(Wu, "Use Instant Steal V3", "adminSteal", true);
  fu[43] = function() local Cu = D[25];
  return Cu.dropSafe == true;
end;
  fu[19] = function(Cu, vu) local Nu = D[20];
  Nu.ready(vu);
  Nu = D[8];
  local qu, tu = Nu(), D[44];
  local Yu, cu, nu, su = tu(), os.clock() + 60, os.clock, 1 / 0;
  local Eu, ou, Qu, Uu = nu(), false, false, 0;
    while vu() and os.clock() < cu do
    Nu = D[15];
    tu, nu = Nu(), D[8];
    local Au = nu();
      if tu then
        if not(Au) then
        break;
      end;
      else
      break;
    end;
      if tu.Anchored then
        if not(D[13](vu)) then
        break;
      end;
    end;
    local nu = D[28];
    local Hu = nu(Cu.X - tu.Position.X, 0, Cu.Z - tu.Position.Z);
    nu = Hu.Magnitude;
      if nu < su - 5 then
      su, Eu = nu, os.clock();
      else
      if if ou then
      not ou
      else
        os.clock() - Eu > 0.8 then
        local su = D[9];
        su("RF/Treadmill/AskDoff");
        ou = true;
        else
          if os.clock() - Eu > 3 then
          local su = D[20];
            if su.respawn then
            local su = D[11];
            su("Stuck in place, resetting the character");
            su = D[20];
            su.respawn(true);
            break;
          end;
        end;
      end;
    end;
      if nu <= 2.5 and tu.Position.Y - Cu.Y < 4 then
      Qu = true;
      break;
    end;
    local su, su = D[25], math.max(math.min(Yu * D[25].runK, nu / 0.1), 16);
    Au.WalkSpeed = su;
      if os.clock() - Eu > 1 then
        if Au.FloorMaterial ~= Enum.Material.Air then
        Au.Jump = true;
      end;
    end;
      if os.clock() >= Uu then
      Uu = os.clock() + 0.25;
      nu = D[28];
      Au:MoveTo(nu(Cu.X, tu.Position.Y, Cu.Z));
      else
    end;
    nu = nil;
    nu, tu.AssemblyLinearVelocity = D[28], Hu.Unit * su + D[28](0, tu.AssemblyLinearVelocity.Y, 0);
    nu = D[23];
    nu();
  end;
  cu = D[8];
  Nu = cu();
    if Nu then
    Nu:MoveTo(Nu.RootPart and Nu.RootPart.Position or Cu);
      if Nu == qu then
      Nu.WalkSpeed = Yu;
    end;
  end;
  vu = D[15];
  Nu = vu();
    if Nu then
      if Qu then
      vu = D[28];
      Nu.AssemblyLinearVelocity = vu(0, Nu.AssemblyLinearVelocity.Y, 0);
    end;
  end;
  return Qu;
end;
local Cu, vu = { }, D[20];
vu.camScr = false;
  local function Nu() local qu, tu = workspace.CurrentCamera, D[8];
  local Yu = tu();
    if not(qu and Yu) then
    return;
  end;
    pcall(function() if qu.CameraType ~= Enum.CameraType.Custom then
    qu.CameraType = Enum.CameraType.Custom;
  end;
    if qu.CameraSubject ~= Yu then
    qu.CameraSubject = Yu;
  end;
end);
end;
lu = D[20];
lu.camHome = Nu;
  fu[41] = function(lu) if lu then
    if lu.done then
    return;
  end;
  else
  return;
end;
lu.done = true;
Cu[lu] = nil;
local qu, qu = D[61], D[61];
pcall(D[61].UnbindFromRenderStep, D[61], lu.n);
Nu();
end;
  fu[40] = function(lu) local qu, tu = workspace.CurrentCamera, D[1];
  local Yu, cu = tu.Character, D[15];
  tu = cu();
    if qu and Yu then
      if not tu then
      return;
    end;
    else
    return;
  end;
  local cu = { };
  cu.n = T:GenerateGUID(false);
  cu.t = os.clock() + 15;
  cu.ch = Yu;
  Cu[cu] = true;
  local Yu, nu, su = qu.CFrame, lu and lu - tu.Position;
    if nu then
    su = nu;
    else
    tu = D[28];
    su =(tu());
  end;
  local lu = Yu + su;
    pcall(function() qu.CameraType = Enum.CameraType.Scriptable;
    qu.CFrame = lu;
  end);
  su, nu = D[61], D[61];
    pcall(D[61].BindToRenderStep, D[61], cu.n, Enum.RenderPriority.Last.Value + 50, function() if os.clock() > cu.t then
    local tu = fu[41];
    return tu(cu);
    else
    local tu = D[1];
      if tu.Character ~= cu.ch then
      local tu = fu[41];
      return tu(cu);
    end;
  end;
    if qu.CameraType ~= Enum.CameraType.Scriptable then
    qu.CameraType = Enum.CameraType.Scriptable;
  end;
  qu.CFrame = lu;
end);
return cu;
end;
local lu = Lu({ name = "CamGuard", gap = 0.3 });
  lu.on = function() return true;
end;
  lu.fn = function() if next(Cu) and not(D[4] and D[4].name == "Steal") then
  local lu = pairs;
    for qu in lu(Cu) do
    local lu = fu[41];
    lu(qu);
  end;
end;
  if next(Cu) then
  return;
  else
  local lu = D[20];
    if lu.agBusy then
    return;
  end;
end;
local lu = workspace.CurrentCamera;
local qu = lu and lu.CameraSubject;
  if lu then
  local tu = D[8];
    if not(tu()) then
    return;
  end;
  else
  return;
end;
local tu, Yu =(if qu then
not qu.Parent
  else
  not qu) or qu:IsA("Humanoid") and not qu:IsDescendantOf(workspace);
    if tu then
    Yu = tu;
    else
    qu = D[20];
    Yu = qu.camScr and lu.CameraType == Enum.CameraType.Scriptable;
  end;
    if Yu then
    lu = D[20];
    lu.camScr = false;
    Nu();
  end;
end;
Vu = D[1];
  d(Vu.CharacterAdded, function() local lu = pairs;
    for qu in lu(Cu) do
    local lu = fu[41];
    lu(qu);
  end;
    task.delay(0.5, function() if not(next(Cu)) then
    Nu();
  end;
end);
end);
  local function lu() local Cu = D[54];
  local Nu = Cu("Build", "FuseBiomeZone");
  return Nu and(Nu:FindFirstChild("ExitPart", true));
end;
    local function Cu(Nu) pcall(function() firetouchinterest(D[15](), Nu, 0);
    firetouchinterest(D[15](), Nu, 1);
  end);
end;
  local function Nu() local qu = D[1];
  local tu, Yu = qu:GetAttribute("InEnchantedTree") == true;
    if tu then
    Yu = tu;
    else
    qu = D[1];
    Yu = qu:GetAttribute("InBossArena") == true;
  end;
  tu = nil;
    if Yu then
    tu = Yu;
    else
    qu = D[20];
    local Yu = qu.highOk ~= nil;
      if Yu then
      local qu = D[20];
      tu = qu.highOk();
      else
      tu = Yu;
    end;
  end;
  return tu;
end;
  fu[10] = function() local qu = D[15];
  local tu = qu();
  qu = nil;
    if tu then
    local Yu = D[15];
    qu = Yu().Position.Y > 1000;
    else
    qu = tu;
  end;
  return qu and not Nu();
end;
  fu[12] = function(qu) local tu, Yu = lu(), D[1];
  local cu, nu = Yu.Character, os.clock() + 12;
    while true do
    local su, Eu = tu and D[56];
      if su then
      Yu = D[1];
      Eu = Yu.Character == cu;
      else
      Eu = su;
    end;
    local cu, ou = Eu and os.clock() < nu;
      if cu then
      Eu = fu[10];
      ou =(Eu());
      else
      ou = cu;
    end;
      if not ou then
      break;
    end;
    Eu, su = D[26], D[27];
    Eu(su(tu.Position));
    Cu(tu);
    task.wait(qu or 0.1);
  end;
  Yu = fu[10];
  return not Yu();
end;
Wu, Gu = D[20], D[20];
Wu.inFuse = fu[10];
Gu.leaveFuse = fu[12];
local Wu = D[20];
  Wu.fuseZone = function() local Wu, Gu = lu(), D[15];
  local lu = Gu();
  return lu ~= nil and Wu ~= nil and(lu.Position - Wu.Position).Magnitude < 1200;
end;
local Wu = Lu({ name = "FuseGuard", gap = 0.3 });
local lu;
  Wu.on = function() return true;
end;
  Wu.fn = function() local Wu = D[20];
    if Wu.fuseZone() then
    lu = lu or os.clock();
      if D[4] then
      uu(D[4]);
    end;
      if os.clock() - lu > 600 then
      local Wu = D[11];
      Wu("Leaving the portal zone");
      Wu = fu[12];
      Wu();
    end;
    return;
  end;
  lu = nil;
end;
local Wu = Lu({ name = "NightHome", mover = true, soft = true, pri = 40, gap = 1, aux = true });
  Wu.on = function() local lu = D[25];
  local Gu, Cu = lu.steal;
    if Gu then
    Cu = Gu;
    else
    lu = D[25];
    Cu = lu.bloom;
  end;
  Gu = nil;
    if Cu then
    Gu = Cu;
    else
    lu = D[25];
    Gu = lu.star;
  end;
  lu = nil;
    if Gu then
    lu = Gu;
    else
    Cu = D[25];
    lu = Cu.wisp;
  end;
  return lu and H() <= 0;
end;
  Wu.want = function() local lu = D[15];
  local Gu, Cu = lu(), D[22];
    if Wu.night == Cu("Cycle", "NextResetTime", V()) then
    return;
    elseif Gu then
    lu = D[21];
      if lu() then
      return;
    end;
    else
    return;
  end;
  Cu = D[16];
    if not(Cu(Gu.Position)) then
      if not(Nu()) then
      local lu, Gu = D[47], D[28];
      return lu() + Gu(0, 3, 0);
    end;
  end;
end;
  Wu.run = function(lu, Gu) local Cu = D[22];
  Wu.night = Cu("Cycle", "NextResetTime", V());
  Cu = D[11];
  Cu("Night, back to the safe zone");
  Du(lu, Gu);
end;
local Wu = D[20];
  Wu.legs = function() local Wu, lu = D[54], D[20];
  local Gu = Wu("Areas", "GuardAreas", lu.curArea or "");
  Gu = Gu and(Gu:GetAttribute("GuardEscapeSpeeds"));
  Wu = D[20];
  local Cu, Nu = hu[Wu.curArea or ""] and 4;
    if Cu then
    Nu = Cu;
    else
    Wu, lu = typeof(Gu) == "Vector2";
      if Wu then
      local hu = D[44];
      lu = hu() * 0.9 < Gu.Y * 1.05;
      else
      lu = Wu;
    end;
    Nu = lu and 2;
  end;
  return Nu or 1;
end;
local Wu = I:Jy(3, 4, {[8] = D,[9] = D,[10] = fu,[11] = D,[12] = fu,[13] = D,[14] = D,[15] = D,[16] = D,[17] = D,[18] = D,[19] = fu }, L, u, nil);
  fu[31] = function(lu) local Gu, hu, Cu, Nu = ipairs, I[118](workspace:GetChildren()), 12;
    for qu, tu in Gu(I:Vy(hu)) do
    local Gu, hu = tu.Name == "SmartPromptPart" and tu:IsA("BasePart") and tu:FindFirstChild("CarryAreaEgg");
      if Gu then
      qu = D[28];
      hu = qu(tu.Position.X - lu.X, 0, tu.Position.Z - lu.Z).Magnitude;
      else
      hu = Gu;
    end;
      if hu then
        if hu < Cu then
        Cu, Nu = hu, Gu;
        else
      end;
      else
    end;
  end;
  return Nu;
end;
  fu[30] = function(lu) local Gu, Gu, hu = D[34], pcall(D[34].Egg.ReadFieldEgg, lu);
  return not(Gu and type(hu) == "table" and hu.State == "GuardCarried");
end;
local lu, Gu, hu = I:Jy(5, 6, {[20] = D,[21] = D,[22] = D,[23] = D,[15] = D,[24] = D,[25] = D,[26] = D,[27] = D,[28] = D,[1] = D,[29] = D,[30] = fu,[31] = fu,[8] = D }, L, u, nil), { };
fu[36] = Gu;
fu[35] = hu;
yu = D[27];
local Gu, hu, Cu = yu(5846, 17010.1, 15699.4), 0, 2;
fu[42] = Gu;
  local function Gu(Nu) local qu, tu = type(Nu) == "table" and rawget(Nu, "SampleHistory") ~= nil;
    if qu then
    local Yu;
    Yu, tu = D[1], rawget(Nu, "Player") == D[1];
    else
    tu = qu;
  end;
  qu = tu and rawget(Nu, "Character") == fu[35];
  return qu;
end;
  fu[37] = function() local Nu, Nu = D[1], fu[35] == D[1].Character and #fu[36] > 0;
    if Nu then
    return;
    elseif os.clock() < hu then
    return;
  end;
  local qu, tu = { }, D[1];
  local Yu, cu = tu.Character, os.clock() + Cu;
  fu[36], fu[35], hu = qu, Yu, cu;
  qu, Nu, Yu = D[61], pcall(getconnections, D[61].PostSimulation);
  tu, cu = ipairs, Nu and Yu or { };
    for qu, nu in tu(cu) do
    Nu, Yu = pcall(debug.getupvalues, nu.Function);
    qu, nu = next, Nu and Yu or { };
      for tu, tu in qu, nu, nil do
        if Gu(tu) then
          if not(table.find(fu[36], tu)) then
          fu[36][#fu[36] + 1] = tu;
        end;
      end;
    end;
  end;
    if #fu[36] == 0 then
    cu, Yu = ipairs, I[118](getgc(true));
      for qu, tu in cu(I:Vy(Yu)) do
        if Gu(tu) then
        fu[36][#fu[36] + 1] = tu;
      end;
        if qu % 40000 == 0 then
        Nu = D[23];
        Nu();
      end;
    end;
  end;
  Cu = #fu[36] > 0 and 2 or math.min(Cu * 2, 120);
end;
local Gu = { "CandidateGroundedSample", "CandidateGroundedStartedAt", "HighestYSinceGround", "LastConfirmedGroundSample", "LastGameplayTrustedSample", "LastGoodSample", "LastObservedSample", "LastSample", "LastSupportedAt", "LastValidatedGroundedSample", "LastValidatedSample", "SupportStartedAt", "ValidationStartedAt", "PreMovementSafeSample", "CorrectionContext", "FirstSuspiciousAt" };
  local function Cu() local Nu = fu[36];
    for qu, tu in ipairs(Nu) do
    qu = rawget(tu, "Evidence");
      if type(qu) == "table" then
      qu.Speed = 0;
      qu.Teleport = 0;
      qu.Flight = 0;
    end;
      for Nu, Nu in ipairs(Gu) do
      rawset(tu, Nu, nil);
    end;
      if rawget(tu, "ThreatLevel") == "Observing" then
      rawset(tu, "ThreatLevel", "Trusted");
    end;
      if rawget(tu, "MovementMode") == "Correcting" then
      rawset(tu, "MovementMode", "Grounded");
    end;
  end;
end;
pu = D[20];
pu.trust = Cu;
local Gu;
  local function Nu() local qu = D[25];
    if qu.moveTo == "Teleport" then
    local qu = D[25];
      if not(qu.steal) then
      local qu = D[25];
        if not(qu.boostOn) then
        return;
      end;
    end;
    else
    local qu = D[25];
      if not(qu.boostOn) then
      return;
    end;
  end;
  local qu, qu = D[1], fu[35] ~= D[1].Character or #fu[36] == 0;
    if qu then
      if not(Gu) then
        if os.clock() >= hu then
        Gu = true;
          task.spawn(function() local hu = fu[37];
          pcall(hu);
          Gu = false;
        end);
      end;
    end;
    return;
  end;
  Cu();
end;
yu = D[61];
d(yu.Heartbeat, Nu);
vu = D[61];
d(vu.Stepped, Nu);
Ku = D[61];
d(Ku.PreSimulation, Nu);
ku = D[20];
ku.tpFails = { };
local Gu = { Prehistoric = 2300, Cosmic = 4840,["Cherry Blossom"] = 4840 };
fu[38] = Gu;
local Gu, Ku, hu, yu = I:Jy(7, 8, {[13] = D,[14] = D,[32] = D,[15] = D,[33] = D,[23] = D,[34] = D,[18] = D,[28] = D,[35] = fu,[1] = D,[36] = fu,[37] = fu,[38] = fu,[27] = D,[39] = D,[40] = fu,[41] = fu,[26] = D,[11] = D,[42] = fu,[19] = fu,[21] = D,[22] = D,[31] = fu,[24] = D,[43] = fu,[44] = D }, L, u, nil), D[20], D[20], D[20];
fu[45] = Gu;
Ku.tpFail = yu.tpFail or { };
hu.gotAt = { };
local Gu = D[20];
  Gu.tpLost = function(Gu) local Ku = D[20];
  local yu = Ku.tpFail[Gu];
    if yu then
      if os.clock() - yu[2] > 120 then
      Ku = D[20];
      Ku.tpFail[Gu] = nil;
      yu = nil;
      else
    end;
    else
  end;
  return yu and yu[1] or 0;
end;
  task.spawn(function() local Gu = D[34];
  local Ku = Gu.Egg;
    if Ku then
      if Ku.CarryChanged then
        d(Ku.CarryChanged, function(Gu) if type(Gu) == "table" then
          if Gu.IsCarrying == true then
            if Gu.Uid then
            local Ku = D[20];
            Ku.gotAt[Gu.Uid] = os.clock();
          end;
        end;
      end;
    end);
  end;
end;
end);
local Gu, Ku = I:Jy(9, 10, {[20] = D,[45] = fu,[13] = D,[14] = D,[34] = D,[11] = D,[23] = D,[37] = fu,[36] = fu,[15] = D,[16] = D,[27] = D,[28] = D,[38] = fu,[1] = D,[18] = D,[19] = fu,[39] = D,[42] = fu,[41] = fu,[26] = D,[40] = fu,[21] = D,[22] = D,[30] = fu }, L, u, nil), D[20];
  Ku.stepTo = function(Ku, yu) local Cu = D[15];
  local vu = Cu();
    if not(vu) then
    return false;
  end;
  local qu, qu, tu = D[44], math.max(D[44]() * 1.515, 40), D[28];
  Cu = tu(vu.Position.X, math.max(vu.Position.Y, Ku.Y), vu.Position.Z);
    while yu() do
    tu = D[28];
    vu = tu(Ku.X - Cu.X, 0, Ku.Z - Cu.Z);
      if vu.Magnitude <= qu then
      break;
    end;
    Cu += vu.Unit * qu;
    local vu = 0;
      while vu < 0.1 and(yu()) do
      local tu, Yu = D[26], D[27];
      tu(Yu(Cu));
      Yu = D[23];
      vu += Yu();
    end;
  end;
    if not(yu()) then
    return false;
  end;
  yu, Cu, qu = D[26], D[27], D[28];
  yu(Cu(Ku + qu(0, 3, 0)));
  return true;
end;
  fu[50] = function(Ku, yu, Cu, vu, qu, tu) local Yu;
    if tu then
    Yu = tu;
    else
    local cu = D[20];
    Yu = cu.cmode();
  end;
  local cu, nu = Yu == "Tween";
    if cu then
    tu = D[20];
    local su = tu.agBusy;
      if su then
      nu = su;
      else
      local su;
      su, nu = D[20], os.clock() -(D[20].agAt or - 99) < 3;
    end;
    else
    nu = cu;
  end;
    while true do
    cu = D[20];
    local su, Eu = cu.agBusy;
      if su then
      tu = D[21];
      Eu =(tu(Ku));
      else
      Eu = su;
    end;
      if not(Eu and(yu())) then
      break;
    end;
    Eu = D[23];
    Eu();
  end;
  cu = D[15];
  local su, Eu = cu(), 0;
    if not(su) then
    return;
  end;
  local ou, Qu, Uu = Cu.X <= su.Position.X and 1 or - 1, D[20], D[20];
  tu, cu = Uu.flyY;
    if tu then
    cu = tu;
    else
    local Au, Hu = Yu == "Tween";
      if Au then
      Uu = D[24];
      Hu = Uu().Y;
      else
      Hu = Au;
    end;
    cu = Hu or su.Position.Y - 3;
  end;
  Qu.flyY = cu;
  cu = D[20];
  Uu = cu.flyY;
    if nu then
    cu, Qu = 0, 0;
      while true do
      local nu, Au = cu < 10;
        if nu then
        tu = D[21];
        Au =(tu(Ku));
        else
        Au = nu;
      end;
        if not(Au and(yu())) then
        break;
      end;
      nu = D[29];
      Au = nu();
      nu = nil;
        if Au then
        nu = Au;
        else
        local Hu = D[20];
        nu = Hu.agBusy;
      end;
        if nu then
        Au = D[23];
        Qu, cu = 0, cu + Au();
        else
        local nu = D[23];
        Qu += nu();
          if Qu >= 0.25 then
          break;
        end;
      end;
    end;
    local nu, Au = Uu + 3, 0;
      while true do
      local Hu, xu = Au < 0.8;
        if Hu then
        local Ru = D[21];
        xu =(Ru(Ku));
        else
        xu = Hu;
      end;
        if not(xu and(yu())) then
        break;
      end;
      xu = D[15];
      su = xu();
        if not(su) then
        return;
      end;
      local Hu, xu, Ru, Mu = nu - su.Position.Y, D[28];
      Ru, Mu, su.AssemblyLinearVelocity = D[44], D[25], xu(- ou * D[44]() * 0.57 * D[25].carryK, Au < 0.6 and math.clamp(Hu / math.max(0.6 - Au, 0.1), - 120, 120) or math.clamp(Hu / 0.2, - 30, 30), 0);
      Ru = D[23];
      Au = Au + Ru();
    end;
    Eu = os.clock() + 1;
    else
  end;
  tu = vu;
    if Yu == "Instant steps" then
    vu = math.clamp(su.Position.Z, - 415, - 305);
    local nu, Au, Hu, Hu, xu, Ru = su.Position.X, su.Position.Y + 42, D[44], math.max(D[44]() * 1.515, 40), math.max, D[20];
    cu, Qu = Ru.lagoonSteal;
      if cu then
      Ru = D[25];
      Qu = Ru.moveTo ~= "Teleport";
      else
      Qu = cu;
    end;
    local Mu, Ou = Qu and 1;
      if Mu then
      Ou = Mu;
      else
      Ru = D[25];
      Ou = Ru.stepsN;
    end;
    Ru, Mu = xu(Ou or 3, 1), { };
      for Bu = 1, Ru - 1, 1 do
      Mu[Bu] = nu -(nu - Cu.X) * Bu / Ru;
    end;
    Ru = 1;
      while true do
      xu = D[21];
        if not(xu(Ku) and(yu()) and(nu - Cu.X) * ou > Hu) then
        break;
      end;
      nu -= Hu * ou;
        if Mu[Ru] then
          if(nu - Mu[Ru]) * ou <= 0 then
          local Hu, xu, Bu = Ru + 1, D[26], D[27];
          xu(Bu(nu, Cu.Y, vu) * qu);
          Ou = 0;
            while true do
            Bu = D[32];
            local _u, Zu = Ou < 0.19 + Bu();
              if _u then
              xu = D[21];
              Zu =(xu(Ku));
              else
              Zu = _u;
            end;
              if not Zu then
              break;
            end;
            _u = D[23];
            Ou += _u();
          end;
          Bu = D[22];
          Bu("Egg", "DropFieldEgg", "PlayerRequest");
          Ou = 0;
            while true do
            Bu = D[21];
              if not(Bu(Ku) and Ou < 1.5) then
              break;
            end;
            xu = D[23];
            Ou += xu();
          end;
          xu = D[21];
            if not(xu(Ku)) then
            Bu = D[20];
              if not(Bu.stealChase(Ku, yu)) then
              return;
            end;
          end;
          Bu = D[15];
          xu = Bu();
          nu, Ou = if xu then
          xu.Position.X
          else
          nu, 0;
            while Ou < 0.1 do
            Bu = D[23];
            Ou += Bu();
          end;
          Ru = Hu;
          else
        end;
        else
      end;
      local Hu = D[27];
      local xu, Ou = Hu(nu, Au, vu) * qu, 0;
        while true do
        local nu, Bu = Ou < 0.1;
          if nu then
          Hu = D[21];
          Bu =(Hu(Ku));
          else
          Bu = nu;
        end;
          if not Bu then
          break;
        end;
        nu = D[26];
        nu(xu);
        nu = D[23];
        Ou += nu();
      end;
    end;
    Ru = D[21];
      if Ru(Ku) then
      Au, Mu = D[26], D[27];
      Au(Mu(Cu) * qu);
    end;
    return;
  end;
  vu = if Yu ~= "Fast tween" then
  math.clamp(su.Position.Z, - 415, - 305)
  else
  tu;
  Qu = { };
    if Yu == "Fast tween" then
    cu = D[20];
    tu = cu.legs();
      for nu = 1, tu - 1, 1 do
      Qu[nu] = su.Position.X -(su.Position.X - Cu.X) * nu / tu;
    end;
  end;
  tu, cu = 1, 0.016666666666666666;
    while true do
    local nu = D[21];
      if not(nu(Ku) and(yu())) then
      break;
    end;
    nu = D[15];
    su = nu();
      if not(su) then
      return;
    end;
    local Au, Hu = D[20], su;
      if Au.agBusy then
      nu = D[23];
      nu();
      else
        if Yu == "Tween" then
          if(Hu.Position.X - Cu.X) * ou <= 36 then
          su = Hu;
          break;
        end;
        local nu = Uu + 3;
          if math.abs(Hu.Position.Y - nu) > 2 then
          local Au, Au, Au = D[1], D[1], D[27];
          pcall(D[1].Character.PivotTo, D[1].Character, D[27](Hu.Position.X, nu, Hu.Position.Z) * Hu.CFrame.Rotation);
        end;
        local nu, Au, xu = D[28];
        Au, xu, Hu.AssemblyLinearVelocity = D[44], D[25], nu(- ou, 0, math.clamp((vu - Hu.Position.Z) * 0.03, - 0.3, 0.3)).Unit * D[44]() * 0.95 * D[25].carryK *(os.clock() < Eu and 0.6 or 1);
        xu = D[23];
        xu();
        else
        local nu = Hu.Position;
          if(nu.X - Cu.X) * ou <= 36 then
          su = Hu;
          break;
        end;
        local Eu = cu;
          if Qu[tu] and(nu.X - Qu[tu]) * ou <= 0 then
          tu += 1;
          local Qu, Au = D[26], D[27];
          Qu(Au(nu.X, Cu.Y, nu.Z) * qu);
          local xu, Ru, Mu, Ou = false, false, 0, 0;
            while true do
            Au, Qu = Ou < 0.1;
              if Au then
              local Bu = D[21];
              Qu =(Bu(Ku));
              else
              Qu = Au;
            end;
              if not Qu then
              break;
            end;
            local Bu = D[23];
            Ou += Bu();
          end;
          Au = D[34];
            Qu = Au.Egg.CarryChanged:Connect(function(Bu) if type(Bu) == "table" then
              if Bu.IsCarrying then
                if xu then
                Ru = true;
              end;
              else
              xu = true;
            end;
          end;
        end);
        task.spawn(D[22], "Egg", "DropFieldEgg", "PlayerRequest");
        Ou = 0;
        Au = false;
        su = Hu;
          while true do
          local Bu = not Ru and Ou < 1.5;
            if not(Bu and yu()) then
            break;
          end;
            if xu and not Au then
            local xu, _u = pairs, D[18];
            Bu = I[118](_u());
              for _u, Zu in xu(I:Vy(Bu)) do
                if type(Zu) == "table" and Zu.Uid == Ku and Zu.State == "Dropped" and typeof(Zu.BottomCFrame) == "CFrame" then
                Au = true;
                _u = D[15];
                su = _u();
                  if su then
                    if(Zu.BottomCFrame.Position - su.Position).Magnitude > 6 then
                    local xu, _u = D[26], D[27];
                    xu(_u(Zu.BottomCFrame.Position + D[28](0, 3, 0)) * qu);
                  end;
                end;
                break;
              end;
            end;
            else
          end;
            if Mu < 3 then
            Mu += 1;
              task.spawn(function() local xu = D[22];
              xu("Egg", "CarryFieldEgg", Ku);
              Mu -= 1;
            end);
            else
          end;
          Bu = D[23];
          Ou = Ou + Bu();
        end;
        Qu:Disconnect();
        Qu = nil;
          if Ru then
          Au = D[21];
          Qu =(Au(Ku));
          else
          Qu = Ru;
        end;
          if not Qu then
          Au = D[20];
            if not(Au.stealChase(Ku, yu)) then
            return;
          end;
        end;
        Qu = D[23];
        cu =(Qu());
        continue;
      end;
      local Ku, yu, Qu = D[25], D[26], D[27];
      yu(Qu(nu.X - ou * math.min(Ku.pullSpd * Eu, 250,(nu.X - Cu.X) * ou), Uu, nu.Z +(vu - nu.Z) * 0.03) * qu);
      Qu = D[23];
      cu =(Qu());
    end;
  end;
  su = Hu;
end;
  if Yu == "Tween" then
    if su then
    tu = D[33];
    su.AssemblyLinearVelocity = tu;
  end;
end;
end;
  fu[51] = function(Ku, yu) local Cu = D[1];
  local vu, qu, tu = Cu.Character, os.clock() + 10, 0;
    while true do
    Cu = yu();
    local yu;
      if Cu then
      local Yu = D[1];
      yu = Yu.Character == vu;
      else
      yu = Cu;
    end;
    local Cu, vu = yu and os.clock() < qu;
      if Cu then
      yu = D[21];
      vu = not yu(Ku);
      else
      vu = Cu;
    end;
      if not vu then
      break;
    end;
    yu, vu = workspace:FindFirstChild(Ku), D[15];
    Cu = vu();
      if yu then
        if yu:IsA("Model") then
          if not Cu then
          return false;
        end;
        else
        return false;
      end;
      else
      return false;
    end;
    local Yu, cu = yu:GetPivot().Position, D[28];
    vu = cu(Yu.X - Cu.Position.X, 0, Yu.Z - Cu.Position.Z);
      if vu.Magnitude > 600 then
      return false;
    end;
    cu, yu = pairs, D[18];
    local nu = I[118](yu());
      for su, su in cu(I:Vy(nu)) do
        if type(su) == "table" then
          if su.Uid == Ku then
            if su.State == "Carried" then
            yu = D[1];
              if(tonumber(su.CarrierUserId) or 0) ~= yu.UserId then
              return false;
            end;
          end;
          break;
        end;
      end;
    end;
    yu = D[29];
      if yu() and vu.Magnitude > 8 then
      local cu, su, Eu = D[26], D[27], D[28];
      cu(su(Yu + Eu(0, 3, 0)));
      elseif vu.Magnitude > 2 then
      nu = D[20];
        if not(nu.agBusy) then
        local Yu, cu;
        Yu, cu, Cu.AssemblyLinearVelocity = D[44], D[28], vu.Unit * math.min(D[44]() * 0.95, vu.Magnitude / 0.05) + D[28](0, Cu.AssemblyLinearVelocity.Y, 0);
      end;
    end;
      if vu.Magnitude < 12 and tu < 2 then
      tu += 1;
        task.spawn(function() local Cu = D[22];
        Cu("Egg", "CarryFieldEgg", Ku);
        tu -= 1;
      end);
      else
    end;
    yu = D[23];
    yu();
  end;
  qu = D[21];
  return qu(Ku);
end;
Vu = D[20];
Vu.stealChase = fu[51];
local Ku;
fu[52] = Ku;
local Ku = I:Jy(11, 12, {[11] = D,[46] = D,[26] = D,[27] = D,[47] = D,[19] = fu,[21] = D,[32] = D,[48] = fu,[23] = D }, L, u, nil);
fu[49] = Ku;
local Ku = I:Jy(13, 14, {[20] = D,[21] = D,[23] = D,[1] = D,[24] = D,[15] = D,[47] = D,[28] = D,[43] = fu,[16] = D,[49] = fu,[11] = D,[46] = D,[50] = fu,[26] = D,[27] = D,[51] = fu,[32] = D,[22] = D,[40] = fu,[52] = fu,[41] = fu }, L, u, nil);
  local function yu(Cu) local vu = D[18];
    for qu, qu in pairs(vu()) do
      if type(qu) == "table" then
        if qu.Uid == Cu then
        return qu.State;
      end;
    end;
  end;
end;
  fu[52] = function(Cu, vu, qu, tu, Yu) if yu(Cu) == "Slot" then
  return false, "Egg went back to its nest";
end;
local cu = D[11];
cu("Taking the egg back");
local nu, su, Eu, ou, Qu, Uu, Au = os.clock() + 25, os.clock() + 1, 0, 0, 0, 0, tu;
cu = 0;
  while true do
  local Hu = D[21];
  local xu = Hu(Cu);
  if not((if xu then
  not xu
  else
    os.clock() < nu) and vu()) then
    break;
  end;
  Hu = D[1];
    if Hu.Character ~= qu then
    return false;
  end;
    if os.clock() >= Uu then
    Uu = os.clock() + 0.2;
    Hu = yu(Cu);
      if Hu == "Slot" then
      return false, "Egg went back to its nest";
    end;
      if Hu == "GuardCarried" then
      return false, "Guard is bringing it back";
    end;
    else
  end;
  xu = workspace:FindFirstChild(Cu);
    if xu then
      if xu:IsA("Model") then
      local yu, Uu, Ru = pcall(xu.GetBoundingBox, xu);
        if yu then
        Hu = D[28];
        Au = Hu(Uu.X, Uu.Y - Ru.Y / 2, Uu.Z);
        else
      end;
      else
    end;
    else
  end;
  Hu = D[28];
    if Hu(Au.X - tu.X, 0, Au.Z - tu.Z).Magnitude > 400 then
    return false, "Egg went back to its nest";
  end;
  Hu = D[15];
  xu = Hu();
    if xu and xu.Anchored then
    D[13](vu);
    else
      if Qu > 0 and os.clock() - Qu > 0.6 then
      Qu = 0;
        gu(Au, function() local yu = vu();
        local vu;
          if yu then
          local Uu = D[21];
          vu = not Uu(Cu);
          else
          vu = yu;
        end;
        return vu;
      end, 3, 3, 0.95);
      else
        if xu then
        Hu = D[8];
        local yu, vu, Uu, Ru = Hu(), D[26], D[27], D[28];
        vu(Uu(Au + Ru(0,(yu and yu.HipHeight or 2) + 1, 0)) * Yu);
      end;
    end;
  end;
    if os.clock() >= cu then
    cu = os.clock() + 0.15;
    local yu, vu = fireproximityprompt;
      if yu then
      Hu = fu[31];
      vu =(Hu(Au));
      else
      vu = yu;
    end;
      if vu then
        pcall(function() vu.HoldDuration = 0;
        fireproximityprompt(vu);
      end);
    end;
    else
  end;
    if Eu < 3 then
    Eu += 1;
      task.spawn(function() local yu = D[22];
      local vu, vu = yu("Egg", "CarryFieldEgg", Cu);
      Eu -= 1;
      vu = type(vu) == "string" and vu:lower() or "";
        if vu:find("gameplay area") then
          if Qu == 0 then
          Qu = os.clock();
        end;
        else
        Qu = 0;
      end;
        if vu:find("trusted") or vu:find("closer") then
          if ou == 0 then
          ou = os.clock();
        end;
        else
        ou = 0;
      end;
    end);
    else
  end;
    if ou > 0 then
      if os.clock() - ou > 4 then
      return false, "Server pulled you back";
    end;
  end;
    if os.clock() >= su then
    su = os.clock() + 1;
    xu, Hu = D[18], false;
      for yu, yu in pairs(xu()) do
      Hu = if type(yu) == "table" then
        if yu.Uid == Cu then
        yu.State ~= "Slot"
        else
        Hu
        else
        Hu;
      end;
        if not Hu then
        return false, "Egg went back to its nest";
      end;
      else
    end;
    Hu = D[23];
    Hu();
  end;
  cu = D[21];
    if not(cu(Cu)) then
    return false;
  end;
  Au = D[11];
  Au("Crossing into base");
    for yu = 1, 2, 1 do
    cu, qu, yu, nu = os.clock(), D[26], D[27], D[47];
    qu(yu(nu()) * Yu);
      while true do
      local vu, vu, qu = D[32], os.clock() - cu < 1.5 + D[32]() * 3 and fu[48] < cu;
        if vu then
        Au = D[21];
        qu =(Au(Cu));
        else
        qu = vu;
      end;
        if not qu then
        break;
      end;
      yu = D[23];
      yu();
    end;
      if fu[48] >= cu then
      return true;
    end;
    local vu = D[21];
      if not(vu(Cu)) then
      return nil;
    end;
    vu = D[11];
    vu("Not counted yet, crossing again");
    vu, yu = D[26], D[27];
    vu(yu(tu) * Yu);
    yu = 0;
      while true do
      vu = D[32];
        if not(yu < 0.3 + vu()) then
        break;
      end;
      local Cu = D[23];
      yu += Cu();
    end;
  end;
  return false;
end;
local yu, Cu, vu, qu, tu, Yu, cu, nu, su, Eu, ou = I:Jy(15, 16, {[1] = D,[15] = D,[20] = D,[16] = D,[13] = D,[10] = fu,[12] = fu,[11] = D,[26] = D,[27] = D,[23] = D,[28] = D,[53] = D,[34] = D,[21] = D,[22] = D,[43] = fu,[24] = D,[32] = D,[54] = D }, L, u, nil), { }, { }, { }, 0, { }, 0, false, { }, 0, D[20];
  ou.indexMissing = function() if os.clock() > Eu then
  Eu, su = os.clock() + 30, { };
  local Eu, ou, ou, Qu = next, D[34], type(D[34].Areas) == "table";
    if ou then
    local Uu = D[34];
    Qu = Uu.Areas.Directory;
    else
    Qu = ou;
  end;
  ou = Qu or { };
    for Uu, Au in Eu, ou, nil do
    Uu, Qu = ipairs, type(Au) == "table" and type(Au.DropTable) == "table" and Au.DropTable or { };
      for Eu, ou in Uu(Qu) do
      Eu = type(ou) == "table" and(ou[1] or ou.Category);
      local Qu = Eu and(v(Eu));
        if Qu then
          if(tonumber(ou[2] or ou.Weight) or 1) > 0 then
            if Qu.DontRoll then
              if Au.IndexIncludeDontRoll then
              su[Eu] = true;
            end;
            else
            su[Eu] = true;
          end;
        end;
      end;
    end;
  end;
    pcall(function() local Eu, ou = ipairs, I[118](require(X.Data.HalloweenIndex).GetSections());
      for Qu, Uu in Eu(I:Vy(ou)) do
      local Eu, ou = ipairs, Uu.Entries or { };
        for Uu, Uu in Eu(ou) do
        Qu = su;
        Qu[Uu.AssetId] = true;
      end;
    end;
  end);
end;
local Eu = D[67];
local ou, Qu = Eu(), { };
local Eu, Uu = ou and type(ou.Index) == "table" and ou.Index or { }, su;
  for su in next, Uu, nil do
    if Eu[su] ~= true then
    Qu[su] = true;
  end;
end;
return Qu;
end;
local su = { };
local Eu, ou = - 1, D[20];
  ou.limitedMissing = function() if os.clock() > Eu then
  Eu, su = os.clock() + 30, { };
  local Eu = { "Flurry Finch", "Glacier Claw", "Rime Ram", "Glacierfin", "Snowbreaker", "Whiteout Ryu", "Splinterfang", "Black Ice Lizard", "Iceroot Boar", "Bergbreaker", "Nightclaw", "Blackglass Wyvern", "Polar Waddle", "Quartzback", "Spectrum Prowler", "Boreal Coil", "Prismtusk", "Borealis Hydra" };
    for ou, ou in ipairs(Eu) do
      if v(ou) then
      su[ou] = true;
    end;
  end;
end;
local Eu = D[67];
local ou, Qu = Eu(), { };
local Eu, Uu = ou and type(ou.Index) == "table" and ou.Index or { }, su;
  for su in next, Uu, nil do
    if Eu[su] ~= true then
    Qu[su] = true;
  end;
end;
return Qu;
end;
local su = D[20];
  su.missAll = function() local su = D[25];
  local Eu, ou = su.placeIdx;
    if Eu then
    su = nil;
    su, ou = D[20], table.clone(D[20].indexMissing());
    else
    ou = Eu;
  end;
  Eu, su = ou or { }, D[25];
    if su.placeLim then
    local su, ou = next, D[20];
    local Qu, Uu = ou.limitedMissing();
      for ou in su, Qu, Uu do
      Eu[ou] = true;
    end;
  end;
  return Eu;
end;
  local function su() if os.clock() < cu then
  local Eu = Yu;
  return Eu;
end;
cu, Yu = os.clock() + 5, { };
local cu = D[67];
local Eu = cu();
  if not(Eu) then
  cu = Yu;
  return cu;
end;
local ou, Qu, Uu = type(Eu.Index) == "table" and Eu.Index or { }, { }, { "Inventory", "EggInventory" };
  for Au, Au in ipairs(Uu) do
    for Hu, Hu in next, type(Eu[Au]) == "table" and Eu[Au] or { }, nil do
      if type(Hu) == "table" then
      Qu[Hu.Category or Hu.AssetCategory or ""] = true;
    end;
  end;
end;
Eu = D[34];
cu, Uu = Eu.Areas, next;
Eu = type(cu) == "table" and cu.Directory or { };
  for Au, Hu in Uu, Eu, nil do
  cu, Au = ipairs, type(Hu) == "table" and type(Hu.DropTable) == "table" and Hu.DropTable or { };
    for Eu, Uu in cu(Au) do
    Eu = type(Uu) == "table" and(Uu[1] or Uu.Category);
    local cu = Eu and(v(Eu));
    local Au, xu = cu and(tonumber(Uu[2] or Uu.Weight) or 1) > 0;
      if Au then
      Uu = cu.DontRoll;
      xu = if Uu then
      Hu.IndexIncludeDontRoll
      else
      not Uu;
      else
      xu = Au;
    end;
      if xu then
        if ou[Eu] ~= true then
          if not(Qu[Eu]) then
          Yu[Eu] = true;
        end;
      end;
    end;
  end;
end;
ou = Yu;
return ou;
end;
wu = D[20];
wu.indexNeeds = su;
pu = D[20];
pu.pick = { };
hu = D[20];
hu.skip = { };
local pu, hu = {["Lowest value"] = "lo",["Best rarity"] = "r",["Best mutation"] = "mv", Biggest = "s", Closest = "near" }, { };
local Yu = workspace:FindFirstChild("AreaEggSlotsClient");
  local function cu(Eu) if Eu.State == "Dropped" or Eu.State == "Carried" then
  local ou = workspace:FindFirstChild(Eu.Uid) or Yu and Yu:FindFirstChild(Eu.Uid);
    local Yu, Qu = pcall(function() return ou:GetPivot().Position;
  end);
    if Yu then
      if Qu then
      return Qu;
    end;
  end;
end;
return Eu.BottomCFrame.Position;
end;
  local function Yu(Eu, ou, Qu, Uu, Au, Hu) local xu = hu[ou];
  if if xu then
  xu.r ~= Eu
  else
    not xu then
    xu = { r = Eu, e = Y(Eu) };
    hu[ou] = xu;
    else
  end;
  local Ru, Mu, Mu = xu.e, D[20], table.find(D[20].pick, ou);
  local xu, Ou = Mu and "pick" or Qu and Qu[Ru.cat] and "index" or Uu and(Uu(Ru));
    if xu then
    Ou = xu;
    else
    Uu = D[70];
    Ou = Uu(iu, Ru) and "filter";
  end;
  Qu, Uu = Mu ~= nil;
    if Qu then
    Uu = Qu;
    else
    xu = D[20];
    local iu = xu.skip[ou];
    local Bu = if iu then
    not iu
    else
    Ou;
      if Bu then
      iu = D[25];
      local _u = iu.zones;
      local iu = not _u;
        if _u then
        local _u = D[25];
        Uu = _u.zones[tostring(Eu.AreaId):gsub("%s", "")];
        else
        Uu = iu;
      end;
      else
      Uu = Bu;
    end;
  end;
  Ru.tg = Uu or false;
  Ru.kind = Ru.tg and Ou or nil;
  Qu, xu = Eu.State == "Carried" and tonumber(Eu.CarrierUserId);
    if Qu then
    Uu = D[1];
    xu = Qu ~= Uu.UserId;
    else
    xu = Qu;
  end;
  Ru.held = xu and g:GetPlayerByUserId(Qu) or nil;
  local iu, Uu, Bu, _u = cu(Eu), Ru.n, Ru.tg;
    if Bu then
    xu = D[20];
    _u =(100 -(xu.rank["Steal:" .. Ou] or 9)) * 1000 -(Mu or 0);
    else
    _u = Bu;
  end;
  xu, Qu = _u or 0, - Ru.v;
  Ru.Uid = ou;
  Ru.Pos = iu;
  Ru.Name = Uu;
  Ru.b = xu;
  Ru.lo = Qu;
    if Au == "near" then
    xu = nil;
      if Hu then
      Uu = D[28];
      xu = - Uu(Ru.Pos.X - Hu.X, 0, Ru.Pos.Z - Hu.Z).Magnitude;
      else
      xu = Hu;
    end;
    Ru.near = xu or 0;
  end;
    if Au == "mv" then
      if not(Ru.mv) then
      Ru.mv = #Ru.m > 0 and Ru.v / math.max(t(Ru.cat, Ru.s, { }), 1) or 1;
    end;
  end;
  return Ru;
end;
local iu = D[20];
  iu.atSafe = function(iu) local Eu = D[25];
    if Eu.dropSafe ~= true then
    return false;
    elseif type(iu) ~= "table" then
    return false;
    elseif iu.State == "Carried" then
    return false;
  end;
  Eu = workspace:FindFirstChild("AreaEggSlotsClient");
  local ou = Eu and Eu:FindFirstChild(tostring(iu.Uid)) or workspace:FindFirstChild(tostring(iu.Uid));
  Eu = ou and ou:IsA("Model") and ou:GetPivot().Position or typeof(iu.BottomCFrame) == "CFrame" and iu.BottomCFrame.Position;
  ou, iu = Eu ~= nil;
    if ou then
    local Qu;
    Qu, iu = D[24], Eu.X < D[24]().X + 50;
    else
    iu = ou;
  end;
  return iu;
end;
  local function iu(Eu, ou) local Qu, Uu = { }, os.clock();
  if if Eu then
  not Eu
  else
    H() <= 0 then
    tu = Uu;
    local Au = nu;
    local Hu, xu = not Au;
      if Au then
      xu = Hu;
      else
      local Ru = D[22];
      xu = Ru("Cycle", "IsNightPhase", V());
    end;
      if xu then
      nu, qu = true, { };
      Hu, Au = pairs, D[18];
      local xu = I[118](Au());
        for Au, Ru in Hu(I:Vy(xu)) do
          if type(Ru) == "table" then
            if Ru.Uid then
            Au = qu;
            Au[Ru.Uid] = true;
          end;
        end;
      end;
    end;
      if not(ou) then
      return Qu;
    end;
  end;
    if Uu - tu > 8 then
    nu = false;
  end;
  local nu = D[25];
  local Au, Hu = nu.index and su(), D[20];
  local su, xu = Hu.wantEgg, D[25];
  local Ru = pu[xu.order] or "v";
  nu, xu, Hu = Uu - tu > 8, { }, D[15];
  local tu = Hu();
  Hu = nil;
    if tu then
    local Mu = D[15];
    Hu = Mu().Position;
    else
    Hu = tu;
  end;
  local Mu, Ou = pairs, D[18];
  local Bu, _u = I[118](Ou()), 0;
    for Zu, Pu in Mu(I:Vy(Bu)) do
    Zu = type(Pu) == "table" and Pu.Uid;
    tu, Ou = type(Zu) == "string";
      if tu then
      local Bu, Fu = Pu.State == "Slot" or Pu.State == "Dropped" or Pu.State == "GuardCarried";
        if Bu then
        Fu = Bu;
        else
        local bu = D[20];
        Fu = Zu == bu.mgUid and Pu.State ~= "Carried" and Pu.State ~= "Claimed";
      end;
      Bu = nil;
        if Fu then
        Bu = Fu;
        else
        local bu;
          if Eu then
          local ru = D[20];
          bu = Zu == ru.curUid;
          else
          bu = Eu;
        end;
        Bu = bu and Pu.State == "Carried";
      end;
        if Bu then
        Ou = Bu;
        else
        local Bu, bu = Pu.State == "Carried";
          if Bu then
          Fu = tonumber(Pu.CarrierUserId);
          local ru;
            if Fu then
            ru = Fu;
            else
            local Fu = D[1];
            ru = Fu.UserId;
          end;
          local Fu = D[1];
          bu = ru ~= Fu.UserId;
          else
          bu = Bu;
        end;
          if bu then
          Bu = nil;
            if Eu then
            Bu = Eu;
            else
            local Fu = D[25];
            Bu = Fu.thief;
          end;
          local Fu;
            if Bu then
            Fu = Bu;
            else
            local Bu;
            Bu, Fu = D[20], table.find(D[20].pick, Zu);
          end;
            if Fu then
            Ou = Fu;
            else
            local Bu = D[20];
            local Fu = Zu == Bu.chaseUid;
              if Fu then
              Bu = nil;
              Bu, Ou = D[20], os.clock() -(D[20].chaseAt or 0) < 120;
              else
              Ou = Fu;
            end;
          end;
          else
          Ou = bu;
        end;
      end;
      else
      Ou = tu;
    end;
    local Bu, Fu = Ou and not Zu:find("^FirstAreaEgg") and typeof(Pu.BottomCFrame) == "CFrame";
      if Bu then
        if Eu then
        Fu = Eu;
        else
        local bu = D[20];
        Fu = not bu.atSafe(Pu);
      end;
      else
      Fu = Bu;
    end;
      if Fu then
      xu[Zu] = true;
      _u = if qu[Zu] then
      _u + 1
      else
      _u;
      local Fu, Fu = D[20], table.find(D[20].pick, Zu);
      Bu = nil;
        if Eu then
        Bu = Eu;
        else
        local bu;
          if Fu then
          bu = Fu;
          else
          local ru =(Cu[Zu] or 0) < Uu;
            if ru then
            local Im = D[25];
            bu = not(Im.dropSafe == true and(vu[Zu] or 0) >= Uu);
            else
            bu = ru;
          end;
        end;
        Bu = bu and(nu or not qu[Zu] or Fu);
      end;
        if Bu then
        Fu = Yu(Pu, Zu, Au, su, Ru, Hu);
          if Eu then
          Qu[#Qu + 1] = Fu;
          elseif Fu.tg then
          local qu = D[25];
            if qu.steal then
            Qu[#Qu + 1] = Fu;
            elseif Fu.kind == "wisp" then
            Qu[#Qu + 1] = Fu;
            elseif Fu.kind == "pick" then
            Qu[#Qu + 1] = Fu;
          end;
        end;
      end;
      else
    end;
  end;
    if ou then
    Ou = D[20];
    Ou.fieldFresh = _u <= 2;
  end;
    for qu in next, hu, nil do
      if not(xu[qu]) then
      hu[qu] = nil;
    end;
  end;
  Eu = D[20];
  Ou = #Eu.pick;
    for hu = Ou, 1, - 1 do
    tu = D[20];
      if not(xu[tu.pick[hu]]) then
      table.remove(D[20].pick, hu);
    end;
  end;
  nu, Mu = next, D[20];
  Eu = Mu.skip;
    for hu in nu, Eu, nil do
      if not(xu[hu]) then
      Hu = D[20];
      Hu.skip[hu] = nil;
    end;
  end;
    table.sort(Qu, function(hu, qu) if hu.b ~= qu.b then
    return hu.b > qu.b;
  end;
    if hu[Ru] ~= qu[Ru] then
    return hu[Ru] > qu[Ru];
  end;
  return hu.v > qu.v;
end);
return Qu;
end;
local hu = D[20];
  hu.sortKey = function() local hu = D[25];
  return pu[hu.order] or "v";
end;
local hu = D[20];
  hu.stealSort = function(hu) local qu = D[25];
  local tu = pu[qu.order] or "v";
    table.sort(hu, function(qu, Yu) if qu.b ~= Yu.b then
    return qu.b > Yu.b;
  end;
    if(qu[tu] or 0) ~=(Yu[tu] or 0) then
    return(qu[tu] or 0) >(Yu[tu] or 0);
  end;
  return qu.v > Yu.v;
end);
return hu;
end;
local hu;
local qu = 0;
  local function tu() if hu then
    if os.clock() - qu < 0.3 then
    local Yu = hu;
    return Yu;
  end;
end;
local Yu, nu, su = iu(false), os;
su, hu = nu.clock(), Yu;
qu = su;
nu = hu;
return nu;
end;
local qu = D[20];
  qu.fresh = function() hu = nil;
end;
local hu = D[20];
  hu.targetsSoon = function() return iu(false, true);
end;
local hu = D[20];
  hu.allEggs = function() return iu(true);
end;
Nu = D[20];
Nu.reach = Wu;
local hu = 115;
  pcall(function() hu = tonumber(require(X.Shared.Types.Eggs).MAX_INVENTORY) or hu;
end);
wu = D[20];
wu.bagMax = hu;
local wu = 0;
  local function iu() local qu = 0;
    for Yu in pairs(Q()) do
    qu += 1;
  end;
  local Yu = hu;
  return qu >= Yu;
end;
  local function hu(qu) if os.clock() - wu < 1 then
  return true;
end;
local Yu, nu = pairs, I[118](Q());
local su;
  for Eu, ou in Yu(I:Vy(nu)) do
    if type(ou) == "table" then
      if ou.Placement then
      else
      local Yu = D[20];
        if Yu.reserved[Eu] then
        else
        local Yu = D[20];
        local Qu, Uu = Yu.protect;
          if Qu then
          Yu = D[20];
          Uu = Yu.protect(Eu, ou);
          else
          Uu = Qu;
        end;
          if Uu then
          else
          Yu = Y(ou);
            if #Yu.m == 0 then
              if Yu.v < qu then
              Qu = D[25];
                if Yu.v <(Qu.bagMax or 1 / 0) then
                local ou = Yu.v;
                qu, su = ou, Eu;
                else
              end;
              else
            end;
            else
          end;
        end;
      end;
    end;
    else
  end;
end;
  if not(su) then
  return false;
end;
l("RE/PetSatchel/SellSelection", { Eggs = { su }, Assets = { } });
wu = os.clock();
nu = D[11];
nu("Sold a cheap egg to make room", "ok");
return true;
end;
local wu;
local qu = D[20];
  qu.bagCheck = function() wu = nil;
  local qu = D[25];
    if qu.bagSell then
      if iu() then
      hu(1 / 0);
    end;
  end;
end;
Vu = D[34];
  if Vu.Egg then
  Nu = D[34];
    if Nu.Egg.OwnerRefreshed then
    ku = D[34];
      d(ku.Egg.OwnerRefreshed, function(Vu) local ku = D[1];
        if Vu == ku.UserId then
        local Vu = D[25];
          if Vu.bagSell then
            if not(wu) then
            wu = true;
            task.defer(D[20].bagCheck);
          end;
        end;
      end;
    end);
  end;
end;
  function Tu.ready() if H() <= 0 then
  return nil;
  elseif(Tu.full or 0) > os.clock() then
  return nil;
end;
local Vu = tu()[1];
  if not(Vu) then
  return nil;
end;
local wu = D[20];
wu.stealNext = Vu.kind;
wu = D[20];
return wu.rank["Steal:" .. Vu.kind] or 9;
end;
local Vu = D[20];
  Vu.stealWants = function() local Vu = Tu.inq == true or D[4] == Tu;
  return Vu;
end;
  function Tu.want() local Vu = D[20];
  Vu.curUid = nil;
  Vu = H();
    if Vu <= 0 then
    tu();
    local wu = D[11];
    return wu("Waiting for daytime");
  end;
    if os.clock() - ju < 1.5 then
    return "wait";
  end;
    if(Tu.full or 0) > os.clock() then
    Vu = D[11];
    return Vu(Tu.fullTx or "Bag full, retrying soon", "warn");
  end;
  Vu = tu();
  Tu.empty = #Vu == 0 and(Tu.empty or os.clock()) or nil;
    if #Vu == 0 then
    local ju = D[11];
    return ju("No egg matches your targets");
  end;
  local ju, wu = ipairs;
    for ku, Nu in ju(Vu) do
      if Nu.held then
      ku = D[20];
        if ku.bat() then
        wu = Nu;
        break;
      end;
      else
      wu = Nu;
      break;
    end;
  end;
    if not(wu) then
    Vu = D[11];
    return Vu("Matching eggs are in other players' hands");
  end;
    if iu() then
    Vu = D[25];
      if Vu.bagSell then
        if hu(wu.v) then
        return "wait";
      end;
    end;
    Tu.full = os.clock() + 30;
    local iu, ku = D[11], D[25];
    return iu(ku.bagSell and "Bag is full, no cheaper egg to sell" or "Bag full, place or sell eggs", "warn");
  end;
  Vu, ju = D[20];
  ju, Vu.rank.Steal = D[20], D[20].rank["Steal:" .. wu.kind] or 9;
  return wu;
end;
  local function ju(Vu) local wu = D[18];
  local iu = wu();
    if type(iu[Vu]) == "table" then
    return iu[Vu];
  end;
    for wu, wu in pairs(iu) do
      if type(wu) == "table" then
        if wu.Uid == Vu then
        return wu;
      end;
    end;
  end;
end;
  local function Vu(wu) local iu = ju(wu);
  local ku, Nu = iu and iu.State == "Carried" and g:GetPlayerByUserId(tonumber(iu.CarrierUserId) or 0);
    if ku then
    iu = D[1];
    Nu = ku ~= iu;
    else
    Nu = ku;
  end;
  iu = Nu and ku.Character and ku.Character:FindFirstChild("HumanoidRootPart");
    if iu then
    return iu, ku;
  end;
  Nu = workspace:FindFirstChild(wu);
    if not Nu then
    return;
  end;
  wu, ku = ipairs, I[118](Nu:GetDescendants());
    for qu, Yu in wu(I:Vy(ku)) do
      if Yu:IsA("JointInstance") or Yu:IsA("WeldConstraint") or Yu:IsA("RigidConstraint") then
      iu, qu = ipairs, { Yu.Part0, Yu.Part1 };
        for wu, Yu in iu(qu) do
        local iu, qu = Yu and not Yu:IsDescendantOf(Nu) and Yu:FindFirstAncestorOfClass("Model");
          if iu then
          wu = D[1];
          qu = iu ~= wu.Character;
          else
          qu = iu;
        end;
        wu = qu and(g:GetPlayerFromCharacter(iu));
          if wu then
          return iu:FindFirstChild("HumanoidRootPart") or Yu, wu;
        end;
      end;
    end;
  end;
  ku = Nu:FindFirstChild("Hitbox", true);
  local wu, iu, qu, Yu, nu = ku and ku.Position or Nu:GetPivot().Position, ipairs, I[118](g:GetPlayers()), 40;
    for ku, su in iu(I:Vy(qu)) do
    ku = D[1];
    Nu = su ~= ku and su.Character and su.Character:FindFirstChild("HumanoidRootPart");
      if Nu then
        if(Nu.Position - wu).Magnitude < Yu then
        ku =(Nu.Position - wu).Magnitude;
        Yu, nu = ku, su;
        else
      end;
      else
    end;
  end;
    if nu then
    return nu.Character.HumanoidRootPart, nu;
  end;
end;
  local function wu(iu) local ku = ju(iu);
  local Nu, qu = ku and ku.State == "Carried";
    if Nu then
    iu = nil;
    iu, qu = D[1],(tonumber(ku.CarrierUserId) or 0) ~= D[1].UserId;
    else
    qu = Nu;
  end;
  return qu;
end;
local iu, ku = { }, D[20];
    ku.unblock = function() for ku, Nu in next, Cu, nil do
      if Nu - os.clock() <= 20 then
      Cu[ku] = nil;
    end;
  end;
  table.clear(iu);
end;
  local function ku(Nu, qu, Yu) local nu, su = Nu.Uid, D[1];
  local Eu, ou = su.Character, D[8];
  local Qu, Uu = ou(), D[25];
  su, ou = Uu.thief or Nu.kind == "pick";
    if su then
    ou = su;
    else
    Uu = D[20];
    ou = nu == Uu.chaseUid;
  end;
    if ou then
      if(iu[nu] or 0) > os.clock() then
      return false, "Taken by someone";
    end;
    else
    return false, "Taken by someone";
  end;
  ou = D[20];
    if not(ou.bat()) then
    return false, "No bat to take it back";
  end;
  Uu = D[20];
    if Uu.invisible() then
    su = D[11];
    su("Turning visible to take " .. Nu.Name .. " back");
    ou = D[20];
    ou.keepVis = os.clock() + 120;
    local Au = D[20];
      if Au.body(false) then
        if not(qu()) then
        return false, "visible";
      end;
      else
      return false, "visible";
    end;
  end;
    if D[13](qu) then
    su = D[14];
      if not(su(qu)) then
      return false, "Stuck on treadmill";
    end;
    else
    return false, "Stuck on treadmill";
  end;
  Uu, ou = Vu(nu), D[15];
  su = ou();
    if Uu then
      if su then
        if(Uu.Position - su.Position).Magnitude > 700 then
        ou = D[11];
        ou("Ragdoll jump to the carrier");
          mu(function() local Au = Vu(nu);
          local Hu;
            if Au then
            local xu;
            xu, Hu = D[28], Au.Position + D[28](0, 3, 0);
            else
            Hu = Au;
          end;
          return Hu;
        end, qu);
      end;
    end;
  end;
  su = D[20];
  su.godHunt = true;
  local Au;
  ou = D[61];
    local function Hu(xu) if Au then
    pcall(D[20].huntStep, Au[1], Au[2], xu);
  end;
end;
local xu, Ru, Mu = ou.PreSimulation:Connect(Hu), os.clock(), false;
Hu, ou = 0, 0;
  while true do
  su = qu();
  local Ou;
    if su then
    local Bu = D[1];
    Ou = Bu.Character == Eu;
    else
    Ou = su;
  end;
    if not(Ou and os.clock() - Ru < 90) then
    break;
  end;
  local Bu, _u = D[21], Mu;
    if Bu(nu) then
    Mu = true;
    break;
  end;
  Ou = ju(nu);
  if if Ou then
  Ou.State ~= "Carried"
  else
    not Ou then
    Mu = Ou ~= nil and(Ou.State == "Slot" or Ou.State == "Dropped");
    break;
  end;
  Ou, Bu = Vu(nu);
  local Vu, Zu = Ou and Bu;
    if Vu then
    local Pu = D[16];
    Zu = not Pu(Ou.Position);
    else
    Zu = Vu;
  end;
  Au = Zu and { Bu, Ou } or nil;
    if not Au and Qu then
    Qu.PlatformStand = false;
  end;
  Hu = Ou and 0 or Hu;
  Vu = D[11];
  Vu(Ou and(Au and("Chasing %s for %s"):format(Bu.DisplayName, Nu.Name) or "The carrier reached their base") or "Looking for the egg carrier");
  Vu = D[23];
  Zu = Vu();
    if Ou then
    else
    Hu += Zu;
      if Hu >= 3 then
      Mu, Uu = _u, Ou;
      break;
    end;
  end;
  ou = Ou and not Au and ou + Zu or 0;
    if ou > 1.5 then
    iu[nu] = os.clock() + 60;
    Mu, Uu = _u, Ou;
    break;
  end;
  Uu = Ou;
end;
Au = nil;
xu:Disconnect();
su = D[20];
su.godHunt = false;
  if Qu then
  Qu.PlatformStand = false;
end;
xu, ou = Mu and(qu());
  if xu then
  su = D[1];
  ou = su.Character == Eu;
  else
  ou = xu;
end;
  if ou then
    local function Vu(ou) local Au = D[11];
    Au(Nu.Name .. " went back to its nest, going for it");
    Nu.Pos = ou.BottomCFrame.Position;
    ou, Au = Wu(Nu, qu);
      if ou then
      return lu(nu, qu, Nu.Pos);
    end;
    return ou, Au;
  end;
  Qu = D[21];
  Uu, Hu = Qu(nu), ju(nu);
  if(if Uu then
  not Uu
  else
    Hu) and Hu.State == "Slot" then
    Uu =(Vu(Hu));
    else
      if Uu then
      else
        if Hu then
        su = D[11];
        su("The egg fell, taking it");
        local su, ou, Qu, Au = cu(Hu), D[26], D[27], D[28];
        ou(Qu(su + Au(0, 3, 0)));
        Uu =(lu(nu, qu, su));
        else
      end;
    end;
      if Uu then
      Eu = D[22];
      Eu("Egg", "DropFieldEgg", "PlayerRequest");
      xu = 0;
        while true do
        Ru = D[23];
        xu += Ru();
        Hu = ju(nu);
        local su = D[32];
          if xu > 1 + su() or not Hu or Hu.State ~= "Carried" then
          break;
        end;
      end;
        if Hu then
          if Hu.State == "Dropped" then
          local su;
          Uu, su = lu(nu, qu, cu(Hu)), ju(nu);
          Hu = su;
          else
        end;
        else
      end;
      local cu = D[21];
      Uu = if cu(nu) then
      Uu
      else
        if Hu then
          if Hu.State == "Slot" then
          Vu(Hu)
          else
          Uu
          else
          Uu;
          else
        end;
      end;
        if Uu then
        local Vu, cu = Ku(nu, qu);
          if not(Vu) then
            if qu() then
              if(Yu or 0) < 4 then
                if wu(nu) then
                return ku(Nu, qu,(Yu or 0) + 1);
              end;
            end;
          end;
        end;
        return Vu, cu;
      end;
    end;
    iu[nu] = math.max(iu[nu] or 0, os.clock() + 0.5);
    return false, Mu and "Could not take the fallen egg" or "The carrier got away with the egg";
  end;
    function Tu.run(Vu, iu) local Nu = D[20];
    Nu.stealKind = Vu.kind;
    Nu = D[20];
    Nu.flyY = nil;
    Nu = D[20];
    Nu.curArea = tostring(Vu.a);
    Tu.cv = Vu.v;
    Nu = D[20];
    Nu.curUid = Vu.Uid;
    Nu = D[20];
      if Nu.hud then
      local qu = D[20];
      qu.hud.Refresh();
    end;
    Nu = D[21];
    local qu = Nu();
    Nu = nil;
      if qu then
      local Yu = D[21];
      Nu = not Yu(Vu.Uid);
      else
      Nu = qu;
    end;
      if Nu then
      qu = D[22];
      qu("Egg", "DropFieldEgg", "PlayerRequest");
      local Yu = 0;
        while true do
        local cu = D[21];
          if not(cu() and Yu < 1.5) then
          break;
        end;
        cu = D[23];
        Yu += cu();
      end;
    end;
    qu = D[46];
    qu.cur = Vu.Name;
    qu = D[20];
      if qu.greenLight then
      Nu = D[20];
      Nu.greenLight(Vu.Uid, iu);
    end;
    qu = D[1];
    local Yu, cu, nu, su, Eu, ou = qu.Character, iu, false;
    Nu = D[25];
    local Qu, Uu = pu[Nu.order] or "v";
      local function pu() if not(Uu) then
      local Au = D[21];
        if not(Au()) then
          if os.clock() >=(Tu.bcAt or 0) then
          Tu.bcAt = os.clock() + 0.3;
          local Au = tu()[1];
            if Au then
              if Au.Uid ~= Vu.Uid then
                if not(Au.held) then
                  if Au.b > Vu.b then
                  Uu = Au;
                  elseif Au.b == Vu.b then
                    if Qu ~= "near" then
                      if(Au[Qu] or 0) >(Vu[Qu] or 0) then
                      Uu = Au;
                      elseif Au[Qu] == Vu[Qu] then
                        if Au.v > Vu.v then
                        Uu = Au;
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
    local tu = if Uu then
    not Uu
    else
    iu();
    return tu;
  end;
  Nu = D[25];
  local tu, Qu = Nu.adminSteal;
    if tu then
    Qu = tu;
    else
    Nu = nil;
    Nu, Qu = D[20], Vu.Uid == D[20].mgUid;
  end;
    if Qu and(zu()) then
    su = yu(Vu, iu);
      if su then
      tu = fu[43];
        if tu() then
        vu[Vu.Uid] = os.clock() + 300;
      end;
      Nu, qu = D[11], fu[43];
      Nu(qu() and "Dropped " .. Vu.Name .. " at the safe zone" or "Stole " .. Vu.Name, "ok");
      return;
    end;
    local yu = D[21];
      if yu() then
      local Au = D[22];
      Au("Egg", "DropFieldEgg", "PlayerRequest");
    end;
      if iu() then
      yu = D[1];
        if yu.Character ~= Yu then
        return;
      end;
      else
      return;
    end;
    else
    local yu = D[25];
      if yu.adminSteal then
        iu = function() local yu = D[21];
          if not(yu()) then
            if zu() then
            nu = true;
            return false;
          end;
        end;
        return cu();
      end;
      else
    end;
  end;
  Nu = D[20];
  Nu.tpOv = nil;
  tu = D[20];
  Nu, Qu = tu.tpLost(Vu.Uid), D[20];
  local yu, Au, Hu, xu = Qu.tpCodium(), os.clock(), D[20], D[25];
  tu, Qu = xu.moveTo == "Teleport";
    if tu then
    xu = nil;
    xu, Qu = D[20], table.find(D[20].TZ, tostring(Vu.a)) ~= nil;
    else
    Qu = tu;
  end;
  tu = nil;
    if Qu then
    xu = nil;
    xu, tu = D[25], table.find(D[25].tpZones or { }, tostring(Vu.a)) ~= nil;
    else
    tu = Qu;
  end;
  Qu = nil;
    if tu then
    xu = D[15];
    Qu = xu() ~= nil;
    else
    Qu = tu;
  end;
  Hu.tpNow = Qu and not(yu and Nu >= 6);
  Hu, Qu, xu = D[20], D[20], D[20];
  qu, tu = xu.tpNow and yu and Nu >= 2;
    if qu then
    local Ru, Mu = Nu >= 5;
      if Ru then
      xu = D[20];
      Mu = xu.TPM[1];
      else
      Mu = Ru;
    end;
    Ru = nil;
      if Mu then
      Ru = Mu;
      else
      local Ou = D[20];
      local Bu = Ou.tpRapid();
        if Bu then
        Ou = D[20];
        Ru = Ou.TPM[2];
        else
        Ru = Bu;
      end;
    end;
      if Ru then
      tu = Ru;
      else
      Mu = D[20];
      tu = Mu.TPM[3];
    end;
    else
    tu = qu;
  end;
  Hu.tpOv, Qu.agForce = tu or nil, yu and Nu >= 5;
  Qu, Hu = yu and Nu >= 2;
    if Qu then
    xu = D[20];
    Hu = xu.tpOv or Nu >= 6;
    else
    Hu = Qu;
  end;
    if Hu then
    qu, tu, xu = D[11], Nu >= 6 and "Walk";
      if tu then
      xu = tu;
      else
      Qu = D[20];
      xu = Qu.tpOv;
    end;
    local Ru = D[20];
    qu("Lost " .. Nu .. " times, trying " .. xu ..(Ru.agForce and " with Anti Guard" or ""));
  end;
    if yu then
      if Nu >= 6 then
      xu = D[20];
      xu.tpFail[Vu.Uid][2] = os.clock();
    end;
  end;
    if Vu.held then
    Eu = "Taken by someone";
    else
    qu = D[20];
      if qu.tpNow then
      ou = true;
      xu, tu = Gu(Vu, pu);
        if tu == "grabbed" then
        su, Eu = Ku(Vu.Uid, iu);
        else
        su, Eu = xu, tu;
      end;
        if su then
        else
          if iu() then
          Qu = D[1];
            if Qu.Character == Yu then
              if wu(Vu.Uid) then
              local Gu, Ru = D[20], D[20];
              Gu.chaseUid, Ru.chaseAt = Vu.Uid, os.clock();
              su, Eu = ku(Vu, iu);
              else
                if Eu == "Dropped on the way" then
                Hu = fu[51];
                  if Hu(Vu.Uid, iu) then
                  su, Eu = Ku(Vu.Uid, iu);
                  else
                end;
                else
              end;
            end;
            else
          end;
          else
        end;
      end;
      local Gu = D[20];
      Gu.tpOv = nil;
      local Ru, Mu = if su then
      not su
      else
      yu;
        if Ru then
        Gu = D[20];
        Mu =(Gu.gotAt[Vu.Uid] or 0) >= Au;
        else
        Mu = Ru;
      end;
      Ru = Mu and ju(Vu.Uid);
      Mu = Ru and(Ru.State == "GuardCarried" or Ru.State == "Slot");
        if Mu then
        Gu = D[20];
        Gu.tpFail[Vu.Uid] = { Nu + 1, os.clock() };
      end;
      else
        for Gu = 1, 2, 1 do
        local Ru, Mu = Wu(Vu, pu);
          if Ru then
          su, Eu = Ru, Mu;
          break;
          elseif Mu == "Taken by someone" then
          su, Eu = Ru, Mu;
          break;
          else
          Gu = D[1];
            if Gu.Character ~= Yu then
            su, Eu = Ru, Mu;
            break;
            elseif iu() then
            local Wu = D[29];
              if not(Wu()) then
              su, Eu = Ru, Mu;
              break;
            end;
            else
            su, Eu = Ru, Mu;
            break;
          end;
        end;
        Gu = D[11];
        Gu("Knocked down, trying again");
        su, Eu = Ru, Mu;
      end;
        if su then
        local Wu = D[18];
          for Gu, Gu in pairs(Wu()) do
            if type(Gu) == "table" then
              if Gu.Uid == Vu.Uid then
                if Gu.State ~= "Slot" then
                  if Gu.State ~= "Dropped" then
                  local Wu, Gu = false, "Taken by someone";
                  su, Eu = Wu, Gu;
                  else
                end;
                else
              end;
              else
            end;
            else
          end;
        end;
        else
      end;
    end;
  end;
  qu = nil;
    if Uu then
    pu = D[21];
    qu = not pu();
    else
    qu = Uu;
  end;
    if qu then
    pu = D[11];
    pu("Better egg: " .. tostring(Uu.Name) .. ", switching");
    return;
  end;
    if Eu == "Taken by someone" then
    Nu, Hu = D[20], D[20];
    Nu.chaseUid, Hu.chaseAt = Vu.Uid, os.clock();
    su, Eu = ku(Vu, iu);
    else
      if su then
        if ou then
        else
        Qu, tu = lu(Vu.Uid, iu, Vu.Pos, true);
        Au, qu = nil;
          if Qu then
          Au, qu = Ku(Vu.Uid, iu);
          else
          Au, qu = Qu, tu;
        end;
          if Au then
          su, Eu = Au, qu;
          else
            if iu() then
              if wu(Vu.Uid) then
              yu, pu = D[20], D[20];
              yu.chaseUid, pu.chaseAt = Vu.Uid, os.clock();
              su, Eu = ku(Vu, iu);
              else
              su, Eu = Au, qu;
            end;
            else
            su, Eu = Au, qu;
          end;
        end;
      end;
      else
    end;
  end;
  xu = nil;
    if nu then
    Nu = D[21];
    xu = not Nu();
    else
    xu = nu;
  end;
    if xu then
      if cu() then
      Hu = D[1];
        if Hu.Character == Yu then
        tu = D[11];
        tu("Admin treadmill is up, switching to Instant steal");
        return Tu.run(Vu, cu);
      end;
    end;
  end;
  pu = D[21];
    if pu() then
    Nu = D[1];
      if Nu.Character == Yu then
        if not(su) then
        xu = fu[43];
          if not(xu()) then
          qu = D[22];
          qu("Egg", "DropFieldEgg", "PlayerRequest");
        end;
      end;
    end;
  end;
    if su then
    Hu = D[20];
      if Hu.chaseUid == Vu.Uid then
      Au = D[20];
      Au.chaseUid = nil;
    end;
  end;
    if not(su) then
    tu, qu, Qu = ju(Vu.Uid), 0;
      if ou then
      Hu = nil;
      Hu, Qu = D[25], tostring(D[25].tpDel):lower() ~= "walk";
      else
      Qu = ou;
    end;
      if Qu then
      qu = 12;
      else
        if tu then
          if tu.State == "GuardCarried" then
          pu = D[11];
          pu("Waiting for the guard to bring " .. Vu.Name .. " back");
        end;
      end;
    end;
      while iu() and qu < 12 do
      Au = ju(Vu.Uid);
        if Au then
          if not(Au.State == "GuardCarried") then
          break;
        end;
        else
        break;
      end;
      xu = D[23];
      qu += xu();
    end;
  end;
    if Eu == "visible" then
    return;
  end;
  qu, Au, Hu = Eu == "Egg went back to its nest", D[20], table.find(D[20].pick, Vu.Uid);
    if su then
      if Hu then
      table.remove(D[20].pick, Hu);
    end;
    yu, xu = D[11], fu[43];
    yu(xu() and "Dropped " .. Vu.Name .. " at the safe zone" or "Stole " .. Vu.Name, "ok");
    tu = fu[43];
    Nu = tu() and iu() and ju(Vu.Uid);
      if Nu then
        if Nu.State == "Dropped" then
        vu[Vu.Uid] = os.clock() + 300;
      end;
    end;
    elseif Eu == nil and su == nil then
    pu = D[11];
    pu("Sent " .. Vu.Name .. " home", "ok");
    else
    Qu = iu();
    local ju;
      if Qu then
      local fu = D[1];
      ju = fu.Character == Yu;
      else
      ju = Qu;
    end;
      if ju and(G()) then
        if Eu == "The carrier got away with the egg" then
        local ju = D[20];
        ju.chaseUid = nil;
        elseif Eu == "No bat to take it back" then
        local ju = D[20];
        ju.chaseUid = nil;
      end;
        if Eu == "No bat to take it back" then
        Cu[Vu.Uid] = os.clock() + 20;
      end;
      Tu.fullTx = nil;
        if Eu == "Pet bag is full" then
        Tu.full = os.clock() + 30;
        Tu.fullTx = "Pet bag is full, sell or fuse pets to steal again";
        elseif Eu == "Bag is full" then
        local ju = D[25];
          if ju.bagSell and hu(Vu.v) then
          Cu[Vu.Uid] = nil;
          else
          Tu.full = os.clock() + 30;
        end;
      end;
      local ju = D[11];
      ju((Eu or "Steal failed") .. " - " .. Vu.Name, "warn");
        if qu and os.clock() >=(Tu.pingAt or 0) then
        ju = 0;
          for fu = 1, 10, 1 do
          fu = D[23];
          ju += fu();
        end;
          local fu, pu, Wu = 10 / math.max(ju, 0.001), pcall(function() return z("Stats").Network.ServerStatsItem["Data Ping"]:GetValue();
        end);
        local ju = pu and Wu;
          if ju then
          Wu = ju;
          else
          pu = D[32];
          Wu = pu() * 1000;
        end;
          if Wu > 300 then
          Tu.pingAt = os.clock() + 60;
          c("High ping: egg went back to nest",("Your ping is %d ms. Hop to a server with lower ping."):format(Wu), "err");
          elseif fu < 15 then
          Tu.pingAt = os.clock() + 60;
          c("Low FPS: egg went back to nest",("You run at %d FPS. Turn on Low graphics or close other apps."):format(fu), "err");
        end;
      end;
    end;
  end;
end;
end);
  S("10_steal#2", function() local ju = { };
  local fu = D[20];
  local pu, Wu, lu = fu.stealSec, M:State("Anti Guard Enabled", false), D[25];
  lu.antiGuard = Wu.Value == true;
    lu, fu = Wu.Value, function(Gu) if Wu.Value == true ~= Gu then
    Wu:Set(Gu);
  end;
end;
local Gu = pu:Toggle("Anti Guard", lu == true, fu);
  Wu.ls = { function(fu) local Vu = D[25];
  Vu.antiGuard = fu == true;
  Vu = D[25];
    if Gu.Value ~= Vu.antiGuard then
    fu = D[25];
    Gu:Set(fu.antiGuard);
  end;
  Vu = D[20];
    if Vu.hud then
    fu = D[20];
    fu.hud.Sync();
  end;
end
};
lu = D[20];
lu.agT = Wu;
local fu;
  fu = P(pu, "Drop Eggs At Safe Zone", "dropSafe", false, function(pu) if pu then
    if M.busy then
    return;
    elseif not(M.ready) then
    return;
  end;
  else
  return;
end;
  M:Dialog({ Title = "Drop Eggs At Safe Zone", Warn = "WARNING", Body = "Eggs will be dropped in front of the safe zone. They will NOT be stolen into your base.", Cancel = "Cancel", Accept = "Turn On", no = function() fu:Set(false);
end
});
end);
  local function fu(pu) return pu > 0 and(math.random() * 2 - 1) * pu or 0;
end;
local pu, Wu = { }, D[33];
pu.off = Wu;
pu.freeze = true;
pu.hop = 0;
pu.hold = 0;
pu.steps = { { 0 }, { 1.27, true } };
pu.rel = 1.52;
pu.busy = 2.5;
local Wu, lu, Gu = false, false, { since = 0 };
ju[62] = Wu;
  ju[60] = function() local Wu, Vu, Ku, hu = ipairs, { }, { }, D[28];
  I:ly(Ku, 0, "GearGiver_Slap", "Podium", hu(- 16.415, 21.072, - 6.106));
  local hu, wu = { }, D[28];
  I:ly(hu, 0, "World", "Machines", "RiftMachine", "Rift", "Meshes/VoidPortal_Cube.003", wu(- 26.776, 1.75, 18.665));
  I:ly(Vu, 0, Ku, hu);
    for hu, hu in Wu(Vu) do
    wu = workspace;
      for Wu = 1, #hu - 1, 1 do
      wu = wu and wu:FindFirstChild(hu[Wu]);
    end;
      if wu then
        if wu:IsA("BasePart") then
        return wu.CFrame:PointToWorldSpace(hu[#hu]);
      end;
    end;
  end;
  Ku = D[28];
  return Ku(528.7, 70.57, - 364.11);
end;
  ju[59] = function(Wu) local Vu = D[54];
  local Ku = Vu("Areas", "SeparationLine");
    if Ku then
      if not(Ku:IsA("BasePart")) then
      return;
    end;
    else
    return;
  end;
  local hu, wu = Ku.CFrame, D[28];
  local yu, yu = D[28], wu(0, 1, 0):Cross(Ku.Size.X >= Ku.Size.Z and hu.RightVector or hu.LookVector) * D[28](1, 0, 1);
    if yu.Magnitude <= 0.001 then
    return;
  end;
  yu = yu.Unit;
  Vu, Ku = hu.Position +((Wu - hu.Position):Dot(yu) >= 0 and - yu or yu) * 8, D[28];
  return Ku(Vu.X, Wu.Y + 0.5, Vu.Z);
end;
  ju[57] = function() return pu;
end;
  ju[58] = function(pu) if pu.hop <= 0 then
    if pu.hold <= 0 then
    return pu.steps, pu.rel;
  end;
end;
local Wu, Vu, Ku = { }, 0, 0;
  for hu, wu in ipairs(pu.steps) do
  Vu, Ku = math.max(Vu + math.max(wu[1] - Ku, 0) + fu(wu[2] and pu.hold or pu.hop), 0), wu[1];
  Wu[hu] = { Vu, wu[2] };
end;
return Wu, Vu + math.max(pu.rel - Ku, 0);
end;
local fu;
ju[63] = fu;
local fu = D[20];
  fu.place = function(...) local fu = ju[63];
  return fu(...);
end;
  ju[63] = function(fu, pu, Wu, Vu) pcall(fu.PivotTo, fu, D[27](Wu));
    if(pu.Position - Wu).Magnitude > 3 then
      pcall(function() local Ku = D[27];
      pu.CFrame = Ku(Wu);
    end);
  end;
    if not(Vu) then
    return;
  end;
  local pu, Wu = ipairs, I[118](fu:GetDescendants());
    for fu, fu in pu(I:Vy(Wu)) do
      if fu:IsA("BasePart") then
        pcall(function() local pu, Wu = D[33], D[33];
        fu.AssemblyLinearVelocity = pu;
        fu.AssemblyAngularVelocity = Wu;
      end);
    end;
  end;
end;
  ju[65] = function() local fu = D[15];
  local pu = fu();
    for fu, fu in ipairs(pu and workspace:GetChildren() or { }) do
      if fu:IsA("Model") and fu:FindFirstChild("Hitbox") then
        for Wu, Wu in ipairs(fu:GetDescendants()) do
          if Wu:IsA("JointInstance") or Wu:IsA("WeldConstraint") or Wu:IsA("RigidConstraint") then
            if Wu.Part0 == pu then
            return fu;
            elseif Wu.Part1 == pu then
            return fu;
          end;
        end;
      end;
    end;
  end;
end;
  local function fu() local pu = Gu.dis;
    if not pu then
    return;
  end;
  Gu.dis = nil;
  local Wu, Wu = D[61], D[61];
  pcall(D[61].UnbindFromRenderStep, D[61], "VenyxAG");
  pu.beat:Disconnect();
    pcall(function() pu.cam.CameraType = pu.type == Enum.CameraType.Scriptable and Enum.CameraType.Custom or pu.type;
  end);
  local pu = D[20];
  pu.camScr = false;
  pu = D[20];
  pu.camHome();
end;
  ju[64] = function() local pu = workspace.CurrentCamera;
    if not pu or Gu.dis then
    return;
  end;
  local Wu = { cam = pu };
  Wu.type = pu.CameraType;
  Wu.cf = pu.CFrame;
  local Vu = D[20];
  Gu.dis = Wu;
  Vu.camScr = true;
      local function Ku() pcall(function() pu.CameraType = Enum.CameraType.Scriptable;
      pu.CFrame = Wu.cf;
    end);
  end;
  Ku();
  local pu, pu = D[61], D[61];
  pcall(D[61].BindToRenderStep, D[61], "VenyxAG", Enum.RenderPriority.Last.Value + 1, Ku);
  Vu = D[61];
  Wu.beat = Vu.Heartbeat:Connect(Ku);
end;
  ju[55] = function() fu();
  local fu = D[8];
  local pu = fu();
    if pu and pu.PlatformStand then
      pcall(function() pu.PlatformStand = false;
    end);
  end;
  fu = D[20];
  fu.agBusy = false;
end;
local fu, pu = I:Jy(17, 18, {[1] = D,[15] = D,[8] = D,[20] = D,[55] = ju,[56] = D,[57] = ju,[58] = ju,[59] = ju,[60] = ju,[61] = D,[33] = D,[62] = ju,[63] = ju,[64] = ju,[54] = D,[65] = ju }, L, u, nil), D[20];
  pu.agKick = function() local pu = D[20];
    if pu.agBusy then
    return;
    elseif not D[56] then
    return;
  end;
  local pu, Wu = D[20], D[20];
  pu.agBusy, Gu.since, Wu.agAt = true, os.clock(), os.clock();
    task.spawn(function() if not(pcall(fu, os.clock())) then
    local fu = ju[55];
    fu();
  end;
end);
end;
local fu, pu, Wu = false, false, false;
  local function Vu() local Ku = D[25];
  local hu, wu = Ku.antiGuard;
    if hu then
    wu = hu;
    else
    Ku = D[20];
    wu = Ku.agForce and D[4] == Tu;
  end;
  Ku = nil;
    if wu then
    hu = D[20];
    local yu, iu = hu.tpNow;
      if yu then
      local ku = D[25];
      iu = ku.steal;
      else
      iu = yu;
    end;
    yu = nil;
      if iu then
      local ku = D[20];
      yu = ku.tpCodium();
      else
      yu = iu;
    end;
    Ku = not yu;
    else
    Ku = wu;
  end;
  wu = nil;
    if Ku then
    hu = D[20];
    wu = not hu.agBusy;
    else
    wu = Ku;
  end;
  hu = nil;
    if wu then
    Ku = D[20];
    hu = not Ku.rag;
    else
    hu = wu;
  end;
  wu = nil;
    if hu then
    local yu, iu = D[4];
      if yu then
      Ku = D[4].name ~= "Steal";
        if Ku then
        iu = Ku;
        else
        local Ku = D[20];
        local ku = Ku.cmode(true) ~= "Tween";
          if ku then
          Ku = D[20];
          iu = Ku.cmode(true) ~= "Teleport";
          else
          iu = ku;
        end;
      end;
      else
      iu = yu;
    end;
    wu = not iu;
    else
    wu = hu;
  end;
  return wu;
end;
  local function Ku() local hu = Wu;
  Wu = fu or pu;
    if Wu then
      if not(hu) then
        if Vu() then
        local hu = D[20];
        hu.agKick();
      end;
    end;
  end;
end;
local hu, hu = D[1], tostring(D[1].UserId);
  local function wu() local yu, iu = Gu.area;
    if yu then
    local ku = D[54];
    iu = ku("Areas", "GuardAreas", Gu.area);
    else
    iu = yu;
  end;
  yu = iu and(iu:FindFirstChild("Guard"));
  return yu and yu:GetAttribute("GuardState") ~= "Sleeping" and(yu:GetAttribute("TargetPlayer") == hu or yu:GetAttribute("WakeTargetPlayer") == hu);
end;
  task.spawn(function() local hu = D[34];
  local yu = hu.Egg;
    if yu then
      if not(yu.CarryChanged) then
      return;
    end;
    else
    return;
  end;
    d(yu.CarryChanged, function(hu) fu = type(hu) == "table" and hu.IsCarrying == true and hu.GuardDisabled ~= true;
    Gu.area = fu and type(hu.AreaId) == "string" and hu.AreaId or nil;
    Gu.dirty = true;
    hu = ju[62];
      if hu then
      Gu.dirty = nil;
      Ku();
    end;
  end);
end);
local fu, hu = 0, D[61];
  d(hu.Heartbeat, function(hu) local yu = D[20];
    if yu.agBusy then
    local iu, ku, ku, ku = os.clock() - Gu.since, ju[57], ju[57], math.max(ju[57]().busy, ju[57]().rel + 1);
      if iu > ku then
      local iu = ju[55];
      iu();
    end;
  end;
    if Gu.dirty then
    Gu.dirty = nil;
    Ku();
  end;
    if lu then
      if Wu then
        if os.clock() -(Gu.kAt or 0) > 0.3 then
          if Vu() then
            if wu() then
            Gu.kAt = os.clock();
            yu = D[20];
            yu.agKick();
          end;
        end;
      end;
    end;
  end;
  fu += hu;
  yu = D[25];
    if yu.antiGuard then
      if fu < 0.03 then
      return;
    end;
    else
    hu = D[20];
      if hu.agForce then
        if D[4] == Tu then
          if fu < 0.03 then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
  end;
  fu = 0;
  yu = ju[65];
  hu = yu() ~= nil;
    if hu ~= pu then
    pu = hu;
    Ku();
  end;
end);
table.insert(D[20].cleanup, ju[55]);
end);
x = { Golden = Color3.fromRGB(255, 206, 84), Silver = Color3.fromRGB(205, 216, 236), Rainbow = Color3.fromRGB(255, 120, 220), Scrambled = Color3.fromRGB(186, 120, 255), Boss = Color3.fromRGB(255, 104, 104), Enchanted = Color3.fromRGB(104, 236, 255), Sakura = Color3.fromRGB(255, 166, 214), GreatBloom = Color3.fromRGB(176, 255, 166), Monstrous = Color3.fromRGB(150, 255, 110), Nitro = Color3.fromRGB(255, 150, 64), Spectral = Color3.fromRGB(110, 235, 220), Alien = Color3.fromRGB(181, 255, 165), Musical = Color3.fromRGB(255, 130, 210), DarkMatter = Color3.fromRGB(150, 110, 255) };
  S("12_hud#1", function() local x = z("TweenService");
  local ju = Color3.fromRGB;
  local fu = UDim2.fromScale;
  local pu = UDim2.fromOffset;
  local Wu = Vector2.new;
  local lu = j.q;
  local Gu = TweenInfo.new;
  local Vu = Enum.EasingStyle;
  local Ku = Enum.EasingDirection;
  local hu, wu, yu = gethui and gethui() or z("CoreGui"), { "Best Rarity", "Biggest Weight", "Best Mutation", "Highest Value", "Lowest Value" }, { };
  yu[wu[1]] = "Rarity";
  yu[wu[2]] = "Weight";
  yu[wu[3]] = "Mutation";
  yu[wu[4]] = "Value";
  yu[wu[5]] = "Lowest";
  yu.Index = "Index";
  local iu = M.ByPath["Farm > Auto Steal > Steal Priority"];
  local ku, Cu = iu and iu.Value or wu[4], false;
    if iu then
      table.insert(iu.ls, function(vu) ku = vu;
    end);
  end;
    local function vu() return T:GenerateGUID(false):gsub("-", ""):sub(1, 14);
  end;
    local function Nu(qu, tu) return qu and(qu:FindFirstChild(tu));
  end;
    local function qu(tu) return tu:FindFirstChildOfClass("UIGradient");
  end;
    local function tu(Yu) return(Yu and Yu.Value) == true;
  end;
    local function Yu() local cu, nu, su, Eu = { }, { }, 0, D[20];
      for ou, ou in ipairs(Eu.pick) do
        if not(nu[ou]) then
        nu[ou] = true;
        cu[#cu + 1] = ou;
      end;
    end;
    Eu = D[25];
      if Eu.steal then
      local ou, Qu = D[20], D[20];
        for Uu, Au in ipairs(ou.stealSort(Qu.allEggs())) do
          if Au.tg then
            if nu[Au.Uid] then
            else
              if su < 8 then
              Uu = su + 1;
              nu[Au.Uid] = true;
              cu[#cu + 1] = Au.Uid;
              su = Uu;
              else
            end;
          end;
          else
        end;
      end;
    end;
    Eu = D[20];
    return cu, Eu.curUid;
  end;
    local function cu() local nu = D[20];
    nu.rank.Steal = 0;
    nu = D[20];
      if nu.order then
      local nu = D[20];
      nu.order();
    end;
  end;
    local function nu(su) local Eu, Eu = D[20], table.find(D[20].pick, su);
      if Eu then
      table.remove(D[20].pick, Eu);
    end;
  end;
    local function su(Eu) nu(Eu);
    table.insert(D[20].pick, 1, Eu);
    local ou = D[20];
    ou.skip[Eu] = nil;
    cu();
    ou = D[20];
    ou.retarget();
  end;
    local function Eu(ou) nu(ou);
    local nu = D[20];
      if nu.curUid == ou then
      local nu = D[20];
      nu.stopSteal();
    end;
  end;
    local function nu() local ou = D[25];
      if not(ou.steal) then
      local ou = D[20];
        if ou.autoSteal then
        local ou = D[20];
        ou.autoSteal:Set(true);
      end;
    end;
  end;
    local function ou(Qu, Uu) local Au = Yu();
    local Hu = table.find(Au, Qu);
    Qu = Hu and Hu + Uu;
      if Qu then
        if not(Au[Qu]) then
        return;
      end;
      else
      return;
    end;
    Au[Hu], Au[Qu] = Au[Qu], Au[Hu];
    local xu, Ru = math.max(Hu, Qu), #Au;
      for Qu = 1, Ru, 1 do
      Uu = nil;
      Uu, xu = D[20], if table.find(D[20].pick, Au[Qu]) then
      math.max(xu, Qu)
      else
      xu;
    end;
    table.clear(D[20].pick);
    table.move(Au, 1, xu, 1, D[20].pick);
    cu();
  end;
      local function Qu() pcall(function() local Uu = Nu(z("SoundService"), "Gameplay");
      local Au = W("Sound", { SoundId = "rbxassetid://100671636189844", Volume = 3.4, PlaybackSpeed = 0.93 + math.random() * 0.13, SoundGroup = Uu and Uu:IsA("SoundGroup") and Uu or nil, Parent = hu });
      Au:Play();
      z("Debris"):AddItem(Au, 3);
    end);
  end;
  local Uu = Gu(0.3, Vu.Back, Ku.Out);
  local Au = Gu(0.24, Vu.Quad, Ku.In);
  local Hu = Gu(0.22, Vu.Quad, Ku.In);
  local xu = Gu(0.16, Vu.Quad, Ku.Out);
    local function Ru(Mu, Ou, Bu) local _u = x:Create(Mu, Ou, Bu);
    _u:Play();
    return _u;
  end;
    local function x(...) local Mu, Ou = { ... }, { };
      for Bu = 1, #Mu, 2 do
      Ou[#Ou + 1] = ColorSequenceKeypoint.new(Mu[Bu], Mu[Bu + 1]);
    end;
    return ColorSequence.new(Ou);
  end;
    local function Mu(Ou, Bu, _u, Zu, Pu) return { Color = ColorSequence.new(Ou, Bu), Rotation = _u, Stroke = Zu, Light = Pu };
  end;
  local Ou = { };
  Ou.Hud = Mu(ju(0, 118, 255), ju(72, 204, 255), - 90, ju(0, 28, 76), ju(172, 226, 255));
  Ou.Steal = Mu(ju(60, 255, 0), ju(136, 255, 0), - 90, ju(11, 72, 0), ju(190, 255, 180));
  Ou.Queued = Mu(ju(118, 118, 132), ju(172, 172, 186), - 90, ju(28, 28, 34), ju(214, 214, 226));
  Ou.Pri = Mu(ju(255, 247, 0), ju(255, 136, 0), 90, ju(0, 0, 0), ju(132, 112, 0));
  Ou.Cancel = Mu(ju(214, 17, 17), ju(253, 20, 20), - 90, ju(72, 0, 0), ju(255, 103, 103));
  Ou.Chilli = { Color = x(0, ju(132, 74, 255), 0.34, ju(178, 74, 255), 0.6, ju(255, 104, 206), 0.78, ju(255, 168, 232), 1, ju(146, 66, 255)), Rotation = - 115, Stroke = ju(44, 10, 80), Light = ju(226, 178, 255) };
  local Bu, _u = x(0, ju(255, 255, 255), 0.2, ju(206, 212, 224), 0.42, ju(74, 80, 94), 0.58, ju(42, 46, 56), 0.78, ju(158, 166, 182), 1, ju(250, 252, 255)), { "", "K", "M", "B", "T", "Qa", "Qi", "Sx" };
  local Zu, Pu, Fu = "  " .. utf8.char(183) .. "  ", { };
    local function bu(ru) if Pu[ru] then
    return Pu[ru];
  end;
  local Im = v(ru);
  Im = type(Im) == "table" and Im or { };
  local Lm = type(Im.Rarity) == "table" and Im.Rarity or nil;
  local um = Lm and Lm.RarityGradient;
    if Lm then
      if typeof(um) ~= "Instance" then
        if Fu == nil then
        Fu = Nu(Nu(Nu(X, "Assets"), "UI"), "RarityGradients") or false;
      end;
      local jm = Nu(Fu, tostring(Lm._id or Lm.DisplayName or ""));
      um =(Nu(jm, "RarityGradient"));
      else
    end;
    else
  end;
  local Fu, jm = ColorSequence.new(Lm and typeof(Lm.Color) == "Color3" and Lm.Color or ju(255, 255, 255)), 90;
    if Lm and tostring(Lm.DisplayName or Lm._id or ""):upper() == "SECRET" then
    Fu = Bu;
    else
      if typeof(um) == "Instance" then
        if um:IsA("UIGradient") then
        local Bu, Dm = um.Color, um.Rotation;
        Fu, jm = Bu, Dm;
        else
      end;
      else
    end;
  end;
  local Bu = Im.Icon;
  Bu = if tonumber(Bu) then
  "rbxassetid://" .. tostring(Bu)
  else
  Bu;
  local um = { Name = tostring(Im.DisplayName or ru), Icon = Bu and tostring(Bu) or "", RarityNumber = Lm and tonumber(Lm.RarityNumber or Lm.Rank) or 0, GradientColor = Fu, GradientRotation = jm, EarningRate = tonumber(Im.EarningRate) or 0 };
    if um.Icon ~= "" then
    Pu[ru] = um;
  end;
  return um;
end;
  local function Bu(Pu, Fu) local ru, Im = tonumber(Pu.AssetScale) or 1, type(Pu.Mutations) == "table" and Pu.Mutations or { };
  Im = if #Im == 0 then
    if type(Pu.BaseMutation) == "string" then
      if Pu.BaseMutation ~= "" then
      { Pu.BaseMutation }
      else
      Im
      else
      Im
      else
      Im;
      local Lm, um = pcall, D[34];
      local jm, Dm = um.Mut;
        if jm then
        Pu = D[34];
        Dm = Pu.Mut.EarningsFor;
        else
        Dm = jm;
      end;
      um, Pu = Lm(Dm, Im);
      return Fu.EarningRate *(ru > 5 and(ru / 5) ^ 1.2 * 19.637875755794113 or ru ^ 1.85) *(um and type(Pu) == "number" and Pu or 1);
    end;
      local function Pu(Fu) local ru = 1;
        while Fu >= 1000 and ru < #_u do
        Fu, ru = Fu / 1000, ru + 1;
      end;
      return "$" ..(ru == 1 and tostring(math.floor(Fu)) or("%.1f"):format(math.floor(Fu * 10) / 10)):gsub("%.0$", "") .. _u[ru] .. "/s";
    end;
      local function _u(Fu, ru) if Fu then
        if Fu.Text ~= ru then
        Fu.Text = ru;
      end;
    end;
  end;
    local function Fu(ru, Im) if ru.Visible ~= Im then
    ru.Visible = Im;
  end;
end;
local ru, Im, Lm, um, jm, Dm, mm, zm, gm, Xm, Jm, Sm, am, Tm, em, fm, dm, pm, Wm, lm, Gm, Vm, Km = false, 0, false, false, false, 0, { }, { }, { };
local hm, wm, ym, im, km, Cm = M:State("Steal Panel Open", true), false, false, false;
  local function vm(Nm, qm) mm[#mm + 1] = Nm:Connect(qm);
end;
  local function Nm() local qm = D[1];
  local tm = qm:FindFirstChildOfClass("PlayerGui");
  local Ym, cm = Nu(tm, "HUD"), Nu(tm, "ActivePets");
  qm = Nu(Ym, "GameHUD");
  local nm = Nu(qm, "RightButtons");
  local sm, Em = Nu(nm, "EggsButton"), Nu(nm, "PetsButton");
    if sm then
      if Em then
        if Nu(cm, "Frame") then
        return { Hud = Ym, GameHud = qm, Column = nm, Eggs = sm, Pets = Em, ActivePets = cm, GrowingEggs = Nu(tm, "GrowingEggs") };
      end;
    end;
  end;
end;
  local function qm(tm) local Ym, cm = pcall(tm.Clone, tm);
    if Ym then
      if not(cm) then
      return nil;
    end;
    else
    return nil;
  end;
    for tm, tm in ipairs(cm:GetDescendants()) do
      if tm:IsA("LuaSourceContainer") then
      tm:Destroy();
    end;
  end;
  return cm;
end;
  local function tm(Ym) Ym.Name = vu();
    for cm, cm in ipairs(Ym:GetDescendants()) do
    cm.Name = vu();
  end;
end;
local vu, Ym, cm = 2.3120369911193848, setmetatable, { __mode = "k" };
local nm = Ym({ }, cm);
local Ym, cm;
  local function sm(Em, om, Qm) local Um, Am = 0, 86.24;
    if Qm then
    Um, Am = em and em.AbsoluteSize.X or 0, 556;
    else
    Um = if Sm then
    Sm.Button.Size.X.Offset
    else
    Um;
  end;
    if Um > 0 then
      if Em.Parent then
      Em.Thickness = om *(vu * Um / Am);
    end;
  end;
end;
    local function Em() for om, Qm in pairs(nm) do
    sm(om, Qm[1], Qm[2]);
  end;
end;
  local function om(Qm, Um) local Am = Um and Ym or cm;
  Am = if Am <= 0 then
  vu
  else
  Am;
    for Hm, xm in ipairs(Qm:GetDescendants()) do
      if xm:IsA("UIStroke") then
        if xm.StrokeSizingMode ~= Enum.StrokeSizingMode.ScaledSize then
        Hm = xm.Thickness / Am;
        nm[xm] = { Hm, Um };
        sm(xm, Hm, Um);
      end;
    end;
  end;
end;
  local function nm(sm) return { Button = sm, Gradient = qu(sm), Stroke = Nu(sm, "UIStroke"), Light = Nu(sm, "UIStrokeClr"), Label = Nu(sm, "Label") or Nu(sm, "TextLabel"), Scale = Nu(sm, "BtnScale") };
end;
  local function sm(Qm, Um) if Qm.Style == Um then
  return;
end;
Qm.Style = Um;
  if Qm.Gradient then
  Qm.Gradient.Color, Qm.Gradient.Rotation = Um.Color, Um.Rotation;
end;
  if Qm.Stroke then
  Qm.Stroke.Color = Um.Stroke;
end;
  if Qm.Light then
  Qm.Light.Color = Um.Light;
end;
end;
  local function Qm(Um) local Am = Um.Button;
  local Hm = Um.Scale or W("UIScale", { Parent = Am });
      local function Um(xm) return function() Ru(Hm, xu, { Scale = xm });
    end;
  end;
  Am.MouseEnter:Connect((Um(1.08)));
  Am.MouseLeave:Connect((Um(1)));
  Am.MouseButton1Down:Connect((Um(0.94)));
  Am.MouseButton1Up:Connect((Um(1.08)));
end;
local xu = { };
    local function Um(Am) for Hm, Hm in ipairs(xu) do
    pcall(Hm.Cancel, Hm);
  end;
  table.clear(xu);
    if not(Am) then
    return;
  end;
    local function Hm(xm, Rm, Mm) xu[#xu + 1] = Ru(xm, Gu(Rm, Vu.Sine, Ku.InOut, - 1, true), Mm);
  end;
  local Gu = Am.Gradient;
    if Gu then
    Gu.Offset = Wu(- 0.3, 0);
    Hm(Gu, 2.4, { Offset = Wu(0.3, 0) });
    Hm(Gu, 6, { Rotation = - 65 });
  end;
    if Am.Light then
    Hm(Am.Light, 1.6, { Color = ju(255, 245, 255) });
  end;
end;
  local function Gu(Vu, Ku) return Vu and type(Ku) == "table" and type(Ku.Records) == "table" and Ku.Records;
end;
  local function Vu() local Ku = D[34];
  local xu, Am = Ku.Egg;
  local Hm, xm = false;
    if xu then
      task.spawn(function() Am = Gu(pcall(xu.ReadFieldEggs));
    end);
    Ku = setthreadidentity or set_thread_identity;
      if Ku then
      pcall(Ku, 8);
    end;
  end;
    if Am and next(Am) ~= nil then
    return Am;
  end;
    task.spawn(function() local xu = D[9];
    xm, Hm = Gu(xu("RF/EggWorld/AskFieldEggSnapshot")), true;
  end);
  Ku = os.clock();
    while true do
    local Gu = not Hm and os.clock() - Ku < 4;
      if not Gu then
      break;
    end;
    Gu = D[23];
    Gu();
  end;
  return xm;
end;
  local function Gu(Ku) local xu, Am = Nu(Nu(Ku, "Frame"), "Close"), 0;
    if xu then
      if getconnections then
      local Hm, xm = pcall(getconnections, xu.Activated);
      local xu = Am;
        for Am, Am in ipairs(Hm and type(xm) == "table" and xm or { }) do
          xu = if pcall(function() Am:Fire();
        end) then
        xu + 1
        else
        xu;
      end;
        if xu == 0 then
        Ku.Enabled = false;
      end;
      else
      Ku.Enabled = false;
    end;
    else
    Ku.Enabled = false;
  end;
end;
  local function Ku() local xu, Am, Hm = ipairs, { }, Xm.ActivePets;
  I:ly(Am, 0, Hm, Xm.GrowingEggs);
  Hm = false;
    for xm, xm in xu(Am) do
      if xm.Enabled then
      Gu(xm);
      Hm = true;
      else
    end;
  end;
  return Hm;
end;
  local function Gu(xu, Am) local Hm = Xm.Column;
    if not(Hm.Parent) then
    return;
  end;
    if Vm then
    Vm:Cancel();
    Vm = nil;
  end;
  local xm = Hm.Position;
  local Rm = UDim2.new(xm.X.Scale, xu and math.ceil(Hm.AbsoluteSize.X * 1.03) or 0, xm.Y.Scale, xm.Y.Offset);
    if Am then
    Hm.Position = Rm;
    return;
  end;
  Vm = Ru(Hm, xu and Hu or Uu, { Position = Rm });
end;
local Hu = 0.849;
  local function xu(Vm, Am, Hm, xm) local Rm = Am ~= nil;
  Vm.Rank = Am;
  Fu(Vm.Steal.Button, not Rm);
  Fu(Vm.Up.Button, Rm);
  Fu(Vm.Down.Button, Rm);
  Fu(Vm.Cancel.Button, Rm);
  Fu(Vm.Badge, Rm);
  sm(Vm.Star, Am == 1 and Ou.Pri or Ou.Queued);
    if Rm then
    sm(Vm.Up, Am > 1 and Ou.Hud or Ou.Queued);
    sm(Vm.Down, Am < xm and Ou.Hud or Ou.Queued);
    _u(Vm.Badge, "#" .. Am);
    local Am = Hm and Ou.Steal or Ou.Pri;
      if Vm.BadgeStyle ~= Am then
      Vm.BadgeStyle, Vm.BadgeG.Color, Vm.BadgeG.Rotation = Am, Am.Color, 90;
    end;
  end;
end;
  local function Vm(Am, Hm, xm, Rm) if Am.v ~= Hm then
  Am.v = Hm;
  sm(Am, xm);
  _u(Am.Label, Rm);
end;
end;
  local function Am() local Hm = Km;
    if not(Hm) then
    return;
  end;
  local xm = D[20];
  local Rm, Mm = tu(xm.autoSteal), D[20];
  xm = tu(Mm.agT);
  Vm(Hm.Toggle, Rm, Rm and Ou.Steal or Ou.Cancel, Rm and "Auto Steal: ON" or "Auto Steal: OFF");
  Vm(Hm.Guard, xm, xm and Ou.Steal or Ou.Cancel, xm and "Anti Guard: ON" or "Anti Guard: OFF");
  Rm = Cu and "Index" or ku;
    if pm then
      if Hm.Sort ~= Rm then
      Hm.Sort = Rm;
      _u(pm.Label, "Sort: " ..(yu[Rm] or tostring(Rm)));
    end;
  end;
end;
local tu, Vm, Hm = { }, { }, { };
  local function xm() if not(Wm) then
  return;
end;
Am();
local Rm, Mm, Om = { }, { };
  task.spawn(function() local Bm, _m, Zm = pcall(Yu);
    if Bm then
    Mm, Om = _m, Zm;
  end;
end);
local Yu, Bm = Cu;
  if Yu then
  local _m = D[20];
  Bm = _m.indexNeeds();
  else
  Bm = Yu;
end;
  for _m, _m in pairs(gm) do
  Rm[#Rm + 1] = _m;
end;
local _m, Zm, Pm = { }, { }, { };
  local function Fm(bm) if not(Zm[bm]) then
  Zm[bm] = true;
  _m[#_m + 1] = bm;
end;
end;
  if Om then
  Fm(Om);
end;
Yu = Mm;
  for Mm, Mm in ipairs(Yu) do
  Fm(Mm);
end;
  for Mm, Zm in ipairs(_m) do
  Pm[Zm] = Mm;
end;
Hm = _m;
local Mm, Zm = #_m, ku;
  table.sort(Rm, function(_m, bm) if Bm then
    if Bm[_m.Category] == true ~=(Bm[bm.Category] == true) then
    return Bm[_m.Category] == true;
  end;
end;
local Bm, rm = Pm[_m.Uid], Pm[bm.Uid];
  if Bm ~= nil ~=(rm ~= nil) then
  return Bm ~= nil;
end;
  if Bm then
  return Bm < rm;
end;
rm, Bm = _m.Style.RarityNumber, bm.Style.RarityNumber;
  if Zm == wu[1] then
    if rm ~= Bm then
    return rm > Bm;
  end;
end;
  if Zm == wu[2] then
    if _m.Weight ~= bm.Weight then
    return _m.Weight > bm.Weight;
  end;
end;
  if Zm == wu[5] then
    if _m.Value ~= bm.Value then
    return _m.Value < bm.Value;
  end;
end;
  if _m.Value ~= bm.Value then
  return _m.Value > bm.Value;
end;
return _m.Uid < bm.Uid;
end);
local Bm, _m, Zm = os.clock(), { }, { };
  for bm, rm in ipairs(Rm) do
  Fm = tu;
  bm = Fm[rm.Uid];
    if bm and bm > Bm and Vm[rm.Uid] then
    Zm[#Zm + 1] = rm;
    else
    Yu = tu;
    Yu[rm.Uid] = nil;
    _m[#_m + 1] = rm;
  end;
end;
  table.sort(Zm, function(Yu, Rm) return Vm[Yu.Uid] < Vm[Rm.Uid];
end);
  for Yu, Yu in ipairs(Zm) do
  table.insert(_m, math.clamp(Vm[Yu.Uid], 1, #_m + 1), Yu);
end;
table.clear(Vm);
  for Yu, Rm in ipairs(_m) do
  Vm[Rm.Uid] = Yu;
  Bm = zm[Rm.Uid];
    if Bm then
      if Bm.Frame.LayoutOrder ~= Yu then
      Bm.Frame.LayoutOrder = Yu;
    end;
    xu(Bm, Pm[Rm.Uid], Rm.Uid == Om, Mm);
  end;
end;
end;
  local function Yu() if not(Wm) then
  return;
end;
local xu = math.max(1, math.floor(Wm.AbsoluteSize.X / 4.426229508196721 + 0.5));
  if xu == Dm then
  return;
end;
Dm = xu;
  for Vm, Vm in pairs(zm) do
  Vm.Frame.Size = UDim2.new(1, 0, 0, xu);
end;
end;
    local function xu(Vm, Rm) local Mm, Om = Vm.Button, function() Rm();
    lu(xm);
  end;
  Mm.Activated:Connect(Om);
end;
  local function Vm(Rm) local Mm = lm:Clone();
  local Om = Mm.Spacer;
  local Bm = Om.TextLabel;
    local function _m(Zm) local Pm = nm(Om[Zm]);
    Qm(Pm);
    return Pm;
  end;
  local Zm = { Frame = Mm };
  Zm.Icon = Nu(Om, "Icon");
  Zm.Label = Bm;
  Zm.ValueLabel = Om.Value;
  Zm.DetailLabel = Om.Detail;
  Zm.Badge = Om.Rank;
  Zm.BadgeG = qu(Om.Rank);
  Zm.Gradient = qu(Bm) or W("UIGradient", { Parent = Bm });
  Zm.Steal = _m("Unequip");
  Zm.Cancel = _m("Cancel");
  Zm.Star = _m("Star");
  Zm.Up = _m("Up");
  Zm.Down = _m("Down");
      local function Om(Bm) local function _m() local Pm = table.find(Hm, Rm);
      local Fm;
        if Pm then
        local bm = Hm;
        Fm = bm[Pm + Bm];
        else
        Fm = Pm;
      end;
        if Fm ~= nil then
        ou(Rm, Bm);
        elseif gm[Rm] then
        ou(Rm, Bm);
      end;
    end;
    return _m;
  end;
  xu(Zm.Up,(Om(- 1)));
  xu(Zm.Down,(Om(1)));
    xu(Zm.Steal, function() if Zm.Rank == nil then
    local ou = D[20];
    ou.skip[Rm] = nil;
    ou = D[20];
      if not(table.find(ou.pick, Rm)) then
      table.insert(D[20].pick, Rm);
    end;
    cu();
    nu();
  end;
end);
  xu(Zm.Cancel, function() local cu = tu;
  cu[Rm] = os.clock() + 4;
  Eu(Rm);
end);
  xu(Zm.Star, function() su(Rm);
  nu();
end);
om(Mm, true);
tm(Mm);
Mm.Size = UDim2.new(1, 0, 0, math.max(Dm, 1));
Mm.Visible = true;
Mm.Parent = Wm;
return Zm;
end;
  local function cu(nu, su) if jm then
    if not(Wm) then
    return;
  end;
  else
  return;
end;
local Eu, ou = zm[nu] or Vm(nu), su.Style;
zm[nu] = Eu;
  if Eu.Icon then
    if Eu.Icon.Image ~= ou.Icon then
    Eu.Icon.Image = ou.Icon;
  end;
end;
  if Eu.Category ~= su.Category then
  Eu.Category = su.Category;
  Eu.Gradient.Color, Eu.Gradient.Rotation = ou.GradientColor, ou.GradientRotation;
end;
_u(Eu.Label, ou.Name);
_u(Eu.ValueLabel, Pu(su.Value));
_u(Eu.DetailLabel, su.Detail);
end;
  local function nu(su) local Eu =(su >= 1000 and "%.0f" or "%.2f"):format(su);
  local su, ou = Eu:match("^(%-?%d+)(%.%d+)$");
  local xu, Pu = 1, su or Eu;
    while xu > 0 do
    Pu, xu = Pu:gsub("^(%-?%d+)(%d%d%d)", "%1,%2");
  end;
  return Pu ..(ou or "") .. " Kg";
end;
  local function su(Eu, ou) local xu, Pu, Pu =("x%.2f"):format(ou), D[22], tonumber((D[22]("Rec", "WeightKgForScale", Eu, ou)));
  return Pu and xu .. Zu .. nu(Pu) or xu, Pu or 0;
end;
  local function nu(Eu) local ou = Vu();
    if ou then
      if Eu == Im then
        if not(ru) then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  local Vu, xu, Zu, Pu, Vm = { }, os.clock, pairs, - 1;
  local Hm = xu();
    for Rm, Mm in Zu(ou) do
    local ou, Zu, Om = Mm.Uid, Mm.State, Mm.AssetCategory;
      if type(ou) == "string" and(Zu == "Slot" or Zu == "Dropped" or Zu == "Carried" or Zu == "GuardCarried") then
        if type(Om) == "string" then
        Vu[ou] = true;
        local Bm, _m, Zm = bu(Om), gm[ou], tonumber(Mm.AssetScale) or 1;
          if _m then
          else
          _m = { Uid = ou };
          gm[ou] = _m;
        end;
          if _m.Detail == nil or _m.Scale ~= Zm or _m.Category ~= Om then
          _m.Scale = Zm;
          _m.Detail, _m.Weight = su(Om, Zm);
        end;
        _m.Category, _m.Style, _m.Value = Om, Bm, Bu(Mm, Bm);
          if Zu ~= "Carried" then
            if Bm.Icon ~= "" then
              if _m.Value > Pu then
              Rm = _m.Value;
              Pu, Vm = Rm, _m;
              else
            end;
            else
          end;
          else
        end;
        cu(ou, _m);
        else
      end;
      else
    end;
      if os.clock() - Hm > 0.006 then
      Rm = D[23];
      Rm();
      Hm = os.clock();
        if Eu ~= Im then
        return;
        elseif not(ru) then
        return;
      end;
      else
    end;
  end;
    for cu in pairs(gm) do
      if not(Vu[cu]) then
      gm[cu] = nil;
        if zm[cu] then
        zm[cu].Frame:Destroy();
        zm[cu] = nil;
      end;
    end;
  end;
    if am then
      if Vm then
        if am.Image ~= Vm.Style.Icon then
        xu = am;
        xu.Image = Vm.Style.Icon;
      end;
    end;
  end;
  xm();
end;
local Vu = 0;
  local function cu(su) if ym then
    if os.clock() - Vu < 10 then
    im = true;
    return;
  end;
end;
local Eu;
Eu, ym = os.clock(), true;
Vu = Eu;
Eu = Vu;
pcall(nu, su);
  if Vu == Eu then
  ym = false;
end;
  if im then
  im = false;
  Cm();
end;
end;
  Cm = function() if wm then
  return;
  elseif not(ru) then
  return;
end;
wm = true;
local Vu = Im;
  task.delay(jm and 0.08 or 1, function() wm = false;
    if ru then
      if Vu == Im then
      task.spawn(pcall, cu, Vu);
    end;
  end;
end);
end;
  local function Vu() local nu, su, Eu, ou, xu = UDim2.new, fm.X.Scale, math.ceil(em.AbsoluteSize.X * 1.392), fm.Y.Scale, fm.Y.Offset;
  return nu(su, Eu, ou, xu);
end;
  local function nu(su) if jm then
  return;
  elseif not(em) then
  return;
end;
jm = true;
  if f.ChilliFinderPanelClose then
  pcall(f.ChilliFinderPanelClose, true);
end;
  if su then
  hm:Set(true);
end;
  if Ku() then
  su = D[23];
  su();
    if jm then
      if not(em) then
      return;
    end;
    else
    return;
  end;
end;
Gu(true);
Tm.Enabled = true;
  if Gm then
  Gm:Cancel();
end;
su = em;
su.Position = Vu();
Gm = Ru(em, Uu, { Position = fm });
Em();
Yu();
task.spawn(pcall, cu, Im);
end;
  local function Ku(su, Eu, ou) if jm then
    if not(em) then
    return;
  end;
  else
  return;
end;
jm = false;
  if Eu then
  hm:Set(false);
end;
  if Gm then
  Gm:Cancel();
end;
  if ou then
  Tm.Enabled = false;
  return;
end;
local Eu = Ru(em, Au, { Position = Vu() });
Gm = Eu;
  Eu.Completed:Connect(function(Vu) if Vu == Enum.PlaybackState.Completed then
    if Gm == Eu then
      if not(jm) then
        if Tm then
        local Vu, Eu;
        Vu, Eu, Tm.Enabled = em, fm, false;
        Vu.Position = Eu;
      end;
    end;
  end;
end;
end);
  if su then
  Gu(false);
end;
end;
  function f.ChilliStealPanelClose(Vu) Ku(false, false, Vu);
end;
  function f.ChilliStealPanelFrame() local Vu, su = em, dm;
  return Vu, su;
end;
  local function Vu(su) local Eu = W("ScreenGui", { Archivable = false, ResetOnSpawn = false, IgnoreGuiInset = su.IgnoreGuiInset, ZIndexBehavior = su.ZIndexBehavior, DisplayOrder = su.DisplayOrder });
    pcall(function() Eu.ScreenInsets = su.ScreenInsets;
  end);
  return Eu;
end;
  local function su() if Jm then
    if Jm.Parent then
    return true;
  end;
end;
local Eu = qm(Xm.Pets);
  if not(Eu) then
  return false;
end;
local ou = { "Notification", "ReadyNotification", "NightImage", "NightText", "ConsoleButton", "Badge" };
  for Uu, Au in ipairs(ou) do
  Uu = Nu(Eu, Au);
    if Uu then
    Uu:Destroy();
  end;
end;
local ou, Uu = nm(Eu), Nu(Eu, "ImageLabel");
Sm, am = ou, Uu;
  if Sm.Scale then
  Sm.Scale.Scale = 1;
end;
sm(Sm, Ou.Chilli);
Qm(Sm);
Um(Sm);
Eu.AnchorPoint = Wu(0.5, 0.5);
Eu.Visible = false;
Eu.LayoutOrder = 0;
  Eu.Activated:Connect(function() Qu();
    lu(function() if if Tm then
    not Tm.Parent
    else
    not Tm then
    pcall(km);
      lu(function() if Tm then
        if not(jm) then
        pcall(nu, true);
      end;
    end;
  end);
  elseif jm then
  Ku(true, true);
  else
  nu(true);
end;
end);
end);
om(Eu);
tm(Eu);
Jm = Vu(Xm.Hud);
Eu.Parent = Jm;
Jm.Parent = hu;
return true;
end;
local Eu, ou;
  local function Uu(Au, xu, Ru) if Au.Position ~= xu then
  Au.Position = xu;
end;
  if Au.Size ~= Ru then
  Au.Size = Ru;
  Em();
end;
end;
  local function Au() local xu, Ru, Bu = Sm.Button, Xm.Eggs, Xm.Pets;
    if Ru.Parent then
      if not(Bu.Parent) then
      return;
    end;
    else
    return;
  end;
  local Zu = Ru.AbsoluteSize.X > 0;
  local Pu = Xm.Hud.Enabled and Xm.GameHud.Visible and Xm.Column.Visible and Ru.Visible and Bu.Visible and Zu or(if Eu then
  not Eu
  else
  Zu) and Bu.AbsoluteSize.X > 0;
    if Pu then
    Zu = Ru:FindFirstChildOfClass("UIScale");
    local Pu = Zu and Zu.Scale or 1;
    Pu = if Pu <= 0 then
    1
    else
    Pu;
    local Zu, bu, Vm, ym = Ru.AbsolutePosition + Ru.AbsoluteSize / 2, Bu.AbsolutePosition + Bu.AbsoluteSize / 2, Ru.AbsoluteSize / Pu, Jm.AbsolutePosition;
    local Ru, Bu = pu(Zu.X - ym.X, Zu.Y -(bu.Y - Zu.Y) - ym.Y), pu(Vm.X, Vm.Y);
      if not(jm) then
      Eu, ou = Ru, Bu;
    end;
    Uu(xu, Ru, Bu);
    elseif if jm then
    not jm
    else
    Eu then
    Uu(xu, Eu, ou);
    elseif not(Eu) then
    return Fu(xu, false);
  end;
  Fu(xu, true);
end;
  local function pu() local Eu = Xm.ActivePets.Frame;
  local ou = qm(Eu);
    if not(ou) then
    return false;
  end;
  local Uu, xu = Nu(ou, "Header"), Nu(ou, "ScrollingFrame");
  local Ru, Bu = Nu(ou, "Close"), Nu(xu, "Template");
  local Zu = Nu(Bu, "Spacer");
  local Pu = Zu and(Zu:FindFirstChild("Unequip", true));
    if Pu and Pu.Parent ~= Zu then
    local Fu = Pu.Parent;
    Pu.Parent, Pu.AnchorPoint = Zu, Wu(1, 0.5);
    Fu:Destroy();
  end;
  local Fu = Nu(Zu, "TextLabel");
    if Uu and xu then
      if Ru then
        if Pu then
          if not(Fu) then
          ou:Destroy();
          return false;
        end;
        else
        ou:Destroy();
        return false;
      end;
      else
      ou:Destroy();
      return false;
    end;
    else
    ou:Destroy();
    return false;
  end;
    for bu, bu in ipairs(xu:GetChildren()) do
      if bu ~= Bu then
        if bu:IsA("GuiObject") then
          if bu.Name ~= "EmptyLast" then
          bu:Destroy();
        end;
      end;
    end;
  end;
  local bu = Nu(ou, "EquipBest");
    if bu then
    bu:Destroy();
  end;
  bu = ou:FindFirstChildOfClass("UIAspectRatioConstraint");
  local Vm, ym = bu and bu.AspectRatio or 1.25, z("UserInputService").MouseEnabled;
  local qm = not ym;
  local Hm, Rm =(if ym then
  qm
  else
  1.2) or 1,(if ym then
  qm
  else
  1.15) or 1;
  ym = 0.86 / Rm;
  local Mm = ym / Vm;
  ou.Size = fu(0.3 * Hm, 0.62 * Hm * Rm);
  bu = bu or W("UIAspectRatioConstraint", { Parent = ou });
  bu.AspectRatio, bu.AspectType = ym, Enum.AspectType.FitWithinMaxSize;
    local function Om(Bm) return UDim2.new(Bm.X, UDim.new(Bm.Y.Scale * Mm, Bm.Y.Offset));
  end;
  Uu.Size, Uu.Position, Ru.Size = Om(Uu.Size), Om(Uu.Position), Om(Ru.Size);
  local Bm = xu.AnchorPoint.Y;
    local function _m(Zm, Pm) xu.Size, xu.Position = UDim2.new(xu.Size.X, UDim.new(Pm - Zm, 0)), UDim2.new(xu.Position.X, UDim.new(Zm +(Pm - Zm) * Bm, 0));
  end;
  Hm, Rm = xu.Size.Y.Scale, xu.Position.Y.Scale;
  _m((Rm - Hm * Bm) * Mm, 1 -(1 -(Rm + Hm *(1 - Bm))) * Mm);
  Hm = xu.Size.Y.Scale;
  qm, bu, Rm = xu.Position.Y.Scale - Hm * Bm, 0.1 * Mm, 0.02 * Mm;
  local Mm = W("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = Wu(0.5, 0), Position = fu(0.5, qm + Rm), Size = fu(0.9, bu), Parent = ou });
  _m(qm + Rm * 1.5 + bu, qm + Hm);
    local function Bm(Zm) if Zm then
    pcall(Zm.Set, Zm, Zm.Value ~= true);
  end;
  lu(Am);
end;
  local function Zm(Pm, Fm) local bm = Pu:Clone();
  bm.Size = fu(0.48, 1);
  bm.LayoutOrder = Pm;
  bm.Parent = Mm;
  bm.Activated:Connect(Fm);
  return nm(bm);
end;
  Km = { Toggle = Zm(1, function() local Pm = D[20];
  Bm(Pm.autoSteal);
  end), Guard = Zm(2, function() local Zm = D[20];
  Bm(Zm.agT);
end) };
Vm = Km.Toggle.Button;
Vm.AnchorPoint, Vm.Position = Wu(0, 0.5), fu(0, 0.5);
W("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0.03, 0), Parent = Mm });
Hm = qu(Uu);
  if Hm then
  Hm.Color = x(0, ju(200, 18, 24), 0.53, ju(255, 88, 90), 1, ju(214, 28, 34));
end;
dm = Nu(Uu, "Title");
_u(dm, "Steal Panel");
local x = Nu(Uu, "PlusEquip");
pm = x and nm(x);
  if pm then
  qm, Rm, Uu = x.Size, x.Position, x.AnchorPoint.X;
  x.AnchorPoint, x.Position, x.Size = Wu(1, x.AnchorPoint.Y), UDim2.new(Rm.X.Scale + qm.X.Scale *(1 - Uu), Rm.X.Offset + qm.X.Offset *(1 - Uu), Rm.Y.Scale, Rm.Y.Offset), UDim2.new(qm.X.Scale * 0.6, qm.X.Offset * 0.6, qm.Y.Scale, qm.Y.Offset);
  sm(pm, Ou.Steal);
  _u(pm.Label, "Sort: " ..(yu[Cu and "Index" or ku] or tostring(ku)));
  Qm(pm);
  local ju = 0;
    local function yu() if os.clock() - ju < 0.25 then
    return;
  end;
  ju = os.clock();
  local ju = { wu[4], "Index", wu[1], wu[2], wu[3], wu[5] };
  local Mm = ju[(table.find(ju, Cu and "Index" or ku) or 1) % #ju + 1];
  Cu = Mm == "Index";
  Mm = Cu and wu[4] or Mm;
    if Cu then
    tu = { };
  end;
    if iu then
    pcall(iu.Set, iu, Mm);
  end;
    if ku ~= Mm then
    ku = Mm;
    Z();
  end;
  lu(xm);
end;
  pcall(function() x.Active = true;
  x.Interactable = true;
  x.AutoButtonColor = true;
end);
  for ju, ju in ipairs(x:GetDescendants()) do
    if ju:IsA("GuiObject") then
    ju.Active = false;
  end;
end;
x.Activated:Connect(yu);
  local function ju(wu) local iu = D[20];
    if iu.press(wu) then
    yu();
  end;
end;
x.InputBegan:Connect(ju);
end;
  for x, x in ipairs(Ru:GetDescendants()) do
    if x:IsA("ImageLabel") then
    x:Destroy();
    elseif x:IsA("ImageButton") then
    x:Destroy();
  end;
end;
bu = nm(Ru);
ym = bu.Label;
  if ym then
    if ym:IsA("TextLabel") then
    ym.Visible = true;
    ym.RichText = false;
    ym.Text = ">";
  end;
end;
Qm(bu);
  local function x() Qu();
    lu(function() Ku(true, true);
  end);
end;
Ru.Activated:Connect(x);
Vm = Pu:Clone();
Vm.Name = "Cancel";
Vm.Parent = Zu;
W("UIAspectRatioConstraint", { AspectRatio = 1, DominantAxis = Enum.DominantAxis.Height, Parent = Vm });
qm = Nu(Zu, "Icon");
  if qm then
  qm.AnchorPoint, qm.Size, qm.Position = Wu(0.5, 0.5), fu(0.2, 1.3), fu(0.1, 0.5);
end;
Fu.AnchorPoint, Fu.Size, Fu.Position = Wu(Fu.AnchorPoint.X, 0.5), fu(0.38, 0.3), fu(0.415, 0.2);
Fu.Text = "";
  local function x(ju, wu, yu, iu) local ku = ju:Clone();
  ku.Name = wu;
  ku.Size = yu;
  ku.Position = iu;
  return ku;
end;
qm = x(Fu, "Value", fu(0.38, 0.23), fu(0.415, 0.48));
bu = qu(qm) or W("UIGradient", { Parent = qm });
bu.Color, bu.Rotation = Ou.Steal.Color, Ou.Steal.Rotation;
qm.Parent = Zu;
Hm = x(qm, "Detail", fu(0.4, 0.3), fu(0.415, 0.78));
ym = qu(Hm);
ym.Color, ym.Rotation = Ou.Hud.Color, Ou.Hud.Rotation;
Hm.Parent = Zu;
Om, Hm = nm(Pu), nm(Vm);
_u(Om.Label, "Steal");
sm(Om, Ou.Steal);
_u(Hm.Label, "X");
sm(Hm, Ou.Cancel);
Vm.Visible, Pu.Position, Pu.Size = false, fu(Hu, 0.6), fu(0.2, 0.56);
Rm, ym = ipairs, { { "Star", 9733, 0.955, true, Ou.Queued }, { "Up", 9650, Hu - 0.106, false, Ou.Hud }, { "Down", 9660, Hu, false, Ou.Hud } };
  for ju, ju in Rm(ym) do
  _m = x(Vm, ju[1], fu(0.1, 0.56), fu(ju[3], 0.6));
  _m.AnchorPoint, _m.Visible = Wu(1, 0.5), ju[4];
  _m.Parent = Zu;
  Om = nm(_m);
  _u(Om.Label, utf8.char(ju[2]));
  sm(Om, ju[5]);
end;
Vm.AnchorPoint, Vm.Position, Vm.Size = Wu(1, 0), fu(0.99, 0.04), fu(0.06, 0.28);
Vm.ZIndex = 8;
  for ju, ju in ipairs(Vm:GetDescendants()) do
    if ju:IsA("GuiObject") then
    ju.ZIndex = ju.ZIndex + 8;
  end;
end;
_m = x(qm, "Rank", fu(0.1, 0.36), fu(0.012, 0.03));
_m.AnchorPoint, _m.TextXAlignment = Wu(0, 0), Enum.TextXAlignment.Left;
_m.ZIndex = 6;
_m.Visible = false;
_m.Text = "#1";
ym = qu(_m);
ym.Color = Ou.Pri.Color;
ym.Rotation = 90;
_m.Parent = Zu;
Bu.Visible = false;
Bu.Parent = nil;
Uu = nil;
Uu, lm, Wm, em = Eu.Position, Bu, xu, ou;
fm = Uu;
ou.Position = fm;
om(ou, true);
tm(ou);
Tm = Vu(Xm.ActivePets);
Tm.Enabled = false;
ou.Parent = Tm;
Tm.Parent = hu;
vm(xu:GetPropertyChangedSignal("AbsoluteSize"), Yu);
vm(ou:GetPropertyChangedSignal("AbsoluteSize"), Em);
return true;
end;
  local function x() if not(ru) then
  return;
end;
ru, wm, im = false, false, false;
Im += 1;
  if jm then
  jm = false;
    if not(Xm.ActivePets.Enabled) then
      if Xm.GrowingEggs then
        if not(Xm.GrowingEggs.Enabled) then
        Gu(false, true);
      end;
      else
      Gu(false, true);
    end;
  end;
end;
  if Gm then
  Gm:Cancel();
  Gm = nil;
end;
  for ju, ju in ipairs(mm) do
    pcall(function() ju:Disconnect();
  end);
end;
table.clear(mm);
table.clear(zm);
table.clear(gm);
  if Tm then
  Tm:Destroy();
end;
  if lm then
  lm:Destroy();
end;
Tm, em, fm, dm, pm, Wm, lm, Km, Xm, Dm = nil, nil, nil, nil, nil, nil, nil, nil, nil, 0;
end;
  km = function() if ru then
  return;
end;
local ju = Nm();
  if not(ju) then
    if not(Lm) then
    Lm = true;
      task.delay(2, function() Lm = false;
      km();
    end);
  end;
  return;
end;
Xm, ru = ju, true;
Im += 1;
local fu = Im;
local Wu, Gu = ju.ActivePets.Frame:FindFirstChildOfClass("UIStroke"), Nu(ju.Pets, "UIStrokeClr");
local Vu, hu = Wu and Wu.Thickness or vu, Gu and(Gu:IsA("UIStroke")) and Gu.Thickness or vu;
Ym, cm = Vu, hu;
  if su() then
    if not(pu()) then
    x();
    return;
  end;
  else
  x();
  return;
end;
  if um then
  um = false;
  task.spawn(nu);
end;
local pu;
local Gu, wu = 0, D[61];
  vm(wu.RenderStepped, function(yu) Gu += yu;
  yu = Xm.Eggs.AbsolutePosition;
    if yu ~= pu then
    pu, Gu = yu, 0;
    Au();
    elseif Gu >= 0.25 then
    pu, Gu = yu, 0;
    Au();
  end;
end);
  if Wu then
  vm(Wu:GetPropertyChangedSignal("Thickness"), Em);
end;
hu, Wu = ipairs, { ju.ActivePets, ju.GrowingEggs };
  for pu, pu in hu(Wu) do
    vm(pu:GetPropertyChangedSignal("Enabled"), function() if pu.Enabled then
      if jm then
      Ku(false);
    end;
  end;
end);
end;
Wu = D[34];
wu = Wu.Egg;
  for pu, Wu in ipairs(wu and { "FieldRefreshed", "FieldShifted", "FieldGone", "FieldClaimed", "SnapshotRefreshed" } or { }) do
  pu = wu[Wu];
    if type(pu) == "table" then
    Vu, ju = pcall(pu.Connect, pu, Cm);
      if Vu then
        if ju then
        mm[#mm + 1] = ju;
      end;
    end;
  end;
end;
Vu = Nu(workspace, "AreaEggSlotsClient");
  if Vu then
  vm(Vu.ChildAdded, Cm);
  vm(Vu.ChildRemoved, Cm);
end;
  task.spawn(function() local ju = 0;
    while true do
    ju += task.wait(0.5);
      if ru then
        if fu ~= Im then
        break;
      end;
      else
      break;
    end;
    local pu, Wu = Xm, game;
      if not(pu.Eggs:IsDescendantOf(Wu) and Xm.ActivePets:IsDescendantOf(game)) then
        task.defer(function() x();
        km();
      end);
      break;
    end;
      if ju >= 2 then
      Cm();
      ju = 0;
      else
        if jm then
        xm();
      end;
    end;
  end;
end);
task.spawn(pcall, cu, fu);
end;
  table.insert(D[20].cleanup, function() x();
    if Jm then
    Jm:Destroy();
  end;
  Um();
  Jm, Sm, am = nil, nil, nil;
end);
task.defer(km);
Mu = D[20];
  Mu.hud = { Sync = function() lu(Am);
end, Refresh = Cm };
  task.delay(1, function() if hm:Get() ~= true then
  return;
end;
  if ru then
    if Tm then
      if jm then
      um = true;
      else
      task.spawn(nu);
    end;
    else
    um = true;
  end;
  else
  um = true;
end;
end);
end);
  S("14_pred#1", function() local x, ju = { EggState = "Egg", EggRecords = "Rec", Assets = "Assets", FuseKernel = "Fuse", Mutations = "Mut" }, { };
  local fu, pu, Wu = Color3.fromRGB(255, 255, 255), { };
    local lu, Gu, Vu, Ku, hu = D[20], D[20], setmetatable, { __index = function(wu, yu) if yu == "Save" then
    wu = D[34];
    local iu = wu.Save;
      return iu and setmetatable({ Get = function(...) return iu.Peek(...);
    end
    }, { __index = iu });
  end;
  local iu, ku = x[yu];
    if iu then
    wu = D[34];
    ku = wu[x[yu]];
    else
    ku = iu;
  end;
  return ku;
end
};
hu, lu.PS = Vu({ }, Ku), ju;
Gu.GM = hu;
  ju.Seq = function(...) local x, lu = { ... }, { };
    for Gu = 1, #x, 4 do
    lu[#lu + 1] = ColorSequenceKeypoint.new(x[Gu], Color3.fromRGB(x[Gu + 1], x[Gu + 2], x[Gu + 3]));
  end;
  return ColorSequence.new(lu);
end;
ju.NameFont, ju.RarityFont = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold), Font.new("rbxassetid://12187365977", Enum.FontWeight.Bold);
ju.SecretGradient = ju.Seq(0, 255, 255, 255, 0.2, 206, 212, 224, 0.42, 74, 80, 94, 0.58, 42, 46, 56, 0.78, 158, 166, 182, 1, 250, 252, 255);
ju.SecretRotation = 90;
  ju.Paint = function(x, lu) return("<font color=\"%s\">%s</font>"):format(x, lu);
end;
  ju.Bold = function(x) return "<b>" .. tostring(x) .. "</b>";
end;
  ju.Escape = function(x) return(tostring(x):gsub("[<>&]", {["<"] = "&lt;",[">"] = "&gt;",["&"] = "&amp;" }));
end;
local x = ju.Paint("#7A8CC0", "  " .. utf8.char(8226) .. "  ");
  ju.Separator = function() return x;
end;
  ju.FormatRate = function(x) x = tonumber(x) or 0;
  return x >= 1000000000000 and("%.2fT/s"):format(x / 1000000000000) or x >= 1000000000 and("%.2fB/s"):format(x / 1000000000) or x >= 1000000 and("%.2fM/s"):format(x / 1000000) or x >= 1000 and("%.1fK/s"):format(x / 1000) or("%d/s"):format(math.floor(x));
end;
  ju.FormatWeight = function(x) x = tonumber(x) or 0;
  local lu =(x >= 1000 and "%.0f" or "%.2f"):format(x);
  local x, Gu, Vu = lu:match("^(%-?%d+)(%.%d+)$");
  x = x or lu;
    repeat
    x, Vu = x:gsub("^(%-?%d+)(%d%d%d)", "%1,%2");
  until Vu == 0;
  return x ..(Gu or "") .. " Kg";
end;
  ju.FormatClock = function(x) x = math.max(0, math.floor(tonumber(x) or 0));
  return("%02dh %02dm %02ds"):format(x // 3600, x % 3600 // 60, x % 60);
end;
  ju.ScaleFactor = function(x) return x > 5 and(x / 5) ^ 1.2 * 19.637875755794113 or x ^ 1.85;
end;
    ju.MutationMultiplier = function(x) local lu, Gu = pcall(function() local Vu = D[34];
    return Vu.Mut.EarningsFor(type(x) == "table" and x or { });
  end);
  return lu and type(Gu) == "number" and Gu or 1;
end;
local x, lu = { Golden = "#FFD34D", Silver = "#E6EEF7", Sakura = "#FF9ED8", GreatBloom = "#7CFFC4", Boss = "#FF7A7A", Monstrous = "#C08BFF" }, { "#FF6B6B", "#FFB36B", "#FFF06B", "#6BFF8A", "#6BC8FF", "#B96BFF" };
  ju.MutationText = function(Gu) local Vu = { };
    for Ku, hu in ipairs(type(Gu) == "table" and Gu or { }) do
    local Gu = string.upper(i[hu] or hu);
      if hu == "Rainbow" or hu == "Prismatic" then
      local wu = { };
        for yu = 1, #Gu, 1 do
        wu[yu] = ju.Paint(lu[(yu - 1) % 6 + 1], Gu:sub(yu, yu));
      end;
      Vu[Ku] = ju.Bold(table.concat(wu));
      else
      Vu[Ku] = ju.Bold(ju.Paint(x[hu] or "#8FE3FF", ju.Escape(Gu)));
    end;
  end;
  return table.concat(Vu, " ");
end;
  local function x(lu) if type(lu) == "table" then
    if typeof(lu.RarityGradient) == "Instance" then
    return lu.RarityGradient;
  end;
end;
  if Wu == nil then
  local Gu = X:FindFirstChild("Assets");
  local Vu = Gu and(Gu:FindFirstChild("UI"));
  Wu = Vu and Vu:FindFirstChild("RarityGradients") or false;
end;
  if Wu then
    if type(lu) ~= "table" then
    return nil;
  end;
  else
  return nil;
end;
local Gu = Wu;
local Wu = Gu:FindFirstChild(tostring(lu._id or lu.DisplayName or ""));
return Wu and Wu:FindFirstChild("RarityGradient") or nil;
end;
  local function Wu(lu) return lu:lower():gsub("[^%a%d]", "");
end;
  local function lu(Gu, Vu) Vu = Wu(Vu);
    for Ku, hu in pairs(Gu) do
      if type(hu) == "table" then
      local Gu, wu = ipairs, { Ku, hu._id or "", hu.DisplayName or "", type(hu.Egg) == "table" and hu.Egg.ModelName or "" };
        for Ku, Ku in Gu(wu) do
        Ku = tostring(Ku);
          if Ku ~= "" then
            if Wu(Ku) == Vu then
            return hu;
          end;
        end;
      end;
    end;
  end;
end;
  ju.AssetInfo = function(Wu) local Gu = tostring(Wu);
    if pu[Gu] then
    return pu[Gu];
  end;
  Wu = D[34];
  local Vu, Ku = Wu.Assets;
    if Vu then
    Wu = D[34];
    Ku = Wu.Assets.Directory;
    else
    Ku = Vu;
  end;
  Ku = type(Ku) == "table" and Ku or { };
  Wu = Ku[Gu] or lu(Ku, Gu);
  Wu = type(Wu) == "table" and Wu or { };
  Vu = type(Wu.Rarity) == "table" and Wu.Rarity or nil;
  local lu, Ku = Vu and tostring(Vu.DisplayName or Vu._id or "Common") or "Common", Vu and typeof(Vu.Color) == "Color3" and Vu.Color or fu;
  local fu = { Name = tostring(Wu.DisplayName or Gu), Category = Gu, Rarity = lu, Up = lu:upper(), RarityNumber = Vu and tonumber(Vu.RarityNumber or Vu.Rank) or 0, Color = Ku, Hex = "#" .. Ku:ToHex():upper(), Gradient = x(Vu), EarningRate = tonumber(Wu.EarningRate) or 0, Icon = type(Wu.Icon) == "string" and Wu.Icon ~= "" and Wu.Icon or nil };
  pu[Gu] = fu;
  return fu;
end;
  ju.Income = function(x, fu, pu) if type(fu) ~= "number" then
  return 0;
  elseif fu <= 0 then
  return 0;
end;
return math.max(math.round(x.EarningRate * ju.ScaleFactor(fu) * ju.MutationMultiplier(pu)), 1);
end;
  ju.IsShown = function(x) if typeof(x) ~= "Instance" then
  return false;
  elseif not(x:IsDescendantOf(m)) then
  return false;
end;
  while x do
    if x:IsA("GuiObject") then
      if not(x.Visible) then
      return false;
    end;
  end;
    if x:IsA("LayerCollector") then
    return x.Enabled;
  end;
  x = x.Parent;
end;
return false;
end;
end);
  S("15_hop#1", function() local x = "ChilliLibrary/SAE_AutoHop.json";
  local ju = j.dec(j.rd(x)) or { };
  ju.Visited = type(ju.Visited) == "table" and ju.Visited or { };
  local fu = ju.Visited;
    local function pu() j.wr(x, j.enc(ju) or "{}");
  end;
  local x = V() - 1800;
    for Wu, lu in next, fu, nil do
      if lu < x then
      fu[Wu] = nil;
    end;
  end;
  fu[m.JobId] = V();
  pu();
  local Wu, lu, Gu, Vu, Ku, hu = { }, 0, false;
    d(a.TeleportInitFailed, function(wu) local yu = D[1];
      if wu == yu then
      local wu = D[20];
        if wu.hopping then
        Gu = false;
          if Ku then
          Wu[Ku] = true;
        end;
        task.spawn(hu, D[20].hopping);
      end;
    end;
  end);
  x = D[1];
    d(x.OnTeleport, function(wu) if wu == Enum.TeleportState.Started then
    Gu = true;
    elseif wu == Enum.TeleportState.InProgress then
    Gu = true;
  end;
end);
  local function wu(yu) if Vu then
    if os.clock() - lu < 60 then
    local iu = Vu;
    return iu;
  end;
end;
local iu, ku, Cu = { }, yu == "Random" and 3 or 6, "";
  for vu = 1, ku, 1 do
  local Nu, qu = pcall(m.HttpGet, m,("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100%s"):format(m.PlaceId, yu == "Most Players" and "Desc" or "Asc", Cu));
  vu = j.dec(Nu and qu);
    if type(vu) ~= "table" then
    break;
  end;
    for Nu, Nu in ipairs(vu.data or { }) do
      if Nu.id ~= m.JobId then
      iu[#iu + 1] = Nu;
    end;
  end;
    if #iu > 0 then
      if yu ~= "Random" then
      break;
      elseif not(vu.nextPageCursor) then
      break;
    end;
    elseif not(vu.nextPageCursor) then
    break;
  end;
  Cu = "&cursor=" .. vu.nextPageCursor;
end;
ku = nil;
ku, Vu = os.clock(), iu;
lu = ku;
return iu;
end;
    hu = function(lu) for yu = 1, 2, 1 do
    local iu, ku = ipairs, { 2, 1 };
      for Cu, vu in iu(ku) do
      local iu, ku, Nu = { }, ipairs, I[118](wu(lu));
        for wu, wu in ku(I:Vy(Nu)) do
          if(wu.maxPlayers or 0) -(wu.playing or 0) >= vu then
          Cu = Wu;
            if not(Cu[wu.id]) then
              if yu == 1 then
                if not(fu[wu.id]) then
                iu[#iu + 1] = wu;
              end;
              else
              iu[#iu + 1] = wu;
            end;
          end;
        end;
      end;
        if #iu > 0 then
          table.sort(iu, function(wu, yu) if lu == "Most Players" then
          return wu.playing > yu.playing;
        end;
        return wu.playing < yu.playing;
      end);
      local wu = iu[math.random(1, lu == "Random" and #iu or math.min(#iu, 100))];
      ku, vu, Cu = wu.id, V(), wu.id;
      fu[ku] = vu;
      Ku, Gu = Cu, false;
      pu();
      Nu = D[20];
      Nu.beforeTeleport();
      c("Server Hop",("Joining a server with %d players"):format(wu.playing or 0));
      pcall(a.TeleportToPlaceInstance, a, m.PlaceId, wu.id, D[1]);
        task.delay(6, function() local fu = D[20];
          if fu.hopping then
          local fu = Ku;
            if fu == wu.id then
              if not(Gu) then
              local fu = Wu;
              fu[wu.id] = true;
              hu(lu);
            end;
          end;
        end;
      end);
      return true;
    end;
  end;
  Wu, Vu = { }, nil;
end;
local fu = D[20];
fu.hopping = nil;
return false;
end;
local fu = D[20];
  fu.hop = function(fu) local Wu = D[20];
    if Wu.hopping then
    return true;
  end;
  local lu, Gu = D[20];
    if fu then
    Gu = fu;
    else
    Wu = D[25];
    Gu = Wu.hopMode;
  end;
  lu.hopping = Gu or "Least Players";
  Wu = D[20];
  return hu(Wu.hopping);
end;
local fu, Wu, lu, Gu, Vu, Ku, hu, wu = Xu["Egg Finder"], "Idle", "idle", { };
  local function yu(iu, ku) Wu, lu = iu, ku;
end;
  wu = P(fu, "Auto Hop", "autoHop", false, function(iu) if not(iu) then
  yu("Idle", "idle");
  return;
end;
  if M.busy then
  return;
  elseif not(M.ready) then
  return;
end;
  M:Dialog({ Title = "Auto Hop", Warn = "WARNING", Body = "Auto Hop keeps joining new servers to find eggs that match its filters. Turn it off to stop.", Tip = "\"Steal Then Hop\" and \"After A Rare Spawns\" stop at night.", Cancel = "Cancel", Accept = "Turn On", no = function() wu:Set(false);
end
});
end, "Joins new servers to find eggs that match the filters below");
x = D[20];
local iu = x.PS;
local ku = iu.Paint;
local Cu = iu.Bold;
local vu = iu.Escape;
local Nu, qu, tu, Yu, cu, nu, su, Eu, ou, Qu, Uu, Au, Hu, xu, Ru, Mu, Ou, Bu, _u, Zu, Pu, Fu = Color3.new(1, 1, 1), 3.8, 1.2, "No egg matches here", "After stealing a match", { idle = { "IDLE", "#9AA3B5" }, scan = { "SCANNING", "#7FD8FF" }, found = { "FILTER EGG HERE", "#4DFF7A" }, night = { "NIGHT", "#9C8CFF" }, rare = { "WAITING", "#FF7AE0" }, steal = { "AUTO STEAL BUSY", "#FFC24D" }, joining = { "JOINING SERVER", "#FF9A3D" }, race = { "RACING EVENT", "#FFD452" }, star = { "SHOOTING STAR", "#FFEE8C" } }, { Slot = { "ON NEST", "#4DFF7A" }, Dropped = { "DROPPED", "#FFC24D" }, Carried = { "BEING CARRIED", "#FF8A5C" } }, { }, { }, 0, 0, 1, false;
  local function bu(ru) local Im = tostring(ru.Spec.Text or "");
  local Lm = Ou .. "|" .. Im:gsub("%d", "0");
    if ru.WK == Lm then
    return ru.WU;
  end;
  local um = ru.Get();
    if um.Text ~= Im then
    return;
  end;
  local jm, Dm = um.Size, um.TextWrapped;
  um.TextWrapped, um.Size = false, UDim2.fromOffset(100000, math.max(1, jm.Y.Offset));
  Im = um.TextBounds.X;
  um.Size = jm;
  um.TextWrapped = Dm;
    if Im <= 0 then
    return;
  end;
  ru.WK, ru.WU = Lm, Im / Ou;
  return ru.WU;
end;
  local function ru() if Vu then
  local Im = D[25];
    if Im.autoHop ~= true then
    Fu, Uu, Qu = nil, 0, 2;
    return;
  end;
  else
  Fu, Uu, Qu = nil, 0, 2;
  return;
end;
local Im = Vu.Record;
local Lm, um, jm = iu.AssetInfo(Im.AssetCategory), tonumber(Im.AssetScale) or 1, type(Im.Mutations) == "table" and Im.Mutations or { };
jm = if #jm == 0 then
  if type(Im.BaseMutation) == "string" then
    if Im.BaseMutation ~= "" then
    { Im.BaseMutation }
    else
    jm
    else
    jm
    else
    jm;
    Fu, Uu, Qu = { i = Lm, m = jm, a = Vu.Area, s = su[Vu.State] or su.Slot, v = Lm.EarningRate * iu.ScaleFactor(um) * iu.MutationMultiplier(jm) }, Ku, 2;
  end;
    local function su() local Im = D[25];
    local Lm = Im.autoHop == true;
    Im = Lm and lu or "idle";
    local lu, um, jm = nu[Im], Lm and Wu or "Turn on Auto Hop to start hunting", Fu ~= nil;
    local Wu = Color3.fromHex(lu[2]);
      if Lm then
        if Im ~= "night" then
        local nu = D[25];
          if nu.hopWhen ~= Yu then
          local nu = math.max(0,(ju.Window or 0) - V());
          um = if nu > 0 then
          um ..("  |  hop run %s left"):format(iu.FormatClock(nu))
          else
          um;
          else
        end;
        else
      end;
      else
    end;
    Eu.a({ Background = lu[2] });
    Eu.t({ Text = lu[1], Color = Wu });
    Im, Lm = Eu.v, { };
    Lm.Text = ku("#9AA3B5", "Players ") .. Cu(ku("#FFFFFF", #g:GetPlayers() .. "/" .. g.MaxPlayers));
    Im(Lm);
    Lm, lu = Eu.d, { };
    lu.Text = ku("#E6ECF5", vu(um));
    Lm(lu);
    Eu.b({ FillColor = Wu });
      if jm ~= Hu then
      Hu, Qu = jm, 2;
      Im = Ru;
        for nu, nu in ipairs(Im) do
        nu({ Visible = jm });
      end;
    end;
      if not(jm) then
      return;
    end;
    Wu, jm = Fu.i, Fu.s;
    local nu, um, Dm, mm = Wu.Icon, Color3.fromHex(jm[2]), Wu.Rarity:upper(), Wu.Gradient;
    lu = Dm == "SECRET";
    nu = nu and(if tonumber(nu) then
    "rbxassetid://" .. nu
    else
    nu);
    Lm = lu and iu.SecretGradient or mm;
    Eu.i({ Visible = nu ~= nil, Image = nu or "", StrokeColor = Wu.Color });
    Eu.n({ Text = vu(Wu.Name), Color = Lm ~= nil and Nu or Wu.Color, Gradient = Lm, GradientRotation = lu and iu.SecretRotation or typeof(mm) == "Instance" and mm:IsA("UIGradient") and mm.Rotation or 0 });
    Eu.h({ StrokeColor = um });
    Eu.x({ Text = jm[1], Color = um });
    Lm, mm, Im = { }, Cu(ku("#4DFF7A", "$" .. iu.FormatRate(Fu.v))), Cu(ku(lu and "#D0D6E2" or Wu.Hex, vu(Dm)));
    I:ly(Lm, 0, mm, Im, ku("#CDE7FF", vu(Fu.a)));
    lu = iu.MutationText(Fu.m);
      if lu ~= "" then
      Lm[#Lm + 1] = lu;
    end;
      if Uu > 1 then
      Lm[#Lm + 1] = ku("#9FB8FF", Uu .. " matches");
    end;
    jm, um = Eu.f, { };
    um.Text = table.concat(Lm, iu.Separator());
    jm(um);
  end;
    local function Wu() Pu = false;
    local lu, ku, Cu = math.max(1, Mu - 0.7 - 0.5), bu(ou.v), 2.6;
      if ku then
      Eu.su = ku + 0.1;
      else
      Pu = true;
    end;
    ku = math.min(Eu.su or 4, lu * 0.45);
    local vu, nu = Eu.t, { };
    nu.Width = math.max(1, lu - ku - 0.3);
    vu(nu);
    Eu.v({ X = 0.7 + lu - ku, Width = math.max(0.5, ku) });
    Eu.d({ Width = lu });
      if Hu then
      nu, vu = bu(ou.x), math.max(1, Mu - qu - 0.5);
        if nu then
        Eu.cu = nu + 0.9;
        else
        Pu = true;
      end;
      nu = math.min(Eu.cu or 4, vu * 0.5);
      Eu.l({ Width = lu });
      local lu, ku = Eu.n, { };
      ku.Width = math.max(1, vu - nu - 0.3);
      lu(ku);
      lu, ku = Eu.h, { };
      ku.X, ku.Width = qu + vu - nu, nu;
      lu(ku);
      Eu.x({ Width = nu });
      Eu.f({ Width = vu });
      Cu = 5.9;
      else
    end;
    Eu.c({ Width = Mu, Height = Cu });
    Eu.a({ Height = Cu });
      if Cu ~= Zu then
      Zu = Cu;
      xu:SetContentLines(Cu);
    end;
  end;
    fu:Surface({ Name = "Finder Status", ShowTitle = false, Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 2, MaxLines = 7, BackgroundTransparency = 0.5, TextColor = Nu, TextStrokeTransparency = 0.7 }, Build = function(lu) xu = lu;
      local function ku(Cu, vu, Nu) Nu.Parent = Nu.Parent or ou.c;
      Nu.Wrap = false;
      local nu = lu[vu](lu, Nu);
      ou[Cu] = nu;
        Eu[Cu] = function(Cu) local vu;
          for Uu, Hu in next, Cu, nil do
            if Nu[Uu] ~= Hu then
            vu = vu or { };
            vu[Uu] = Hu;
            else
          end;
        end;
          if vu then
          nu.Set(vu);
        end;
      end;
    end;
    ku("c", "Frame", { Height = 2.6, Corner = 0.35 });
    ku("a", "Frame", { Width = 0.22, Height = 2.6, Corner = 0.11, Background = "#9AA3B5" });
    ku("t", "Text", { X = 0.7, Y = 0.3, Height = tu, Scale = 1.2, Font = iu.RarityFont, TextStrokeTransparency = 1 });
    ku("v", "Text", { Y = 0.3, Height = tu, Align = "Right" });
    ku("d", "Text", { X = 0.7, Y = 0.3 + tu, Height = 1 });
    ku("b", "Bar", { X = 0.7, Y = 2.6, Width = 1, Height = 0.3, Corner = 0.15, Background = "#2A2F3A", Visible = false });
    ku("l", "Frame", { X = 0.7, Y = 2.6, Height = 0.06, Background = "#FFFFFF", BackgroundTransparency = 0.85, Visible = false });
    ku("i", "Image", { X = 0.7, Y = 2.9, Width = 2.6, Height = 2.6, Corner = 0.35, BackgroundTransparency = 0.45, StrokeThickness = 0.0909, Visible = false });
    ku("n", "Text", { X = qu, Y = 2.9, Height = tu, Scale = 1.2, Font = iu.NameFont, TextStrokeTransparency = 1, StrokeTransparency = 0.2, Visible = false });
    ku("h", "Frame", { Y = 2.9 +(tu - 0.95) / 2, Height = 0.95, Corner = 0.3, BackgroundTransparency = 0.35, StrokeThickness = 0.0909, Visible = false });
    ku("x", "Text", { Parent = ou.h, Height = 0.95, Scale = 0.78, Align = "Center", Font = iu.RarityFont, TextStrokeTransparency = 1 });
    ku("f", "Text", { X = qu, Y = 2.9 + tu, Height = 1, Visible = false });
    Ru = { Eu.l, Eu.n, Eu.h, Eu.f, Eu.i };
      lu:OnResize(function(ku, Cu, vu) if Cu == Bu then
        if vu == _u then
        return;
      end;
    end;
    ku = nil;
    ku, Bu, _u = Cu / math.max(vu, 1), Cu, vu;
    Mu, Ou, Qu = ku, vu, 2;
    ku, Cu = Eu.n, { };
    Cu.StrokeThickness = 0.9 / math.max(lu:TextSize(), 1);
    ku(Cu);
  end);
end
});
  d(e, function(lu) if xu then
    if not(iu.IsShown(xu:Root())) then
    return;
  end;
  else
  return;
end;
Au += lu;
  if Au >= 1 then
  Au = 0;
  pcall(ru);
end;
pcall(su);
  if Qu > 0 or Pu then
  Qu = math.max(Qu - 1, 0);
  pcall(Wu);
end;
end);
local Wu, lu = {["Until An Egg Matches"] = Yu,["Steal Then Hop"] = cu,["After A Rare Spawns"] = "A rare egg spawned" }, D[25];
lu.hopWhen = cu;
  fu:Dropdown("Hop Mode", { "Until An Egg Matches", "Steal Then Hop", "After A Rare Spawns" }, "Steal Then Hop", function(iu) local ku, Cu, vu = D[25], Wu[iu];
    if Cu then
    vu = Cu;
    else
    iu = D[25];
    vu = iu.hopWhen;
  end;
  ku.hopWhen = vu;
end, false, "When to move on to the next server", wu);
x, lu = { }, D[20];
I:ly(x, 0, table.unpack(lu.RANY, 2));
F(fu, "Rarity To Wait For", "hopRare", x, "Cosmic", nil, false, "For After A Rare Spawns: this rarity or higher", wu);
local Wu, iu = P(fu, "Sync With Auto Steal Filters", "hopSync", true, nil, "Changing a filter here also changes it in Auto Steal, and back", wu), { };
  local function ku(Cu, vu) local Nu = M.ByPath["Farm > Auto Steal > " .. vu];
    if not Nu then
    return;
  end;
  local vu;
    table.insert(Cu.ls, function(qu) local tu = D[25];
      if tu.hopSync then
        if not(vu) then
          if not(M.busy) then
          vu = true;
          Nu:Set(qu);
          vu = false;
        end;
      end;
    end;
  end);
    table.insert(Nu.ls, function(qu) local tu = D[25];
      if tu.hopSync then
        if not(vu) then
        vu = true;
        Cu:Set(qu);
        vu = false;
      end;
    end;
  end);
  iu[#iu + 1] = { Cu, Nu };
end;
x = D[20];
  ku(fu:Dropdown("Min Rarity", x.RANY, "Any", function(Cu) local vu = D[20];
  Gu.rar = vu.minRar(Cu);
end, false, "Find eggs of the chosen rarity and every rarity above it", wu), "Min Rarity");
lu = D[20];
  ku(fu:Dropdown("Target Areas", lu.AREAS, D[20].AREAS, function(lu) hu = nil;
  local Cu = D[20];
    if not(Cu.allAreas(lu)) then
    hu = { };
      for Cu, vu in ipairs(lu) do
      Cu = hu;
      Cu[vu:gsub("%s", "")] = true;
    end;
  end;
end, true, nil, wu), "Target Areas");
x = D[20];
  local lu, Cu = x.eggList, function(x) local vu = D[20];
  Gu.sp = vu.names(x);
end;
ku(fu:Dropdown("Target Specific Eggs", lu, { }, Cu, true, "Only look for these eggs (empty = all)", wu), "Target Specific Eggs");
  ku(fu:Slider("Min Value To Find", 0, 0, 0, function(x) Gu.minV = x > 0 and x or nil;
end, "log", nil, "Skip eggs worth less than this. Drag or type 250k, 50m, 1.5b", wu), "Min Steal Value");
  table.insert(Wu.ls, function(x) if x and not M.busy then
    for x, x in ipairs(iu) do
    x[1]:Set(x[2].Value);
  end;
end;
end);
  local function x() local fu = D[25];
  local Wu, wu = fu.hopSync;
    if Wu then
    fu = D[20];
    wu = fu.stealFilter;
    else
    wu = Wu;
  end;
  return wu or Gu;
end;
lu = D[25];
  if lu.autoHop then
  task.delay(1, M.Select, M, "Auto Hop");
end;
local fu, Wu = os.clock();
  local function lu() local Gu = D[22];
  ju.Window = Gu("Cycle", "NextNightTime", V()) or V() + 300;
end;
ku = D[20];
local Gu, wu = ku.onSteal, D[20];
  wu.onSteal = function(wu) local iu = D[25];
    if iu.hopWhen == cu then
      if type(wu) == "table" then
      local iu, ku = { cat = wu.AssetCategory, r = N(wu.AssetCategory), v = 1 / 0, m = { } }, D[70];
        if ku(x(), iu) then
        lu();
        pu();
      end;
    end;
  end;
    if Gu then
    Gu(wu);
  end;
end;
local N = Lu({ name = "Hopper", gap = 0.5 });
  N.on = function() local pu = D[25];
  return pu.autoHop;
end;
  N.fn = function() local N = H();
    if N <= 0 then
    return yu("Night, waiting for the field to reset", "night");
  end;
    if os.clock() - fu < 12 then
    return yu("Looking around this server", "scan");
  end;
  local fu = D[21];
    if fu() then
    return yu("Busy stealing", "steal");
    elseif D[4] then
      if D[4].name == "Steal" then
      return yu("Busy stealing", "steal");
    end;
  end;
  fu = D[20];
    if fu.lock() then
    return yu("Busy with an event, hop waits", "race");
  end;
  fu = D[20];
    if fu.starWants then
    local pu = D[20];
      if pu.starWants() then
      return yu("Catching a Shooting Star, hop waits", "star");
    end;
  end;
  local pu, Gu, Gu, wu = x(), D[25], table.find(w, D[25].hopRare) or 7, D[25];
  local x, iu = wu.hopSync;
    if x then
    wu = D[25];
    iu = wu.zones;
    else
    iu = x;
  end;
  fu = nil;
    if iu then
    fu = iu;
    else
    wu = D[25];
    x = wu.hopSync;
    fu = if x then
    not x
    else
    hu;
  end;
  wu, x = pairs, D[18];
  local hu, ku, Cu, vu, Nu = I[118](x()), false, 0, 0;
    for qu, tu in wu(I:Vy(hu)) do
      if type(tu) == "table" then
        if tu.State ~= "Claimed" then
          if tu.Uid then
            if tu.Uid:find("^FirstAreaEgg") then
            else
            x = Y(tu);
            ku = if x.r >= Gu then
            true
            else
            ku;
            iu = D[70];
            if iu(pu, x) and(if fu then
            fu[tostring(tu.AreaId):gsub("%s", "")]
            else
              not fu) then
                if tu.State == "Carried" then
                qu = Cu + 1;
                Cu = qu;
                else
                local wu = vu + 1;
                vu = wu;
              end;
              Nu = if if Nu then
              x.v > Nu.v
              else
              not Nu then
              { v = x.v, Record = tu, Area = tostring(tu.AreaId), State = tu.State }
              else
              Nu;
              else
            end;
          end;
          else
        end;
        else
      end;
      else
    end;
  end;
  hu = nil;
  hu, Vu = vu + Cu, Nu;
  Ku = hu;
    if ku then
    iu = D[25];
      if iu.hopWhen == "A rare egg spawned" then
      lu();
    end;
  end;
  pu, x = vu > 0;
    if pu then
    iu = D[25];
    Gu = iu.steal;
      if Gu then
      x = Gu;
      else
      fu = D[25];
      x = fu.hopWhen == Yu;
    end;
    else
    x = pu;
  end;
    if x then
    return yu(vu .. " matching egg(s) here", "found");
  end;
    if Cu > 0 then
      if os.clock() -(Wu or os.clock()) < 20 then
      Wu = Wu or os.clock();
      return yu("Someone is carrying a match, waiting", "found");
    end;
  end;
  Wu = nil;
    if N < 12 then
    return yu("Night is close, staying", "night");
  end;
  iu = D[25];
    if iu.hopWhen ~= Yu then
      if V() >(ju.Window or 0) then
      return yu("Waiting for a reason to hop", "rare");
    end;
  end;
  yu("Hopping", "joining");
  fu = D[20];
    if not(fu.hop("Least Players")) then
    task.wait(1.5);
  end;
end;
end);
D[20].reserved, D[20].penOut = { }, { };
  local function N(x) local ju, ju = D[20], table.clone(D[20].penOut);
    for fu, fu in ipairs(type(x.EquippedAssets) == "table" and x.EquippedAssets or { }) do
    ju[fu] = true;
  end;
  return ju;
end;
  local function x() local ju = D[1];
  local fu = ju.Character;
  ju = fu and(fu:FindFirstChildOfClass("Tool"));
  return ju and(ju:GetAttribute("UID"));
end;
  local function ju(fu) local pu, Wu = workspace:FindFirstChild("PlacedEggRenders"), D[1];
  local lu = Wu.UserId .. "_" .. fu;
  fu, Wu = pu and(pu:FindFirstChild(lu));
    if fu then
    Wu = fu;
    else
    pu = D[20];
    local fu = pu.hidden;
      if fu then
      local pu = D[20];
      Wu = pu.hidden:FindFirstChild(lu);
      else
      Wu = fu;
    end;
  end;
  return Wu;
end;
  D[20].eggPos = function(fu) local pu, Wu = ju(fu), D[66];
  local lu, Gu = Wu(), Q()[fu];
  Wu = type(Gu) == "table" and type(Gu.Placement) == "table" and Gu.Placement.LocalCFrame;
  return pu and pu:GetPivot().Position or lu and lu.CenterPoint and typeof(Wu) == "CFrame" and(lu.CenterPoint.CFrame * Wu).Position or nil;
end;
  local function fu(pu) local Wu = D[75];
    if not(Wu("RF/EggWorld/AskHatch", pu)) then
    return false;
  end;
  task.wait(0.35);
  Wu = D[9];
  Wu("RF/EggWorld/AskFinishHatch", pu);
  return true;
end;
  local function pu(Wu, lu) local Gu =({ Biggest = "s",["Best rarity"] = "r" })[lu] or "v";
  local Vu =({ Smallest = "s",["Lowest value"] = "v" })[lu];
    table.sort(Wu, function(lu, Ku) if Vu then
    return lu[Vu] < Ku[Vu];
  end;
    if lu[Gu] ~= Ku[Gu] then
    return lu[Gu] > Ku[Gu];
  end;
  return lu.v > Ku.v;
end);
return Wu;
end;
  S("20_farm#1", function() local Wu = Lu({ name = "Place", mover = true, gap = 8, pri = 4, soft = true, bad = { } });
  local lu = Xu["Auto Place Egg"];
  local Gu = B("pen", lu:Text("Pen Status", "Pen status unknown"));
    local Vu = P(lu, "Auto Place Egg", "place", false, function(Ku) if not(Ku) then
    uu(Wu);
  end;
end);
P(lu, "Place And Hatch Missing Index Eggs", "placeIdx");
P(lu, "Place And Hatch Limited Tundra Boss Index Eggs", "placeLim", false);
local Ku, hu, wu, yu = { Always = "Always",["Steal Idle"] = "Steal is idle",["After Steal"] = "Right after a steal",["Night Only"] = "Only at night" }, {["Biggest Size"] = "Biggest",["Highest Value"] = "Best value",["Smallest Size"] = "Smallest",["Lowest Value"] = "Lowest value",["Backpack Order"] = "Backpack" }, D[25], D[25];
wu.placeWhen = "Always";
yu.placeFirst = "Best value";
  lu:Dropdown("Place Egg Rule", { "Always", "Steal Idle", "After Steal", "Night Only" }, "Always", function(iu) local ku = D[25];
  ku.placeWhen = Ku[iu] or "Always";
end, false, nil, Vu);
  lu:Dropdown("Place Egg Order", { "Biggest Size", "Highest Value", "Smallest Size", "Lowest Value", "Backpack Order" }, "Highest Value", function(Ku) local iu = D[25];
  iu.placeFirst = hu[Ku] or "Best value";
end, false, nil, Vu);
local Ku, hu, iu = { }, { }, D[20];
wu = #iu.RANY;
  for iu = 2, wu, 1 do
  yu = nil;
  yu, hu[#hu + 1] = D[20], D[20].RANY[iu];
end;
  local function wu(yu) local iu, ku = ipairs;
    for Cu, vu in iu(yu) do
    ku = ku or { };
    Cu = D[20];
    ku[Cu.RIDX[vu] or 0] = true;
  end;
  Ku.rar = ku;
end;
lu:Dropdown("Place Rarities", hu, { }, wu, true, "Only place eggs of the picked rarities (empty = all)", Vu);
hu = D[20];
  local function wu(yu) local iu = D[20];
  Ku.sp = iu.names(yu);
end;
lu:Dropdown("Place Specific Eggs", hu.eggList, { }, wu, true, "Only place these eggs (empty = all)", Vu);
  lu:Slider("Min Place Value", 0, 0, 0, function(hu) Ku.minV = hu > 0 and hu or nil;
end, "log", nil, "Skip eggs worth less than this (0 = off)", Vu);
  lu:Slider("Max Place Value", 0, 0, 1000, function(lu) Ku.maxV = lu > 0 and lu < 1000000000000 and lu or nil;
end, "log", nil, "Only place eggs worth less than this, keep the better ones (far right = no limit)", Vu);
local lu, hu = 0, D[20];
local wu, yu = hu.onSteal, D[20];
  yu.onSteal = function(hu) lu = os.clock();
    if wu then
    wu(hu);
  end;
end;
  local function hu() local wu = D[66];
  local yu, iu, ku, Cu, vu = wu(), D[33], next, { }, D[20];
  I:ly(Cu, 0, workspace:FindFirstChild("PlacedEggRenders"), vu.hidden);
  vu = 0;
    for Nu, qu in ku, Cu, nil do
    wu, Nu = ipairs, I[118](qu:GetChildren());
      for ku, Cu in wu(I:Vy(Nu)) do
        if Cu:IsA("Model") then
        qu, ku = D[1], Cu.Name:find(D[1].UserId .. "_", 1, true);
          if ku == 1 then
          local wu, ku = vu + 1, iu + Cu:GetPivot().Position;
          vu, iu = wu, ku;
          else
        end;
        else
      end;
    end;
  end;
    if vu > 0 then
    return iu / vu;
  end;
  return yu and yu.PetArea and yu.PetArea.Position;
end;
local wu = I:Jy(19, 20, {[66] = D,[28] = D,[27] = D }, L, u, nil);
  local function yu(iu) local ku = D[22];
    if ku("Egg", "WearEggTool", iu) == false then
    return false;
  end;
  ku = os.clock() + 2;
    while os.clock() < ku do
      if x() == iu then
      return true;
    end;
      if os.clock() > ku - 1.3 then
      local ku, Cu = ipairs, E() and E():GetChildren() or { };
        for vu, vu in ku(Cu) do
          if vu:GetAttribute("UID") == iu then
          local iu, iu = D[8], D[8];
          pcall(D[8]().EquipTool, D[8](), vu);
        end;
      end;
    end;
    task.wait(0.1);
  end;
  return false;
end;
Vu = D[20];
Vu.wear = yu;
  local function Vu() local iu = D[25];
  local ku = iu.placeWhen;
    if ku == "Steal is idle" then
    iu = D[25];
    local Cu = iu.steal;
    return if Cu then
    Tu.empty ~= nil
    else
    not Cu;
  end;
    if ku == "Right after a steal" then
    iu = os.clock() - lu;
    return iu < 12;
  end;
    if ku == "Only at night" then
    return H() < 14;
  end;
  return true;
end;
  local function Tu() local lu, iu, ku, Cu = Q(), { }, { }, D[20];
  local vu, Nu, qu = Cu.missAll(), { }, 0;
    for tu, Yu in pairs(lu) do
      if type(Yu) == "table" then
        if Yu.Placement then
        tu = qu + 1;
        Nu[Yu.AssetCategory or Yu.Category or ""] = true;
        qu = tu;
        else
      end;
      else
    end;
  end;
  Cu = pairs;
    for tu, Yu in Cu(lu) do
      if type(Yu) == "table" then
        if not(Yu.Placement) then
          if(Wu.bad[tu] or 0) < os.clock() then
          local cu = D[20];
            if not(cu.reserved[tu]) then
            local cu = D[20];
              if not(cu.protect(tu, Yu)) then
              local cu = Y(Yu);
              cu.uid = tu;
                if vu[cu.cat] and not Nu[cu.cat] then
                Nu[cu.cat] = true;
                ku[#ku + 1] = cu;
                else
                local tu = D[25];
                  if tu.place then
                  local tu = D[70];
                    if tu(Ku, cu) then
                    iu[#iu + 1] = cu;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  vu = D[67];
  local tu, Yu = vu(), 0;
    for cu in next, tu and type(tu.EquippedAssets) == "table" and tu.EquippedAssets or { }, nil do
    Yu += 1;
  end;
  Nu = 0;
    for cu, cu in pairs(lu) do
    Nu = if type(cu) == "table" then
      if cu.Placement then
      Nu
      else
      Nu + 1
      else
      Nu;
    end;
      Cu, vu = pcall(function() local cu = D[34];
      return cu.Bases.GetAssetEquipCapacity(tu and tonumber(tu.BaseUpgradeLevel) or 0);
    end);
    Gu(Ku.maxV and Ku.maxV <=(Ku.minV or 0) and "Max Place Value must be above Min Place Value, nothing will be placed" or("Eggs placed %d/%d  -  %d/%d pets equipped, %d in bag"):format(qu, 30, Yu, Cu and tonumber(vu) or 0, Nu));
    return qu, iu, lu, ku;
  end;
  local lu = Lu({ name = "PlaceInfo", gap = 2, info = true });
    lu.on = function() return au("Farm");
  end;
  lu.fn = Tu;
    Wu.want = function() local lu, Gu, Ku, iu = Tu();
      if lu >= 30 then
      return;
      elseif #Gu + #iu == 0 then
      return;
      elseif #iu == 0 then
        if not(Vu()) then
        return;
      end;
    end;
    local Tu = D[25];
      if Tu.placeFirst ~= "Backpack" then
      local Tu = D[25];
      pu(Gu, Tu.placeFirst);
    end;
      for Tu, Vu in ipairs(iu) do
      table.insert(Gu, Tu, Vu);
    end;
    return { list = Gu, room = 30 - lu, recs = Ku };
  end;
    Wu.run = function(Tu, lu) local Gu = hu();
      if not(Gu) then
      return;
    end;
    local Vu = D[11];
    Vu("Walking to your pen");
    Vu = D[28];
      if not(Du(Gu + Vu(0, 3, 0), lu)) then
      return;
    end;
    local Ku, hu, iu, ku = wu(Tu.recs), math.min(Tu.room, #Tu.list), 0, 0;
      for wu = 1, hu, 1 do
        if not(lu()) then
        break;
      end;
      Vu = Tu.list[wu];
        if yu(Vu.uid) then
        Gu = false;
          for lu = 1, 8, 1 do
          iu += 1;
          lu = Ku[iu];
            if not lu then
            break;
          end;
          wu = D[75];
            if wu("RF/EggWorld/AskPlaceEgg", { Uid = Vu.uid, LocalCFrame = lu[1] }) then
            ku += 1;
            local lu = D[46];
            lu.placed = lu.placed + 1;
            Gu = true;
            break;
          end;
        end;
          if not Gu then
          Wu.bad[Vu.uid] = os.clock() + 60;
        end;
        task.wait(0.25);
        else
        Wu.bad[Vu.uid] = os.clock() + 20;
      end;
    end;
    Tu = D[22];
    Tu("Egg", "DoffEggTool");
      if ku > 0 then
      Vu = D[11];
      Vu("Placed " .. ku .. " egg(s)", "ok");
    end;
  end;
    Wu.on = function() local Tu = D[25];
    local Wu, lu = Tu.place;
      if Wu then
      lu = Wu;
      else
      Tu = D[25];
      lu = Tu.placeIdx;
    end;
    Wu = nil;
      if lu then
      Wu = lu;
      else
      Tu = D[25];
      Wu = Tu.placeLim;
    end;
    return Wu;
  end;
end);
  S("20_farm#2", function() local Tu = Lu({ name = "Hatch", gap = 2, bad = { }, info = true });
  local Wu = Xu["Auto Hatch & Equip"];
  local lu, Gu = P(Wu, "Auto Hatch", "hatch", false), D[20];
  local Vu, Ku, hu = Gu.nostat, { }, D[20];
    local function wu(yu) local iu = D[20];
    Ku.rar = iu.minRar(yu);
  end;
  Wu:Dropdown("Hatch Min Rarity", hu.RANY, "Any", wu, false, "Hatch eggs of the chosen rarity and every rarity above it", lu);
    Wu:Slider("Min Hatch Value", 0, 0, 0, function(hu) Ku.minV = hu > 0 and hu or nil;
  end, "log", nil, "Skip eggs worth less than this (0 = off)", lu);
    Wu:Slider("Max Hatch Value", 0, 0, 1000, function(hu) Ku.maxV = hu > 0 and hu < 1000000000000 and hu or nil;
  end, "log", nil, "Only hatch eggs worth less than this, keep the better ones (far right = no limit)", lu);
  Gu = D[20];
    local function hu(wu) local yu = D[20];
    Ku.sp = yu.names(wu);
  end;
  Wu:Dropdown("Hatch Specific Eggs", Gu.eggList, { }, hu, true, "Only hatch these eggs (empty = all)", lu);
  P(Wu, "Auto Equip Best", "equip", false, nil, "Equip Best when a better pet appears");
    Tu.on = function() local Wu = D[25];
    local lu, Gu = Wu.hatch;
      if lu then
      Gu = lu;
      else
      Wu = D[25];
      Gu = Wu.placeIdx;
    end;
    Wu = nil;
      if Gu then
      Wu = Gu;
      else
      lu = D[25];
      Wu = lu.placeLim;
    end;
    return Wu or(au("Farm"));
  end;
    Tu.fn = function() local Wu, lu, Gu = { }, pairs, I[118](Q());
      for hu, wu in lu(I:Vy(Gu)) do
        if type(wu) == "table" then
          if wu.Placement then
          local yu = D[22];
            if yu("Egg", "IsReadyToHatch", hu) == true then
            Wu[#Wu + 1] = { hu, wu };
          end;
        end;
      end;
    end;
    lu, Gu = {["Ready now"] = tostring(#Wu) };
    Gu, lu.Hatched = D[46], tostring(D[46].hatched);
    _("hs", Vu, lu);
    Gu = D[25];
      if not(Gu.hatch) then
      lu = D[25];
        if not(lu.placeIdx) then
        local Vu = D[25];
          if not(Vu.placeLim) then
          return;
        end;
      end;
    end;
    Gu = D[25];
      if Gu.hatch then
        if Ku.maxV then
          if Ku.maxV <=(Ku.minV or 0) then
          lu = D[11];
          lu("Max Hatch Value must be above Min Hatch Value, nothing will hatch", "warn");
        end;
      end;
    end;
    Gu = D[20];
    local Vu, hu, wu = Gu.missAll(), ipairs, 0;
      for yu, iu in hu(Wu) do
        if wu >= 4 then
        break;
      end;
      yu, lu = iu[1], Y(iu[2]);
      local Wu, hu =(Tu.bad[yu] or 0) < os.clock();
        if Wu then
        Gu = D[25];
        local ku, Cu = Gu.hatch;
          if ku then
          local Gu = D[70];
          Cu =(Gu(Ku, lu));
          else
          Cu = ku;
        end;
        hu = Cu or Vu[lu.cat];
        else
        hu = Wu;
      end;
        if hu then
        Wu = D[20];
          if Wu.protect(yu, iu[2]) then
          else
          local Wu = wu + 1;
            if fu(yu) then
            local fu = D[46];
            fu.hatched = fu.hatched + 1;
            else
            Tu.bad[yu] = os.clock() + 10;
          end;
          task.wait(0.2);
          wu = Wu;
        end;
        else
      end;
    end;
  end;
  local Tu = Lu({ name = "Equip", gap = 8 });
    Tu.on = function() local fu = D[25];
    return fu.equip;
  end;
    Tu.fn = function() local Tu = D[9];
    local fu, Wu = Tu("RF/Haul/FetchWearBestStatus");
      if fu then
        if Wu then
        Tu = D[9];
        Tu("RF/Haul/WearBest");
      end;
    end;
  end;
end);
  S("20_farm#3", function() local Tu, fu, Wu = Xu["Keep Eggs"];
  local lu, Gu = { }, D[20];
  local Vu = #Gu.RANY;
    for Ku = Vu, 2, - 1 do
    Gu = nil;
    Gu, lu[#lu + 1] = D[20], D[20].RANY[Ku];
  end;
  Tu:Text("Keep Eggs Info", "Kept eggs are never placed, hatched or sold, in your bag or your pen.");
  Gu = P(Tu, "Keep Matching Eggs", "keepOn", true);
    local function Vu(Ku) local hu, wu = ipairs;
      for yu, iu in hu(Ku) do
      wu = wu or { };
      yu = D[20];
      wu[yu.RIDX[iu] or 0] = true;
    end;
    fu = wu;
    Z();
  end;
  Tu:Dropdown("Keep Rarities", lu, { }, Vu, true, nil, Gu);
    Tu:Slider("Keep Min Value", 0, 0, 0, function(Tu) Wu = Tu > 0 and Tu or nil;
    Z();
  end, "log", nil, nil, Gu);
  local Tu = D[20];
    Tu.protect = function(Tu, lu) Tu = D[25];
      if Tu.keepOn then
        if type(lu) ~= "table" then
        return false;
        elseif not(fu) then
          if not(Wu) then
          return false;
        end;
      end;
      else
      return false;
    end;
    local Gu, Vu, Ku = Y(lu), fu ~= nil;
      if Vu then
      lu = fu;
      Ku = lu[Gu.r] == true;
      else
      Ku = Vu;
    end;
    Tu = Ku or Wu ~= nil and Gu.v >= Wu;
    return Tu;
  end;
end);
  S("20_farm#4", function() local Tu, fu, Wu = { Boss = "Fractured", Scrambled = "Scrambled", Enchanted = "Enchanted", Nitro = "Nitro", Spectral = "Spectral", Alien = "Abducted", DarkMatter = "Dark Matter", Thunderous = "Thunderous", Blacklisted = "Blacklisted", Copper = "Copper", GreatBloom = "Spirit Bloom", Maple = "Maple", Arctic = "Arctic", Frostbite = "Frostbite", Aurora = "Aurora" }, { "Fractured", "Scrambled", "Enchanted", "Nitro", "Spectral", "Abducted", "Dark Matter", "Thunderous", "Blacklisted", "Copper", "Spirit Bloom", "Maple", "Arctic", "Frostbite", "Aurora" }, { };
  Wu.Fractured = s.fractured;
  Wu.Scrambled = s.scramble;
  Wu.Enchanted = s.essence;
  Wu.Nitro = s.nitro;
  Wu.Spectral = s.spectral;
  Wu.Abducted = "rbxassetid://99395515128275";
  Wu["Dark Matter"] = "rbxassetid://93377699933947";
  Wu.Blacklisted = "rbxassetid://110752639580758";
  Wu["Spirit Bloom"] = "rbxassetid://70859376044018";
  Wu.Arctic = "rbxassetid://119796579192511";
  Wu.Frostbite = "rbxassetid://128405260463736";
  Wu.Aurora = "rbxassetid://81294076004932";
    local function lu(Gu) if Wu[Gu] then
    return Wu[Gu];
  end;
  local Vu, Ku, hu = ipairs, { }, D[1];
  I:ly(Ku, 0, hu.Character, E());
    for hu, hu in Vu(Ku) do
      for Vu, Vu in ipairs(hu and hu:GetChildren() or { }) do
        if Vu:IsA("Tool") then
          if Vu:GetAttribute("ItemType") == "MutationConsumable" then
            if Tu[Vu:GetAttribute("MutationId") or Vu:GetAttribute("MutationTemplate") or "Boss"] == Gu then
              if Vu.TextureId ~= "" then
              Wu[Gu] = Vu.TextureId;
              return Vu.TextureId;
            end;
          end;
        end;
      end;
    end;
  end;
end;
local Wu, Gu = b(fu, lu);
local Vu = { Arctic = true, Frostbite = true, Aurora = true };
local Ku = Lu({ name = "Mutate", mover = true, gap = 1, pri = 3, soft = true, bad = { } });
lu = Xu["Auto Mutation"];
  local hu = P(lu, "Auto Mutate", "mutate", false, function(wu) if not(wu) then
  uu(Ku);
end;
end);
local wu, yu = B("mst", lu:Text("Mutate Status", "Off", hu)), { };
  for iu in next, Tu, nil do
  yu[iu] = true;
end;
    local iu = lu:Dropdown("Mutations To Use", Wu, fu, function(fu) for Wu, ku in next, Tu, nil do
    yu[Wu] = table.find(fu, ku) ~= nil;
  end;
end, true, nil, hu);
Gu(iu);
  task.delay(5, function() local fu = "ChilliLibrary/SAE_alien.txt";
    if D[56] and not(pcall(isfile, fu) and isfile(fu)) then
    local Wu = yu.Alien;
    if if Wu then
    not Wu
    else
      next(yu) then
      local Wu = table.clone(iu.Value or { });
      Wu[#Wu + 1] = "Abducted";
        O("addAlien", function() iu:Set(Wu);
      end);
    end;
    pcall(writefile, fu, "1");
  end;
  fu = "ChilliLibrary/SAE_darkmatter.txt";
    if D[56] and not(pcall(isfile, fu) and isfile(fu)) then
    local Wu = yu.DarkMatter;
    if if Wu then
    not Wu
    else
      next(yu) then
      local Wu = table.clone(iu.Value or { });
      Wu[#Wu + 1] = "Dark Matter";
        O("addDM", function() iu:Set(Wu);
      end);
    end;
    pcall(writefile, fu, "1");
  end;
  fu = "ChilliLibrary/SAE_storm.txt";
    if D[56] and not(pcall(isfile, fu) and isfile(fu)) then
    local Wu = table.clone(iu.Value or { });
      for ku in next, Vu, nil do
        if not(table.find(Wu, Tu[ku])) then
        Wu[#Wu + 1] = Tu[ku];
      end;
    end;
      if next(yu) then
        O("addStorm", function() iu:Set(Wu);
      end);
    end;
    pcall(writefile, fu, "1");
  end;
end);
local fu, Wu, Vu = { }, { }, D[20];
  local function iu(ku) local Cu = D[20];
  fu.rar = Cu.minRar(ku);
  Z();
end;
lu:Dropdown("Mutate Min Rarity", Vu.RANY, "Any", iu, false, "Only eggs of this rarity and above get mutated", hu);
  lu:Slider("Mutate Min Value", 0, 0, 0, function(Vu) fu.minV = Vu > 0 and Vu or nil;
  Z();
end, "log", nil, "Skip eggs worth less than this (0 = off)", hu);
Gu = D[20];
  local function Vu(iu) local ku = D[20];
  fu.sp = ku.names(iu);
  Z();
end;
lu:Dropdown("Mutate Target Eggs", Gu.eggList, { }, Vu, true, "Only mutate these eggs (empty = all)", hu);
local Gu, Vu = {["Highest Value"] = "Best value",["Best Rarity"] = "Best rarity",["Biggest Size"] = "Biggest" }, D[25];
Vu.mutFirst = "Best value";
  lu:Dropdown("Mutate Priority", { "Highest Value", "Best Rarity", "Biggest Size" }, "Highest Value", function(Vu) local iu = D[25];
  iu.mutFirst = Gu[Vu] or "Best value";
end, false, "Which egg gets mutated first", hu);
hu = D[20];
local Gu = hu.nostat;
  local function Vu() local hu, iu, ku, Cu, vu, Nu = { }, { Boss = 0, Scrambled = 0, Enchanted = 0, Nitro = 0, Spectral = 0, Alien = 0, DarkMatter = 0 }, ipairs, { }, D[1], D[1];
  I:ly(Cu, 0, vu.Character or(E()), Nu.Character and(E()));
    for vu, vu in ku(Cu) do
      for ku, Cu in ipairs(vu and vu:GetChildren() or { }) do
        if Cu:IsA("Tool") then
          if Cu:GetAttribute("ItemType") == "MutationConsumable" then
          ku = Cu:GetAttribute("MutationId") or Cu:GetAttribute("MutationTemplate") or "Boss";
          hu[ku] = hu[ku] or Cu;
          iu[ku] =(iu[ku] or 0) +(tonumber(Cu:GetAttribute("Uses")) or tonumber(Cu.Name:match("%[X(%d+)%]")) or 1);
        end;
      end;
    end;
  end;
  return hu, iu;
end;
lu = D[20];
lu.mutItems = Vu;
local lu = Lu({ name = "Bag", gap = 2, info = true });
  lu.on = function() return au("Farm");
end;
  lu.fn = function() local lu, lu = Vu();
  _("bag", Gu, { Fractured = tostring(lu.Boss), Scrambled = tostring(lu.Scrambled), Enchanted = tostring(lu.Enchanted), Nitro = tostring(lu.Nitro), Spectral = tostring(lu.Spectral), Abducted = tostring(lu.Alien),["Dark Matter"] = tostring(lu.DarkMatter) });
end;
  local function lu(Gu) Gu = Gu or(Vu());
    if not(next(Gu)) then
    wu("No consumables in your bag");
    return;
  end;
  local hu, iu, ku = { }, pairs, I[118](Q());
    for Cu, vu in iu(I:Vy(ku)) do
    local ku, Nu = type(vu) == "table" and vu.Placement;
      if ku then
      local qu = D[20];
      Nu = not qu.reserved[Cu];
      else
      Nu = ku;
    end;
      if Nu then
      local Nu, qu = Y(vu), false;
        for vu, vu in ipairs(Nu.m) do
        qu = qu or Wu[vu] == true;
      end;
      ku = D[70];
        if ku(fu, Nu) and not qu then
          for fu, Wu in next, Gu, nil do
            if yu[fu] then
              if not(Nu.ms[fu]) then
                if(Ku.bad[Cu .. fu] or 0) < os.clock() then
                Nu.uid = Cu;
                Nu.k = fu;
                Nu.tool = Wu;
                hu[#hu + 1] = Nu;
                break;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
    if #hu == 0 then
    wu("Waiting  |  No egg to mutate");
    return;
  end;
  wu(#hu .. " egg(s) can be mutated");
  iu = D[25];
  return pu(hu, iu.mutFirst)[1];
end;
local fu = Lu({ name = "MutateInfo", gap = 2, info = true });
  fu.on = function() return au("Farm");
end;
  fu.fn = function() lu();
end;
  Ku.want = function() local fu = D[20];
  local pu = fu.mutPick;
    if pu then
    local Wu, Gu = Q()[pu.uid], Vu();
    fu = type(Wu) == "table" and Wu.Placement and Y(Wu);
      for hu, hu in ipairs(fu and pu.ks or { }) do
        if Gu[hu] then
          if not(fu.ms[hu]) then
            if(Ku.bad[pu.uid .. hu] or 0) < os.clock() then
            fu.uid, fu.k, fu.tool = pu.uid, hu, Gu[hu];
            fu.pick = true;
            return fu;
          end;
        end;
      end;
    end;
    Wu = D[20];
    Wu.mutPick = nil;
    Ku.urgent = nil;
    Ku.soft = true;
    wu(fu and "Done with " .. fu.n or "The chosen egg is gone");
  end;
  pu = D[25];
    if not(pu.mutate) then
    return;
  end;
  pu = lu(Vu());
    if not pu then
    Ku.at = os.clock() + 5;
  end;
  return pu;
end;
local fu = { Boss = 10, Scrambled = 10, Nitro = 10, Enchanted = 100, Spectral = 25, Alien = 15, DarkMatter = 30, Thunderous = 100, Blacklisted = 25, Copper = 30, GreatBloom = 100, Maple = 10 };
  pcall(function() local pu, Wu = X.Shared:FindFirstChild("BossMasteryFlags", true), X.Shared:FindFirstChild("ScrambleMutationFlags", true);
  fu.Boss = require(pu).MutationConsumableSuccessPercent:Get();
  fu.Nitro = fu.Boss;
  fu.Scrambled = require(Wu).SuccessPercent:Get();
end);
  local function pu(Wu, Gu) local Vu, hu = ju(Wu.uid), D[20];
  local yu = hu.eggPos(Wu.uid);
    if Vu then
    else
      if yu then
      wu("Going to " .. Wu.n);
      hu = D[28];
        if not(Du(yu + hu(0, 3, 4), Gu)) then
        return;
      end;
      local iu = Vu;
        for ku = 1, 15, 1 do
        iu = ju(Wu.uid);
          if iu then
          break;
        end;
        task.wait(0.2);
      end;
      Vu = iu;
      else
    end;
  end;
    if not(Vu) then
    Ku.bad[Wu.uid .. Wu.k] = os.clock() + 30;
    return wu(Wu.n .. " is not in your pen");
  end;
  yu = D[20];
    if not(yu.needBody()) then
    return wu("Turning visible to use " .. Tu[Wu.k]);
  end;
  wu("Mutating " .. Wu.n .. " with " .. Tu[Wu.k]);
  yu = D[11];
  yu("Mutating " .. Wu.n);
  yu, hu = D[28], Vu:GetPivot().Position + D[28](0, 3, 4);
    if not(Du(hu, Gu)) then
    return;
  end;
  hu = D[8];
  Gu = hu();
    if Gu then
    pcall(Gu.EquipTool, Gu, Wu.tool);
  end;
  hu = D[1];
    if Wu.tool.Parent ~= hu.Character then
      pcall(function() local ju;
      ju, Wu.tool.Parent = D[1], D[1].Character;
    end);
  end;
  task.wait(0.3);
  local ju, Vu = os.clock(), D[9];
  local hu, yu = Vu("RF/BossMastery/AskUseMutationConsumable", Wu.uid);
    if hu and type(yu) == "table" and yu.Success then
      if yu.Mutated then
      wu(Wu.n .. " got " .. Tu[Wu.k]);
      c("Mutated", Wu.n .. " got " .. Tu[Wu.k], "ok");
      else
      wu(("%s roll missed on %s (%s%% chance)"):format(Tu[Wu.k], Wu.n, tostring(fu[Wu.k] or "?")));
    end;
    else
    Ku.bad[Wu.uid .. Wu.k] = os.clock() + 600;
    wu(("%s refused on %s: %s"):format(Tu[Wu.k], Wu.n, type(yu) == "table" and tostring(yu.Message or "no reason") or "no answer"));
  end;
  task.wait(math.max(0, 1 -(os.clock() - ju)));
    if Gu then
    pcall(Gu.UnequipTools, Gu);
  end;
  return true;
end;
  Ku.run = function(ju, Tu) if ju.pick then
  return pu(ju, Tu);
end;
local fu;
  while ju and(Tu()) do
  fu = pu(ju, Tu);
  ju = fu and Tu() and lu();
end;
return fu;
end;
  Ku.on = function() local ju = D[25];
  local Tu, fu = ju.mutate;
    if Tu then
    fu = Tu;
    else
    ju = D[20];
    fu = ju.mutPick ~= nil;
  end;
  return fu;
end;
end);
  S("20_farm#5", function() local ju, Tu = Lu({ name = "Treadmill", mover = true, gap = 2, pri = 9, soft = true }), D[20];
    Tu.treadT = P(Xu["Auto Treadmill"], "Auto Treadmill", "tread", false, function(fu) if not(fu) then
    uu(ju);
  end;
end);
  P(Xu["Admin Treadmill"], "Use Admin Treadmill", "adminTread", false, function(fu) if not(fu) then
  uu(ju);
end;
end);
P(Xu["Auto Treadmill"], "Auto Watch Ads", "watchAds", false);
Tu = D[20];
local fu, pu, Wu, lu, Gu = Tu.nostat, 0, 0, 0;
  local function Vu() pu = os.clock();
  local Ku = D[20];
  Ku.treadAt = pu;
  Ku = D[20];
    if Ku.onAdmin then
    lu = 0;
  end;
end;
local Ku = Lu({ name = "SpeedInfo", gap = 1, info = true });
  Ku.on = function() return true;
end;
  Ku.fn = function() local Ku = D[67];
  local hu = Ku();
  Ku = hu and tonumber(hu.Money);
  _("tst", fu, {["Speed power"] = hu and C(hu.SpeedPower) or "--", Cash = Ku and "$" .. C(Ku) or "--" });
  hu = o("Speed");
    if hu then
      if Gu then
        if hu > Gu then
        Vu();
      end;
    end;
  end;
  Gu = hu;
end;
  local function o() local fu, Gu = workspace:FindFirstChild("AdminTreadmill"), D[25];
  local Ku = Gu.adminTread and(fu or zu());
    if Ku then
    Gu = fu and(fu:FindFirstChild("Pad") or fu:FindFirstChildWhichIsA("BasePart", true));
    local hu, wu = Gu and Gu.Position;
      if hu then
      wu = hu;
      else
      local hu = D[28];
      wu =(hu(540.05, 68.6, - 369.7));
    end;
    return wu, true;
  end;
  fu = D[66];
  Ku, Gu = fu(), D[25];
  local hu, wu = Gu.tread and Ku and Ku.PlotFolder:FindFirstChild("TreadmillBottom");
    if hu then
    fu = D[28];
    wu = fu(hu.Position.X, 72, hu.Position.Z);
    else
    wu = hu;
  end;
  return wu;
end;
Tu = D[39];
local fu, Gu = Tu:FindFirstChild("RE/Treadmill/SpeedGained"), D[39];
Tu = Gu:FindFirstChild("RE/Treadmill/AssignedBeltShifted");
  if fu then
  d(fu.OnClientEvent, Vu);
end;
  if Tu then
    d(Tu.OnClientEvent, function(Tu, fu, Gu, Vu, Ku, hu) fu = D[20];
    Gu, Vu = fu.onAdmin, D[20];
    Vu.onAdmin = Tu ~= nil and hu == true;
      if Gu then
      Ku = D[20];
        if not(Ku.onAdmin) then
        Tu = D[25];
          if not(Tu.tread) then
            if not(zu()) then
            task.spawn(D[9], "RF/Treadmill/AskDoff");
          end;
        end;
      end;
    end;
  end);
end;
  ju.want = function() local Tu = D[15];
  local fu, Gu, Vu = Tu(), o();
    if fu then
      if not(Gu) then
      return;
    end;
    else
    return;
  end;
    if Vu then
    Tu = D[20];
    local Vu = Tu.onAdmin;
    local Tu =(if Vu then
    os.clock() - pu > 5
    else
    not Vu) and Gu or nil;
    return Tu;
  end;
    if fu.Anchored then
    return "wait";
    elseif os.clock() - pu < 3 then
    return "wait";
  end;
  return Gu;
end;
  ju.run = function(Tu, fu) local Gu, Gu = o();
    if Gu then
    local o = D[20];
      if o.onAdmin then
      lu += 1;
        if lu >= 3 then
        local o = D[20];
          if o.respawn then
          lu = 0;
          local o = D[11];
          o("Admin treadmill will not take you, respawning", "warn");
          o = D[20];
          return o.respawn();
        end;
      end;
      local o = D[11];
      o("Admin treadmill speed is not going up, getting back on", "warn");
        if not(D[13](fu)) then
        return;
      end;
    end;
  end;
  local o = D[11];
  o(Gu and "Going to the admin treadmill" or "Going to the treadmill");
  o = D[28];
    if not(Du(Tu + o(0, 1, 0), fu)) then
    return;
  end;
  Tu, o = D[20], D[20];
  Tu.hold =(o.hold or 0) + 1;
  Tu = os.clock() +(Gu and 2.5 or 3);
  pu = 0;
  o = false;
    while os.clock() < Tu and(fu()) and not o do
      if Gu then
      local lu = D[20];
      o = lu.onAdmin == true;
        if o then
        else
          if os.clock() > Tu - 0.1 then
          lu = D[9];
          local Vu, Ku, hu = lu("RF/Treadmill/AskWearStill");
          local wu, yu, iu = Vu and(Ku == true or type(hu) == "string" and hu:lower():find("already")) and true or false, D[20], D[20];
          yu.onAdmin = iu.onAdmin or wu;
          o = wu;
          else
        end;
      end;
        if not o then
        lu = D[23];
        lu();
      end;
      else
      local lu = D[9];
      local Vu, Ku, hu = lu("RF/Treadmill/AskWearStill");
      lu = D[15];
      local wu = lu();
      lu = wu and wu.Anchored or Vu and(Ku == true or type(hu) == "string" and hu:lower():find("already"));
      o = lu or os.clock() - pu < 3;
        if not o then
        task.wait(0.3);
      end;
    end;
  end;
  Tu = D[20];
  Tu.hold = Tu.hold - 1;
    if not(fu()) then
    Tu = D[13];
      return Tu(function() return true;
    end);
  end;
    if o then
    Wu = 0;
      if Gu then
      pu = os.clock();
    end;
    fu = D[11];
    return fu(Gu and "Training on the admin treadmill" or "Training speed", "ok");
  end;
  Wu += 1;
    if Wu >= 2 then
    Gu = D[20];
      if Gu.respawn then
      Wu = 0;
      Tu = D[11];
      Tu("Treadmill will not take you, respawning", "warn");
      o = D[20];
      o.respawn();
    end;
  end;
end;
local o = D[20];
  o.treadOn = function() return ju.on();
end;
  ju.on = function() local o = D[25];
  local ju, Tu = o.tread;
    if ju then
    Tu = ju;
    else
    o = D[25];
    Tu = o.adminTread and(zu() or workspace:FindFirstChild("AdminTreadmill") ~= nil);
  end;
  return Tu;
end;
local o, ju = Xu["Auto Progression"], { };
P(o, "Auto Buy Trail", "trails", false);
P(o, "Auto Upgrade Base", "upBase", false);
P(o, "Auto Upgrade Treadmill", "upTread", false);
local zu = M.pre;
  function M.pre(Tu) if zu then
  zu(Tu);
end;
  for zu, zu in next, Tu, nil do
  local Tu, fu = type(zu) == "table" and zu["Auto Progression"], type(zu) == "table" and zu["Auto Treadmill"];
    if type(Tu) == "table" then
      if Tu["Auto Claim"] then
        if not(Tu["Auto Claim Money"]) then
        Tu["Auto Claim Money"] = Tu["Auto Claim"];
      end;
    end;
  end;
    if type(Tu) == "table" then
      if type(fu) == "table" then
        if Tu["Auto Watch Ads"] ~= nil then
          if fu["Auto Watch Ads"] == nil then
          fu["Auto Watch Ads"] = Tu["Auto Watch Ads"];
        end;
      end;
    end;
  end;
end;
end;
  P(o, "Auto Claim Money", "claimCash", false, function(zu) ju[1] = zu;
  zu = D[25];
  zu.claimIndex = ju[1] or ju[2];
end);
  o:Toggle("Auto Claim Index", false, function(o) ju[2] = o;
  o = D[25];
  o.claimIndex = ju[1] or ju[2];
end);
  task.spawn(function() local o, ju = game:GetService("AdService"), { egg = 0, cash = 0 };
    local function zu() local Tu, fu = pcall(o.GetAdAvailabilityNowAsync, o, Enum.AdFormat.RewardedVideo);
    return Tu and fu and fu.AdAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable;
  end;
    local function o(Tu, fu) local pu;
      local Wu, lu, Gu = Tu.OnClientEvent:Connect(function(Vu) pu = Vu == nil and true or Vu;
    end), pcall(fu), os.clock();
      while true do
      Tu, fu = lu and pu == nil and D[56];
        if Tu then
        local Vu = D[25];
        fu = Vu.watchAds;
        else
        fu = Tu;
      end;
        if not(fu and os.clock() - Gu < 120) then
        break;
      end;
      task.wait(0.2);
    end;
    Wu:Disconnect();
    fu = lu and pu;
    return fu;
  end;
    while true do
    local Tu = D[56];
      if not Tu then
      break;
    end;
    task.wait(3);
    Tu = D[25];
      if Tu.watchAds and zu() then
      local Tu, fu = os.clock(), X:FindFirstChild("AdEggBoostRemotes");
      local pu = fu and(fu:FindFirstChild("AskAdGrowthBoost"));
      local Wu = fu and(fu:FindFirstChild("AdGrowthBoostResult"));
        if pu and Wu then
          if Tu >= ju.egg then
            fu = o(Wu, function() local lu, Gu = pu:InvokeServer();
              if lu == false then
              error(tostring(Gu));
            end;
          end);
          ju.egg = os.clock() +(type(fu) == "table" and fu.completed == true and 30 or 120);
            if type(fu) == "table" then
              if fu.completed == true then
              c("Ads", "Egg growth +5 min", "ok");
            end;
          end;
        end;
      end;
      Wu = workspace:FindFirstChild("RVBillboard_Cash_Reward");
      fu = Wu and(Wu:FindFirstChild("Remotes"));
      local pu = fu and(fu:FindFirstChild("ShowAd"));
      Tu, Wu = fu and(fu:FindFirstChild("AdResult")), D[25];
        if Wu.watchAds then
          if pu then
            if Tu then
              if os.clock() >= ju.cash then
                if zu() then
                  fu = o(Tu, function() pu:FireServer();
                end);
                ju.cash = os.clock() +(fu and 30 or 120);
                  if fu then
                  c("Ads", "Cash ad watched", "ok");
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end);
local o = Lu({ name = "Progress", gap = 5, fail = { } });
  o.on = function() local ju = D[25];
  local zu, Tu = ju.claimCash;
    if zu then
    Tu = zu;
    else
    ju = D[25];
    Tu = ju.claimIndex;
  end;
  zu = nil;
    if Tu then
    zu = Tu;
    else
    ju = D[25];
    zu = ju.upBase;
  end;
  ju = nil;
    if zu then
    ju = zu;
    else
    Tu = D[25];
    ju = Tu.upTread;
  end;
  Tu = nil;
    if ju then
    Tu = ju;
    else
    zu = D[25];
    Tu = zu.trails;
  end;
  return Tu;
end;
local ju = { { "LimitedEgg", "GravityDisruptor", "LimitedEgg", "MechaReroll" }, { "BrainrotEgg", "BeeLauncher", "BrainrotEgg" }, { "MonsterEgg", "BeeLauncher", "MonsterEgg", "Mecha" } };
  o.fn = function() local zu = D[67];
  local Tu = zu();
    if not(Tu) then
    return;
  end;
  local fu, pu = tonumber(Tu.Money) or 0, D[25];
    if pu.claimCash then
    zu = D[9];
    local Wu, lu = zu("RF/AwayEarnings/FetchSummary");
      if Wu then
        if type(lu) == "table" then
        local Wu = tonumber(lu.ClaimableAmount);
          if Wu then
            if Wu > 0 then
            local Wu = D[9];
            Wu("RF/AwayEarnings/AskCollect", { Kind = "Claim" });
          end;
        end;
      end;
    end;
  end;
  zu = D[25];
    if zu.claimIndex then
    local Wu, lu, Gu = type(Tu.Index) == "table" and Tu.Index or { }, type(Tu.IndexClaimedCategories) == "table" and Tu.IndexClaimedCategories or { }, next;
      for Vu, Ku in Gu, Wu, nil do
        if Ku == true then
          if lu[Vu] ~= true then
          pu = D[9];
          pu("RF/Codex/AskRedeemAll");
          break;
        end;
      end;
    end;
    lu, Gu = type(Tu.GearInventory) == "table" and Tu.GearInventory or { }, ipairs;
      for Vu, Ku in Gu(ju) do
        if(o.fail[Ku[1]] or 0) < os.clock() and(tonumber(lu[Ku[2]]) or 0) <= 0 then
        Vu = X.Data:FindFirstChild(Ku[3]);
        local ju, lu = pcall(require, Vu);
        local Gu, Vu = true, false;
          if ju then
            if type(lu) == "table" then
            local ju, hu, wu, yu = ipairs, { }, lu.Entries, Ku[4] and(lu[Ku[4] .. "Entries"] or type(lu[Ku[4]]) == "table" and lu[Ku[4]].Entries);
            I:ly(hu, 0, wu, yu);
            wu, yu = Vu, Gu;
              for lu, lu in ju(hu) do
                for ju, ju in ipairs(type(lu) == "table" and lu or { }) do
                wu, yu = true, if Wu[ju.AssetId] then
                yu
                else
                false;
              end;
            end;
              if wu then
                if yu then
                o.fail[Ku[1]] = os.clock() + 60;
                hu = D[9];
                hu("RF/Codex/AskRedeemLimitedEgg", Ku[1]);
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  pu = D[25];
    if pu.upBase then
    zu = D[34];
    local ju, Wu = zu.Bases, tonumber(Tu.BaseUpgradeLevel) or 1;
    local lu, Gu = ju and ju.BASES and ju.BASES[Wu + 1], D[22];
    ju = Gu("Bases", "GetMaxBaseLevel");
      if lu then
        if fu >=(tonumber(lu.Cost) or 1 / 0) then
          if ju then
            if Wu < ju then
            l("RE/Homestead/AskBaseTierRaise");
            return;
          end;
          else
          l("RE/Homestead/AskBaseTierRaise");
          return;
        end;
      end;
    end;
  end;
  pu = D[25];
    if pu.upTread then
    zu = D[22];
    local ju = zu("Tread", "GetByUpgradeLevel",(tonumber(Tu.TreadmillUpgradeLevel) or 0) + 1);
      if type(ju) == "table" then
        if ju._id then
          if fu >=(tonumber(ju.Price) or 1 / 0) then
          local Wu = D[9];
          Wu("RF/Treadmill/AskTierRaise", ju._id);
          return;
        end;
      end;
    end;
  end;
  zu = D[25];
    if zu.trails then
    local ju, zu, Wu = type(Tu.TrailInventory) == "table" and Tu.TrailInventory or { }, next, D[34];
    local Tu, lu = Wu.Trails;
      if Tu then
      Wu = D[34];
      lu = Wu.Trails.Directory;
      else
      lu = Tu;
    end;
    pu = nil;
      for Gu, Vu in zu, lu or { }, nil do
      Tu = type(Vu) == "table" and tonumber(Vu.Price);
      Gu = type(Vu) == "table" and Vu._id or Gu;
      pu = if Tu then
        if Tu <= fu then
          if ju[Gu] ~= true then
            if o.fail[Gu] then
            pu
            else
              if pu then
                if Tu < pu[2] then
                { Gu, Tu }
                else
                pu
                else
                { Gu, Tu }
                else
                pu
                else
                pu
                else
                pu;
              end;
                if pu then
                Wu = D[75];
                  if not(Wu("RF/Trailwear/AskPurchase", pu[1])) then
                  o.fail[pu[1]] = true;
                end;
              end;
            end;
          end;
        end);
          D[68] = function(o, ju) local zu, Tu, fu, pu = N(o), x(), { }, { };
            for x, Wu in next, type(o.Inventory) == "table" and o.Inventory or { }, nil do
              if type(Wu) == "table" then
                if not(Wu.InFuse) then
                  if not(Wu.IsFavorite) then
                    if not(zu[x]) then
                    local lu = Y(Wu);
                    lu.uid = x;
                    fu[#fu + 1] = lu;
                  end;
                end;
              end;
            end;
          end;
          zu, o = pairs, ju and { } or Q();
            for x, Wu in zu(o) do
              if type(Wu) == "table" then
                if not(Wu.Placement) then
                  if x ~= Tu then
                  ju = D[20];
                    if not(ju.reserved[x]) then
                    local o = D[20];
                      if not(o.protect(x, Wu)) then
                      local o = Y(Wu);
                      o.uid = x;
                      pu[#pu + 1] = o;
                    end;
                  end;
                end;
              end;
            end;
          end;
          return fu, pu;
        end;
          S("20_farm#6", function() local o, x, ju = Lu({ name = "Sell", gap = 5, info = true }), Xu["Auto Sell"], { "Rarity Only", "Value Only", "Rarity And Value", "Rarity Or Value" };
            local function zu(Tu, fu, pu, Wu) local lu = { rule = "Rarity And Value", mx = pu };
            local Gu, Vu = x:Text(Tu .. " Sell Preview", Tu .. " matches  -  0 " .. Tu:lower() .. "s"), P(x, "Auto Sell " .. Tu, fu, false, nil, Wu);
                x:Button("Sell " .. Tu .. "s Now", "Sell", function() task.spawn(function() local Ku = D[20];
                local hu, wu = Ku.sellRun(fu == "sellPets" and "pets" or "eggs");
                c("Sold",(fu == "sellPets" and hu or wu) .. " " .. Tu:lower() .. "(s)");
              end);
            end, Tu == "Egg" and "Sell matching eggs once" or nil, "Sold!", Vu);
              local Ku, hu = Tu .. " Rule", function(wu) lu.rule = wu;
            end;
            x:Dropdown("Sell " .. Ku, ju, "Rarity And Value", hu, false, "Which checks must pass to sell", Vu);
            hu, Wu = Tu .. " Max Rarity", D[20];
            local ju, wu = Wu.RNUM, D[20];
            Ku, Wu = wu.RNUM[pu];
              if Ku then
              Wu = Ku;
              else
              wu = D[20];
              Wu = wu.RNUM[1];
            end;
              local function wu(yu) local iu = D[20];
              lu.mx = iu.RIDX[yu] or pu;
            end;
            Ku = Tu:lower() .. "s at or below this rarity";
            x:Dropdown(hu, ju, Wu, wu, false, "Sell " .. Ku, Vu);
              x:Slider(Tu .. " Sell Value", 0, 0, 0, function(pu) lu.v = pu;
            end, "log", nil, "Sell " .. Tu:lower() .. "s worth less than this (0 = off)", Vu);
            P(x, "Keep Mutated " .. Tu .. "s", fu .. "Keep", Tu ~= "Egg", nil, "Never sell mutated " .. Tu:lower() .. "s", Vu);
              wu, hu, Ku, ju, Wu = "Blacklist Sell " .. Tu .. "s", D[20], D[20].eggList, function(fu) local pu = D[20];
              lu.no = pu.names(fu);
            end, Tu:lower() .. "s are never sold";
            x:Dropdown(wu, Ku, { }, ju, true, "These " .. Wu, Vu);
            return lu, Gu;
          end;
          local x, ju = zu("Pet", "sellPets", 3);
          local Tu, fu = zu("Egg", "sellEggs", 7, "Sell bag eggs matching the rules below");
            local function pu(Wu, lu, Gu) local Vu, Ku = { }, ipairs;
              for hu, wu in Ku(Wu) do
              local Wu, Ku = wu.r <=(lu.mx or 0),(lu.v or 0) > 0 and wu.v < lu.v;
              hu = lu.rule == "Value Only" and Ku or lu.rule == "Rarity And Value" and Wu and(Ku or(lu.v or 0) <= 0) or lu.rule == "Rarity Or Value" and(Wu or Ku) or lu.rule == "Rarity Only" and Wu;
                if hu then
                  if not(lu.no and lu.no[wu.n]) then
                  Wu = D[25];
                    if Wu[Gu] then
                      if not(#wu.m > 0) then
                      Vu[#Vu + 1] = wu.uid;
                    end;
                    else
                    Vu[#Vu + 1] = wu.uid;
                  end;
                end;
              end;
            end;
            return Vu;
          end;
            local function Wu(lu) local Gu = D[67];
            local Vu = Gu();
              if not(Vu) then
              return 0, 0;
            end;
            Gu = D[68];
            local Ku, hu = Gu(Vu);
            local wu, yu = pu(Ku, x, "sellPetsKeep"), pu(hu, Tu, "sellEggsKeep");
            local x = #wu;
            local Tu, pu, iu, ku = #yu, 0, 0;
            hu = Q();
              pcall(function() ku = require(X.Shared.Util.AssetItems);
            end);
              for Cu, vu in ipairs(wu) do
              Gu = Vu.Inventory[vu];
              vu, Cu = pcall(ku.SalePrice, Gu);
              pu += vu and tonumber(Cu) or Y(Gu).v * 100;
            end;
            Gu = ipairs;
              for ku, Cu in Gu(yu) do
              Ku, Vu, ku = D[34], pcall(D[34].Rec.SellPrice, hu[Cu]);
              iu += Vu and tonumber(ku) or 0;
            end;
              local function Vu(Ku) local ku = { "", "K", "M", "B", "T", "Qa", "Qi" };
              local Cu = 1;
                while math.abs(Ku) >= 1000 and Cu < #ku do
                Ku, Cu = Ku / 1000, Cu + 1;
              end;
              return(Cu == 1 and "$%.0f%s" or "$%.2f%s"):format(Ku, ku[Cu]);
            end;
              O("sellTx", function() ju:Set(("Pet matches  -  %d pets for %s"):format(x, Vu(pu)));
              fu:Set(("Egg matches  -  %d eggs for %s"):format(Tu, Vu(iu)));
            end);
              if lu then
                if lu == "pets" then
                yu = { };
                else
                wu = { };
              end;
              else
              hu, Gu = D[25], D[25];
              wu, yu = if hu.sellPets then
              wu
              else
              { }, if Gu.sellEggs then
              yu
              else
              { };
            end;
              for x = 1, math.max(#wu, #yu), 50 do
              l("RE/PetSatchel/SellSelection", { Eggs = { table.unpack(yu, x, math.min(x + 49, #yu)) }, Assets = { table.unpack(wu, x, math.min(x + 49, #wu)) } });
              task.wait(0.3);
            end;
            return #wu, #yu;
          end;
            o.on = function() local x = D[25];
            local ju, Tu = x.sellPets;
              if ju then
              Tu = ju;
              else
              x = D[25];
              Tu = x.sellEggs;
            end;
            return Tu or(au("Farm"));
          end;
          o.fn = Wu;
          zu = D[20];
          zu.sellRun = Wu;
        end);
          S("20_farm#7", function() local o = Lu({ name = "Favorite", gap = 3, pend = { } });
          local x = Xu["Auto Favorite"];
          local ju, zu, Tu = B("favTx", x:Text("Favorite Preview", "Favorite matches  -  0 pets")), { }, { };
          local fu = P(x, "Auto Favorite Pet", "fav", false, nil, "Favorite pets matching the rules below");
            x:Button("Favorite Pets Now", "Favorite", function() local pu = D[20];
            pu.favNow = "rules";
            o.at = 0;
          end, "Favorite matching pets once", "Done!", fu);
          local pu = D[25];
          pu.favMatch = "All picked rules";
            x:Dropdown("Favorite Rule", { "Match Any", "Match All" }, "Match All", function(Wu) local lu = D[25];
            lu.favMatch = Wu == "Match Any" and "Any picked rule" or "All picked rules";
          end, false, "Pass any check or all checks", fu);
          local Wu, lu = { "Off" }, D[20];
            for Gu, Gu in ipairs(lu.RNUM) do
            Wu[#Wu + 1] = Gu;
          end;
            x:Dropdown("Favorite Min Rarity", Wu, "Off", function(Gu) local Vu = D[20];
            zu.rar = Vu.minRar(Gu);
          end, false, "Favorite pets of the chosen rarity and every rarity above it (Off = skip)", fu);
          Wu = { "Any Mutation" };
            for Gu = 2, #U, 1 do
            Wu[#Wu + 1] = U[Gu];
          end;
            local function U(Gu) zu.any = table.find(Gu, "Any Mutation") ~= nil;
            zu.mut = A(Gu, R);
              if zu.mut then
              zu.mut["Any Mutation"] = nil;
                if not(next(zu.mut)) then
                zu.mut = nil;
              end;
            end;
          end;
          x:Dropdown("Favorite Mutations", Wu, { }, U, true, "Mutation check (empty = skip)", fu);
            x:Slider("Min Favorite Value", 0, 0, 0, function(R) zu.minV = R > 0 and R or nil;
          end, "log", nil, "Value check (0 = skip)", fu);
          lu = D[20];
            U, pu = lu.eggList, function(R) local Wu = D[20];
            Tu = Wu.names(R) or { };
          end;
          x:Dropdown("Always Favorite Species", U, { }, pu, true, "Always favorite these species", fu);
          P(x, "Auto Favorite Equipped", "favEq", false, nil, "Keep equipped pets favorited");
          P(x, "Auto Unfavorite Equipped", "unfav", false, nil, "Unfavorite equipped pets not in the rules");
            x:Button("Favorite Equipped Now", "Favorite", function() local U = D[20];
            U.favNow = "eq";
            o.at = 0;
          end, "Favorite all equipped pets once", "Done!");
            x:Button("Unfavorite Equipped Now", "Unfavorite", function() local U = D[20];
            U.favNow = "uneq";
            o.at = 0;
          end, "Unfavorite all equipped pets once", "Done!");
            o.on = function() local U = D[25];
            local x, R = U.fav;
              if x then
              R = x;
              else
              U = D[25];
              R = U.favEq;
            end;
            x = nil;
              if R then
              x = R;
              else
              U = D[25];
              x = U.unfav;
            end;
            R = nil;
              if x then
              R = x;
              else
              U = D[20];
              R = U.favNow ~= nil;
            end;
            return R or(au("Farm"));
          end;
            local function U(x) local R, fu, pu = Tu, x.n;
              if fu then
              pu = fu;
              else
              local Wu = D[74];
              pu = Wu(x.cat);
            end;
              if R[pu] then
              return true;
            end;
            fu, pu = 0, 0;
              if zu.rar then
              fu, pu = 1, pu +(zu.rar[x.r] and 1 or 0);
              else
            end;
              if zu.mut or zu.any then
              fu += 1;
              local Wu, lu = zu.any and #x.m > 0;
                if Wu then
                lu = Wu;
                else
                R = zu.mut;
                  if R then
                  local Wu = D[70];
                  lu = Wu({ mut = zu.mut }, x);
                  else
                  lu = R;
                end;
              end;
              pu = pu +(lu and 1 or 0);
              else
            end;
            R = zu.minV;
              if R then
                if R > 0 then
                local Wu, lu = fu + 1, pu +(x.v >= zu.minV and 1 or 0);
                fu, pu = Wu, lu;
                else
              end;
              else
            end;
            R, x = fu > 0;
              if R then
              local Wu = D[25];
              x = Wu.favMatch == "Any picked rule" and pu > 0 or pu == fu;
              else
              x = R;
            end;
            return x;
          end;
            o.fn = function() local x = D[67];
            local R = x();
              if not(R) then
              return;
            end;
            local fu, pu, Wu = N(R), zu.rar or zu.mut or zu.any or(zu.minV or 0) > 0 or next(Tu) ~= nil, D[20];
            local zu, Tu = Wu.favNow, D[20];
            Tu.favNow = nil;
            local lu, Gu, Vu, Ku, hu, wu = next, type(R.Inventory) == "table" and R.Inventory or { }, 0, 0, 0, 0;
              for yu, iu in lu, Gu, nil do
                if type(iu) == "table" then
                  if U(Y(iu)) then
                  x = Vu + 1;
                  Vu, Ku = x, if iu.IsFavorite then
                  Ku
                  else
                  Ku + 1;
                  else
                end;
                else
              end;
              hu = if type(iu) == "table" then
                if iu.IsFavorite then
                hu + 1
                else
                hu
                else
                hu;
                  if wu >= 25 then
                  break;
                end;
                  if type(iu) == "table" then
                    if(o.pend[yu] or 0) < os.clock() then
                    Tu = D[25];
                    Wu, R =(Tu.favEq or zu == "eq") and fu[yu];
                      if Wu then
                      R = Wu;
                      else
                      local x = D[25];
                      local Tu, Wu = x.fav;
                        if Tu then
                        Wu = Tu;
                        else
                        x = D[25];
                        Wu = x.unfav;
                      end;
                      R =(Wu or zu == "rules") and U(Y(iu));
                    end;
                    local U;
                    local x = iu.IsFavorite;
                    local Tu, Wu = not x;
                      if x then
                      Wu = Tu;
                      else
                      local Tu = D[25];
                      local lu =(Tu.favEq or zu == "eq") and fu[yu];
                        if lu then
                        Wu = lu;
                        else
                        Tu = D[25];
                        Wu =(Tu.fav or zu == "rules") and R;
                      end;
                    end;
                      if Wu then
                      U = true;
                      else
                        if iu.IsFavorite then
                          if fu[yu] then
                            if zu == "uneq" then
                            U = false;
                            else
                            x = D[25];
                            U = if x.unfav then
                              if pu then
                                if R then
                                U
                                else
                                false
                                else
                                U
                                else
                                U;
                              end;
                              else
                            end;
                            else
                          end;
                        end;
                          if U ~= nil then
                          Wu = wu + 1;
                          o.pend[yu] = os.clock() + 4;
                          l("RE/PetSatchel/WriteFavourite", yu, U);
                          task.wait(0.12);
                          wu = Wu;
                          else
                        end;
                        else
                      end;
                      else
                    end;
                  end;
                  ju(("Favorite matches  -  %d pets, %d to mark  |  %d favorited"):format(Vu, Ku, hu));
                end;
              end);
                S("20_farm#8", function() local o = { };
                local U = Lu({ name = "Fuse", gap = 2, bad = { }, info = true });
                o[69] = U;
                local U = Xu["Auto Fuse Machine"];
                local x = B("fuseTx", U:Text("Fuse Preview", "Fuse status unknown"));
                o[73] = x;
                local x, R, ju, zu = P(U, "Auto Fuse Machine", "fuse", false, nil, "Fuse 3 same pets into an egg, nonstop"), {["Lowest Rarity First"] = "Lowest rarity",["Highest Rarity First"] = "Highest rarity",["Most Copies First"] = "Most copies",["Lowest Value First"] = "Lowest value" }, D[25], D[25];
                ju.fuseFirst = "Lowest rarity";
                zu.fuseUse = "Lowest value first";
                  U:Dropdown("Fuse Priority Mode", { "Lowest Rarity First", "Highest Rarity First", "Most Copies First", "Lowest Value First" }, "Lowest Rarity First", function(zu) local Tu = D[25];
                  Tu.fuseFirst = R[zu] or "Lowest rarity";
                end, false, nil, x);
                  U:Dropdown("Pets To Use", { "Lowest To Highest", "Highest To Lowest" }, "Lowest To Highest", function(R) local zu = D[25];
                  zu.fuseUse = R == "Highest To Lowest" and "Highest value first" or "Lowest value first";
                end, false, nil, x);
                local R, zu, Tu = { }, D[20];
                o[71] = R;
                Tu, o[71].rar = D[20], zu.maxRar(D[20].RNUM[6]);
                ju = D[20];
                  local R, zu, zu, Tu = ju.RNUM, D[20], D[20].RNUM, function(ju) local fu, pu = o[71], D[20];
                  fu.rar = pu.maxRar(ju);
                end;
                U:Dropdown("Max Rarity to Fuse", R, zu[6], Tu, false, nil, x);
                Tu = D[20];
                  local function R(ju) local zu, fu = o[71], D[20];
                  zu.sp = fu.names(ju);
                end;
                U:Dropdown("Specific Species to Fuse", Tu.eggList, { }, R, true, "Only fuse these species (empty = all)", x);
                P(U, "Skip Mutated Pets", "fuseKeep", true, nil, nil, x);
                P(U, "Eject Incomplete Slots", "fuseEject", true, nil, "Take out pets that can't make a set", x);
                  local U = {["Lowest rarity"] = function(x) return - x.r * 1000 + #x;
                  end,["Highest rarity"] = function(x) return x.r * 1000 + #x;
                  end,["Most copies"] = function(x) return #x;
                  end,["Lowest value"] = function(x) return - x.v;
                end
                };
                o[72] = U;
                  o[69].on = function() local U = D[25];
                  return U.fuse or au("Farm");
                end;
                o[69].fn = I:Jy(21, 22, {[67] = D,[25] = D,[20] = D,[9] = D,[68] = D,[69] = o,[70] = D,[71] = o,[72] = o,[73] = o,[74] = D,[22] = D,[75] = D }, L, u, nil);
              end);
                S("21_eggs#1", function() local L = Color3.fromRGB;
                local o = UDim2.fromScale;
                local U = UDim2.fromOffset;
                local x = Vector2.new;
                local R = UDim2.new;
                local ju = UDim.new;
                local zu = ColorSequence.new;
                local Tu = math.max;
                local fu, pu, Wu = math.floor, Enum, D[20];
                local lu = Wu.PS;
                local Wu = Color3.new(1, 1, 1);
                local Gu;
                local Vu, Ku, hu = true;
                local wu, yu = lu.Seq, lu.FormatRate;
                local iu = lu.FormatWeight;
                local ku = lu.Income;
                local Cu = lu.AssetInfo;
                local vu = Lu({ name = "GoTo", mover = true, gap = 0.5, pri = 0, soft = true });
                  vu.on = function() local Nu = Gu;
                  return Nu ~= nil;
                end;
                  vu.want = function() local Nu = Gu;
                  return Nu;
                end;
                  vu.run = function(vu, Nu) local qu = D[28];
                  Du(vu + qu(0, 3, 4), Nu);
                  Gu = nil;
                end;
                  local function Du(vu) return type(vu) == "table" and vu or { };
                end;
                  local function vu(Nu, qu, tu, Yu, cu, nu) return zu(L(Nu, qu, tu), L(Yu, cu, nu));
                end;
                  local function Nu(qu) return { TextScale = 0.84, LineHeight = 1.1, MinLines = 16, MaxLines = qu, BackgroundTransparency = 0.5, ScrollBarColor = L(170, 174, 184), TextColor = Wu, TextStrokeTransparency = 0.7 };
                end;
                  do
                  local qu = Color3.new(0, 0, 0);
                  local tu = L(18, 18, 26);
                  local Yu = L(214, 218, 236);
                  local cu = L(62, 64, 84);
                  local nu = zu(Wu);
                  local su = vu(170, 255, 140, 40, 230, 90);
                  local Eu = pu.TextXAlignment.Left;
                  local ou = pu.TextTruncate.None;
                  local Qu = pu.AutomaticSize.X;
                  local Uu = pu.AutomaticSize.Y;
                  local Au, Hu, xu = pu.SortOrder.LayoutOrder, { "Value", "Rarity", "Time Left" }, { };
                  I:ly(xu, 0, { "All", "ALL", vu(255, 255, 255, 176, 188, 220) }, { "Ready", "READY", vu(170, 255, 150, 40, 220, 90) }, { "Growing", "GROWING", vu(255, 232, 150, 255, 150, 40) }, { "Inventory", "IN BAG", vu(180, 232, 255, 70, 160, 255) });
                  local Ru = { };
                  Ru.Ready = { vu(170, 255, 150, 30, 205, 85), "HATCH NOW" };
                  Ru.Growing = { vu(255, 225, 120, 255, 130, 40), "FLY TO EGG" };
                  Ru.Inventory = { vu(160, 225, 255, 60, 140, 255), "HOLD EGG" };
                  local Mu, Ou = wu(0, 255, 110, 110, 0.2, 255, 190, 90, 0.4, 255, 245, 110, 0.6, 120, 255, 150, 0.8, 110, 200, 255, 1, 200, 120, 255), { };
                  Ou.Golden = vu(255, 246, 170, 255, 184, 0);
                  Ou.Silver = vu(255, 255, 255, 160, 176, 200);
                  Ou.Sakura = vu(255, 214, 236, 255, 110, 190);
                  Ou.GreatBloom = vu(205, 255, 230, 60, 225, 150);
                  Ou.Boss = vu(255, 190, 190, 255, 70, 70);
                  Ou.Monstrous = vu(228, 204, 255, 150, 90, 255);
                  Ou.Scrambled = vu(215, 255, 160, 40, 215, 170);
                  Ou.Rainbow = Mu;
                  Ou.Prismatic = Mu;
                  local Mu, Bu = vu(215, 245, 255, 80, 190, 255), { };
                  Bu.ETERNAL = wu(0, 196, 222, 255, 0.45, 246, 242, 255, 1, 214, 180, 255);
                  Bu.SECRET = wu(0, 240, 243, 250, 0.3, 120, 128, 146, 0.52, 30, 32, 42, 0.74, 110, 118, 136, 1, 248, 250, 255);
                  local _u = vu(255, 255, 255, 236, 240, 248);
                  local Zu = vu(255, 244, 190, 255, 196, 60);
                  local Pu, Fu = vu(235, 250, 255, 110, 200, 255), { };
                  Fu.Sort = Hu[1];
                  Fu.Spot = true;
                  Fu.Filter = "All";
                  local bu, ru, Im, Lm, um, jm, Dm, mm, zm, gm, Xm, Jm, Sm, am, Tm, em, fm, dm, pm, Wm, lm, Gm, Vm, Km = { }, { }, { }, { }, { }, 0, false, 0, 0, 0, 0;
                    local function hm(wm, ym) W("UICorner", { Parent = wm, CornerRadius = ju(ym, 0) });
                    return wm;
                  end;
                    local function wm(ym, im, km, Cm) return W("UIStroke", { Parent = ym, Color = im, Thickness = km, Transparency = Cm or 0, ApplyStrokeMode = pu.ApplyStrokeMode.Border });
                  end;
                    local function ym(im, km, Cm) return W("UIGradient", { Parent = im, Color = km, Rotation = Cm or 90 });
                  end;
                    local function im(km, Cm, vm, Nm, qm, tm, Ym, cm) cm = cm or { };
                    cm.Parent, cm.BackgroundTransparency, cm.Position, cm.Size = km, vm or 0, o(Nm, qm), o(tm, Ym);
                      if Cm then
                      cm.BackgroundColor3 = Cm;
                      cm.BorderSizePixel = 0;
                    end;
                    return W("Frame", cm);
                  end;
                    local function km(Cm, vm, Nm, qm, tm, Ym, cm, nm, sm) sm = sm or { };
                    sm.Parent, sm.AnchorPoint, sm.BackgroundTransparency, sm.Position, sm.Size, sm.ScaleType = Cm, x(vm, Nm), 1, o(qm, tm), o(Ym, cm), sm.ScaleType or pu.ScaleType.Fit;
                    sm.Image = nm;
                    return W("ImageLabel", sm);
                  end;
                    local function Cm(vm, Nm) Nm.Parent = vm;
                    Nm.AutoButtonColor = false;
                    Nm.Text = "";
                    return W("TextButton", Nm);
                  end;
                    local function vm(Nm, qm, tm, Ym, cm, nm) local sm = W("TextLabel", { Parent = Nm, BackgroundTransparency = 1, TextColor3 = Wu, TextTruncate = pu.TextTruncate.AtEnd, Text = "", FontFace = lu.RarityFont, Position = o(qm, tm), Size = o(Ym, cm) });
                      for Nm, qm in next, nm or { }, nil do
                      sm[Nm] = qm;
                    end;
                    W("UIStroke", { Parent = sm, Thickness = 1.5 });
                    return sm;
                  end;
                    local function Nm(qm, tm, Ym) return W("UIListLayout", { Parent = qm, FillDirection = pu.FillDirection.Horizontal, VerticalAlignment = tm and pu.VerticalAlignment.Center, HorizontalAlignment = Ym, SortOrder = Au, Padding = tm and ju(0, tm) });
                  end;
                    local function qm(tm, Ym) if tm.Text ~= Ym then
                    tm.Text = Ym;
                  end;
                end;
                  local function tm(Ym, cm) if Ym.Visible ~= cm then
                  Ym.Visible = cm;
                end;
              end;
                local function Ym(cm, nm) nm = Tu(6, fu(nm + 0.5));
                  if cm.TextSize ~= nm then
                  cm.TextSize = nm;
                  cm:FindFirstChildOfClass("UIStroke").Thickness = Tu(1, nm * 0.09);
                end;
                  if cm.AutomaticSize == pu.AutomaticSize.None then
                  local sm = cm:FindFirstChildOfClass("UITextSizeConstraint");
                    if sm then
                    else
                    sm = W("UITextSizeConstraint", { Parent = cm, MinTextSize = 1 });
                    cm.TextScaled = true;
                  end;
                    if sm.MaxTextSize ~= nm then
                    sm.MaxTextSize = nm;
                  end;
                end;
              end;
                  local function cm(nm, sm) for Em = 1, #sm, 2 do
                  Ym(sm[Em], nm * sm[Em + 1]);
                end;
              end;
                local function nm(sm) if Lm[sm] == nil then
                Lm[sm] = false;
                  pcall(function() local Em = X.Assets.UI.RarityGradients:FindFirstChild(sm);
                  local om = Em and(Em:IsA("UIGradient") and Em or Em:FindFirstChildWhichIsA("UIGradient", true));
                    if om then
                    Lm[sm] = om.Color;
                  end;
                end);
              end;
              return Lm[sm];
            end;
              local function Lm(sm, Em) local om, Qm = nm(Em), sm:FindFirstChild("EdgePaint");
                if not(om) then
                  if Qm then
                  Qm:Destroy();
                end;
                sm.Color = cu;
                return;
              end;
              sm.Color = Wu;
              sm.Transparency = 0;
              (Qm or W("UIGradient", { Parent = sm, Name = "EdgePaint", Rotation = 45 })).Color = om;
            end;
              local function nm(sm, Em, om) local Qm = sm:FindFirstChild("RarityPaint");
                if Qm then
                Qm:Destroy();
              end;
              W("UIGradient", { Parent = sm, Name = "RarityPaint", Color = Em, Rotation = om });
            end;
              local function sm(Em) local om = Bu[Em.Up] or Em.Tint;
                if om then
                return om;
              end;
              local Bu, om, Qm, Um = Em.Gradient, { }, { }, { };
                if Bu and(Bu:IsA("UIGradient")) then
                  for Am, Hm in ipairs(Bu.Color.Keypoints) do
                  Am = Hm.Value;
                    if Am.R * 0.299 + Am.G * 0.587 + Am.B * 0.114 >= 0.45 then
                    om[#om + 1] = Am;
                  end;
                end;
              end;
                if #om == 0 then
                om[1] = Em.Color;
              end;
              Bu = math.min(#om, 8);
                for Am = 1, Bu, 1 do
                Qm[Am] = om[math.clamp(fu((Am - 1) *(#om - 1) / Tu(Bu - 1, 1) + 1.5), 1, #om)]:Lerp(Wu, 0.36);
              end;
                if Bu == 1 then
                Qm[2] = Qm[1];
              end;
                for Bu, om in ipairs(Qm) do
                Um[Bu] = ColorSequenceKeypoint.new((Bu - 1) /(#Qm - 1), om);
              end;
              Em.Tint = zu(Um);
              return Em.Tint;
            end;
              local function Bu(Em, om) local Qm = Em.Keypoints;
                if om <= Qm[1].Time then
                return Qm[1].Value;
              end;
                for Em = 2, #Qm, 1 do
                local Um, Am = Qm[Em - 1], Qm[Em];
                  if om <= Am.Time then
                  Em = Am.Time - Um.Time;
                  return Um.Value:Lerp(Am.Value, Em > 0 and(om - Um.Time) / Em or 0);
                end;
              end;
              return Qm[#Qm].Value;
            end;
              local function Em(om, Qm, Um) local Am, Hm, xm = 90, Qm.Gradient;
                if Qm.Up == "SECRET" then
                xm = Um and _u or lu.SecretGradient;
                else
                  if Hm and(Hm:IsA("UIGradient")) then
                  xm, Am = Hm.Color, Hm.Rotation;
                  else
                  xm = zu(Qm.Color:Lerp(Wu, 0.35), Qm.Color);
                end;
                local _u = Um ==(math.cos(math.rad(Am)) < - 0.3 or math.sin(math.rad(Am)) < - 0.3) and 0.5 or 0;
                local Qm, Um = _u + 0.5, { ColorSequenceKeypoint.new(0, Bu(xm, _u)) };
                  for Hm, Hm in ipairs(xm.Keypoints) do
                    if Hm.Time > _u + 0.001 then
                      if Hm.Time < Qm - 0.001 then
                      Um[#Um + 1] = ColorSequenceKeypoint.new((Hm.Time - _u) /(Qm - _u), Hm.Value);
                    end;
                  end;
                end;
                Um[#Um + 1] = ColorSequenceKeypoint.new(1, Bu(xm, Qm));
                xm =(zu(Um));
              end;
              nm(om, xm, Am);
            end;
                local function zu(Bu, _u) local om, Qm = pcall(function() local Um = D[34];
                return Um.Rec.EggIcon(Bu);
              end);
                if om then
                  if type(Qm) == "string" then
                    if Qm ~= "" then
                    return Qm;
                  end;
                end;
              end;
              om = v(tostring(Bu.AssetCategory));
              return type(om) == "table" and type(om.Egg) == "table" and om.Egg.Icon and tostring(om.Egg.Icon) or _u.Icon or "";
            end;
              local function Bu(_u, ...) local om = D[22];
              local Qm = om("Rec", _u, ...);
              return type(Qm) == "number" and Qm or nil;
            end;
              local function _u() local om = D[34];
              local Qm = om.Egg;
                local Um, Am = pcall(function() local Hm = D[1];
                return Qm.ReadOwnerEggs(Hm.UserId);
              end);
                if Um then
                  if type(Am) ~= "table" then
                  return;
                end;
                else
                return;
              end;
              local Hm, xm, Rm = V(), { }, pairs;
                for Mm, Om in Rm(Am) do
                  if type(Om) == "table" then
                  local Am, Rm, Bm = Cu(Om.AssetCategory), tonumber(Om.AssetScale) or 0, Du(Om.Mutations);
                  Um = { Id = Mm, Info = Am, Scale = Rm, Weight = Bu("WeightKg", Om) or 0, Mutations = Bm, Income = ku(Am, Rm, Bm), Status = "Inventory", Remaining = 1 / 0, Percent = 0, EggIcon = zu(Om, Am) };
                    if Om.Placement ~= nil then
                    Am, om = pcall(Qm.IsReadyToHatch, Mm);
                      if Am and om then
                      Um.Status = "Ready";
                      Um.Remaining = 0;
                      Um.Percent = 100;
                      else
                      Um.Status = "Growing";
                      Rm = D[34];
                        if Rm.Rec then
                        Bm = D[34];
                          if Bm.Rec.GrowthSecondsRemaining then
                          local zu, om = Bu("GrowthSecondsRemaining", Om, Hm, Bu("GrowthSpeedMultiplier", Om) or 1) or 0, Bu("GrowthDuration", Om) or 0;
                          Um.Remaining = zu;
                            if om > 0 then
                            Um.Percent = math.clamp(fu((1 - zu / om) * 100), 0, 100);
                          end;
                        end;
                      end;
                    end;
                  end;
                  xm[#xm + 1] = Um;
                end;
              end;
              return xm;
            end;
              local function zu(Bu, om) if om == "" then
              return true;
            end;
            local Qm =((Bu.Info.Name .. " " .. Bu.Info.Rarity .. " " .. Bu.Status):lower());
              for Um, Um in ipairs(Bu.Mutations) do
              Qm ..= " " .. tostring(Um):lower();
            end;
            return Qm:find(om, 1, true) ~= nil;
          end;
            local function Bu(om, Qm, Um, Am) local Hm, xm = "";
              if #Qm > 0 then
              local Rm = { };
                for Mm, Om in ipairs(Qm) do
                  if Am then
                    if Mm >= Am then
                      if #Qm > Am then
                      Rm[Mm] = "+" .. #Qm - Am + 1;
                      break;
                    end;
                  end;
                end;
                Rm[Mm] = tostring(i[Om] or Om):gsub("%s*[Mm]utation$", ""):upper();
              end;
              Hm, xm = table.concat(Rm, Um or " + "), Ou[tostring(Qm[1])] or Mu;
              else
            end;
            qm(om, Hm);
              if xm then
                if om:GetAttribute("MutationKey") ~= Hm then
                om:SetAttribute("MutationKey", Hm);
                (om:FindFirstChild("MutationPaint") or W("UIGradient", { Parent = om, Name = "MutationPaint", Rotation = 90 })).Color = xm;
              end;
            end;
            return Hm ~= "";
          end;
            local function Mu(Ou, om, Qm, Um, Am, Hm) local xm = im(Ou, nil, 1, om, Qm, Um, Am);
              local function Ou(om, Qm) local Um = vm(xm, 0, 0, 0, 1, { AutomaticSize = Qu, LayoutOrder = om, TextTruncate = ou });
              ym(Um, Qm);
              return Um;
            end;
            return { Layout = Nm(xm, 8, Hm), Size = Ou(1, Zu), Weight = Ou(2, Pu) };
          end;
            local function Ou(Zu, Pu, om, Qm, Um) local Am = hm(im(Zu, L(8, 8, 12), 0.15, Pu, om, Qm, Um, { ClipsDescendants = true }), 0.5);
            wm(Am, qu, 1.5);
            Um = hm(im(Am, Wu, 0, 0, 0, 0, 1), 0.5);
            om = ym(Um, nu, 0);
            hm(im(Um, Wu, 0.78, 0, 0.08, 1, 0.34), 0.5);
            return { Fill = Um, Gradient = om, Text = vm(Am, 0, 0, 1, 1, { ZIndex = 3 }), Alpha = - 1 };
          end;
            local function Zu(Pu, om, Qm) return NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(Pu, om), NumberSequenceKeypoint.new(1, Qm) });
          end;
            local function Pu(om, Qm, Um, Am, Hm, xm) local Rm = W("UIGradient", { Parent = hm(im(om, tu, 0, 0, 0, 1, 1), Qm), Rotation = 90, Transparency = Zu(Um, Am, Hm) });
            km(om, 0, 0, 0, 0, 1, 1, "rbxassetid://90325592797235", { ImageColor3 = L(40, 40, 60), ImageTransparency = 0.88, ScaleType = pu.ScaleType.Tile, TileSize = o(0.34, xm) });
            return Rm;
          end;
            local function om(Qm, Um, Am, Hm, xm, Rm) local Mm = im(Um, tu, 0.45, 1, Am, Hm, xm, { AnchorPoint = x(1, 1) });
              if Rm then
              W("UIAspectRatioConstraint", { Parent = Mm });
            end;
            Qm.CornerBack, Qm.CornerStroke = hm(Mm, 0.5), wm(Mm, cu, 1, 0.5);
            Qm.Corner = km(Mm, 0.5, 0.5, 0.5, 0.5, 0.94, 0.94);
          end;
            local function Qm(Um) local Am = { };
            local Hm = hm(im(Tm, tu, 0.04, 0, 0, 0, 0, { LayoutOrder = Um, Visible = false }), 0.07);
            Am.Frame, Am.Stroke = Hm, wm(Hm, cu, 1.5);
            Am.Art = hm(im(Hm, Wu, 0.1, 0, 0, 1, 0.55), 0.12);
            Pu(Am.Art, 0.12, 0.45, 0.86, 0, 0.42);
            Am.Image = km(Hm, 0.5, 0, 0.5, 0.025, 0.92, 0.52);
            om(Am, Hm, 0.555, 0.27, 0.19, true);
            Um = hm(im(Hm, tu, 0.1, 0.04, 0.03, 0.25, 0.09), 0.35);
            W("UIStroke", { Parent = Um, Thickness = 1.5 });
            Am.Rank = vm(Um, 0, 0, 1, 1);
            Am.Mutation = vm(Hm, 0.96, 0.035, 0.64, 0.08, { AnchorPoint = x(1, 0), TextXAlignment = pu.TextXAlignment.Right });
            Am.Name = vm(Hm, 0.04, 0.565, 0.92, 0.085);
            Am.Rarity = vm(Hm, 0.04, 0.648, 0.92, 0.062);
            Am.Value = vm(Hm, 0.04, 0.712, 0.92, 0.088);
            ym(Am.Value, su);
            Am.Stats = Mu(Hm, 0.04, 0.8, 0.92, 0.075, pu.HorizontalAlignment.Center);
            Am.Progress = Ou(Hm, 0.06, 0.888, 0.88, 0.085);
            Am.Select = im(Hm, nil, 1, 0, 0, 1, 1, { Visible = false });
            hm(Am.Select, 0.07);
            Am.SelectStroke = wm(Am.Select, cu, 3);
            Lm(Am.SelectStroke, "Divine");
              Cm(Hm, { BackgroundTransparency = 1, Size = o(1, 1), ZIndex = 20 }).Activated:Connect(function() if Am.Id ~= nil then
              Jm, Vu = Am.Id, true;
            end;
          end);
          return Am;
        end;
          local function Um(Am) local Hm = Am.Stats;
          cm(gm, { Am.Rank, 0.062, Am.Mutation, 0.06, Am.Name, 0.078, Am.Rarity, 0.056, Am.Value, 0.082, Hm.Size, 0.062, Hm.Weight, 0.062, Am.Progress.Text, 0.062 });
          Hm.Layout.Padding = ju(0, Tu(4, fu(gm * 0.03)));
          Am.Stroke.Thickness, Am.SelectStroke.Thickness, Am.CornerStroke.Thickness = Tu(1.4, gm * 0.007), Tu(2.8, gm * 0.014), Tu(1, gm * 0.0035);
        end;
          local function Am(Hm, xm) local Rm, Mm, Om = xm.Info, tostring(xm.Id) .. "|" .. xm.Info.Category, false;
            if Hm.Key ~= Mm then
            Hm.Key = Mm;
            nm(Hm.Art, sm(Rm), 90);
            Em(Hm.Name, Rm, true);
            Em(Hm.Rarity, Rm, false);
            Lm(Hm.Stroke, Rm.Up == "DIVINE" and "Divine" or "Secret");
            Hm.Image.Image, Hm.Corner.Image = Rm.Icon or xm.EggIcon, xm.EggIcon;
            qm(Hm.Name, Rm.Name);
            qm(Hm.Rarity, Rm.Up);
            Om = true;
            else
          end;
          tm(Hm.CornerBack, xm.EggIcon ~= "" and Rm.Icon ~= nil);
          return Om;
        end;
          local function Lm(nm, sm) local Em, Hm, xm = nm.Progress, Ru[sm.Status], sm.Status == "Growing" and math.clamp(sm.Percent / 100, 0.04, 1) or 1;
          qm(nm.Value, "$" .. yu(sm.Income));
          qm(nm.Stats.Size,("x%.2f"):format(sm.Scale));
          qm(nm.Stats.Weight, iu(sm.Weight));
            if Em.Style ~= Hm then
            Em.Style = Hm;
            Em.Gradient.Color = Hm[1];
          end;
            if math.abs(xm - Em.Alpha) > 0.001 then
            Em.Alpha = xm;
            Em.Fill.Size = o(xm, 1);
          end;
          nm, Hm = Em.Text, sm.Status == "Ready" and "READY" or sm.Status ~= "Growing" and "IN BAG";
          qm(nm, Hm or sm.Remaining == 1 / 0 and "GROWING" or h(sm.Remaining) .. "  " .. sm.Percent .. "%");
        end;
          local function nm(sm, Em, Hm) sm.Id = Em.Id;
          tm(sm.Frame, true);
          Am(sm, Em);
          qm(sm.Rank, "#" .. Hm);
          Bu(sm.Mutation, Em.Mutations, "\10", 5);
          Hm = o(0.64, 0.07 * Tu(1, #Em.Mutations));
            if sm.Mutation.Size ~= Hm then
            sm.Mutation.Size = Hm;
          end;
          Lm(sm, Em);
          tm(sm.Select, Em.Id == Jm);
        end;
          local function sm() local Em = pm.Focus;
            if not Em or Km then
            return;
          end;
          Km = true;
          local Hm = tostring(Em.Id);
            pcall(function() if Em.Status == "Inventory" then
              if not(pcall(function() local xm = D[34];
              return xm.Egg.WearEggTool(Hm);
              end)) then
              local xm = D[9];
              xm("RF/EggWorld/AskWearTool", Hm);
            end;
            elseif Em.Status == "Ready" then
            local Em = D[75];
              if Em("RF/EggWorld/AskHatch", Hm) then
              task.wait(0.35);
              local Em = D[9];
              Em("RF/EggWorld/AskFinishHatch", Hm);
            end;
            else
            local Em = workspace:FindFirstChild("PlacedEggRenders");
            local xm;
            local Rm, Mm = ipairs, Em and Em:GetChildren() or { };
              for Em, Em in Rm(Mm) do
                if Em.Name:find(Hm, 1, true) or Em:GetAttribute("Uid") == Hm then
                xm = Em;
                break;
              end;
            end;
              Mm, Rm = pcall(function() return xm:IsA("Model") and xm:GetPivot() or xm.CFrame;
            end);
              if Mm then
              Gu = Rm.Position;
            end;
          end;
        end);
        Km, Vu = false, true;
      end;
        local function Gu(Km) pm = { };
        local Em, Hm, xm = hm(im(nil, tu, 0.04, 0, 0, 1, 1, { Visible = false }), 0.1), pm, pm;
        local Rm = wm(Em, cu, 1.5);
        Hm.Frame = Em;
        xm.Stroke = Rm;
        Rm = im(Em, Wu, 0.1, 0, 0, 0.3, 1);
        pm.Art = Rm;
        W("UIAspectRatioConstraint", { Parent = Rm, DominantAxis = pu.DominantAxis.Height });
        xm = pm;
        xm.Shade = Pu(hm(Rm, 0.1), 0.1, 0.5, 0.82, 0.25, 0.34);
        xm = pm;
        xm.Rays = km(Rm, 0.5, 0.5, 0.5, 0.46, 1.9, 1.9, "rbxassetid://109516122757226");
        km(Rm, 0.5, 0.5, 0.5, 0.9, 0.62, 0.14, "rbxassetid://10822615828", { ImageColor3 = L(20, 18, 34), ImageTransparency = 0.55, ScaleType = pu.ScaleType.Stretch });
        xm = pm;
        xm.Image = km(Rm, 0.5, 0.5, 0.5, 0.47, 0.9, 0.9);
        om(pm, Rm, 1, 0.31, 0.31);
        xm = im(Em, nil, 1, 0, 0, 0.6, 1);
        Rm, Hm = im(xm, nil, 1, 0, 0.03, 0.72, 0.2, { ClipsDescendants = true }), pm;
        Hm.Body, Hm.NameRow = xm, Rm;
        Nm(Rm, 10);
        Hm = pm;
        Hm.Name = vm(Rm, 0, 0, 0, 1, { AutomaticSize = Qu, LayoutOrder = 1, TextXAlignment = Eu });
        Hm = pm;
        Hm.NameLimit = W("UISizeConstraint", { Parent = Hm.Name, MaxSize = x(400, 400) });
        Hm = pm;
        Hm.Rarity = vm(Rm, 0, 0.235, 0, 1, { AutomaticSize = Qu, LayoutOrder = 2, TextTruncate = ou, TextXAlignment = Eu });
        Hm = pm;
        Hm.Mutation = vm(xm, 0, 0.235, 1, 0.12, { TextTruncate = ou, TextXAlignment = Eu });
        Hm = pm;
        Hm.Value = vm(xm, 0, 0.36, 1, 0.2, { TextXAlignment = Eu });
        ym(pm.Value, su);
        Hm = pm;
        Hm.Stats = Mu(xm, 0, 0.57, 1, 0.14);
        Rm = pm;
        Rm.Progress = Ou(xm, 0, 0.74, 1, 0.13);
        Rm = pm;
        Rm.Rank = vm(xm, 0, 0.885, 1, 0.11, { TextColor3 = Yu, TextXAlignment = Eu });
        Hm = Cm(xm, { AnchorPoint = x(1, 0), BackgroundColor3 = Wu, BorderSizePixel = 0, Position = o(1, 0.03), Size = o(0.26, 0.2), ZIndex = 20 });
        hm(Hm, 0.24);
        wm(Hm, qu, 1.5, 0.2);
        xm = pm;
        xm.ActionGradient = ym(Hm, nu);
        xm = pm;
        xm.ActionText = vm(Hm, 0.5, 0.5, 1.02, 1.12, { AnchorPoint = x(0.5, 0.5), TextTruncate = ou, ZIndex = 21 });
          local function pu() task.spawn(sm);
        end;
        Hm.Activated:Connect(pu);
        Sm:Attach(Em, Km);
      end;
        local function pu(nu, ou, Qu) local Mu = Fu.Spot and nu ~= nil;
        tm(pm.Frame, Mu);
        pm.Focus = Mu and nu or nil;
        local Ou = Mu and 7.6 or 0;
          if pm.Dock ~= Ou then
          pm.Dock = Ou;
          Sm:SetDock(Ou, { Gap = 0.35, Divider = false });
        end;
          if not(Mu) then
          return;
        end;
          if Am(pm, nu) then
          Mu = nu.Info.Up == "SECRET";
          pm.Shade.Transparency = Zu(0.5, Mu and 0.92 or 0.82, Mu and 0.72 or 0.25);
        end;
        Mu, Ou = Bu(pm.Mutation, nu.Mutations, nil, 6), pm.Rarity;
        tm(pm.Mutation, Mu);
        local Bu = Mu and pm.NameRow or pm.Body;
          if Ou.Parent ~= Bu then
          Ou.Parent, Ou.Size = Bu, o(0, Mu and 1 or 0.12);
        end;
        Lm(pm, nu);
        Bu = Ru[nu.Status];
          if pm.ActionStyle ~= Bu then
          nu = pm;
          nu.ActionStyle, nu.ActionGradient.Color = Bu, Bu[1];
          qm(pm.ActionText, Bu[2]);
        end;
        qm(pm.Rank,("#%d of %d eggs  by %s"):format(ou, Qu, Fu.Sort:lower()));
      end;
        local function nu(ou, Qu) if ou <= 0 then
        return;
        elseif Qu <= 0 then
        return;
        elseif mm == ou then
          if zm == Qu then
          return;
        end;
      end;
      mm, zm = ou, Qu;
      local Ru, Mu, Ou, Bu = Tu(8, fu(Qu * 0.7)), Tu(6, fu(Qu * 0.45)), Tu(4, fu(Qu * 0.25)), Tu(6, fu(ou * 0.012));
      local Zu, Pu, Lm, mm, zm, Km, sm = Ou * 2 + Bu, ou - Ou * 2 - Bu, am, am, pm.Frame, pm.Frame, U(Ou, Ou);
      local Em, om, Am = R(1, - Zu, 0, 0), U(Ou, Ou), R(1, - Zu, 1, - Ou * 2);
      Lm.Position = sm;
      mm.Size = Em;
      zm.Position = om;
      Km.Size = Am;
      ou = math.clamp(fu((Tu(1, Pu) + Ru) /(Qu * 8.2 + Ru)), 4, 6);
      sm = fu((Tu(1, Pu) - Ru *(ou - 1)) / ou);
      gm = fu(sm * 1.42);
      om, Am, Zu, Km, mm, Bu = Wm, Wm, lm, U(sm, gm), U(Ru, Ru), ju(0, Ru);
      om.CellSize = Km;
      Am.CellPadding = mm;
      Zu.Padding = Bu;
      zm, sm, mm, Em = em, Gm, fm, Vm;
      zm.Size, sm.Padding, mm.Size, Em.Padding = R(1, 0, 0, fu(Qu * 2.9)), ju(0, Mu), R(1, 0, 0, fu(Qu * 2.1)), ju(0, Mu);
        for Lm, Lm in ipairs(ru) do
        Lm.Frame.Size, Lm.Limit.MaxTextSize, Lm.Value:FindFirstChildOfClass("UIStroke").Thickness = R(Lm.Share, - math.ceil(Mu * 4 / 5), 1, 0), Tu(8, fu(Qu * 1.25)), Tu(1, Qu * 1.25 * 0.08);
        Ym(Lm.Caption, Qu * 0.74);
      end;
        for Lm, Lm in ipairs(Im) do
        Lm.Button.Size = R(0.25, - math.ceil(Mu * 3 / 4), 1, 0);
        Ym(Lm.Text, Qu * 0.92);
      end;
      Ym(dm, Qu * 0.72);
      Km = dm;
      Km.Size = R(1, 0, 0, fu(Qu * 1.5));
        for Mu, Mu in ipairs(bu) do
        Um(Mu);
      end;
      ou, mm, sm = 7.6 * Qu - Ou * 2, pm.Stats, pm.ActionText;
      Em = Tu(1, Pu - ou - Qu * 1.1);
      pm.Body.Position, pm.Body.Size, pm.NameLimit.MaxSize = U(ou + Qu * 0.7, 0), R(1, -(ou + Qu * 1.1), 1, 0), x(Tu(40, Em * 0.72 * 0.62), ou);
      Zu, Km, Am, Bu, Ru, Qu, zm, Ou = { }, pm.Name, pm.Mutation, pm.Rarity, pm.Value, mm.Size, mm.Weight, pm.Progress.Text;
      I:ly(Zu, 0, Km, 0.16, Am, 0.1, Bu, 0.1, Ru, 0.18, Qu, 0.105, zm, 0.105, Ou, 0.105, pm.Rank, 0.105);
      cm(ou, Zu);
      mm.Layout.Padding = ju(0, Tu(6, fu(ou * 0.05)));
      Ym(sm, math.min(ou * 0.2 * 0.52, Em * 0.26 / 7));
      sm:FindFirstChildOfClass("UIStroke").Thickness = Tu(1, sm.TextSize * 0.07);
      pm.Stroke.Thickness, pm.CornerStroke.Thickness = Tu(1.2, ou * 0.008), Tu(1, ou * 0.0045);
    end;
      local function x(R) Sm = R;
      am = W("Frame", { AutomaticSize = Uu, BackgroundTransparency = 1, Size = o(1, 0) });
      lm = W("UIListLayout", { Parent = am, SortOrder = Au });
      em = im(am, nil, 1, 0, 0, 0, 0, { LayoutOrder = 1 });
      Gm = Nm(em);
      fm = im(am, nil, 1, 0, 0, 0, 0, { LayoutOrder = 2 });
      Vm = Nm(fm);
      Tm = im(am, nil, 1, 0, 0, 1, 0, { AutomaticSize = Uu, LayoutOrder = 3 });
      Wm = W("UIGridLayout", { Parent = Tm, SortOrder = Au });
      dm = vm(am, 0, 0, 0, 0, { LayoutOrder = 4, TextColor3 = Yu });
      local o, ju = ipairs, { { s.egg, vu(255, 255, 255, 190, 200, 225), "EGGS" }, { s.egg, xu[2][3], "READY" }, { s.night, xu[3][3], "GROWING" }, { "rbxassetid://70598530577515", xu[4][3], "IN BAG" }, { s.money, su, "TOTAL / S" } };
        for vu, su in o(ju) do
        local ou = hm(im(em, tu, 0.12, 0, 0, 0, 0, { LayoutOrder = vu }), 0.22);
        wm(ou, cu, 1.2);
        km(ou, 0, 0.5, 0.04, 0.5, 0.28, 0.78, su[1]);
        local Qu = vm(ou, 0.33, 0.06, 0.65, 0.54, { TextScaled = true, TextXAlignment = Eu });
        ym(Qu, su[2]);
        ru[vu] = { Frame = ou, Value = Qu, Caption = vm(ou, 0.33, 0.58, 0.65, 0.36, { TextColor3 = Yu, TextXAlignment = Eu, Text = su[3] }), Share = vu == 5 and 0.28 or 0.18, Limit = W("UITextSizeConstraint", { Parent = Qu, MinTextSize = 6 }) };
      end;
        for vu, su in ipairs(xu) do
        o = Cm(fm, { BackgroundColor3 = Wu, BorderSizePixel = 0, LayoutOrder = vu });
        hm(o, 0.3);
        ju = { Key = su[1], Title = su[2], Button = o, Stroke = wm(o, cu, 1.2), Gradient = ym(o, su[3]), Text = vm(o, 0, 0, 1, 1) };
          o.Activated:Connect(function() Fu.Filter = su[1];
          Vu = true;
        end);
        Im[vu] = ju;
      end;
      Gu(R:Dock());
      R:Attach(am, R:Root());
        R:OnResize(function(o, o, R) pcall(nu, o, R);
      end);
    end;
      local function o() local R;
        task.spawn(function() local ju, Gu = pcall(_u);
          if ju then
          R = Gu;
        end;
      end);
        if R then
        um, R = R, R;
        else
        R = um;
      end;
      local ju, Gu, vu, nu, su = { All = #R, Ready = 0, Growing = 0, Inventory = 0 }, Fu.Sort, R, 0;
        for Eu, Eu in ipairs(vu) do
        ju[Eu.Status] += 1;
        nu, su = nu + Eu.Income, if su then
          if Eu.Income > su.Income then
          Eu
          else
          su
          else
          Eu;
        end;
          for Eu, ou in ipairs(xu) do
          qm(ru[Eu].Value, tostring(ju[ou[1]]));
        end;
        qm(ru[5].Value, "$" .. yu(nu));
          for nu, nu in ipairs(Im) do
          vu = Fu.Filter == nu.Key;
          qm(nu.Text, nu.Title .. "  " .. ju[nu.Key]);
            if nu.Active ~= vu then
            nu.Active, nu.Gradient.Enabled, nu.Button.BackgroundColor3, nu.Button.BackgroundTransparency, nu.Text.TextColor3, nu.Stroke.Color = vu, vu, vu and Wu or tu, vu and 0 or 0.15, vu and Wu or Yu, vu and qu or cu;
          end;
        end;
          table.sort(R, function(qu, tu) if Gu == Hu[2] then
            if qu.Info.RarityNumber ~= tu.Info.RarityNumber then
            return qu.Info.RarityNumber > tu.Info.RarityNumber;
          end;
        end;
          if Gu == Hu[3] then
            if qu.Remaining ~= tu.Remaining then
            return qu.Remaining < tu.Remaining;
          end;
        end;
          if qu.Income ~= tu.Income then
          return qu.Income > tu.Income;
        end;
        return tostring(qu.Id) < tostring(tu.Id);
      end);
      local Gu, qu, tu = Sm:Query():lower(), { }, R;
        for Yu, Yu in ipairs(tu) do
          if Fu.Filter == "All" or Yu.Status == Fu.Filter then
            if zu(Yu, Gu) then
            qu[#qu + 1] = Yu;
          end;
        end;
      end;
      ju, tu = R;
      vu = 0;
        for zu, Yu in ipairs(ju) do
          if Yu.Id == Jm then
          tu, vu = Yu, zu;
          break;
        end;
          if Yu == su then
          tu, vu = Yu, zu;
          else
        end;
      end;
      pu(tu, vu, #R);
      vu, ju = #qu, 0;
        for zu = 1, vu, 1 do
        tu = bu[zu];
          if tu then
          else
            if ju >= 12 then
            Vu = true;
            vu = zu - 1;
            break;
          end;
          ju += 1;
          tu = Qm(zu);
          bu[zu] = tu;
            if gm > 0 then
            Um(tu);
          end;
        end;
        nm(tu, qu[zu], zu);
      end;
        for zu = vu + 1, #bu, 1 do
        tm(bu[zu].Frame, false);
        bu[zu].Id = nil;
      end;
      ju, tu = dm, #R == 0 and "No eggs yet" or #qu > 0 and "";
      qm(ju, tu or Gu ~= "" and("No eggs match \"%s\""):format(Gu) or "No eggs in this filter");
      tm(dm, dm.Text ~= "");
    end;
    local R, ju = Xu["Egg Predictor"], Su.Predictor.page;
      R:Dropdown("Sort By", Hu, Hu[1], function(zu) if table.find(Hu, zu) then
      Fu.Sort = zu;
      Vu = true;
    end;
  end);
    R:Toggle("Preview Card", true, function(zu) Fu.Spot = zu == true;
    Vu = true;
  end);
    R:Surface({ Name = "Egg Predictor", Search = true, SearchPlaceholder = "Search eggs...", Layout = "free", OnSearch = function() Vu = true;
    end, Style = Nu(34), Build = function(R) x(R);
    Vu = true;
  end
  });
    d(e, function(x) local R = lu.IsShown(ju) and ju.AbsoluteSize.X > 0;
    local ju = R and am ~= nil and lu.IsShown(am);
      if ju then
        if not(Dm) then
        Vu = true;
      end;
    end;
    Dm = ju;
      if not(R) then
      return;
    end;
      if ju then
        if pm.Frame.Visible then
        Xm += x;
          if Xm >= 0.05 then
          pm.Rays.Rotation =(pm.Rays.Rotation + Xm * 6) % 360;
          Xm = 0;
        end;
      end;
    end;
    jm += x;
      if ju and Vu or jm >= 1 then
      jm = 0;
        if ju then
        Vu = false;
        pcall(o);
      end;
      pcall(Ku);
    end;
    hu();
  end);
end;
  do
  local o, x, R, ju, zu, Su, pu, Gu = "#9FB8FF", "#4DFF7A", "#FFC24D", "#FFFFFF", "#CDE7FF", "#FFDF8A", 2.9, 0.0909;
  local vu = lu.Paint;
  local qu = lu.Bold;
  local tu = lu.Escape;
  local Yu = lu.MutationText;
  local cu = lu.Separator();
  local nu, su, Eu, ou = wu(0, 255, 255, 255, 0.5, 222, 238, 255, 1, 255, 255, 255), 3.15, { 0, "#8F98A8", 0.3, "#C6CDDA", 0.85, "#FFFFFF", 1.45, "#7CFF9E", 1.9, "#4FE0FF", 2.85, "#6FA0FF", 3.8, "#C08BFF", 5.8, "#FF9A3D", 9.5, "#FF5C5C", 12, "#FFD34D", 20, "#FF4DE8" };
  local wu, Qu, Uu, Au, Hu, xu, Ru = { }, { }, { }, { }, 0, 0, 0.06;
  local Mu = - 1;
  local Ou = - 1;
  local Bu, _u, Zu, Pu, Fu, bu = - 1, 4, 3, false, 0;
  local ru, Im = 0.01, 150;
    local function Lm(um, jm) return qu(vu(um, jm));
  end;
    local function qu(um) return("%.2fx"):format(um);
  end;
    local function um(jm) return("%.2fx - %.2fx"):format(jm.Min, jm.Max);
  end;
    local function jm(Dm, mm) local zm = D[22];
    local gm = zm("Rec", "WeightKgForScale", Dm, mm);
    return type(gm) == "number" and gm > 0 and gm or nil;
  end;
    local function Dm(mm) return mm and cu .. vu(zu, iu(mm)) or "";
  end;
    local function mm(zm) local gm = "#FFFFFF";
      for Xm = 1, #Eu, 2 do
      gm = if zm + 0.001 >= Eu[Xm] then
      Eu[Xm + 1]
      else
      gm;
    end;
    return gm;
  end;
    local function Eu() if bu then
    local zm = bu;
    return zm;
  end;
    local zm, gm = pcall(function() local Xm = D[34];
    return(debug.getupvalues or getupvalues)(Xm.Rec.DrawAssetScale);
  end);
  local Xm, Jm = pairs, zm and type(gm) == "table" and gm or { };
    for Sm, am in Xm(Jm) do
      if type(am) == "table" then
        if type(am.SCALE_BANDS) == "table" then
        gm, Sm, zm = am.SCALE_BANDS, tonumber(am.SCALE_DOUBLING_ODDS) or ru, tonumber(am.SCALE_HARD_CAP) or Im;
        bu, ru, Im = gm, Sm, zm;
        break;
      end;
        if type(am[1]) == "table" then
          if am[1].min then
            if am[1].weight then
            bu = am;
            break;
          end;
        end;
      end;
    end;
  end;
    if not(bu) then
    gm = { 0.85, 1.05, 2000, 1.45, 1.55, 250, 1.9, 2.1, 125, 2.85, 3.15, 62.5, 3.8, 4.2, 31.25, 0.3, 0.45, 18, 0.1, 0.2, 5, 5.8, 6.2, 15.625, 9.5, 12.5, 3, 12, 17, 0.05, 20, 35, 1.0E-4 };
    bu = { };
    zm = #gm;
      for Xm = 1, zm, 3 do
      Jm = bu;
      Jm[#Jm + 1] = { min = gm[Xm], max = gm[Xm + 1], weight = gm[Xm + 2] };
    end;
  end;
  Jm = bu;
  return Jm;
end;
  local function bu(zm, gm, Xm) local Jm = D[22];
  local Sm = Jm("Fuse", "BandWeightBias", zm, gm, Xm);
    if type(Sm) == "number" then
    return Sm;
  end;
  Sm = 0.6931471805599453;
  return math.exp(math.log((zm[1] + zm[2] + zm[3]) / 3) / Sm *(math.log((gm + Xm) / 2) / Sm) * 0.6);
end;
  local function zm() local gm = D[67];
  local Xm = gm();
    if not(Xm) then
    return;
  end;
  local Jm, Sm, am, Tm = Du(Xm.FusionSlots), Du(Xm.Inventory), { }, Xm.FusionEggReward;
    for em = 1, 3, 1 do
    gm = Sm[Jm[em]];
      if type(gm) == "table" then
      am[#am + 1] = { Category = gm.Category, Scale = tonumber(gm.Scale) or 1, Mutations = Du(gm.Mutations), Raw = gm };
    end;
  end;
  return { Items = am, Locked = Xm.FusionLocked == true, Duration = tonumber(Xm.FusionDuration) or 0, Reward = Tm, Result = type(Tm) == "table" and type(Tm.Egg) == "table" and Tm.Egg or nil };
end;
  local function gm(Xm) local Jm = Xm.Get();
    if xu > 0 then
      if Jm.Text == tostring(Xm.Spec.Text or "") then
      return Jm;
    end;
  end;
  Pu = true;
end;
  local function Xm(Jm) local Sm = gm(Jm);
    if not(Sm) then
    return;
  end;
  local am, Tm = Sm.Size, Sm.TextWrapped;
  Sm.TextWrapped = false;
  Sm.Size = U(100000, Tu(1, am.Y.Offset));
  Jm = Sm.TextBounds.X;
  Sm.Size = am;
  Sm.TextWrapped = Tm;
    if Jm > 0 then
    am = xu;
    return Jm / am;
  end;
  Pu = true;
end;
  local function Jm(Sm, am) local Tm = gm(Sm);
    if not(Tm) then
    return;
  end;
  Sm = Tm.Size;
  Tm.Size = U(Tu(1, fu(am * xu + 0.5)), 100000);
  am = Tm.TextBounds.Y;
  Tm.Size = Sm;
    if am > 0 then
    Tm = xu;
    return am / Tm;
  end;
  Pu = true;
end;
  local function U(fu, gm, Sm, am, Tm) local em, fm = ou, { Parent = fu, X = gm, Width = Sm, Height = Sm, Corner = 0.35, Background = "#000000", BackgroundTransparency = am, StrokeThickness = Gu, StrokeTransparency = 0, ZIndex = Tm };
  return em:Image(fm);
end;
  local function fu(Gu, gm, Sm, am) local Tm, em = ou, { Parent = Gu, X = gm, Width = Sm, Height = 1.2, Scale = 1.2, Wrap = false, Gradient = nu, TextStrokeTransparency = 1, ZIndex = am };
  return Tm:Text(em);
end;
  local function Gu(nu, gm, Sm, am, Tm) local em, fm = ou, { Parent = nu, X = gm, Width = Sm, Height = 1.2, Scale = 0.936, Wrap = false, Font = lu.RarityFont, TextStrokeTransparency = 1, StrokeTransparency = 0.08, StrokeThickness = Tm, ZIndex = am };
  return em:Text(fm);
end;
  local function nu(gm, Sm) gm.Set({ Visible = Sm.Icon ~= nil, Image = Sm.Icon or "", StrokeColor = Sm.Color });
end;
  local function gm(Sm, am) local Tm = am.Up == "SECRET" and lu.SecretGradient or am.Gradient;
  Sm.Set({ Text = am.Up, Color = Tm ~= nil and Wu or am.Color, Gradient = Tm, GradientRotation = am.Up == "SECRET" and lu.SecretRotation or nil });
end;
  local function Wu(Sm) local am = ou:Frame({ Name = "Slot", Background = "#000000", BackgroundTransparency = 0.74, Corner = 0.35, Width = 1, Height = 1, Visible = false });
  local Tm, em = { Frame = am, Icon = U(am, 0.25, 2.3, 0.45), Name = fu(am, su, 1), Rarity = Gu(am, su, 1, nil, Ru) }, ou;
  Tm.Detail = em:Text({ Parent = am, X = su, Y = 1.2, Width = Tu(1, Hu - pu - 0.5), Height = 1, Wrap = true });
  Tm.Status = ou:Text({ Parent = am, Width = 1, Height = 1.2, Wrap = false, Align = "Right", Color = o });
  Qu[Sm] = Tm;
  return Tm;
end;
  local function Sm() if Hu <= 0 then
  return;
end;
Pu = false;
local am, Tm = Tu(1, Hu - 5.8), Xm(wu.Rarity);
  if Tm then
  Zu = Tm + 0.1;
end;
Tm = Xm(wu.Name);
  if Tm then
  _u = math.min(Tm + 0.1, Tu(1, am - Zu - 0.24));
end;
wu.Name.Set({ Width = _u });
local em, fm = wu.Rarity.Set, { X = 5.8 + _u + 0.24 };
fm.Width = Tu(0.5, math.min(Zu, am - _u - 0.24));
em(fm);
wu.Info.Set({ Width = am });
em, fm = Tu(1, Hu - pu - 0.5), 0;
  for pu, _u in ipairs(Au) do
    if _u.Handle then
    pu = _u.Gap and 0.5 or 0;
    Tm = Jm(_u.Handle, Hu);
      if Tm then
      _u.Height = Tm;
    end;
    am = Tu(1, _u.Height or 1);
    _u.Handle.Set({ Y = fm + pu, Width = Hu, Height = am });
    fm += am + 0.11 + pu;
    else
    local pu = _u.Slot;
    Tm = Jm(pu.Detail, em);
      if Tm then
      pu.DU = Tm;
    end;
    local _u = math.clamp(pu.DU or 1, 1, 4);
    Tm = Xm(pu.Status);
      if Tm then
      pu.SU = Tm + 0.23;
    end;
    local Zu = math.min(em * 0.42, Tu(2.73, pu.SU or 2.73));
    local Jm = Tu(1, em - Zu - 0.24);
    Tm = Xm(pu.Rarity);
      if Tm then
      pu.RU = Tm + 0.1;
    end;
    local am = math.min(pu.RU or 3, Jm * 0.5);
    Tm = Xm(pu.Name);
      if Tm then
      pu.NU = Tm + 0.1;
    end;
    local Xm, Tm = math.min(Tu(1, pu.NU or 4), Tu(1, Jm - am - 0.24)), Tu(_u + 1.2, 2.3) + 0.36;
    Jm =(Tm - _u - 1.2) / 2;
    pu.Frame.Set({ Y = fm, Width = Hu, Height = Tm });
    local dm, pm = pu.Icon.Set, { };
    pm.Y =(Tm - 2.3) / 2;
    dm(pm);
    pu.Name.Set({ Y = Jm, Width = Xm });
    pu.Rarity.Set({ X = su + Xm + 0.24, Y = Jm, Width = Tu(0.5, am) });
    pu.Detail.Set({ Y = Jm + 1.2, Width = em, Height = _u });
    pu.Status.Set({ X = su + em - Zu, Y = Jm, Width = Tu(0.5, Zu) });
    fm += Tm + 0.22;
  end;
end;
fm = Tu(1, fm);
  if math.abs(fm - Bu) > 0.01 then
  Bu = fm;
  ou:SetContentLines(fm);
end;
end;
  local function pu(su, Bu) local _u = su ~= nil;
  ou:SetDock(_u and 5 or 0, { Gap = 0.22 });
    for Zu, Zu in next, wu, nil do
    Zu.Set({ Visible = _u });
  end;
    if not(_u) then
    return;
  end;
  nu(wu.Icon, su);
  local Zu, Xm = wu.Name.Set, { };
  Xm.Text = tu(su.Name);
  Zu(Xm);
  gm(wu.Rarity, su);
  Zu, _u = Bu.Result, #Bu.Items;
  Xm = vu(ju,("Fusing %d of 3 pets"):format(_u));
    if Zu then
    Xm =(Lm(x, "Result locked in, claim it at the machine"));
    else
      if Bu.Reward then
      Xm =(Lm(x, "Fuse finished, claim your egg"));
      else
        if Bu.Locked then
        local Jm = Bu.Duration > 1000000000 and Bu.Duration - V() or 0;
        Xm = Lm(R, Jm > 0 and "Fusing" .. cu .. lu.FormatClock(Jm) or "Fusing");
        else
      end;
    end;
  end;
  local lu, Jm, am = Zu and(tonumber(Zu.AssetScale) or 1), wu.Info.Set, { };
  am.Text = Lm(x, yu(Zu and ku(su, lu, Zu.Mutations) or ku(su, Bu.Items[1].Scale, Bu.Items[1].Mutations))) .. "\10" .. vu(ju, Zu and("%.2fx fused egg"):format(lu) or("%d/3 loaded"):format(_u)) .. "\10" .. Xm;
  Jm(am);
end;
  Ku = function() if not(ou) then
  return;
end;
Fu = 2;
table.clear(Au);
local lu, Ku = 0, 0;
  local function su(Bu, _u) lu += 1;
  local Zu = Uu[lu];
    if Zu then
    else
    Zu = ou:Text({ Name = "Line", Width = 1, Height = 1, Wrap = true, Visible = false });
    Uu[lu] = Zu;
  end;
  Zu.Set({ Visible = true, Text = Bu });
  Au[#Au + 1] = { Handle = Zu, Gap = _u };
end;
  local function Bu(_u, Zu) su(Lm(Zu, _u), #Au > 0);
end;
  local function _u(Zu) su(vu(o, Zu));
end;
  local function Zu(Xm, Jm) su(vu(o, Xm) .. "  " .. Jm);
end;
  local function Xm(Jm) Zu("Species", Lm(Jm.Hex, "[" .. Jm.Up .. "]") .. " " .. Lm(ju, tu(Jm.Name)));
end;
local Jm = zm();
  if Jm then
    if Jm.Result then
    local zm = Jm.Result;
    local am, Tm, em = Cu(zm.AssetCategory), tonumber(zm.AssetScale) or 1, Du(zm.Mutations);
    pu(am, Jm);
    Bu("FUSE RESULT (CONFIRMED)", x);
    Xm(am);
    Zu("Size", Lm(mm(Tm), qu(Tm)) .. Dm(jm(zm.AssetCategory, Tm)));
    zm = Yu(em);
    Zu("Mutation", zm ~= "" and zm or vu(ju, "Normal"));
    Zu("Income", Lm(x, yu(ku(am, Tm, em))));
    _u("The server picks this egg when the fuse starts, it will not change");
    else
      if #Jm.Items == 0 then
      pu();
      su(Lm(ju, "Machine is empty"));
      _u("Load 3 pets of the same species to see the result odds");
      else
      local Du = Jm.Items;
      local zm, am = Du[1].Category, Cu(Du[1].Category);
      pu(am, Jm);
      Bu(("FUSE MACHINE STATUS (%d/3 PETS)"):format(#Du), ju);
      Xm(am);
        for Cu = 1, 3, 1 do
        local Xm, Jm = Du[Cu], Qu[Cu] or Wu(Cu);
        Jm.Frame.Set({ Visible = true });
        Jm.Status.Set({ Text = "SLOT " .. Cu });
          if Xm then
          nu(Jm.Icon, am);
          local Wu, nu = Jm.Name.Set, { };
          nu.Text = tu(am.Name);
          Wu(nu);
          gm(Jm.Rarity, am);
          local Wu, tu, nu = Yu(Xm.Mutations), Jm.Detail.Set, { };
          nu.Text = Lm(Su, qu(Xm.Scale)) .. Dm(jm(Xm.Category, Xm.Scale)) .. cu .. Lm(x, yu(ku(am, Xm.Scale, Xm.Mutations))) .. cu ..(Wu ~= "" and Wu or vu(o, "Normal"));
          tu(nu);
          else
          Jm.Icon.Set({ Visible = false });
          Jm.Name.Set({ Text = vu(o, "Empty") });
          Jm.Rarity.Set({ Text = "" });
          Jm.Detail.Set({ Text = vu(o, "Add a pet to this slot") });
        end;
        Au[#Au + 1] = { Slot = Jm };
        Ku = Cu;
      end;
      local Wu = 0;
        for Cu, Cu in ipairs(Du) do
        Wu += Cu.Scale;
      end;
      local Cu = Wu / #Du;
      Zu("Average Scale", Lm(Su, qu(Cu)) .. Dm(jm(zm, Cu)));
      Bu("PREDICTED SIZE PROBABILITIES", x);
        if #Du == 3 then
        local Su, Wu, qu, tu = { Du[1].Scale, Du[2].Scale, Du[3].Scale }, { }, { }, 0;
          for Yu, nu in ipairs(Eu()) do
          Yu = nu.weight * bu(Su, nu.min, nu.max);
          tu += Yu;
          local Eu, Au = #Wu + 1, { Min = nu.min, Max = nu.max, Weight = Yu };
          Au.Color, Wu[Eu] = mm(nu.min), Au;
        end;
          table.sort(Wu, function(Yu, nu) return Yu.Weight > nu.Weight;
        end);
          for Yu, nu in ipairs(Wu) do
          local Eu, Au, bu = tu > 0 and nu.Weight / tu * 100 or 0, jm(zm, nu.Min), jm(zm, nu.Max);
          Yu, Su = Lm(nu.Color, um(nu)), Au and bu;
          local nu, jm = Su and cu .. vu(zu, iu(Au) .. " - " .. iu(bu)) or "", Eu >= 10 and x or Eu >= 1 and R;
          su(Yu .. nu .. cu .. Lm(jm or o,(Eu >= 1 and "%.1f%%" or "%.3f%%"):format(Eu)));
        end;
        Zu("Size Doubling", Lm(R,("%.2f%%"):format(ru * 100)) .. vu(o,(" per roll, x2 again and again up to %dx"):format(Im)));
        local zu, iu = 0, 0;
          for Yu, nu in ipairs(Wu) do
          Su, Yu = tu > 0 and nu.Weight / tu or 0, Tu(nu.Max - nu.Min, 1.0E-9);
          local tu, Eu = math.clamp((nu.Max - Cu) / Yu, 0, 1), ru;
          zu += Su *(tu + Eu *(math.clamp((nu.Max - Cu / 2) / Yu, 0, 1) - tu));
          Yu =(nu.Min + nu.Max) / 2;
          nu, tu =(1 - ru) * ku(am, Yu), ru;
          Eu = tu * ku(am, math.min(Yu * 2, Im));
          iu = iu + Su *(nu + Eu);
        end;
        Bu("RESULT PREDICTION", ju);
        Zu("Bigger Than Average Input", Lm(zu >= 0.5 and x or R,("%.1f%%"):format(zu * 100)));
        Zu("Expected Income", Lm(x, yu(iu)));
        Zu("Mutation", vu(ju, "Normal, input mutations are not kept"));
          for ju, zu in ipairs(Du) do
          qu[ju] = zu.Raw;
        end;
        Su = D[22];
        local ju = Su("Fuse", "PriceFor", qu);
          if type(ju) == "number" then
          Zu("Fuse Cost", Lm(R,(yu(ju):gsub("/s$", ""))));
        end;
        Su = Wu[1];
          if Su then
          Zu("Estimated Value", Lm(x, yu(ku(am, Su.Min)) .. " ~ " .. yu(ku(am, Su.Max))) .. cu .. vu(o, "at ") .. Lm(Su.Color, um(Su)));
            for R, R in ipairs(Wu) do
            Su = if R.Max > Su.Max then
            R
            else
            Su;
          end;
          Zu("Best Case", Lm(Su.Color, um(Su)) .. "  " .. Lm(x, yu(ku(am, Su.Max))));
        end;
        else
        _u(("Load %d more of the same species to see the odds"):format(3 - #Du));
      end;
    end;
  end;
  else
  pu();
  su(Lm(o, "Fuse machine data is not available yet"));
end;
Bu = lu + 1;
  for o = Bu, #Uu, 1 do
  Uu[o].Set({ Visible = false });
end;
  for o = Ku + 1, #Qu, 1 do
  Qu[o].Frame.Set({ Visible = false });
end;
Sm();
Fu = 2;
end;
  hu = function() if Fu > 0 or Pu then
    if Fu > 0 then
    Fu -= 1;
  end;
  pcall(Sm);
end;
end;
  Xu["Fuse Predictor"]:Surface({ Name = "Fuse Predictor", Layout = "free", Style = Nu(42), Build = function(o) ou = o;
  o:SetDock(5, { Gap = 0.22, DividerColor = L(170, 174, 184) });
  local L = o:Dock();
  wu.Icon, wu.Name, wu.Rarity, wu.Info = U(L, nil, 5, 0.26, 8), fu(L, 5.8, nil, 9), Gu(L, 5.8, nil, 9), o:Text({ Parent = L, X = 5.8, Y = 1.2, Height = 3.8, Wrap = false, ZIndex = 9 });
    o:OnResize(function(L, L, U) if L == Mu then
      if U == Ou then
      return;
    end;
  end;
  local x, R = L / Tu(U, 1), 0.9 / Tu(o:TextSize(), 1);
  Mu, Ou, Hu, xu, Fu, Ru = L, U, x, U, 2, R;
  wu.Rarity.Set({ StrokeThickness = Ru });
    for L, L in ipairs(Qu) do
    L.Rarity.Set({ StrokeThickness = Ru });
  end;
end);
Vu = true;
end
});
end;
end);
  S("22_prio#1", function() local L = Color3.fromRGB;
  local o = UDim2.fromOffset;
  local U = UDim2.fromScale;
  local x, R = UDim2.new, Enum;
  local ju = Color3.new(1, 1, 1);
  local Du = Color3.new(0, 0, 0);
  local zu = L(62, 64, 84);
  local Su = Vector2.new(0.5, 0.5);
  local Tu = Vector2.new(0, 0.5);
  local fu = Vector2.new(1, 0.5);
  local pu, Wu = R.TextXAlignment.Center, { };
  I:ly(Wu, 0, L(150, 255, 110), L(40, 200, 60));
  local lu = { };
  I:ly(lu, 0, L(70, 72, 90), L(46, 48, 62));
  local Gu = { };
  I:ly(Gu, 0, L(96, 100, 124), L(52, 54, 70));
  local Vu = { };
  I:ly(Vu, 0, { L(255, 240, 150), L(255, 176, 30) }, { L(245, 248, 255), L(160, 170, 190) }, { L(255, 200, 150), L(190, 110, 50) });
  local Ku = { };
  Ku.TextColor3 = L(196, 202, 222);
  Ku.TextTruncate = R.TextTruncate.AtEnd;
  local hu = Font.new("rbxassetid://12187365977", R.FontWeight.Bold);
  local wu, yu = Font.new("rbxasset://fonts/families/GothamSSm.json", R.FontWeight.Medium), { };
  local iu, ku, Cu = { "StealFilter", "Steal Filter Eggs", s.egg, 77, 255, 122, "Steal:filter" }, { "Butterfly", "Butterfly Bloom", s.net, 120, 230, 255, "Bloom" }, { "Place", "Auto Place Egg", s.pet, 255, 194, 77 };
  I:ly(yu, 0, iu, { "Star", "Shooting Star", "rbxassetid://118070800707365", 255, 238, 140 }, { "TundraFight", "Tundra Boss Fight", "rbxassetid://104395195274049", 140, 215, 255 }, { "Skyfall", "Skyfall", "rbxassetid://83094668121358", 120, 160, 255 }, { "Storm", "Storm Rush", "rbxassetid://83094668121358", 150, 200, 255 }, { "Market", "Black Market", "rbxassetid://110752639580758", 255, 90, 90 }, { "Eclipse", "Cosmic Eclipse", "rbxassetid://93377699933947", 199, 125, 255 }, { "Relic", "Alien Relics", "rbxassetid://99395515128275", 181, 255, 165 }, ku, { "StealWisp", "Steal Wisp Quest Eggs", "rbxassetid://117266037162644", 150, 255, 220, "Steal:wisp" }, { "StealIndex", "Steal Missing Index Eggs", "rbxassetid://72512465543867", 127, 216, 255, "Steal:index" }, Cu, { "Essence", "Auto Mutate", s.essence, 90, 235, 255, "Mutate" }, { "Fish", "Alien Fishing", "rbxassetid://99395515128275", 120, 200, 255 }, { "TundraForge", "Tundra Forge", "rbxassetid://131777461113935", 160, 220, 255 }, { "Tundra", "Tundra Frost Hearts", "rbxassetid://104395195274049", 120, 190, 255 }, { "Treadmill", "Treadmill", "rbxassetid://116351329433541", 255, 140, 70 });
  local iu, vu, Nu, qu, tu, Yu, cu, nu, su, Eu, ou, Qu, Uu, Au, Hu, xu, Ru, Mu, Ou = { }, { }, "ChilliLibrary/SAE_Priority.json", { }, false, 0;
    for Bu, _u in ipairs(yu) do
    iu[Bu], vu[_u[1]] = _u[1], _u;
  end;
  local Bu, _u = { }, D[20];
  _u.rank = Bu;
      local function Zu(Pu) for Fu, bu in ipairs(Pu) do
      Bu[vu[bu][7] or bu] = Fu;
    end;
    Bu["Steal:pick"], Bu.Combat = 0, Bu.Treadmill - 0.5;
    Bu.Machine, Bu.WispGo = Bu.Bloom + 0.1, Bu["Steal:wisp"] + 0.1;
    Pu = D[20];
    Bu.Steal = #Pu.pick > 0 and 0 or math.min(Bu["Steal:index"], Bu["Steal:wisp"], Bu["Steal:filter"]);
  end;
    local function Bu(Pu, Fu, bu) local ru = Instance.new(Pu);
      for Pu, Im in next, bu, nil do
      ru[Pu] = Im;
    end;
    ru.Parent = Fu;
    return ru;
  end;
    local function Pu(Fu, bu, ru) local Im = Fu:FindFirstChild("Paint") or Bu("UIGradient", Fu, { Name = "Paint" });
    Im.Color, Im.Rotation = ColorSequence.new(bu[1], bu[2]), ru or 90;
    return Im;
  end;
    local function Fu(bu, ru, Im) Im.BorderSizePixel = 0;
    return Bu(bu, ru, Im);
  end;
    local function bu(ru, Im) Bu("UICorner", ru, { CornerRadius = UDim.new(Im, 0) });
  end;
    local function ru(Im, Lm, um, jm) return Bu("UIStroke", Im, { Color = Lm or Du, Thickness = um or 1.5, Transparency = jm or 0, ApplyStrokeMode = R.ApplyStrokeMode.Border });
  end;
    local function Im(Lm, um) Bu("UIStroke", Lm, { Color = Du, Thickness = um, LineJoinMode = R.LineJoinMode.Round });
  end;
    local function Du(Lm, um, jm) local Dm = Bu("TextLabel", Lm, { BackgroundTransparency = 1, TextColor3 = ju, TextXAlignment = R.TextXAlignment.Left, TextYAlignment = R.TextYAlignment.Center, TextScaled = true, Text = "", FontFace = um });
      for Lm, um in next, jm, nil do
      Dm[Lm] = um;
    end;
    Bu("UITextSizeConstraint", Dm, { MaxTextSize = 18, MinTextSize = 1 });
    return Dm;
  end;
    local function Lm(um, jm) um:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize = jm;
  end;
      local function um(jm) for Dm, mm in next, qu, nil do
      local zm = nu[Dm];
      Pu(mm.Badge, Vu[zm] or Gu);
      mm.Number.Text, mm.Title.Text = tostring(zm), vu[Dm][2];
      mm.Stroke.Color, mm.Stroke.Transparency, mm.Paint.Enabled = zm == 1 and ju or zu, zm == 1 and 0 or 0.2, zm == 1;
      mm.Glow.BackgroundTransparency = Dm == Ou and os.clock() < Yu and 0.55 or 0.82;
      local Gu, gm = ipairs, mm.Btn;
        for Xm, Jm in Gu(gm) do
        local Sm = Xm == 1 and zm > 1 or Xm == 2 and zm < #cu;
        Jm.b.Active, Jm.b.BackgroundTransparency = Sm, Sm and 0 or 0.55;
        Pu(Jm.b, Sm and Wu or lu);
          for lu, lu in ipairs(Jm) do
          lu.BackgroundColor3 = Sm and ju or L(128, 132, 150);
        end;
        Jm.s.Visible = Sm;
      end;
      Gu = Ru;
      gm = o(Mu, Gu +(zm - 1) *(Hu + xu));
        if jm then
          if tu then
          z("TweenService"):Create(mm.Frame, TweenInfo.new(0.22, R.EasingStyle.Quad, R.EasingDirection.Out), { Position = gm }):Play();
          else
          mm.Frame.Position = gm;
        end;
        else
        mm.Frame.Position = gm;
      end;
      mm.Frame.ZIndex = Dm == Ou and 2 or 1;
    end;
  end;
      local function lu(Gu, jm, Dm) local function mm(zm) return math.floor(Dm * zm);
    end;
    local zm, gm, Xm, Jm, Sm, am = math.max(160, jm), mm(3.1), mm(5.2), math.max(6, mm(0.45)), mm(2.9), mm(0.45);
    Mu, Hu, xu = Jm, Sm, am;
    Ru = Mu + gm + xu;
    Jm, Sm, jm, am = zm - Mu * 2 - math.max(4, mm(0.3)), Eu, Eu, o(Mu, Mu);
    zm = o(Jm, gm);
    Sm.Position = am;
    jm.Size = zm;
    am = Uu;
    am.Size = o(Xm, mm(1.9));
    jm = ou;
    jm.Size = x(0, Jm - Xm - Mu, 0, math.floor(gm * 0.56));
    Sm, jm, am, zm = Qu, Qu, o(0, math.floor(gm * 0.58)), x(0, Jm - Xm - Mu, 0, math.floor(gm * 0.36));
    Sm.Position = am;
    jm.Size = zm;
    Lm(ou, mm(1.45));
    Lm(Qu, mm(0.82));
    Lm(Au, mm(0.95));
    Sm, Xm, gm, zm = math.floor(Hu * 0.56), math.floor(Hu * 0.74), math.floor(Hu * 0.6), mm(0.6);
    jm = zm + Sm + Xm + mm(1.1);
    am = math.max(20, Jm - jm - gm * 2 - mm(1.5));
      for Tm, Tm in next, qu, nil do
      Tm.Frame.Size, Tm.Badge.Size, Tm.Badge.Position = o(Jm, Hu), o(Sm, Sm), x(0, zm, 0.5, 0);
      Tm.IconBack.Size, Tm.IconBack.Position = o(Xm, Xm), x(0, zm + Sm + mm(0.5), 0.5, 0);
      Tm.Title.Position, Tm.Title.Size = x(0, jm, 0.14, 0), x(0, am, 0.42, 0);
      Tm.Sub.Position, Tm.Sub.Size = x(0, jm, 0.56, 0), x(0, am, 0.3, 0);
      Lm(Tm.Title, mm(1.1));
      Lm(Tm.Sub, mm(0.78));
      Lm(Tm.Number, math.floor(Sm * 0.7));
      Tm.Holder.Position = x(1, - zm, 0.5, 0);
      Tm.Holder:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, mm(0.4));
        for Lm, Lm in ipairs(Tm.Btn) do
        Lm.b.Size = o(gm, gm);
      end;
    end;
    um(false);
    tu = true;
    am = Ru;
    Xm, Jm = am + #cu *(Hu + xu) + Mu, su;
    Jm.Size = x(1, 0, 0, Xm);
    Gu:SetContentLines(Xm / Dm);
  end;
    local function Gu(tu, Hu) local xu, Ru = { }, { };
      for Mu, Mu in ipairs(type(tu) == "table" and tu or { }) do
        if vu[Mu] then
          if not(Ru[Mu]) then
          Ru[Mu] = true;
          xu[#xu + 1] = Mu;
        end;
      end;
    end;
      for Mu, Lm in ipairs(iu) do
        if not(Ru[Lm]) then
        tu = 1;
          for Ru = Mu - 1, 1, - 1 do
          local Mu = table.find(xu, iu[Ru]);
            if Mu then
            tu = Mu + 1;
            break;
          end;
        end;
        table.insert(xu, tu, Lm);
      end;
    end;
    cu, nu = xu, { };
      for tu, Ru in ipairs(xu) do
      nu[Ru] = tu;
    end;
      if Hu then
      return;
    end;
    j.wr(Nu, j.enc({ Version = 2, Order = xu, Fish2 = true, Ecl2 = true, Tun4 = true }));
      if su then
      pcall(um, true);
    end;
      pcall(function() Zu(xu);
      local tu = D[20];
        if tu.order then
        local tu = D[20];
        tu.order();
      end;
    end);
  end;
    local function tu(Hu) local xu, Ru = vu[Hu], { Btn = { } };
    local vu = L(xu[4], xu[5], xu[6]);
    Ru.Frame = Fu("Frame", su, { BackgroundColor3 = L(18, 18, 26), BackgroundTransparency = 0.05 });
    bu(Ru.Frame, 0.22);
    Ru.Stroke = ru(Ru.Frame, zu);
    Ru.Paint = Pu(Ru.Stroke, Vu[1], 45);
    Ru.Glow = Fu("Frame", Ru.Frame, { BackgroundColor3 = vu, BackgroundTransparency = 0.82, Size = U(1, 1) });
    bu(Ru.Glow, 0.22);
    local zu, Vu = Ru.Glow, { };
    Vu.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.7), NumberSequenceKeypoint.new(1, 1) });
    Bu("UIGradient", zu, Vu);
    Bu("ImageLabel", Ru.Frame, { BackgroundTransparency = 1, Image = "rbxassetid://90325592797235", ImageTransparency = 0.94, ScaleType = R.ScaleType.Tile, TileSize = o(46, 46), Size = U(1, 1) });
    Ru.Badge = Fu("Frame", Ru.Frame, { AnchorPoint = Tu, BackgroundColor3 = ju });
    bu(Ru.Badge, 0.3);
    ru(Ru.Badge);
    Ru.Number = Du(Ru.Badge, hu, { Size = U(1, 1), TextXAlignment = pu });
    Im(Ru.Number, 1.6);
    Ru.IconBack = Fu("Frame", Ru.Frame, { AnchorPoint = Tu, BackgroundColor3 = vu, BackgroundTransparency = 0.72 });
    bu(Ru.IconBack, 0.28);
    ru(Ru.IconBack, vu, 1, 0.45);
    Bu("ImageLabel", Ru.IconBack, { AnchorPoint = Su, BackgroundTransparency = 1, Image = xu[3], Position = U(0.5, 0.5), ScaleType = R.ScaleType.Fit, Size = U(0.82, 0.82) });
    Ru.Title = Du(Ru.Frame, hu, { });
    Im(Ru.Title, 1.5);
    Ru.Sub = Du(Ru.Frame, wu, Ku);
    Ru.Holder = Bu("Frame", Ru.Frame, { AnchorPoint = fu, AutomaticSize = R.AutomaticSize.XY, BackgroundTransparency = 1 });
    Bu("UIListLayout", Ru.Holder, { FillDirection = R.FillDirection.Horizontal, VerticalAlignment = R.VerticalAlignment.Center, SortOrder = R.SortOrder.LayoutOrder });
      for o = 1, 2, 1 do
      local R = Fu("TextButton", Ru.Holder, { AutoButtonColor = false, BackgroundColor3 = ju, LayoutOrder = o, Text = "" });
      zu = { b = R };
      bu(R, 0.32);
      ru(R);
        for Tu = 1, 2, 1 do
        Vu = Tu == 1;
        vu = Bu("Frame", R, { AnchorPoint = Su, BackgroundTransparency = 1, Position = x(0.5, 0, 0.5, Vu and 2 or 0), Size = U(0.56, 0.56), ZIndex = Vu and 2 or 3 });
          for xu = 1, 2, 1 do
          Tu = Fu("Frame", vu, { AnchorPoint = Su, BackgroundColor3 = Vu and L(18, 92, 30) or ju, Position = U(xu == 1 and 0.31 or 0.69, 0.5), Rotation =(xu == 1 and - 45 or 45) *(o == 1 and 1 or - 1), Size = x(0.64, 0, 0.22, 0), ZIndex = Vu and 2 or 3 });
          bu(Tu, 1);
            if not Vu then
            zu[xu] = Tu;
          end;
        end;
          if Vu then
          zu.s = vu;
        end;
      end;
      Ru.Btn[o] = zu;
        R.Activated:Connect(function() local x = nu[Hu];
        local zu = o == 1 and x - 1 or x + 1;
          if R.Active then
            if not(cu[zu]) then
            return;
          end;
          else
          return;
        end;
        local o = table.clone(cu);
        o[x] = o[zu];
        o[zu] = Hu;
        Gu(o);
        zu = nil;
        zu, Ou = os.clock() + 0.7, Hu;
        Yu = zu;
        um(true);
          task.delay(0.75, function() if Ou == Hu then
            if os.clock() >= Yu then
            pcall(um, false);
          end;
        end;
      end);
    end);
  end;
  qu[Hu] = Ru;
end;
Cu = j.dec(j.rd(Nu));
_u = type(Cu) == "table" and Cu.Version == 2 and type(Cu.Order) == "table";
  local function o(x, R, zu, Su) local Tu = table.find(x, R);
    if Tu then
    table.remove(x, Tu);
    local Tu = table.find(x, zu);
    local zu, Vu = table.insert, Tu and(Su and Tu + 1 or Tu);
    zu(x, Vu or #x + 1, R);
  end;
end;
  if _u and not(Cu.Fish2 and Cu.Ecl2 and Cu.Tun4) then
  ku = table.clone(Cu.Order);
    if not(Cu.Fish2) then
    o(ku, "Fish", "Treadmill");
  end;
  o(ku, "Eclipse", "Star", true);
  yu = { "TundraFight", "Tundra" };
    for x, x in ipairs(yu) do
      if not(table.find(ku, x)) then
      ku[#ku + 1] = x;
    end;
  end;
  o(ku, "Star", "StealFilter", true);
  o(ku, "TundraFight", "Star", true);
  o(ku, "Tundra", "Treadmill");
  Gu(ku);
  else
  Gu(_u and Cu.Order, true);
end;
  Xu.Priority:Surface({ Name = "Task Priority", ShowTitle = false, Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 6, MaxLines = 40, BackgroundTransparency = 1, TextColor = ju, TextStrokeTransparency = 0.7 }, Build = function(o) su = Bu("Frame", nil, { BackgroundTransparency = 1, Size = U(1, 0) });
  Eu = Bu("Frame", su, { BackgroundTransparency = 1 });
  ou = Du(Eu, hu, { Text = "TASK PRIORITY" });
  Pu(ou, Wu);
  Im(ou, 2);
  Qu = Du(Eu, wu, Ku);
  Qu.Text = "Top goes first. A carried egg is always delivered first.";
  Uu = Fu("TextButton", Eu, { AnchorPoint = fu, AutoButtonColor = false, BackgroundColor3 = ju, Position = U(1, 0.5), Text = "" });
  bu(Uu, 0.35);
  ru(Uu);
  Pu(Uu, { L(255, 196, 60), L(255, 60, 40) });
  Au = Du(Uu, hu, { Text = "RESET", Size = U(1, 1), TextXAlignment = pu });
  Im(Au, 1.5);
    Uu.Activated:Connect(function() Ou, Yu = nil, 0;
    Gu(iu);
  end);
  local L = cu;
    for U, U in ipairs(L) do
    tu(U);
  end;
  o:Attach(su, o:Root());
    o:OnResize(function(L, o, U) lu(L, o, math.max(8, U));
  end);
end
});
local L, o = { pick = "picked egg", index = "missing index egg", wisp = "wisp egg", filter = "filter egg", wait = "egg at daybreak" }, { Skyfall = "Skyfall", Storm = "Storm Rush", Market = "Black Market", Relic = "Alien Relics", Fish = "Alien Fishing", Star = "Shooting Star", Place = "Auto Place Egg", Mutate = "Auto Mutate", Bloom = "Butterfly Bloom", WispGo = "Wisp quest", Machine = "Butterfly machine", IslandWars = "Cursed Island Wars", Capture = "Capture The Egg", Tundra = "Tundra Boss", TundraFight = "Tundra Boss Fight", TundraForge = "Tundra Forge", Lab = "Abandoned Lab", Crossing = "Frozen Crossing", Stage = "Wait for the field", NightHome = "Night, safe zone", GoTo = "Go to egg", Combat = "Auto hit", Banjo = "Banjo cricket" };
local U = B("prio", Xu.Priority:Text("Task Queue", "Idle"));
  local function x(R, ju) if R.name == "Steal" then
  local Du;
    if ju then
    Du = ju;
    else
    local ju = D[20];
    Du = ju.stealKind;
  end;
  return "Steal " ..(L[Du] or "egg");
end;
return o[R.name] or R.name;
end;
local L = Lu({ name = "PrioInfo", gap = 1, info = true });
  L.on = function() local o = au("Farm");
  local R;
    if o then
    R = o;
    else
    local o = D[25];
    R = o.farmHud;
  end;
  return R;
end;
  L.fn = function() local L = D[20];
  local o, R, ju, Du = L.queue or { }, { }, D[4];
    if ju then
    Du = ju;
    else
    local zu, zu = D[20], os.clock() -(D[20].mvEnd or 0) < 2;
      if zu then
      L = D[20];
      Du = L.lastMV;
      else
      Du = zu;
    end;
  end;
  L, ju = Du or nil, ipairs;
    for zu, zu in ju(o) do
      if zu ~= L then
        if zu.name ~= "Stage" then
          if zu.name ~= "NightHome" then
          local Su, Tu, fu = #R + 1, zu.name == "Steal";
            if Tu then
            Du = D[20];
            fu = Du.stealNext;
            else
            fu = Tu;
          end;
          R[Su] = x(zu, fu or nil);
        end;
      end;
    end;
  end;
  ju, Du = L and x(L, L.name == "Steal" and type(L.plan) == "table" and L.plan.kind or nil) ..(L.idle and " (waiting)" or "");
    if ju then
    Du = ju;
    else
    L = nil;
    L, Du = D[20], os.clock() -(D[20].treadAt or 0) < 3 and "Treadmill";
  end;
  ju, o, L = Du or "Idle", D[20], D[20];
  o.doing = ju;
  L.next = R;
  U("Doing now: " .. ju .. " | Next 1: " ..(R[1] or "Nothing") .. " | Next 2: " ..(R[2] or "--") .. " | Next 3: " ..(R[3] or "--") ..(#R > 3 and " +" .. #R - 3 or ""));
end;
Zu(cu);
end);
  local function L(o) local U, x, R = ipairs, { }, D[1];
  I:ly(x, 0, R.Character or(E()), E());
    for R, R in U(x) do
      for U, U in ipairs(R and R:GetChildren() or { }) do
        if U:IsA("Tool") then
          if o(U) then
          return U;
        end;
      end;
    end;
  end;
end;
local o, U = { }, { };
local x, R = - 1000000000, false;
D[20].weaponId, D[20].weaponName = { }, { };
D[20].wVer = 0;
  local function ju(Du, zu, Su) if o[Du] == nil then
  U[#U + 1] = Du;
end;
o[Du] = zu;
local zu, Tu = D[20];
Tu, zu.weaponName[Du], D[20].weaponId[Su] = D[20], Su, Du;
Du = D[20];
Du.wVer = Du.wVer + 1;
end;
  local function Du() if R then
  return;
  elseif os.clock() - x < 5 then
  return;
end;
x = os.clock();
local x = D[34];
local zu, Su = x.Gears;
  if zu then
  x = D[34];
  Su = x.Gears.Directory;
  else
  Su = zu;
end;
  if type(Su) ~= "table" then
  return;
end;
  for x, Tu in next, Su, nil do
  zu = type(Tu) == "table" and Tu.BatControllerData;
    if zu or type(Tu) == "table" and Tu.ToolController == "Slap" or x == "Raygun" or tostring(x):lower():find("scrambl") then
    ju(x, zu and tonumber(zu.RangeBonus) or - 1, type(Tu) == "table" and Tu.DisplayName or x);
  end;
end;
  table.sort(U, function(x, zu) return o[x] > o[zu] or o[x] == o[zu] and x < zu;
end);
R = #U > 0;
end;
Du();
  local function x(R) return R:GetAttribute("GearName") or R.Name;
end;
  D[20].weaponIcon = function(R) local zu = D[34];
  local Su, Tu = zu.Gears;
    if Su then
    zu = D[34];
    Tu = zu.Gears.Directory;
    else
    Tu = Su;
  end;
  Su, zu = type(Tu) == "table";
    if Su then
    local fu = D[20];
    zu = Tu[fu.weaponId[R] or R];
    else
    zu = Su;
  end;
  return type(zu) == "table" and zu.Icon or nil;
end;
  D[20].ownedWeapons = function() Du();
  local R = D[67];
  local zu = R();
  local Su, Tu, fu, pu, Wu = type(zu) == "table" and type(zu.GearInventory) == "table" and table.clone(zu.GearInventory) or { }, { }, ipairs, { }, D[1];
  I:ly(pu, 0, Wu.Character, E());
    for zu, zu in fu(pu) do
      for fu, Wu in ipairs(zu and zu:GetChildren() or { }) do
        if Wu:IsA("Tool") then
        fu = x(Wu);
        Su[fu] = true;
          if o[fu] == nil then
            if Wu:GetAttribute("IsBat") == true then
            ju(fu, 0, fu);
          end;
        end;
      end;
    end;
  end;
  R = ipairs;
    for ju, ju in R(U) do
      if Su[ju] then
      pu = nil;
      pu, Tu[#Tu + 1] = D[20], D[20].weaponName[ju];
    end;
  end;
  return Tu;
end;
  local function R(ju) local zu, Su = o[x(ju)] ~= nil or ju:GetAttribute("IsBat") == true;
    if zu then
    Su = zu;
    else
    local zu = ju:GetAttribute("ItemType");
    Su =(if zu then
    not zu
    else
    not ju:GetAttribute("GearName")) and(ju.Name:lower():find("bat") or ju.Name:lower():find("sword") or ju.Name:lower():find("hammer"));
  end;
  return Su;
end;
  D[20].raygun = function(ju) return ju and x(ju) == "Raygun";
end;
  D[20].scrambler = function(ju) local zu, Su = ju and o[x(ju)] == - 1;
    if zu then
    local Tu = D[20];
    Su = not Tu.raygun(ju);
    else
    Su = zu;
  end;
  return Su;
end;
  local function ju(zu) local Su, Tu = V() >=(tonumber(zu:GetAttribute("CooldownEndTime")) or 0);
    if Su then
    local fu = D[20];
    Tu = not(fu.raygun(zu) and zu:GetAttribute("CooldownActive") == true);
    else
    Tu = Su;
  end;
  return Tu;
end;
D[20].wReady = ju;
local zu = { i = 1, at = 0 };
  D[20].bat = function() Du();
  local Du, Su, Tu, fu = { }, ipairs, { }, D[1];
  I:ly(Tu, 0, fu.Character or(E()), E());
  fu = nil;
  local pu = - 2;
    for Wu, lu in Su(Tu) do
    local Gu, Vu = ipairs, lu and lu:GetChildren() or { };
      for Ku, hu in Gu(Vu) do
        if hu:IsA("Tool") then
          if R(hu) then
          lu, Wu = o[x(hu)] or 0, D[25];
            if Wu.weap then
            Ku = D[25];
              if Ku.weap[x(hu)] then
                if not(Du[x(hu)]) then
                Du[x(hu)] = hu;
              end;
            end;
          end;
            if lu >= 0 then
              if fu then
                if lu > pu then
                fu, pu = hu, lu;
                else
              end;
              else
              fu, pu = hu, lu;
            end;
            else
          end;
          else
        end;
        else
      end;
    end;
  end;
  Tu = { };
    for R, R in ipairs(U) do
      if Du[R] then
      Tu[#Tu + 1] = Du[R];
    end;
  end;
    if #Tu == 0 then
    return fu, math.max(pu, 0);
  end;
    if #Tu > 1 then
      if zu.i > #Tu then
      zu.i = 1;
    end;
    Su, fu = zu.i % #Tu + 1, D[20];
    Su = if fu.raygun(Tu[Su]) then
      if ju(Tu[Su]) then
      Su
      else
      Su % #Tu + 1
      else
      Su;
      local U, R, fu = os.clock() - zu.at, zu.i == 2;
        if R then
        Du = D[25];
        fu = Du.swapT2;
        else
        fu = R;
      end;
      R = nil;
        if fu then
        R = fu;
        else
        local pu = D[25];
        R = pu.swapT;
      end;
      local pu, Wu = U >=(R or 0.35);
        if pu then
        Wu = pu;
        else
        fu = ju(Tu[zu.i]);
        Wu = if fu then
        not fu
        else
        ju(Tu[Su]);
      end;
        if Wu then
        zu.i, zu.at = Su, os.clock();
      end;
      else
      zu.i = 1;
    end;
    Du = Tu[zu.i];
    return Du, math.max(o[x(Du)] or 0, 0);
  end;
    S("31_bloom#1", function() local o, U = { Radiant = "Golden", Amethyst = "Purple", Sapphire = "Blue", Emerald = "Green" }, { Green = 1, Blue = 2, Purple = 3, Golden = 4 };
    local x = Lu({ name = "Bloom", mover = true, gap = 1, pri = 5, soft = true });
    local R, ju, Du = Xu["Butterfly Bloom"], { { "Green", "rbxassetid://107744695034799", "#5BE873" }, { "Blue", "rbxassetid://89995151383384", "#5FA2FF" }, { "Purple", "rbxassetid://121235713836098", "#C27BFF" }, { "Golden", "rbxassetid://98126365702697", "#FFD452" }, { "Essence", "rbxassetid://114750647204247", "#6FF0FF" } }, { texts = { }, shown = { } };
      R:Surface({ Name = "Butterflies", ShowTitle = false, Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 3.3, MaxLines = 3.3, AutoHeight = true, BackgroundTransparency = 0.35, TextColor = Color3.fromRGB(255, 255, 255), TextStrokeTransparency = 0.7 }, Build = function(zu) Du.st = zu:Text({ X = 0.7, Y = 0.15, Width = 1, Height = 1.1, Scale = 1, Wrap = false, Text = "Off", Color = "#FFFFFF", TextStrokeTransparency = 0.6 });
      local Su, Tu = { }, 24;
        for fu, pu in ipairs(ju) do
        local Wu = 0.7 +(fu - 1) * 4.7;
        Su[fu] = zu:Image({ X = Wu, Y = 1.35, Width = 1.85, Height = 1.85, Image = pu[2], BackgroundTransparency = 1 });
        Du.texts[pu[1]] = zu:Text({ X = Wu + 2.05, Y = 1.6, Width = 3, Height = 1.35, Scale = 1.2, Wrap = false, Text = "0", Color = pu[3], TextStrokeTransparency = 0.6 });
      end;
      zu:SetContentLines(3.3);
        function Du.lay() local fu, pu = { }, 0;
          for Wu, lu in ipairs(ju) do
          fu[Wu] = 2.05 + #(Du.shown[lu[1]] or "0") * 0.62;
          pu += fu[Wu];
        end;
        local Wu, lu = math.max(0.5,(Tu - 1.4 - pu) /(#ju - 1)), 0.7;
          for pu, Gu in ipairs(ju) do
          Su[pu].Set({ X = lu });
          local ju, Su = Du.texts, Gu[1];
          local Gu, Vu = ju[Su].Set, { X = lu + 2.05 };
          Vu.Width = fu[pu] - 2.05 + 0.3;
          Gu(Vu);
          lu += fu[pu] + Wu;
        end;
      end;
      local ju;
        zu:OnResize(function(zu, zu, Su) if zu ~= ju then
        ju = zu;
        Tu = zu / math.max(Su, 1);
        Du.lay();
      end;
    end);
  end
  });
    local ju = P(R, "Auto Butterfly Bloom", "bloom", false, function(zu) if not(zu) then
    uu(x);
  end;
end);
F(R, "Catch Mode", "bfMode", { "Stand", "Chase", "Circle", "Patrol" }, "Stand", nil, false, nil, ju);
F(R, "Catch Priority", "bfPri", { "Rarest", "Nearest" }, "Rarest", nil, false, "Only for Chase mode", ju);
local zu = { Golden = true, Purple = true, Blue = true, Green = true };
  local Su, Tu = b({ "Radiant Butterfly", "Amethyst Butterfly", "Sapphire Butterfly", "Emerald Butterfly" }, function(fu) return s[o[fu:match("^(%a+)")]];
end);
  Tu(R:Dropdown("Catch Butterflies", Su, { "Radiant Butterfly", "Amethyst Butterfly", "Sapphire Butterfly", "Emerald Butterfly" }, function(fu) zu = { };
    for pu, Wu in ipairs(fu) do
    pu = o[Wu:match("^(%a+)")];
      if pu then
      zu[pu] = true;
    end;
  end;
end, true, "Only for Chase mode", ju));
r(R, "Tween Speed  ", "bfSpeed", 100, 600, 320, "studs/s", 10, nil, nil, ju);
local fu, pu, Wu = { }, ipairs, { "Spawned", "Escaped" };
  for lu, lu in pu(Wu) do
  Su = D[39];
  ju = Su:FindFirstChild("RE/Butterflies/" .. lu);
    if ju then
      d(ju.OnClientEvent, function(Su, lu) local Gu = type(Su) == "table" and Su or type(lu) == "table" and lu;
        if Gu then
          if Gu.Id then
          fu[Gu.Id] = Gu;
        end;
      end;
    end);
  end;
end;
ju = D[39];
R = ju:FindFirstChild("RE/Butterflies/Removed");
  if R then
    d(R.OnClientEvent, function(ju) fu[ju] = nil;
  end);
end;
local ju, Su = 14, 0;
  pcall(function() ju = tonumber(require(X.Shared.Flags.ButterflyFlags).NetReach:Get()) or ju;
end);
  local function lu() local Gu = tonumber(workspace:GetAttribute("ButterflyBloomEndsAt"));
  return workspace:GetAttribute("Event_ButterflyBloom") == true and(if Gu then
  V() < Gu
  else
  not Gu);
end;
  local function Gu() local Vu = tonumber(workspace:GetAttribute("ButterflyBloomEndsAt"));
  return math.min(Vu and Vu - V() or 1 / 0, H());
end;
  local function Vu() local Ku = D[15];
  local hu, wu, yu = Ku(), Gu() > 25;
    if wu then
    yu = wu;
    else
      if hu then
      Ku = nil;
      Ku, yu = D[28],(hu.Position - D[28](7240, 74, - 364)).Magnitude < 300;
      else
      yu = hu;
    end;
  end;
  return yu;
end;
  local function Ku() local hu = D[54];
  return hu("Areas", "ButterflyBloom", "Bounds");
end;
  local function hu() local wu = D[67];
  local yu = wu();
  return yu and type(yu.Butterflies) == "table" and yu.Butterflies or { };
end;
  local function wu() local yu, iu = hu().NetClaimed == true;
    if yu then
    iu = yu;
    else
    local yu = D[1];
    iu = yu:GetAttribute("EnchantedTreeUnlocked") == true;
  end;
  return iu;
end;
local yu = D[20];
  yu.bloomWants = function() local yu = D[25];
  return yu.bloom and lu() and Vu() and wu();
end;
  local function yu(iu) local ku = D[20];
  ku.bfSay = iu;
end;
  local function iu(ku) return ku:GetAttribute("ButterflyNet") == true or ku:GetAttribute("ItemType") == "ButterflyNet" or ku.Name == "Butterfly Net";
end;
local ku = RaycastParams.new();
ku.FilterType = Enum.RaycastFilterType.Exclude;
  local function Cu(vu) local Nu, qu = { }, D[1];
  I:ly(Nu, 0, qu.Character, workspace:FindFirstChild("ButterflyBloomSwarm"));
  ku.FilterDescendantsInstances = Nu;
  local tu, tu, tu, Yu = D[28], D[28], workspace:Raycast(vu + D[28](0, 25, 0), D[28](0, - 120, 0), ku), D[8];
  qu = Yu();
  Yu = nil;
    if tu then
    Nu = D[28];
    Yu = Nu(vu.X, tu.Position.Y +(qu and qu.HipHeight or 2) + 1, vu.Z);
    else
    Yu = tu;
  end;
  return Yu or vu;
end;
  local function ku(vu) local Nu = D[54];
  local qu = Nu("Machines", "ButterflyStation", vu);
  vu = qu and(qu:FindFirstChild("Anchor") or qu);
  return vu and(vu:IsA("BasePart") and vu.Position or vu:IsA("Model") and vu:GetPivot().Position);
end;
  local function vu(Nu, qu) local tu, tu = D[1], D[1];
  pcall(D[1].RequestStreamAroundAsync, D[1], Nu);
  local tu, Yu, cu = D[26], D[27], D[28];
  tu(Yu(Nu + cu(0, 3, 4)));
  cu = os.clock() + 0.6;
    while os.clock() < cu and(qu()) do
    local qu, tu, Yu = D[26], D[27], D[28];
    qu(tu(Nu + Yu(0, 3, 4)));
    tu = D[23];
    tu();
  end;
end;
  local function Nu(qu) local tu = D[20];
    if tu.hideTread then
    local Yu = D[20];
    Yu.hideTread(20);
  end;
    if D[13](qu) then
    tu = D[14];
      if not(tu(qu)) then
      return false;
    end;
    else
    return false;
  end;
  tu = D[15];
  local Yu, cu = tu(), D[47];
  local nu, nu = D[28], cu() + D[28](0, 3, 0);
    if Yu then
    cu = D[16];
      if cu(Yu.Position) then
        if(Yu.Position - nu).Magnitude > 6 then
        tu = D[53];
        return tu(nu, qu, 250);
      end;
    end;
  end;
  return true;
end;
  local function qu(tu, Yu) local cu = D[1];
  local nu = cu.Character;
    local function su() local Eu = Yu();
    local Yu;
      if Eu then
      local ou = D[1];
      Yu = ou.Character == nu;
      else
      Yu = Eu;
    end;
    return Yu;
  end;
  cu = D[15];
  local Yu = cu();
    if Yu then
    cu = D[16];
      if cu(Yu.Position) then
        if not(Nu(su)) then
        return false;
      end;
    end;
  end;
  Yu = D[20];
  return Yu.reach(tu, su);
end;
  local function tu(Yu) local cu = ku("NetStand");
    if cu then
    local nu = D[20];
      if not(nu.enterTree(Yu)) then
      return false;
    end;
    else
    return false;
  end;
  local nu = false;
    for su = 1, 5, 1 do
      if not(Yu()) then
      break;
    end;
    vu(cu, Yu);
    su = D[9];
    local cu, Eu = su("RF/Butterflies/AskClaimNet");
    nu = cu and Eu == true;
      if nu then
      break;
    end;
    task.wait(0.8);
  end;
  Yu = D[20];
  Yu.leaveTree();
  return nu or hu().NetClaimed == true;
end;
local Yu;
  pcall(function() Yu = require(X.Controllers.Game.AdminAbuseClientController.Events.ButterflyBloom.Swarm);
end);
  local function cu(nu, su) local Eu, ou;
  local Qu = D[34];
  local Uu, Au, Hu = Qu.Cat, V(), { };
    local function xu(Ru, Mu, Ou) if typeof(Ou) ~= "Vector3" then
    return;
    else
    local Bu = zu;
      if not(Bu[Mu.Tier]) then
      return;
    end;
  end;
  local zu, zu, zu = D[25], D[25],(Ou - nu).Magnitude / D[25].bfSpeed -(D[25].bfPri ~= "Nearest" and(U[Mu.Tier] or 0) * 1000 or 0) -(Ru == su and 1 or 0);
  if if Eu then
  zu < ou
  else
    not Eu then
    Eu, ou = { id = Ru, p = Ou, f = Mu }, zu;
  end;
end;
  if Yu then
    if Yu.Each then
      pcall(function() local U = Yu;
        for zu, Yu in U.Each() do
        local U, nu = type(Yu) == "table" and Yu.Flight, type(Yu) == "table" and Yu.Body;
          if type(U) == "table" then
            if typeof(nu) == "Instance" then
            Yu = U.Id or zu;
            Hu[Yu] = true;
            xu(Yu, U, nu:IsA("BasePart") and nu.Position or nu:IsA("Model") and nu:GetPivot().Position);
          end;
        end;
      end;
    end);
  end;
end;
  if Uu and not next(Hu) then
    for U, zu in next, fu, nil do
      if not(Hu[U]) then
      local fu, Yu = pcall(Uu.PositionAt, zu, Au);
        if fu then
        xu(U, zu, Yu);
      end;
    end;
  end;
end;
  if Eu then
  local U, zu = pcall(Uu and Uu.VelocityAt, Eu.f, Au);
  local fu, Yu = U and typeof(zu) == "Vector3";
    if fu then
    Qu = D[28];
    Yu = Qu(zu.X, 0, zu.Z);
    else
    Yu = fu;
  end;
  U = nil;
    if Yu then
    U = Yu;
    else
    fu = D[33];
    U = fu;
  end;
  Eu.v = U;
end;
return Eu;
end;
  x.want = function() if not(lu()) then
  return yu("Waiting for the next Butterfly Bloom");
end;
  if not(wu()) then
  return yu("Needs the Enchanted Tree for the net, finish the wisp quest");
end;
  if H() <= 0 then
  return yu("Night, waiting");
end;
  if not(Vu()) then
  local U = I[118](math.max(Gu(), 0));
  return yu(("Bloom ends in %ds, not worth the trip"):format(I:Vy(U)));
end;
return Ku() or true;
end;
  x.run = function(U, zu) local fu = D[20];
    if not(fu.needBody()) then
    local Gu = D[20];
      if Gu.hideTread then
      local Gu = D[20];
      Gu.hideTread(20);
    end;
    return;
  end;
  fu = D[8];
  local Gu = fu();
    if not(hu().NetClaimed) then
    yu("Claiming the butterfly net");
      if D[13](zu) then
        if not(tu(zu)) then
        return yu("Could not claim the net");
      end;
      else
      return yu("Could not claim the net");
    end;
  end;
  local Vu, Ku = typeof(U) == "Instance" and U.Position;
    if Vu then
    Ku = Vu;
    else
    U = D[28];
    Ku =(U(7240, 74, - 364));
  end;
  Vu = D[15];
  local wu = Vu();
  local tu;
    if wu and(wu.Position - Ku).Magnitude > 300 then
      if os.clock() < Su then
      return yu("Ragdoll TP did not land, trying again soon");
    end;
    pcall(Gu.UnequipTools, Gu);
      if not(Nu(zu)) then
      return yu("Stuck on treadmill");
    end;
    Vu = D[15];
    wu = Vu();
      if wu then
      U = D[16];
        if U(wu.Position) then
        fu = D[17];
          if not(fu(zu, "Butterfly bloom")) then
          return;
        end;
      end;
    end;
      if not(Nu(zu)) then
      return yu("Stuck on treadmill");
    end;
    local Yu = D[28];
    local nu, su = Cu(Ku + Yu(0, 0, 6)), D[1];
    local Eu = su.Character;
      local function ou() local Qu = zu();
      local Uu;
        if Qu then
        local Au = D[1];
        Uu = Au.Character == Eu;
        else
        Uu = Qu;
      end;
      return Uu;
    end;
    Yu = false;
      for Qu = 1, 2, 1 do
      yu(("Ragdoll TP to the bloom (try %d/2)"):format(Qu));
        Yu = mu(function() return nu;
      end, ou);
        if Yu then
        break;
        elseif not(ou()) then
        break;
      end;
      task.wait(0.5);
    end;
    su = D[1];
      if su.Character ~= Eu then
      return yu("Reset, going back to the safe zone");
    end;
    Yu = Yu or(if zu() then
      if qu({ Pos = nu, Name = "the bloom" }, zu) then
      true
      else
      Yu
      else
      Yu);
      ou = D[1];
        if ou.Character ~= Eu then
        return yu("Reset, going back to the safe zone");
      end;
        if not Yu then
        Su = os.clock() + 10;
        return yu("Ragdoll TP did not land, trying again soon");
      end;
      tu = wu;
      else
      tu = wu;
    end;
    local Su, wu, Yu, nu = os.clock(), os.clock(), 0, D[61];
      local su, Eu = d(nu.Stepped, function() local ou = D[25];
        if ou.bfMode ~= "Stand" then
        return;
        elseif os.clock() - Yu < 0.5 then
        return;
      end;
      Yu = os.clock();
      local Yu, ou = ipairs, I[118](g:GetPlayers());
        for Qu, Uu in Yu(I:Vy(ou)) do
        Qu = D[1];
          for Yu, Yu in ipairs(Uu ~= Qu and Uu.Character and Uu.Character:GetChildren() or { }) do
            if Yu:IsA("BasePart") then
              if Yu.CanCollide then
              Yu.CanCollide = false;
            end;
          end;
        end;
      end;
    end), math.huge;
    local Yu = os.clock();
      local function ou(Qu) if Qu.Magnitude < Eu - 2 or Qu.Magnitude < 8 then
      local Uu, Au, Hu = Qu.Magnitude, os;
      Hu, Eu = Au.clock(), Uu;
      Yu = Hu;
      return;
    end;
      if os.clock() - Yu > 1.5 then
      Eu = 1 / 0;
      local Yu, Eu = D[26], D[27];
      Yu(Eu(tu.Position + Qu.Unit * math.min(30, Qu.Magnitude) + D[28](0, 6, 0)));
    end;
  end;
  Vu, fu = 0;
  local Yu, Eu, Qu = 0;
  U, nu = 0;
    while zu() and(lu()) and H() > 0 do
    local Uu = D[15];
    tu = Uu();
    Uu = D[8];
    Gu = Uu();
      if tu and Gu then
        if(tu.Position - Ku).Magnitude > 600 then
        break;
      end;
      else
      break;
    end;
      if tu.Anchored then
        if not(D[13](zu)) then
        break;
      end;
    end;
      if os.clock() >= Vu or not(fu and fu.Parent) then
      Vu, fu = os.clock() + 0.5,(L(iu));
      else
    end;
      if fu then
      Uu = D[1];
        if fu.Parent ~= Uu.Character then
        pcall(Gu.EquipTool, Gu, fu);
      end;
    end;
    Uu = D[25];
    local zu, fu = Uu.bfMode == "Chase";
      if zu then
      fu = zu;
      else
      Uu = D[25];
      fu = Uu.bfMode == "Stick";
    end;
      if fu or os.clock() >= Yu then
      Yu, Qu = os.clock() + 0.1, cu(tu.Position, Eu);
      else
    end;
    Eu = Qu and Qu.id;
    zu = D[25];
    fu, Uu = zu.bfMode == "Stick" and "Chase";
      if fu then
      Uu = fu;
      else
      zu = D[25];
      Uu = zu.bfMode;
    end;
      if os.clock() >= U then
      U = os.clock() + 0.5;
      yu(Uu == "Chase" and "Chasing butterflies" or "Catching butterflies");
      else
    end;
      if Uu == "Chase" then
      Gu.PlatformStand = false;
      zu, fu = Qu and Qu.p;
        if zu then
        fu = zu;
        else
        local Vu = D[28];
        fu = Cu(Ku + Vu(0, 0, 6));
      end;
      local Vu = D[28];
      local yu, iu = Vu(fu.X - tu.Position.X, 0, fu.Z - tu.Position.Z), tu.AssemblyLinearVelocity;
        if nu then
        else
        Vu = D[20];
        local Yu, cu = Vu.normalWalk;
          if Yu then
          local Eu = D[20];
          cu = Eu.normalWalk(Gu);
          else
          cu = Yu;
        end;
        nu = cu or math.max(Gu.WalkSpeed, 16);
      end;
        if Qu and yu.Magnitude <= 40 then
        Vu = D[28];
        local Yu, cu, Eu = Vu(fu.X, math.max(Cu(fu).Y, fu.Y - ju + 4), fu.Z), Qu.v.Magnitude > 1 and Qu.v.Unit or yu.Magnitude > 0.5 and yu.Unit;
          if cu then
          Eu = cu;
          else
          local ju = D[28];
          Eu = ju(tu.CFrame.LookVector.X, 0, tu.CFrame.LookVector.Z);
        end;
        local ju, cu = D[26], D[27];
        ju(cu(Yu, Yu + Eu));
        tu.AssemblyLinearVelocity = Qu.v;
        Gu.WalkSpeed = math.max(Qu.v.Magnitude, 16);
        Gu:MoveTo(Yu + Qu.v);
        wu = os.clock();
        else
          if yu.Magnitude > 2 then
          local ju, ju = D[25], math.clamp(yu.Magnitude * 8, 16, D[25].bfSpeed);
          Gu.WalkSpeed = ju;
          Gu:MoveTo(tu.Position + yu);
          local Yu;
          Yu, tu.AssemblyLinearVelocity = D[28], yu.Unit * ju + D[28](0, iu.Y, 0);
          Yu = D[28];
          wu = if Yu(iu.X, 0, iu.Z).Magnitude > ju * 0.3 then
          os.clock()
          else
          wu;
          else
          Gu:MoveTo(tu.Position);
          wu = os.clock();
        end;
      end;
        if os.clock() - wu > 0.5 then
        wu = os.clock();
        Gu.Jump = true;
        else
      end;
      ou(yu);
      Vu = D[23];
      Vu();
      continue;
    end;
    Gu.PlatformStand = true;
    zu = D[28];
    local ju, Vu = Cu(Ku + zu(0, 0, 6)), os.clock() - Su;
      if Uu == "Patrol" then
      fu, zu = D[28];
      zu, ju = D[25], Cu(Ku + fu(math.sin(Vu * D[25].bfSpeed / 180) * 170, 0, 0));
      else
        if Uu == "Circle" then
        local Su, wu, yu = D[28];
        wu, yu, ju = D[25], D[25], Cu(Ku + Su(math.cos(Vu * D[25].bfSpeed / 25 / 4) * 25, 0, math.sin(Vu * D[25].bfSpeed / 25 / 4) * 25));
        else
      end;
    end;
    Vu = ju - tu.Position;
      if Uu == "Stand" then
      ou(Vu);
    end;
      if Vu.Magnitude > 8 then
      Uu = nil;
      Uu, tu.AssemblyLinearVelocity = D[25], Vu.Unit * math.min(D[25].bfSpeed, Vu.Magnitude / 0.05);
      else
      zu, fu = D[26], D[27];
      zu(fu(ju));
    end;
    zu = D[23];
    zu();
  end;
  su:Disconnect();
    if Gu then
    Gu.PlatformStand = false;
    U = D[33];
    Gu:Move(U);
      if nu then
      Gu.WalkSpeed = nu;
    end;
  end;
end;
  x.on = function() local U = D[25];
  return U.bloom;
end;
  x.ready = function() local U = D[20];
  return U.bloomWants() and H() > 0;
end;
local U = Lu({ name = "BloomInfo", gap = 1 });
  U.on = function() return au("Event");
end;
  U.fn = function() local U = hu();
  local ju, zu = U.Counts or { }, D[20];
  local Su = zu.bfRec or { };
    local function fu(Gu) Gu = math.max(0, math.floor(Gu + 0.5));
    return("%d:%02d"):format(Gu // 60, Gu % 60);
  end;
  local Gu, Vu = tonumber(workspace:GetAttribute("ButterflyBloomEndsAt")), V();
  local Ku, wu = workspace:GetAttribute("Event_ButterflyBloom") == true and(Gu and "Butterfly Bloom live, " .. fu(Gu - Vu) .. " left" or "Butterfly Bloom live") or "Waiting for Butterfly Bloom", D[25];
  Gu = wu.bloom;
  fu, Vu = if Gu then
  not Gu
  else
  "Off  |  " .. Ku;
    if fu then
    Vu = fu;
    else
    Gu, zu = D[4] == x;
      if Gu then
      wu = D[20];
      zu = wu.bfSay;
      else
      zu = Gu;
    end;
      if zu then
      local x = D[20];
      Vu = x.bfSay .. "  |  " .. Ku;
      else
      Vu = zu;
    end;
  end;
  local x, zu = Vu or Ku, { };
  zu.Green = ju.Green;
  zu.Blue = ju.Blue;
  zu.Purple = ju.Purple;
  zu.Golden = ju.Golden;
  zu.Essence = U.Essence;
    O("bst", function() if not(Du.st) then
    return;
  end;
  Du.st.Set({ Text = x });
  local U;
    for x, ju in next, Du.texts, nil do
    local fu = Su[x] and("%d/%d"):format(zu[x] or 0, Su[x]) or tostring(zu[x] or 0);
      if Du.shown[x] ~= fu then
      Du.shown[x] = fu;
      ju.Set({ Text = fu });
      U = true;
      else
    end;
  end;
    if U then
    Du.lay();
  end;
end);
end;
local U, x, ju = Xu["Butterfly Bloom"], false, false;
  local function Du() local zu, Su = D[25], D[25];
  zu.bfTrade, Su.bfSmart = x and not ju, x and ju;
  Z();
end;
  local zu, Su = U:Toggle("Auto Trade Up", false, function(fu) x = fu;
  Du();
end), { };
  R, pu = { "Emerald To Sapphire", "Sapphire To Amethyst", "Amethyst To Radiant" }, function(x) Su = { };
    for fu, Gu in ipairs(x) do
    fu = Su;
    fu[#fu + 1] = o[Gu:match("^(%a+)")];
  end;
end;
U:Dropdown("Trade Up Tiers", R, { }, pu, true, nil, zu);
  U:Toggle("Smart Trade For Essence", false, function(o) ju = o;
  Du();
end, nil, zu);
P(U, "Auto Craft Essence", "bfCraft", false);
local o, U = { Green = 10, Blue = 10, Purple = 50 }, { Green = 240, Blue = 115, Purple = 40, Golden = 1 };
  pcall(function() local x, R = require(X.Shared.Flags.ButterflyFlags), { Green = "GreenToBlueCost", Blue = "BlueToPurpleCost", Purple = "PurpleToGoldenCost" };
    for ju, Du in next, R, nil do
    o[ju] = tonumber(x[Du]:Get()) or o[ju];
  end;
    for R in next, U, nil do
    U[R] = tonumber(x["Essence" .. R]:Get()) or U[R];
  end;
end);
Wu = D[20];
Wu.bfRec = U;
    local function x(R) for ju, Du in next, U, nil do
      if(R[ju] or 0) < Du then
      return false;
    end;
  end;
  return true;
end;
  local function R(ju) local Du, zu, fu, pu = ju.Green or 0, ju.Blue or 0, ju.Purple or 0, ju.Golden or 0;
    for Wu = 60, 1, - 1 do
    ju = math.max(0, Wu * U.Golden - pu);
    local pu = math.max(0, Wu * U.Purple + o.Purple * ju - fu);
    local fu = math.max(0, Wu * U.Blue + o.Blue * pu - zu);
      if Du >= Wu * U.Green + o.Green * fu then
      return { Green = fu, Blue = pu, Purple = ju };
    end;
  end;
end;
local ju = Lu({ name = "Machine", mover = true, gap = 20, pri = 6, soft = true });
  ju.on = function() local Du = D[25];
  local zu, fu = Du.bfTrade;
    if zu then
    fu = zu;
    else
    Du = D[25];
    fu = Du.bfSmart;
  end;
  zu = nil;
    if fu then
    zu = fu;
    else
    Du = D[25];
    zu = Du.bfCraft;
  end;
  return zu;
end;
  ju.want = function() if lu() then
  return;
  else
  local Du = D[1];
    if Du:GetAttribute("EnchantedTreeUnlocked") ~= true then
    return;
  end;
end;
local Du, zu = hu().Counts or { }, D[25];
  if zu.bfCraft then
    if x(Du) then
    return true;
  end;
end;
zu = D[25];
  if zu.bfSmart then
  local fu = R(Du);
  return fu and fu.Green + fu.Blue + fu.Purple > 0 or nil;
end;
local fu, pu = ipairs, Su;
  for Wu, Wu in fu(pu) do
  zu = D[25];
    if zu.bfTrade then
    local zu, zu = D[25],(Du[Wu] or 0) -(D[25].bfCraft and U[Wu] or 0);
      if zu >= o[Wu] then
      return true;
    end;
  end;
end;
end;
  local function Du(zu) local fu = D[1];
    if fu:GetAttribute("InEnchantedTree") then
    return true;
  end;
  fu = D[54];
  local pu = fu("Build", "EnchantedTreeInterior", "Markers", "EnterTrigger", "EnchantedTreeEntrance", "EnchantedTreePrompt");
  fu = pu and pu.Parent;
  local Wu = fu and(fu:IsA("Attachment") and fu.WorldPosition or fu:IsA("BasePart") and fu.Position);
    if not(Wu) then
    return false;
  end;
  fu = D[1];
  local lu = fu.Character;
    local function Gu() local Vu = zu();
    local zu;
      if Vu then
      local Ku = D[1];
      zu = Ku.Character == lu;
      else
      zu = Vu;
    end;
    return zu;
  end;
    if not(Nu(Gu)) then
    return false;
  end;
  fu = D[15];
  local zu = fu();
    if zu then
    fu = D[16];
      if fu(zu.Position) then
      local Vu = D[17];
        if not(Vu(Gu, "Enchanted Tree", 0.3)) then
        return false;
      end;
    end;
  end;
    if not(Nu(Gu)) then
    return false;
  end;
  fu = D[28];
  zu = Wu + fu(0, 0, - 12);
    for Vu = 1, 2, 1 do
    Vu = D[15];
    fu = Vu();
      if fu then
        if Gu() then
          if H() > 0 then
            if not((fu.Position - zu).Magnitude > 500) then
            break;
          end;
          else
          break;
        end;
        else
        break;
      end;
      else
      break;
    end;
    Vu = D[11];
    Vu("Ragdoll TP to the Enchanted Tree");
    Vu = D[28];
    mu(zu + Vu(0, 3, 0), Gu);
  end;
  fu = D[1];
    if fu.Character ~= lu then
    return false;
  end;
  fu = D[15];
  local lu = fu();
    if lu then
      if(lu.Position - zu).Magnitude > 60 then
        if not(qu({ Pos = zu, Name = "the tree" }, Gu)) then
        return false;
      end;
    end;
  end;
    for Vu = 1, 4, 1 do
    fu, Vu, Gu = D[26], D[27], D[28];
    fu(Vu(Wu + Gu(0, 3, - 6)));
    pcall(fireproximityprompt, pu);
    Vu = os.clock() + 4;
      while true do
      zu, lu = os.clock() < Vu;
        if zu then
        local fu = D[1];
        lu = not fu:GetAttribute("InEnchantedTree");
        else
        lu = zu;
      end;
        if not lu then
        break;
      end;
      local zu = D[23];
      zu();
    end;
    Vu = D[1];
      if Vu:GetAttribute("InEnchantedTree") then
      return true;
    end;
  end;
  return false;
end;
Tu = D[20];
Tu.enterTree = Du;
local zu = D[20];
  zu.leaveTree = function() local zu = D[54];
  local Tu = zu("Build", "EnchantedTreeInterior", "Markers", "ExitTrigger");
    if Tu then
      if Tu:IsA("BasePart") then
      zu = D[1];
        if not(zu:GetAttribute("InEnchantedTree")) then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  local fu, pu = D[26], D[27];
  fu(pu(Tu.Position + Tu.CFrame.LookVector *(Tu.Size.Z / 2 + 3)));
  zu = D[23];
  zu();
  pu = D[26];
  pu(Tu.CFrame);
  fu = os.clock() + 1.5;
    while true do
    zu = D[1];
      if not(zu:GetAttribute("InEnchantedTree") and os.clock() < fu) then
      break;
    end;
    pu = D[23];
    pu();
  end;
  fu = D[1];
    if fu:GetAttribute("InEnchantedTree") then
    zu = D[15];
    K(zu(), Tu);
  end;
end;
  local function K(zu, Tu, fu, ...) local pu = ku(Tu);
    if not(pu) then
    return false;
  end;
    for Tu = 1, 3, 1 do
    vu(pu, fu);
    Tu = D[9];
    local fu, pu, Wu = Tu(zu, ...);
      if fu then
        if pu ~= false then
        return true;
      end;
    end;
      if not(tostring(Wu):lower():find("closer")) then
      return false;
    end;
  end;
  return false;
end;
  ju.run = function(ju, zu) ju = D[20];
    if not(ju.needBody()) then
    return;
  end;
    if D[13](zu) then
      if not(Du(zu)) then
      ju = D[11];
      return ju("Could not enter the tree", "warn");
    end;
    else
    local Du = D[11];
    return Du("Could not enter the tree", "warn");
  end;
  ju = D[25];
  local Du, Tu = ju.bfSmart and R(hu().Counts or { }), ipairs;
  ju = Du and { "Green", "Blue", "Purple" } or { };
    for R, fu in Tu(ju) do
    R = Du[fu];
      for pu = 1, R, 1 do
      pu = D[25];
        if pu.bfSmart then
          if zu() then
            if not(K("RF/Butterflies/AskTradeUp", "ButterflyMachine", zu, fu)) then
            break;
          end;
          else
          break;
        end;
        else
        break;
      end;
      task.wait(0.15);
    end;
  end;
  ju, Du = ipairs, D[25];
  Tu = Du.bfSmart and { } or Su;
    for R, Su in ju(Tu) do
      while true do
      R = D[25];
      local ju, Tu = R.bfTrade and zu() and(hu().Counts or { })[Su];
        if ju then
        Du = nil;
        Du, Tu = D[25], hu().Counts[Su] -(D[25].bfCraft and U[Su] or 0) >= o[Su];
        else
        Tu = ju;
      end;
        if not Tu then
        break;
      end;
        if not(K("RF/Butterflies/AskTradeUp", "ButterflyMachine", zu, Su)) then
        break;
      end;
      task.wait(0.15);
    end;
  end;
    for o = 1, 50, 1 do
    Du = D[25];
      if Du.bfCraft then
        if zu() then
          if not(x(hu().Counts or { })) then
          break;
        end;
        else
        break;
      end;
      else
      break;
    end;
      if not(K("RF/Butterflies/AskCraftEssence", "MutationShrine", zu)) then
      break;
    end;
    task.wait(0.3);
  end;
  zu = D[20];
  zu.leaveTree();
end;
end);
  S("31_bloom#2", function() local K, o = Lu({ name = "Wisp", gap = 3 }), Xu["Butterfly Bloom"];
  local U = B("wt", o:Text("Wisp Status", "Off"));
  P(o, "Auto Wisp", "wisp", false);
  P(o, "Auto Banjo Cricket", "banjo", false);
  o = D[20];
  o.wispSay = U;
  o = D[20];
  local x = o.nostat;
    K.on = function() local R = D[25];
    return R.wisp or au("Event");
  end;
  o = D[34];
  local R = o.Wisp;
    local function ju() local Du = D[67];
    local zu = Du();
    Du = zu and zu.WispCompanion;
    return zu, type(Du) == "table" and Du or nil;
  end;
    local function Du(zu) if zu then
      if zu.Accepted then
        if zu.Unlocked then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  return(type(R) == "table" and R.List or { })[tonumber(zu.Stage) or 1];
end;
  local function zu(Su, Tu) return type(Su.Progress) == "table" and tonumber(Su.Progress[Tu.Id]) or 0;
end;
  local function Su(Tu, fu) return type(Tu.Claimed) == "table" and Tu.Claimed[fu.Id];
end;
local Tu = { };
  local function fu(pu) if not(Tu[pu]) then
  local Wu = { };
      pcall(function() for lu, lu in ipairs(require(X.Data.Areas.Configs[pu]).DropTable) do
      Wu[tostring(lu[1] or lu.Category)] = true;
    end;
  end);
  Tu[pu] = Wu;
end;
return Tu[pu];
end;
local Tu = { at = 0 };
  local function pu(Wu) if Tu.q == Wu then
    if os.clock() - Tu.at < 2 then
    local lu = Tu;
    return lu;
  end;
end;
local lu = D[67];
local Gu, Vu = lu(), fu(type(Wu.Match) == "table" and Wu.Match.AreaId);
local fu, Ku, hu = N(Gu or { }), { }, { };
  for N, wu in next, Gu and type(Gu.Inventory) == "table" and Gu.Inventory or { }, nil do
  lu = type(wu) == "table" and(wu.Category or wu.AssetCategory);
  lu = lu and tostring(lu);
    if lu then
      if Vu[lu] then
        if not(wu.IsFavorite) then
          if not(wu.InFuse) then
            if not(fu[N]) then
            Ku[lu] = Ku[lu] or { };
            table.insert(Ku[lu], N);
            hu[lu] =(hu[lu] or 0) + 1;
          end;
        end;
      end;
    end;
  end;
end;
  for N, N in pairs(Q()) do
  fu = type(N) == "table" and tostring(N.AssetCategory);
    if fu then
      if Vu[fu] then
      hu[fu] =(hu[fu] or 0) + 1;
    end;
  end;
end;
Tu = { q = Wu, at = os.clock(), supply = 0 };
  for N, Wu in next, Ku, nil do
    if #Wu >= 3 then
    fu, Vu = Tu, Tu;
    fu.ready = { Wu[1], Wu[2], Wu[3] };
    Vu.cat = N;
  end;
end;
  for N, fu in next, hu, nil do
  N = Tu;
  N.supply = math.max(Tu.supply, fu);
end;
lu = Tu;
return lu;
end;
  local function N(fu) local Wu, Wu = ju();
  local lu = Du(Wu);
    if lu then
      if Su(Wu, lu) then
      return false;
    end;
    else
    return false;
  end;
  local Gu = type(lu.Match) == "table" and lu.Match or { };
    if lu.Event == "PetFused" then
    return fu.a == Gu.AreaId and pu(lu).supply < 3;
  end;
    if lu.Event ~= "EggSecured" then
    return false;
    elseif zu(Wu, lu) >=(tonumber(lu.Target) or 1) then
    return false;
  end;
    for lu, Vu in next, Gu, nil do
      if lu == "AreaId" then
        if Vu ~= fu.a then
        return false;
      end;
      elseif lu == "Rarity" then
      Wu = v(fu.cat);
      Wu = Wu and Wu.Rarity;
        if Wu then
          if not(Wu.DisplayName == Vu) then
            if not(Wu._id == Vu) then
            return false;
          end;
        end;
        else
        return false;
      end;
      else
      return false;
    end;
  end;
  return true;
end;
local fu = D[20];
  fu.wispSteals = function() local fu = D[25];
    if not(fu.wisp) then
    return false;
  end;
  local Wu, Wu = ju();
  fu = Du(Wu);
    if fu then
      if Su(Wu, fu) then
      return false;
    end;
    else
    return false;
  end;
    if fu.Event == "EggSecured" then
    return zu(Wu, fu) <(tonumber(fu.Target) or 1);
  end;
  return fu.Event == "PetFused" and pu(fu).supply < 3;
end;
o = D[20];
local fu, Wu = o.wantEgg, D[20];
  Wu.wantEgg = function(o) local Wu = D[25];
    if Wu.wisp then
      if N(o) then
      return "wisp";
    end;
  end;
  return fu and(fu(o));
end;
  local function N(...) local o = D[54];
  local fu = o("Build", ...);
  return fu and(fu:IsA("BasePart") and fu.Position or fu:IsA("Model") and fu:GetPivot().Position);
end;
  local function o(fu) local Wu = D[67];
  local lu = Wu();
    if not(lu) then
    return;
  end;
    if lu.FusionLocked then
      if type(lu.FusionEggReward) == "table" then
      Wu = D[9];
      Wu("RF/Fusery/FinishReveal");
    end;
    return U("Fusing for the wisp quest");
  end;
  Wu = pu(fu);
    if not(Wu.ready) then
    return U(Wu.supply >= 3 and "Hatching eggs for the fuse quest" or "Stealing eggs for the fuse quest");
  end;
  local pu, Gu = { }, { };
    for Vu, Vu in ipairs(Wu.ready) do
    pu[Vu] = true;
  end;
  local Vu, Ku = ipairs, type(lu.FusionSlots) == "table" and lu.FusionSlots or { };
    for hu, wu in Vu(Ku) do
      if pu[wu] then
      Gu[wu] = true;
      else
      hu = D[9];
      hu("RF/Fusery/EjectPet", wu);
      task.wait(0.35);
    end;
  end;
    if lu.FusionInfoAcknowledged == false then
    Vu = D[9];
    Vu("RF/Fusery/ConfirmBriefing");
    task.wait(0.35);
  end;
  lu, Vu = ipairs, Wu.ready;
    for pu, pu in lu(Vu) do
      if not(Gu[pu]) then
      fu = D[9];
      fu("RF/Fusery/LoadPet", pu);
      task.wait(0.35);
    end;
  end;
  Ku = D[9];
  Ku("RF/Fusery/BeginFuse");
  Tu.at = 0;
  fu = D[74];
  U("Fusing 3 " .. fu(Wu.cat) .. " for the wisp quest");
end;
  K.fn = function() local K, Tu = ju();
    if not(Tu) then
    return U("Reading quest");
  end;
  local ju = type(R) == "table" and tonumber(R.StageCount) or 4;
    if Tu.Unlocked then
    _("wst", x, { Stage =("%d / %d"):format(ju, ju), Progress = "Complete" });
    return U("Done, the Enchanted Tree is open");
  end;
    if not(Tu.Accepted) then
    _("wst", x, { Stage =("0 / %d"):format(ju), Progress = "Not accepted" });
  end;
  local fu = Du(Tu);
    if fu then
    _("wst", x, { Stage =("%d / %d"):format(tonumber(Tu.Stage) or 1, ju), Progress =("%d / %d"):format(zu(Tu, fu), tonumber(fu.Target) or 1) });
  end;
  fu = D[25];
    if not(fu.wisp) then
    return U("Off");
  end;
    if K.FusionLocked then
      if type(K.FusionEggReward) == "table" then
      fu = D[9];
      fu("RF/Fusery/FinishReveal");
    end;
  end;
    if not(Tu.Accepted) then
    fu = type(R) == "table" and tonumber(R.RequiredSpeedPower) or 50000000000;
      if(tonumber(K.SpeedPower) or 0) < fu then
      return U("Needs " .. C(fu) .. " speed power to meet the wisp");
    end;
    local x = D[54];
    local R = x("Build");
      if R then
        if not(R:GetAttribute("EnchantedForestZoneRevealed")) then
        return U("Waiting for the Enchanted Forest to open");
      end;
      else
      return U("Waiting for the Enchanted Forest to open");
    end;
    x = D[20];
    x.wispGo = { N("EnchantedForestZone", "WispSpawn"), "Accept" };
    return U("Going to accept the quest");
  end;
  fu = Du(Tu);
    if fu then
      if not(Su(Tu, fu)) then
        if zu(Tu, fu) >=(tonumber(fu.Target) or 1) then
        K = D[9];
        K("RF/WispCompanion/Request", "Claim", fu.Id);
        return U("Claimed " .. tostring(fu.Title));
      end;
    end;
  end;
    if(tonumber(Tu.Stage) or 1) >= ju then
      if not(Tu.Returning) then
      K = D[9];
      K("RF/WispCompanion/Request", "BeginReturn");
    end;
    local K = D[20];
    K.wispGo = { N("EnchantedForestZone", "Zone13Props", "EnchantedTree", "WispAnchor") or N("EnchantedForestZone", "WispAnchor"), "Return" };
    return U("Returning the wisp");
  end;
    if not fu then
    return U("Reading quest");
  end;
    if fu.Event == "PetFused" then
    return o(fu);
  end;
  U(tostring(fu.Title) ..(type(fu.Match) == "table" and fu.Match.Rarity and " - waiting for that egg in this server" or ""));
end;
local K = Lu({ name = "WispGo", mover = true, gap = 3, pri = 4 });
  K.on = function() local N = D[25];
  return N.wisp;
end;
  K.want = function() local N = D[20];
  local o, U = N.wispGo;
    if o then
    N = D[20];
    U = N.wispGo[1];
    else
    U = o;
  end;
  N = nil;
    if U then
    o = D[20];
    N = o.wispGo;
    else
    N = U;
  end;
  return N or nil;
end;
  K.run = function(K, N) local o = K[1];
    if D[13](N) then
    local U = D[14];
      if not(U(N)) then
      return;
    end;
    else
    return;
  end;
  local U = D[15];
  local x = U();
    if x then
    U = D[16];
      if U(x.Position) then
      local R = D[17];
        if not(R(N, "Wisp", 0.3)) then
        return;
      end;
    end;
  end;
  U, x = D[1], D[1];
  pcall(D[1].RequestStreamAroundAsync, D[1], o);
  local U = D[15];
  local x = U();
    if not(x) then
    return;
  end;
    if(x.Position - o).Magnitude > 1200 then
      if H() > 0 then
      U = D[28];
      mu(o + U(0, 3, 3), N);
    end;
  end;
  U = D[15];
  x = U();
    if x then
      if(x.Position - o).Magnitude > 40 then
      local x, R = D[20], D[28];
        if not(x.stepTo(o + R(0, 0, 3), N)) then
        return;
      end;
    end;
  end;
  U = D[8];
  local x, R = U(), 0;
    while true do
    local ju, Du = x and N() and R < 3;
      if ju then
      U = D[15];
      Du =(U());
      else
      Du = ju;
    end;
    ju = nil;
      if Du then
      local zu = D[15];
      ju =(zu().Position - o).Magnitude > 6;
      else
      ju = Du;
    end;
      if not ju then
      break;
    end;
    x:MoveTo(o);
    R += task.wait(0.2);
  end;
  task.wait(0.5);
  U = D[9];
  U("RF/WispCompanion/Request", K[2]);
  N = D[20];
  N.wispGo = nil;
end;
end);
  S("34_star#1", function() local K, N = { pay = nil, caught = 0, slipped = 0, askAt = 0, jumped = { } }, D[20];
  N.SS = K;
  local o = Lu({ name = "Star", mover = true, gap = 0.5, pri = 2 });
  N = Xu["Shooting Star"];
  local U = N:Text("Shooting Star Status", "Off");
    local x = { Set = function(R, R, ju) if R == "Status" then
    U:Set(ju);
  end;
end
};
  P(N, "Auto Catch Shooting Star", "star", false, function(N) if not(N) then
  uu(o);
end;
end);
  local function N(U) if type(U) == "table" then
    if U.Id ~= nil then
      if K.pay then
        if not(K.pay.Id == U.Id) then
        K.slipped = 0;
      end;
      else
      K.slipped = 0;
    end;
    K.pay = U;
  end;
end;
end;
  local function U() K.askAt = os.clock() + 15;
    task.spawn(function() local R = D[9];
    local ju, Du = R("RF/ShootingStar/AskState");
      if ju then
      N(Du);
    end;
  end);
end;
  local function R(ju, Du) local zu = D[39];
  local Su = zu:FindFirstChild(ju);
    if Su then
      if Su:IsA("RemoteEvent") then
      d(Su.OnClientEvent, Du);
    end;
  end;
end;
R("RE/ShootingStar/Fall", N);
  R("RE/ShootingStar/Wander", function(N, ju) if K.pay then
    if K.pay.Id == N then
      if type(ju) == "table" then
      K.pay.Leg = ju;
    end;
  end;
end;
end);
  R("RE/ShootingStar/Slipped", function(N) if K.pay then
    if K.pay.Id == N then
    K.slipped = K.slipped + 1;
    K.hold = nil;
  end;
end;
end);
  R("RE/ShootingStar/Claimed", function(N) if K.pay then
    if K.pay.Id == N then
    K.caught = K.caught + 1;
    K.pay = nil;
    uu(o);
    c("Shooting Star", "Caught a star", "ok");
  end;
end;
end);
  R("RE/ShootingStar/Expired", function(N) if K.pay then
    if K.pay.Id == N then
    K.pay = nil;
    uu(o);
  end;
end;
end);
U();
  local function N(R) local ju = workspace:FindFirstChild("ShootingStarClient");
  local Du = ju and(ju:FindFirstChild("Buddy"));
  ju = Du and(Du:FindFirstChild("RootPart"));
    if ju then
      if ju:IsA("BasePart") then
      return ju.Position;
    end;
  end;
  Du, ju = V(), R.Leg;
    if type(ju) == "table" then
      if typeof(ju.From) == "Vector3" then
        if typeof(ju.To) == "Vector3" then
        local zu = tonumber(ju.StartAt) or Du;
        local Su =(tonumber(ju.ArriveAt) or zu) - zu;
        local Tu, fu = Su > 0 and math.clamp((Du - zu) / Su, 0, 1) or 1, ju.To - ju.From;
        local Du, Su, pu = ju.From:Lerp(ju.To, Tu), Tu < 1 and fu.Magnitude > 0.5;
          if Su then
          zu = D[28];
          pu = zu(fu.X, 0, fu.Z).Unit;
          else
          pu = Su;
        end;
        return Du, pu or nil;
      end;
    end;
  end;
  ju = R.Landing;
    if typeof(ju) == "CFrame" then
    return ju.Position;
  end;
  return typeof(ju) == "Vector3" and ju or nil;
end;
  local function R(ju) local Du = V();
  return ju and Du >=(tonumber(ju.LandAt) or Du) and(tonumber(ju.ExpiresAt) or 1 / 0) > Du;
end;
local ju = D[20];
  ju.starWants = function() local ju = D[25];
  return ju.star and R(K.pay);
end;
  o.on = function() if os.clock() >= K.askAt then
  U();
end;
  if K.pay then
    if(tonumber(K.pay.ExpiresAt) or 1 / 0) <= V() then
    K.pay = nil;
  end;
end;
local ju = D[25];
return ju.star and R(K.pay);
end;
  o.want = function() local R = D[21];
    if R() then
    return;
  end;
  return K.pay;
end;
  o.run = function(R, ju) local Du = D[1];
  local zu = Du.Character;
    local function Su() local Tu, fu = ju() and K.pay == R;
      if Tu then
      local ju = D[1];
      fu = ju.Character == zu;
      else
      fu = Tu;
    end;
    return fu;
  end;
    if D[13](Su) then
    Du = D[14];
      if not(Du(Su)) then
      return;
    end;
    else
    return;
  end;
  Du = D[15];
  local ju = Du();
  Du = nil;
    if ju then
    local zu = D[16];
    Du = zu(ju.Position);
    else
    Du = ju;
  end;
    if Du then
    local zu = D[17];
      if not(zu(Su, "Shooting Star")) then
      return;
    end;
  end;
    local function zu() local Tu = N(R);
    local fu;
      if Tu then
      local pu = D[28];
      fu = Tu + pu(0, 3, 3);
      else
      fu = Tu;
    end;
    return fu;
  end;
    local function Tu() local fu, pu = zu(), D[15];
    local Wu = pu();
    return fu and Wu and(Wu.Position - fu).Magnitude or 1 / 0;
  end;
    if Tu() > 40 then
      if not(K.jumped[R.Id]) then
      K.jumped[R.Id] = true;
      Du = D[11];
      Du("Ragdoll jump to the star");
      mu(zu, Su);
    end;
  end;
    if Su() then
      if Tu() > 40 then
      Du = D[11];
      Du("Running to the star");
      local fu = zu();
      local zu;
        if fu then
        zu = fu;
        else
        local fu = D[33];
        zu = fu;
      end;
      gu(zu, Su, 30, 40);
    end;
  end;
  Tu, Du =(tonumber(R.HoldSeconds) or 1.6) + 0.3, D[32];
  local zu, fu = 0.5 + Du() * 2, os.clock();
  Du = false;
  local pu;
  local Wu = 0;
    while Su() do
    local lu, Gu = N(R);
    local N = D[15];
    ju = N();
    N = D[8];
    local Vu = N();
      if lu then
        if ju then
          if not(Vu) then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
      if ju.Anchored then
      D[13](Su);
    end;
    N = D[28];
    local Su, Ku, hu = lu + N(0, 3, 0), Gu and Gu * 2;
      if Ku then
      hu = Ku;
      else
      Gu = D[28];
      hu =(Gu(0, 0, 3));
    end;
    N = Su + hu - ju.Position;
      if N.Magnitude > 60 then
      return;
    end;
    Vu.PlatformStand = true;
    local Vu, Ku = N * 10, D[28];
    local hu = Ku(lu.X - ju.Position.X, 0, lu.Z - ju.Position.Z);
      if Vu.Magnitude > 200 then
      Vu = Vu.Unit * 200;
      else
    end;
      pcall(function() if hu.Magnitude > 0.05 then
      local wu;
      wu, ju.CFrame = D[27], D[27](ju.Position, ju.Position + hu.Unit);
    end;
    local hu;
    hu, ju.AssemblyLinearVelocity, ju.AssemblyAngularVelocity = D[33], Vu, D[33];
  end);
    if Du then
      if K.hold then
      if if pu then
      not pu
      else
        os.clock() - K.hold >= Tu then
        Wu += 1;
        pu = os.clock();
        l("RE/ShootingStar/Catch", R.Id);
        Gu = D[11];
        Gu("Catching the star (try " .. Wu .. ")");
        else
          if pu then
            if os.clock() - pu >= 2 then
            K.hold = nil;
            l("RE/ShootingStar/Hold", R.Id, false);
              if Wu % 3 == 0 then
              U();
            end;
          end;
        end;
      end;
      else
      pu, K.hold = nil, os.clock();
      l("RE/ShootingStar/Hold", R.Id, true);
      Su = D[11];
      Su("Holding the star" ..(K.slipped > 0 and " (slipped " .. K.slipped .. ")" or ""));
    end;
    else
    fu = if N.Magnitude > 8 then
    os.clock()
    else
    fu;
    Du = os.clock() - fu >= zu;
      if not Du then
      Ku = D[11];
      Ku("At the star, letting the server catch up");
    end;
  end;
  lu = D[23];
  lu();
end;
  if K.pay == R then
  l("RE/ShootingStar/Hold", R.Id, false);
end;
K.hold = nil;
end;
local N = Lu({ name = "StarInfo", gap = 1 });
  N.on = function() local U = au("Event");
  local R;
    if U then
    R = U;
    else
    local U = D[25];
    R = U.farmHud;
  end;
  return R;
end;
  N.fn = function() local N, U = K.pay, V();
  local R, ju, Du = N and(tonumber(N.LandAt) or U) - U, N and tonumber(N.ExpiresAt), { };
  local zu = D[4] == o and(ju and "Catching, " .. h(math.max(ju - U, 0)) .. " left" or "Catching");
  ju, U = zu or N and R > 0 and "Lands in " .. math.ceil(R) .. "s" or N and "Landed";
    if ju then
    U = ju;
    else
    zu = D[25];
    U = zu.star and "Waiting for a shooting star" ..(K.caught > 0 and " (caught " .. K.caught .. ")" or "");
  end;
  Du.Status = U or "Off";
  Du.Caught = tostring(K.caught);
  _("star", x, Du);
end;
end);
  S("35_stage#1", function() local K = Lu({ name = "Stage", mover = true, gap = 0.5, pri = 50, soft = true, aux = true });
    local function N() local o = D[20];
    local U, x = o.starWants;
      if U then
      o = D[20];
      x = o.starWants();
      else
      x = U;
    end;
      if x then
      return "field";
      else
      o = D[20];
        if o.bloomWants then
        U = D[20];
          if U.bloomWants() then
          return "field";
        end;
      end;
    end;
    x, U, o = D[20], pcall(D[20].targetsSoon);
    local x = D[25];
    local R, ju = x.steal and U and type(o) == "table";
      if R then
      x = D[20];
      ju = x.fieldFresh;
      else
      ju = R;
    end;
    return(ju and o[1] or nil) and "field" or nil;
  end;
    K.on = function() local o = D[22];
    local U = o("Cycle", "IsNightPhase", V());
    local x, R = not U;
      if U then
      R = x;
      else
      o = D[22];
      R = o("Wall", "IsSealed") == true;
    end;
    U, x = R and 0.5 or 50, D[20];
      if x.rank.Stage ~= U then
      o = D[20];
      o.rank.Stage = U;
    end;
    return R and N() ~= nil;
  end;
    K.want = function() local o = D[21];
      if not(o()) then
      local o = D[15];
        if o() then
        return N();
      end;
    end;
  end;
    K.run = function(K, N) K = D[20];
      if K.inFuse then
      local o = D[20];
        if o.inFuse() then
        local o = D[11];
        o("Leaving the portal zone before the field opens");
        o = D[20];
        o.leaveFuse();
      end;
    end;
      if not(D[13](N)) then
      return;
    end;
    K = D[15];
    local o, U = K(), D[47];
    local x, x = D[28], U() + D[28](0, 3, 0);
      if o then
      U = D[16];
        if U(o.Position) then
          if(o.Position - x).Magnitude > 8 then
          K = D[11];
          K("To the safe zone before the field opens");
          local o = D[53];
            if not(o(x, N, 250)) then
            return;
          end;
        end;
      end;
    end;
    x = D[17];
    x(N, "Ready in the safe zone", 0);
    K = D[11];
    K("Field open, the top task goes first");
  end;
end);
      S("36_admin#1", function() local function K(N) local o, U = pcall(function() local x = D[34];
      return x.Egg.ReadFieldEgg(N);
    end);
      if o then
        if type(U) == "table" then
        return U;
      end;
    end;
    o = D[18];
    U = o();
      if type(U[N]) == "table" then
      return U[N];
    end;
      for o, o in pairs(U) do
        if type(o) == "table" then
          if o.Uid == N then
          return o;
        end;
      end;
    end;
  end;
    local function N(o) return o and o:IsA("Model") and o:GetPivot().Position;
  end;
    local function o() local U, x = ipairs, { "CaptureTheEggSpawn", "AdminAbuseEggSpawn" };
      for R, ju in U(x) do
      R = D[54];
      local U = R("Areas", ju);
        if U then
          if U:IsA("BasePart") then
          return U.Position;
        end;
      end;
    end;
  end;
    local function U(x, R) local ju = workspace:FindFirstChild("AreaEggSlotsClient");
    return N(ju and ju:FindFirstChild(x)) or N(workspace:FindFirstChild(x)) or R and typeof(R.BottomCFrame) == "CFrame" and R.BottomCFrame.Position or(o());
  end;
    local function o(x) local R = tonumber(x and x.CarrierUserId);
    return R and R > 0 and R or nil;
  end;
    local function x(R, ju) local Du = D[21];
    local zu = Du(R);
    R = nil;
      if zu then
      R = zu;
      else
      Du = nil;
      Du, R = D[1], o(ju) == D[1].UserId;
    end;
    return R;
  end;
    local function R(ju, Du, zu) local Su = D[15];
    local Tu, fu = Su(), D[8];
    Su = fu();
      if not(Tu) then
      return;
    end;
      if Su then
      Su.PlatformStand = true;
    end;
    Su = ju - Tu.Position;
    local pu, Wu = Su.Magnitude > Du * zu and Tu.Position + Su.Unit * Du * zu or ju, D[28];
    ju, fu = Wu(Su.X, 0, Su.Z), D[26];
    Tu, Su = ju.Magnitude > 0.5 and CFrame.lookAt(pu, pu + ju);
      if Tu then
      Su = Tu;
      else
      Wu = D[27];
      Su =(Wu(pu));
    end;
    fu(Su);
  end;
    local function ju(Du, zu) local Su, Tu, fu, pu, Wu = ipairs, I[118](workspace:GetChildren()), 14;
      for lu, Gu in Su(I:Vy(Tu)) do
      lu = Gu.Name == "SmartPromptPart" and Gu:IsA("BasePart") and Gu:FindFirstChild("CarryAreaEgg");
        if lu then
          if lu:IsA("ProximityPrompt") then
          local Vu = D[28];
          local Ku = Vu(Gu.Position.X - zu.X, 0, Gu.Position.Z - zu.Z).Magnitude;
            if Ku < fu then
            fu, pu, Wu = Ku, lu, Gu;
            else
          end;
          else
        end;
        else
      end;
    end;
    zu, Tu = pu and workspace:FindFirstChild("AreaEggSlotsClient"), ipairs;
    Su = zu and zu:GetChildren() or { };
      for lu, Gu in Tu(Su) do
      zu = Gu.Name ~= Du and N(Gu);
        if zu then
        lu = D[28];
          if lu(zu.X - Wu.Position.X, 0, zu.Z - Wu.Position.Z).Magnitude + 1.5 < fu then
          return;
        end;
      end;
    end;
    return pu;
  end;
    local function N(Du, zu) local Su = D[8];
    local Tu, fu = Su(), D[1];
    Su = fu.Character;
      if Tu then
        if Su then
          if Su:FindFirstChildWhichIsA("Tool") then
          pcall(Tu.UnequipTools, Tu);
        end;
      end;
    end;
    Su, Tu = os.clock() + 1.4, 0;
      while os.clock() < Su and(zu()) do
      fu = K(Du);
        if x(Du, fu) then
        return true;
      end;
        if o(fu) then
        return false;
      end;
      local zu = U(Du, fu);
        if zu then
        local Su, pu, Wu = D[26], D[27], D[28];
        Su(pu(zu + Wu(0, 2.5, 0)));
          if os.clock() >= Tu then
          Tu = os.clock() + 0.08;
          local Su = fireproximityprompt and ju(Du, zu);
            if Su then
              pcall(function() Su.HoldDuration = 0;
              fireproximityprompt(Su);
            end);
            else
            task.spawn(D[22], "Egg", "CarryFieldEgg", Du, fu and fu.AreaId and fu.NestId and fu.AreaId .. ":" .. fu.NestId);
          end;
          else
        end;
        else
      end;
      zu = D[23];
      zu();
    end;
    return x(Du, K(Du));
  end;
  local ju = Xu["Capture The Egg"];
    local function Du(zu) local Su = D[20];
    Su.capSt = zu;
  end;
    local zu = Lu({ name = "Capture", mover = true, gap = 0.25, pri = - 1, urgent = true, ev = function() return true;
  end
  });
    local Su = P(ju, "Auto Capture Event Egg", "capture", false, function(Tu) if not(Tu) then
    uu(zu);
  end;
end);
P(ju, "Take It From The Holder", "capTake", true, nil, nil, Su);
r(ju, "Hold Height", "capH", 20, 120, 45, "studs", 1, nil, nil, Su);
r(ju, "Keep Away Distance", "capAway", 20, 150, 45, "studs", 1, nil, nil, Su);
  local function ju() local Tu = workspace:GetAttribute("Event_CaptureTheEggUid");
  return type(Tu) == "string" and Tu ~= "" and Tu or nil;
end;
local Tu = { };
local fu = - 9;
  local function pu() if os.clock() - fu < 5 then
  local Wu = Tu;
  return Wu;
end;
local Wu;
Wu, Tu = os.clock(), { };
fu = Wu;
Wu = D[54];
local fu, lu = Wu("Areas", "EggCarryBounds"), ipairs;
Wu = fu and fu:GetChildren() or { };
  for Gu, Vu in lu(Wu) do
    if Vu:IsA("BasePart") and Vu.Name ~= "SafeZone" and Vu.Position.Y > 0 and Vu.Size.X > 60 and Vu.Size.Z > 60 then
    fu = D[28];
    local lu, Ku = fu(1000000000, 0, 1000000000), D[28];
    local fu, hu, wu, yu = Ku(- 1000000000, 0, - 1000000000), Vu.Size / 2, ipairs, { - 1, 1 };
      for iu, ku in wu(yu) do
      Ku, Gu = ipairs, { - 1, 1 };
        for Cu, vu in Ku(Gu) do
        Cu, iu = D[28], Vu.CFrame:PointToWorldSpace(D[28](hu.X * ku, 0, hu.Z * vu));
        lu, fu =(lu:Min(iu)),(fu:Max(iu));
      end;
    end;
    Ku = Tu;
    wu, yu = #Ku + 1, { lo = lu, hi = fu };
    yu.y, Ku[wu] = Vu.Position.Y + hu.Y, yu;
  end;
end;
Wu = Tu;
return Wu;
end;
  local function Tu(fu, Wu) Wu = Wu or 0;
    for lu, lu in ipairs(pu()) do
      if fu.X >= lu.lo.X + Wu then
        if fu.X <= lu.hi.X - Wu then
          if fu.Z >= lu.lo.Z + Wu then
            if fu.Z <= lu.hi.Z - Wu then
            return lu;
          end;
        end;
      end;
    end;
  end;
end;
  local function fu(Wu) local lu, Gu, Vu = ipairs, I[118](g:GetPlayers()), 1 / 0;
    for Ku, hu in lu(I:Vy(Gu)) do
    Ku = D[1];
    local wu, yu = hu ~= Ku and hu.Character and hu.Character:FindFirstChild("HumanoidRootPart"), hu.Character and hu.Character:FindFirstChildOfClass("Humanoid");
    Vu = if wu then
      if yu then
        if yu.Health > 0 then
        math.min(Vu,(wu.Position - Wu).Magnitude)
        else
        Vu
        else
        Vu
        else
        Vu;
      end;
      Gu = D[54];
      local Ku, hu = Gu("Areas", "GuardAreas"), ipairs;
      lu = Ku and Ku:GetChildren() or { };
        for wu, wu in hu(lu) do
        Gu = wu:FindFirstChild("Guard") and wu.Guard:FindFirstChild("HumanoidRootPart", true);
          if Gu then
          Ku, wu = nil;
          Ku, wu, Vu = D[28], D[25], math.min(Vu, D[28](Gu.Position.X - Wu.X, 0, Gu.Position.Z - Wu.Z).Magnitude * D[25].capAway / 32);
          else
        end;
      end;
      return Vu;
    end;
      local function Wu(lu) local Gu, Vu, Ku, hu = ipairs, I[118](pu()), 1 / 0;
      local pu, wu = - 1;
        for yu, iu in Gu(I:Vy(Vu)) do
        local Gu, Vu =(iu.lo.Z + iu.hi.Z) / 2,(iu.hi.Z - iu.lo.Z) / 2;
        local ku, Cu, vu = math.min(40, math.max(0, Vu - 14)), iu.lo.X + 14, iu.hi.X - 14;
          for Nu = Cu, vu, 50 do
          Vu, yu = ipairs, { Gu - ku, Gu, Gu + ku };
            for Gu, ku in Vu(yu) do
            Gu = D[28];
            local Vu, Vu = D[25], Gu(Nu, iu.y + D[25].capH, ku);
            local Gu, yu, iu = fu(Vu),(Vu - lu).Magnitude, D[25];
              if Gu >= iu.capAway + 10 then
                if yu < Ku then
                Ku, hu = yu, Vu;
                else
              end;
              else
            end;
              if Gu > pu then
              pu, wu = Gu, Vu;
              else
                if Gu == pu then
                  if wu then
                    if yu <(wu - lu).Magnitude then
                    pu, wu = Gu, Vu;
                    else
                  end;
                  else
                end;
                else
              end;
            end;
          end;
        end;
      end;
      return hu or wu;
    end;
    local pu;
    local lu, Gu, Vu = 0, "", D[39];
    Su = Vu:FindFirstChild("RE/EggCapture/StandingsRefreshed");
      if Su then
        d(Su.OnClientEvent, function(Vu) local Ku = type(Vu) == "table" and(Vu.Entries or Vu.Standings or Vu);
          if type(Ku) ~= "table" then
          return;
        end;
        Gu = "";
        Vu = ipairs;
          for hu, wu in Vu(Ku) do
            if type(wu) == "table" then
            local Vu = D[1];
              if tonumber(wu.UserId) == Vu.UserId then
              Gu =("  %.1fs  #%d"):format(tonumber(wu.Seconds) or 0, tonumber(wu.Rank) or hu);
              break;
            end;
          end;
        end;
      end);
    end;
      zu.on = function() local Vu = D[25];
      return Vu.capture and ju() ~= nil;
    end;
      zu.want = function() local Vu = ju();
      return Vu and K(Vu) and Vu;
    end;
      zu.run = function(zu, Vu) if not(D[13](Vu)) then
      return;
    end;
    local Ku = D[20];
    Ku.ready(Vu, 3);
    local hu, wu = 0.016666666666666666, 0;
      while Vu() do
      local yu, iu = K(zu), D[15];
      Ku = iu();
        if yu then
          if not Ku then
          break;
        end;
        else
        break;
      end;
      local ku, Cu = o(yu), D[20];
      Cu.godHunt = false;
        if x(zu, yu) then
        Cu = pu;
        local vu, Nu = not Cu;
          if Cu then
          iu = os.clock() >= lu;
            if iu then
            local Cu = Tu(pu, 13);
            local qu = not Cu;
              if Cu then
              local Cu;
              Cu, Nu = D[25], fu(pu) < D[25].capAway;
              else
              Nu = qu;
            end;
            else
            Nu = iu;
          end;
          else
          Nu = vu;
        end;
          if Nu then
          pu = Wu(Ku.Position);
        end;
        lu = os.clock() + 0.25;
        local fu, Wu, lu = Tu(Ku.Position), pu;
          if Wu then
          lu = Wu;
          else
          vu, Nu = D[28];
          Nu, lu = D[25], vu(Ku.Position.X,(fu and fu.y or Ku.Position.Y) + D[25].capH, Ku.Position.Z);
        end;
        R(lu, 220, hu);
        Du("Holding the event egg" .. Gu);
        else
          if ku then
          pu = nil;
          local fu = g:GetPlayerByUserId(ku);
          local Wu;
            if fu then
            local lu = D[25];
            Wu = lu.capTake;
            else
            Wu = fu;
          end;
          local lu;
            if Wu then
            local Gu = D[20];
            lu = Gu.bat();
            else
            lu = Wu;
          end;
          Wu = nil;
            if lu then
            local Gu = D[20];
            Wu = Gu.chase(fu, true);
            else
            Wu = lu;
          end;
            if Wu then
            lu = D[20];
            lu.godHunt = true;
            Du("Taking the event egg from " .. fu.DisplayName);
            else
            local Wu = U(zu, yu);
              if Wu then
                if Tu(Wu) then
                local lu = D[28];
                R(Wu + lu(0, 25, 0), 400, hu);
              end;
            end;
            local Wu, lu = fu and fu.DisplayName or "Someone", D[25];
            local fu, Gu = lu.capTake;
              if fu then
              lu = D[20];
              Gu = not lu.bat();
              else
              Gu = fu;
            end;
            Du(Wu .. " has the event egg" ..(Gu and ", get a bat to take it" or ""));
          end;
          else
            if yu.State == "Carried" then
            Du("Someone has the event egg");
            else
            local fu = U(zu, yu);
              if not(fu) then
              break;
            end;
            local Wu = D[28];
            local lu, Gu = Wu(fu.X - Ku.Position.X, 0, fu.Z - Ku.Position.Z).Magnitude, D[16];
            Wu = Gu(Ku.Position);
            Gu = nil;
              if Wu then
              local yu = D[16];
              Gu = not yu(fu);
              else
              Gu = Wu;
            end;
            Wu = nil;
              if Gu then
              local yu = D[22];
              local iu = yu("Wall", "IsSealed");
                if iu then
                Wu = iu;
                else
                yu = D[22];
                Wu = yu("Cycle", "IsNightPhase", V());
              end;
              else
              Wu = Gu;
            end;
              if Wu then
              Du("Field wall is up, waiting to go out");
              else
                if lu > 220 and os.clock() >= wu then
                Du("Ragdoll jump to the event egg");
                wu = os.clock() + 4;
                  if mu(function() local Wu = U(zu, K(zu));
                  local U;
                    if Wu then
                    local yu = D[28];
                    U = Wu + yu(0, 3, 0);
                    else
                    U = Wu;
                  end;
                  return U;
                  end, Vu) then
                  wu = os.clock() + 2;
                  Du("Landed, grabbing the event egg");
                  local U = os.clock() + 8;
                    while os.clock() < U and(Vu()) do
                    local U = K(zu);
                      if U then
                        if x(zu, U) then
                        break;
                        elseif o(U) then
                        break;
                      end;
                      else
                      break;
                    end;
                    N(zu, Vu);
                  end;
                  else
                end;
                else
                  if Gu then
                  Du("Leaving the base for the event egg");
                  local o, U = D[53], D[28];
                    o(fu + U(0, 2.5, 0), function() return Vu() and not x(zu, K(zu));
                  end, 400);
                  elseif lu <= 220 then
                  Du("Grabbing the event egg");
                  N(zu, Vu);
                  else
                  local N = D[28];
                  R(fu + N(0, 2.5, 0), 400, hu);
                  Du(("Going for the event egg  %d studs"):format(lu));
                end;
              end;
            end;
          end;
        end;
      end;
      ku = nil;
      ku, hu = D[23], math.clamp(D[23](), 0.004166666666666667, 0.05);
    end;
    local N = D[20];
    pu = nil;
    N.godHunt = false;
    N = D[15];
    Ku = N();
    N = Ku and Tu(Ku.Position, - 4);
      if N and Ku.Position.Y > N.y + 8 then
      local o = D[28];
      local U, x = o(Ku.Position.X, N.y + 3.5, Ku.Position.Z), os.clock() + 1.5;
        while true do
        local zu, Tu = os.clock() < x;
          if zu then
          o = D[15];
          Tu =(o());
          else
          Tu = zu;
        end;
        zu = nil;
          if Tu then
          local o = D[15];
          zu =(o().Position - U).Magnitude > 1;
          else
          zu = Tu;
        end;
          if not zu then
          break;
        end;
        R(U, 160, hu);
        zu = nil;
        zu, hu = D[23], math.clamp(D[23](), 0.004166666666666667, 0.05);
      end;
    end;
    Ku = D[8];
    N = Ku();
      if N then
      N.PlatformStand = false;
    end;
  end;
  local N = Lu({ name = "CaptureInfo", gap = 1 });
    N.on = function() return au("Admin Abuse");
  end;
    N.fn = function() local N, o = ju() or workspace:GetAttribute("Event_CaptureTheEgg") or workspace:GetAttribute("Event_CaptureTheEggGameplay"), D[25];
      if o.capture then
        if N then
          if D[4] then
            if D[4].name ~= "Capture" then
              if ju() then
              Du("Waiting for " .. D[4].name .. " to finish");
              elseif not D[4] then
              Du("Looking for the event egg");
            end;
            elseif not D[4] then
            Du("Looking for the event egg");
          end;
          elseif not D[4] then
          Du("Looking for the event egg");
        end;
        else
        Du("Waiting for Capture The Egg");
      end;
      else
      Du("Off");
    end;
  end;
  Su = Xu["Minigame Eggs"];
    local function N(o) local U = D[20];
    U.mgSt = o;
  end;
  P(Su, "Auto Steal Minigame Egg", "minigame", true, nil, "Red Light Green Light, T-Rex Run");
  local o = { { "RedLightGreenLight", "RLGL" }, { "TrexRun", "TrexRun" } };
  local U, x, R = Lu({ name = "Minigame", gap = 0.5 }), false, 0;
    local function ju() local Du = D[20];
      if Du.mgUid then
      local zu, zu, zu = D[20], D[20], table.find(D[20].pick, D[20].mgUid);
        if zu then
        table.remove(D[20].pick, zu);
      end;
      zu = D[20];
      zu.mgUid = nil;
    end;
      if x then
      Du = D[21];
        if not(Du()) then
        local Du = D[20];
          if Du.autoSteal then
          x = false;
            O("mgSteal", function() local Du = D[20];
            Du.autoSteal:Set(false);
          end);
        end;
      end;
    end;
  end;
    U.on = function() local Du = D[25];
    local zu, Su = Du.minigame;
      if zu then
      Su = zu;
      else
      Du = D[20];
      Su = Du.mgUid ~= nil;
    end;
    return Su;
  end;
    U.fn = function() local U;
      for Du, Du in ipairs(o) do
        if workspace:GetAttribute("Event_" .. Du[1]) == true or typeof(workspace:GetAttribute(Du[2] .. "_EggPosition")) == "Vector3" then
        U = Du[2];
        break;
      end;
    end;
    local o = D[25];
      if not(o.minigame and U) then
      ju();
      local Du = D[25];
      return N(Du.minigame and "Waiting for Red Light Green Light or T-Rex Run" or "Off");
    end;
    local Du, zu, Su = workspace:GetAttribute(U .. "_CarrierUserId"), workspace:GetAttribute(U .. "_EggPosition"), D[1];
      if Du == Su.UserId then
      return N("Carrying the egg home");
    end;
      if type(Du) == "number" then
        if Du > 0 then
        Su = D[20];
        Su.mgUid = nil;
        return N("Another player has the egg");
      end;
    end;
      if typeof(zu) ~= "Vector3" then
      ju();
      return N("Waiting for the egg to land");
    end;
    o, Su = pairs, D[18];
    local Tu, fu, pu = I[118](Su()), 40;
      for Wu, lu in o(I:Vy(Tu)) do
      Wu = type(lu) == "table" and lu.State ~= "Carried" and lu.State ~= "Claimed" and(lu.BottomCFrame or lu.BoundsCFrame);
      Su, Du = typeof(Wu) == "CFrame";
        if Su then
        local Gu = D[28];
        Du = Gu(Wu.Position.X - zu.X, 0, Wu.Position.Z - zu.Z).Magnitude;
        else
        Du = Su;
      end;
        if Du then
          if Du < fu then
          Wu = lu.Uid;
          fu, pu = Du, Wu;
          else
        end;
        else
      end;
    end;
      if not(pu) then
      ju();
      return N("Egg landed, looking for it");
    end;
    Tu = D[20];
      if Tu.atSafe then
      Du = D[20];
        if Du.atSafe(K(pu)) then
        ju();
        return N("The egg is at the safe zone");
      end;
    end;
    Su = D[20];
      if pu ~= Su.mgUid or os.clock() - R > 2 then
      Du, zu = D[20], os.clock();
      Du.mgUid = pu;
      R = zu;
      Tu, o = D[20], table.find(D[20].pick, pu);
        if o ~= 1 then
          if o then
          table.remove(D[20].pick, o);
        end;
        table.insert(D[20].pick, 1, pu);
        local K = D[20];
        K.rank.Steal = 0;
        K = D[20];
        K.order();
      end;
        if D[4] then
          if D[4].name == "Steal" then
          local K = D[20];
            if K.curUid ~= pu then
            local K = D[21];
              if not(K()) then
              uu(D[4]);
            end;
          end;
        end;
      end;
      local K = D[25];
        if not(K.steal) then
        local K = D[20];
          if K.autoSteal then
          x = true;
            O("mgSteal", function() local K = D[20];
            K.autoSteal:Set(true);
          end);
        end;
      end;
    end;
    N("Going for the " ..(U == "RLGL" and "Red Light Green Light" or "T-Rex Run") .. " egg");
  end;
  local K = D[20];
    K.greenLight = function(K, N) local o = os.clock() + 20;
      while true do
      local U = D[20];
        if not(K == U.mgUid and workspace:GetAttribute("Event_RedLightGreenLight") == true and workspace:GetAttribute("RLGL_Light") ~= "Green" and os.clock() < o and(N())) then
        break;
      end;
      U = D[11];
      U("Waiting for the green light");
      U = D[23];
      U();
    end;
  end;
end);
  S("37_banjo#1", function() local K, N, o, U, x, R, ju = { listen = 0, wrong = 0, acks = { }, next = 0 }, { }, D[28], D[28], D[28], D[28], D[28];
  I:ly(N, 0, o(6218.93, 17159.02, 16903.8), U(6257.93, 17159.02, 16912.8), x(6270.93, 17159.02, 16903.8), R(6244.93, 17159.02, 16918.8), ju(6231.93, 17159.02, 16912.8));
  U = D[28];
  local o, x = U(6244.93, 17159.02, 16880), D[28];
  local U, R = x(6272.46, 17164.04, 16958.18), D[28];
  local x, ju = R(6246.9, 17161, 16887), D[28];
  local R, Du = ju(6246.9, 17165, 16881.6), D[28];
  local zu, Su = Du(5905.63, 17027.3, 15610.83), D[28];
  local Du, Tu = Su(6248.72, 17163, 16928), D[28];
  local fu = Tu(6248.72, 17163, 16944);
  local Tu = z("CollectionService");
    local function pu() local Wu = D[67];
    local lu = Wu();
    return lu and type(lu.BanjoCricket) == "table" and lu.BanjoCricket or { };
  end;
      local function Wu(lu) local Gu, Vu = pcall(function() return require(X.Data.BanjoCricket).PlaybackSeconds(lu);
    end);
    return Gu and tonumber(Vu) or lu * 0.65 + 0.5;
  end;
  ju = D[39];
  Su = ju:FindFirstChild("RE/BanjoCricket/Effect");
    if Su then
      d(Su.OnClientEvent, function(ju) if type(ju) ~= "table" then
      return;
    end;
      if ju.Kind == "Playback" and type(ju.Notes) == "table" then
      K.notes, K.listen = ju.Notes, os.clock() + Wu(#ju.Notes);
      elseif ju.Kind == "Note" then
      table.insert(K.acks, { ju.Mushroom, os.clock() });
        if #K.acks > 40 then
        table.remove(K.acks, 1);
      end;
      elseif ju.Kind == "Wrong" then
      K.wrong = os.clock();
      K.notes = nil;
      elseif ju.Kind == "Reset" then
      K.notes = nil;
      elseif ju.Kind == "Solved" then
      K.solved = true;
    end;
  end);
end;
    local function ju(Su) for Wu, Wu in ipairs(Tu:GetTagged("BanjoCricketMushroom")) do
      if Wu:GetAttribute("MushroomIndex") == Su then
      local lu = Wu:FindFirstChild("Hitbox") or Wu:FindFirstChild("Hitbox Part");
        local Gu, Vu = pcall(function() return lu and lu.Position or Wu:GetPivot().Position;
      end);
        if Gu then
          if Vu then
          return Vu;
        end;
      end;
    end;
  end;
  return N[Su];
end;
    local function N() local Su, Wu = pcall(function() return Tu:GetTagged("BanjoCricketNpc")[1]:GetPivot().Position;
  end);
  return Su and Wu or U;
end;
  local function U(...) local Su = D[54];
  local Tu = Su("Build", "EnchantedTreeInterior", "Markers", ...);
  return Tu and Tu:IsA("BasePart") and Tu.Position;
end;
  local function Su() local Tu = D[15];
  local Wu = Tu();
  return Wu ~= nil and(Wu.Position -(U("Passages", "SecretRoomSpawn") or U("SecretRoomSpawn") or x)).Magnitude < 120;
end;
  local function x(Tu) local Wu, lu, Gu = RaycastParams.new(), { }, D[1];
  I:ly(lu, 0, Gu.Character);
  Wu.FilterDescendantsInstances, Wu.FilterType = lu, Enum.RaycastFilterType.Exclude;
  local Gu, Gu, Gu = D[28], D[28], workspace:Raycast(Tu + D[28](0, 20, 0), D[28](0, - 80, 0), Wu);
  lu = nil;
    if Gu then
    Wu = nil;
    Wu, lu = D[28], Gu.Position + D[28](0, 3, 0);
    else
    lu = Gu;
  end;
  return lu or Tu;
end;
  local function Tu(Wu) local lu = D[15];
  local Gu = lu();
    if Gu then
    lu = D[26];
    lu(CFrame.lookAt(Gu.Position, D[28](Wu.X, Gu.Position.Y, Wu.Z)));
  end;
end;
  local function Wu(lu, Gu) local Vu, Ku = ju(lu), D[28];
  local ju = Ku(Vu.X - o.X, 0, Vu.Z - o.Z);
  Ku = ju.Magnitude > 0.1 and ju.Unit;
    if Ku then
    ju = Ku;
    else
    local o = D[28];
    ju =(o(0, 0, 1));
  end;
  Ku = D[53];
    if not(Ku(x(Vu + ju * 6.5), Gu, 60)) then
    return false;
  end;
  Tu(Vu);
  Gu = D[20];
  Ku, Vu = Gu.bat(), D[8];
  Gu = Vu();
    if Ku then
      if not Gu then
      return false;
    end;
    else
    return false;
  end;
  Vu = D[1];
    if Ku.Parent ~= Vu.Character then
    pcall(Gu.EquipTool, Gu, Ku);
    task.wait(0.25);
  end;
  l("RE/BanjoCricket/Aim", lu);
  Vu = os.clock() + 2;
    while os.clock() < Vu and Ku:GetAttribute("CooldownActive") == true and V() <(tonumber(Ku:GetAttribute("CooldownEndTime")) or 0) do
    task.wait(0.05);
  end;
  pcall(Ku.Activate, Ku);
  return true;
end;
  local function o(ju, lu, Gu) local Vu = os.clock() + Gu;
    while os.clock() < Vu do
      if K.wrong > lu then
      return "wrong";
    end;
      for Gu, Gu in ipairs(K.acks) do
        if Gu[1] == ju then
          if Gu[2] > lu then
          return "ok";
        end;
      end;
    end;
    task.wait(0.05);
  end;
end;
  local function ju(lu) local Gu = os.clock() + 300;
  K.notes = nil;
  local Vu, Ku = 0, 0;
    while lu() and os.clock() < Gu do
    local Gu = D[1];
      if Gu:GetAttribute("InEnchantedTree") then
        if not(Su()) then
        return false;
      end;
      else
      return false;
    end;
      if K.solved then
      return true;
      elseif pu().Solved == true then
      return true;
    end;
    Gu = K.notes;
      if Gu then
        if os.clock() < K.listen then
        task.wait(0.05);
        else
        Ku = 0;
        K.notes = nil;
        local hu = D[11];
        hu(("Playing back %d notes"):format(#Gu));
        hu = ipairs;
          for wu, yu in hu(Gu) do
          wu = nil;
            for Gu = 1, 2, 1 do
            Gu = os.clock();
              if not(Wu(yu, lu)) then
              break;
            end;
            wu = o(yu, Gu, 1.6);
              if wu then
              break;
            end;
          end;
            if wu ~= "ok" then
            yu = D[11];
            yu("Missed a note, starting over", "warn");
            break;
          end;
        end;
        Vu = os.clock();
      end;
      else
        if os.clock() - Vu > 4 then
        Ku += 1;
          if Ku > 12 then
          local o = D[11];
          o("The mushrooms do not answer", "warn");
          return false;
        end;
        local o = D[11];
        o("Waking the mushrooms");
        Wu(4, lu);
        Vu = os.clock();
        else
      end;
      task.wait(0.1);
    end;
  end;
  return false;
end;
  local function o(Wu) if Su() then
  return true;
end;
  for lu = 1, 2, 1 do
  lu = D[54];
  local Gu = lu("Build", "EnchantedTreeInterior", "SecretLeapHint", "Streaks");
  local Vu, Ku = Gu and Gu:IsA("BasePart") and Gu.Position or zu, D[15];
  Gu = Ku();
    if not Gu then
    return false;
  end;
  Ku = D[11];
  Ku("Flying to the Secret Leap");
  Ku, lu = D[53], D[28];
    if Ku(lu(Gu.Position.X, Vu.Y + 18, Gu.Position.Z), Wu, 120) then
    local zu, Ku = D[53], D[28];
      if not(zu(Vu + Ku(0, 18, 0), Wu, 120)) then
      return false;
    end;
    else
    return false;
  end;
  lu = D[11];
  lu("Taking the Secret Leap");
  Gu = os.clock() + 8;
    while os.clock() < Gu and(Wu()) and not Su() do
    task.wait(0.1);
  end;
    if Su() then
    task.wait(1);
    return true;
  end;
end;
return false;
end;
  local function zu(Wu) task.wait(5);
    for lu = 1, 3, 1 do
    local Gu, Vu = N(), D[15];
    lu = Vu();
      if lu and(lu.Position - Gu).Magnitude > 9 then
      Vu = D[11];
      Vu("Going to Jitterbug");
      local N = D[28];
      local Ku = N(fu.X - Gu.X, 0, fu.Z - Gu.Z);
      N = Ku.Magnitude > 0.1 and Ku.Unit;
        if N then
        Ku = N;
        else
        local hu = D[28];
        Ku =(hu(0, 0, - 1));
      end;
      local hu, wu = ipairs, { x(Du), x(fu), x(Gu + Ku * 6) };
        for x, x in hu(wu) do
        N = D[53];
          if not(N(x, Wu, 60)) then
          return false;
        end;
      end;
      Tu(Gu);
    end;
    lu = D[11];
    lu("Claiming Cricket's Banjo");
    Gu = D[9];
    lu, Vu = Gu("RF/BanjoCricket/AskClaim");
      if Vu == true then
      return true;
      elseif pu().Claimed == true then
      return true;
    end;
    task.wait(1);
  end;
  return pu().Claimed == true;
end;
  local function N() local x = D[8];
  local Du = x();
    local function Tu() return true;
  end;
    if Du then
    pcall(Du.UnequipTools, Du);
  end;
    if Su() then
    Du, x = U("Passages", "SecretRoomExit") or R, D[53];
    x(Du, Tu, 60);
    local U = os.clock() + 5;
      while os.clock() < U and(Su()) do
      local U, x = D[26], D[27];
      U(x(Du));
      task.wait(0.1);
    end;
  end;
  Tu = D[20];
  Tu.leaveTree();
end;
local U = Lu({ name = "Banjo", mover = true, gap = 3, pri = 6, soft = true });
  U.on = function() local x = D[25];
  return x.banjo and not K.done;
end;
  local function x(R) local Du = D[20];
    if Du.wispSay then
    local Du = D[20];
    Du.wispSay("Banjo cricket: " .. R);
  end;
end;
  U.want = function() if pu().Claimed == true then
  K.done = true;
  return x("done, Cricket's Banjo is yours");
end;
local R = D[1];
  if R:GetAttribute("EnchantedTreeUnlocked") ~= true then
  return x("needs the Enchanted Tree open (finish the wisp quest)");
end;
R = D[20];
  if not(R.bat()) then
  return x("needs a bat in your bag");
end;
  if os.clock() < K.next then
  return;
end;
return true;
end;
  U.run = function(U, R) U = D[20];
    if not(U.needBody()) then
    return x("leaving invisibility first");
  end;
  K.next = os.clock() + 15;
    if D[13](R) then
    U = D[20];
      if not(U.enterTree(R)) then
      return x("could not get into the Enchanted Tree");
    end;
    else
    return x("could not get into the Enchanted Tree");
  end;
    if not(o(R)) then
    N();
    return x("could not take the Secret Leap");
  end;
    if pu().Solved ~= true then
      if not(K.solved) then
        if not(ju(R)) then
        N();
        return x("puzzle not solved, trying again");
      end;
    end;
  end;
    if zu(R) then
    K.done = true;
    c("Banjo", "Cricket's Banjo claimed", "ok");
    x("done, Cricket's Banjo is yours");
  end;
  N();
end;
end);
  S("38_world#1", function() local K, N, o, U, x = { cd = { }, shot = 0, at = 0 }, { Prep = true, Match = true, SuddenDeath = true }, { Intro = true, Reveal = true, Prep = true, Match = true, SuddenDeath = true, Win = true, Outro = true };
  local R = Lu({ name = "Dawn", gap = 1 });
    R.on = function() local R = H() > 0;
      if R then
        if U == false then
        x = os.clock();
      end;
    end;
    U = R;
    return false;
  end;
  local U = D[20];
    U.dawnNow = function() local U = os.clock() -(x or - 99);
    return U < 20;
  end;
  local U = D[20];
    U.stealDawn = function(U, R) local ju, Du = os.clock() -(x or - 99), D[25];
    local x, zu = Du.steal;
      if x then
      Du = R and H() <= 0;
        if Du then
        zu = Du;
        else
        local R = ju < 20;
          if R then
          local Su = ju < 10;
            if Su then
            zu = Su;
            else
            local Su = D[20];
            zu = Su.stealWants();
          end;
          else
          zu = R;
        end;
      end;
      else
      zu = x;
    end;
    Du = nil;
      if zu then
      ju = D[20];
      Du =(ju.rank["Steal:filter"] or 9) < U;
      else
      Du = zu;
    end;
    return Du;
  end;
    local function U(x) local R = D[28];
    return R(x.X, 0, x.Z);
  end;
    local function x(R) if typeof(R) ~= "Instance" then
    return nil;
  end;
    if R:IsA("BasePart") then
    return R.Position;
    elseif R:IsA("Attachment") then
    return R.WorldPosition;
    elseif R:IsA("Model") then
    return R:GetPivot().Position;
  end;
  return R.Parent and x(R.Parent);
end;
local R = D[20];
  R.normalWalk = function(R) if R.WalkSpeed >= 16 then
  return R.WalkSpeed;
end;
  local R, ju = pcall(function() local Du = D[67];
  return require(X.Shared.Util.TreadmillUtil).SpeedPowerToWalkSpeed(Du().SpeedPower);
end);
return R and tonumber(ju) and ju >= 16 and ju or 16;
end;
  local function R(ju) local Du = D[8];
  local zu = Du();
    if ju then
      if zu then
      Du = D[1];
        if ju.Parent ~= Du.Character then
        pcall(zu.EquipTool, zu, ju);
      end;
    end;
  end;
  return ju;
end;
  local function ju(Du) local zu = D[15];
  local Su = zu();
    if Su and Du then
    local zu = U(Du - Su.Position);
      if zu.Magnitude > 0.1 then
        pcall(function() local Du = D[27];
        Su.CFrame = Du(Su.Position, Su.Position + zu.Unit);
      end);
    end;
  end;
end;
  local function Du(zu, Su) local Tu = D[39];
  local fu = Tu:FindFirstChild(zu);
    if fu then
      if fu:IsA("RemoteEvent") then
      d(fu.OnClientEvent, Su);
    end;
  end;
end;
  local function zu(Su) if type(Su) == "table" then
  K.snap, K.at = Su, os.clock();
end;
end;
  K.me = function() local Su, Tu = K.snap, ipairs;
  local fu = Su and type(Su.Entries) == "table" and Su.Entries or { };
    for pu, pu in Tu(fu) do
      if type(pu) == "table" then
      Su = D[1];
        if pu.UserId == Su.UserId then
        return pu;
      end;
    end;
  end;
end;
  K.held = function() local Su = K.snap;
  return Su ~= nil and o[Su.Phase] == true and os.clock() - K.at < 30 and K.me() ~= nil;
end;
local Su, Tu = { Liftoff = true, Launch = true, Chase = true, Boss = true, Finale = true }, D[20];
  Tu.peteRaid = function() return workspace:GetAttribute("PeteRaidLockdown") == true or workspace:GetAttribute("Event_PeteSpaceRaid") == true and Su[workspace:GetAttribute("PeteRaidPhase") or ""] == true;
end;
local Su = D[20];
  Su.lock = function() local Su = D[20];
    if Su.peteRaid() then
    return "PeteRaid";
  end;
  Su = D[20];
    if Su.fuseZone then
    local Su = D[20];
      if Su.fuseZone() then
      return "FuseZone";
    end;
  end;
    if K.held() then
    return "IslandWars";
  end;
end;
local Su = D[20];
  Su.realHum = function() local Su = D[20];
  local Tu, fu = Su.peteRaid() or K.held();
    if Tu then
    fu = Tu;
    else
    Su = D[1];
    fu = Su:GetAttribute("RaceId") ~= nil;
  end;
  return fu;
end;
local Su = D[20];
  Su.highOk = function() local Su = D[20];
  return(Su.lock() or "FuseZone") ~= "FuseZone";
end;
local Su;
local Tu, fu = 0, D[20];
  fu.hideTread = function(fu) Tu = math.max(Tu, os.clock() + fu);
    if Su then
    return;
  end;
  local pu = { };
  Su = pu;
    for Wu, Wu in ipairs(workspace:FindFirstChild("Plots") and workspace.Plots:GetChildren() or { }) do
    fu = { "TreadmillBottom", "TreadmillUpgrade" };
      for lu, Gu in ipairs(fu) do
      lu = Wu:FindFirstChild(Gu);
        for fu, fu in ipairs(lu and(lu:IsA("BasePart") and { lu } or lu:GetDescendants()) or { }) do
          if fu:IsA("BasePart") then
          pu[#pu + 1] = { fu, fu.CanTouch, fu.CanCollide };
          fu.CanTouch = false;
          fu.CanCollide = false;
        end;
      end;
    end;
  end;
      task.spawn(function() while true do
      local fu, Wu = os.clock(), Tu;
        if not(fu < Wu) then
        break;
      end;
      task.wait(0.2);
    end;
      for Tu, Tu in ipairs(pu) do
        if Tu[1].Parent then
        Tu[1].CanTouch, Tu[1].CanCollide = Tu[2], Tu[3];
      end;
    end;
    Su = nil;
  end);
end;
local Su = D[1];
  d(Su.CharacterAdded, function() local Tu = D[20];
  Tu.hideTread(6);
end);
  local function Tu() local fu = D[9];
  local pu, pu = fu("RF/IslandWars/Fetch");
  zu(pu);
end;
  Du("RE/LiveEvents/Began", function(fu) if fu == "CursedIslandWars" then
  K.sd = false;
  K.col = nil;
  task.spawn(Tu);
end;
end);
  Du("RE/LiveEvents/Ended", function(fu) if fu == "CursedIslandWars" then
  K.snap = nil;
  K.sd = false;
  K.col = nil;
end;
end);
local fu = Lu({ name = "IslandWarsInfo", gap = 5 });
  fu.on = function() return K.snap ~= nil and o[K.snap.Phase] == true;
end;
fu.fn = Tu;
Du("RE/IslandWars/State", zu);
  Du("RE/IslandWars/Moment", function(o, zu, fu) if o == "Cooldown" and type(zu) == "string" then
  K.cd[zu] = tonumber(fu) or 0;
  elseif o == "SuddenDeath" or o == "EarlySuddenDeath" or o == "Warning" and tonumber(zu) and tonumber(zu) <= 15 then
  K.sd = true;
  elseif o == "CollapseWarn" and type(zu) == "table" then
  K.col, K.colAt = zu, os.clock();
  elseif o == "Win" then
  K.sd = false;
  elseif o == "Outro" then
  K.sd = false;
end;
end);
  task.spawn(function() local o = D[9];
  local zu, zu = o("RF/LiveEvents/FetchRunning");
    if type(zu) == "table" then
      if zu.CursedIslandWars then
      Tu();
    end;
  end;
end);
    local function o(zu) pcall(function() local Tu = require(X.Controllers.Game.AdminAbuseClientController.Events.CursedIslandWars.Input);
    K.k0 = K.k0 or Tu.Knock;
      Tu.Knock = zu and function()
    end
    or K.k0;
  end);
end;
  table.insert(D[20].cleanup, function() o(false);
end);
  local function zu() local Tu = D[15];
  local fu = Tu();
    if fu then
      if K.col then
        if not(os.clock() - K.colAt < 8) then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  Tu = RaycastParams.new();
  Tu.FilterType = Enum.RaycastFilterType.Include;
  Tu.FilterDescendantsInstances = K.col;
  local pu, pu = D[28], workspace:Raycast(fu.Position, D[28](0, - 14, 0), Tu);
  return pu ~= nil;
end;
    local function Tu(fu) return L(function(L) return L.Name == fu;
  end);
end;
local L = Lu({ name = "IslandWars", mover = true, gap = 0.3, pri = - 2, urgent = true, hold = true, where = "any" });
  L.on = function() local fu, pu, Wu = K.snap, K.me(), D[25];
  return Wu.ciw and fu ~= nil and N[fu.Phase] == true and pu ~= nil and pu.State == "Alive" and os.clock() - K.at < 30;
end;
  L.want = function() return true;
end;
  L.run = function(fu, pu) o(true);
    while pu() do
    local pu, Wu, lu = K.snap, K.me(), D[15];
    fu = lu();
      if pu then
        if Wu then
          if fu then
            if Wu.State == "Alive" then
              if not(N[pu.Phase]) then
              break;
            end;
            else
            break;
          end;
          else
          break;
        end;
        else
        break;
      end;
      else
      break;
    end;
    local N, Gu, Vu = Wu.Team == "Red" and "Blue" or "Red", V(), pu.Island and pu.Island:FindFirstChild("Centre");
    lu = x(Vu and(Vu:FindFirstChild("Top")));
    Wu = lu and(K.sd or pu.Phase == "SuddenDeath" or zu());
      if Wu then
        if U(fu.Position - lu).Magnitude > 18 then
        local zu = D[11];
        zu("Island Wars: moving to the centre");
        local zu, Vu;
        zu, Vu, fu.AssemblyLinearVelocity = D[44], D[28], U(lu - fu.Position).Unit * math.max(D[44](), 30) + D[28](0, fu.AssemblyLinearVelocity.Y, 0);
      end;
    end;
    lu, Wu = 25;
      for U, zu in ipairs(type(pu.Entries) == "table" and pu.Entries or { }) do
      U = type(zu) == "table" and zu.Team == N and zu.State == "Alive" and typeof(zu.Model) == "Instance" and zu.Model:FindFirstChild("HumanoidRootPart");
      zu = U and(U.Position - fu.Position).Magnitude;
        if zu then
          if zu < lu then
          lu, Wu = zu, U;
          else
        end;
        else
      end;
    end;
    local U = D[25];
    Wu = if U.ciwT == "Walls and crystal" then
    nil
    else
    Wu;
      if pu.Phase ~= "Prep" then
      local zu, Vu = Tu("Bat"), Tu("PumpkinLauncher");
        if Wu and lu <= 10 and zu and Gu >=(K.cd.Bat or 0) then
        U = D[11];
        U("Island Wars: hitting an enemy");
        R(zu);
        ju(Wu.Position);
        l("RE/IslandWars/Use", "Swing", Wu);
        K.cd.Bat = math.max(K.cd.Bat or 0, Gu + 0.75);
        elseif Vu then
          if Gu >=(K.cd.PumpkinLauncher or 0) then
          local U, zu = type(pu.Barriers) == "table" and pu.Barriers[N], type(pu.Crystals) == "table" and pu.Crystals[N];
          local Tu = Wu and Wu.Position + Wu.AssemblyLinearVelocity *(lu / 110) or U and(tonumber(U.Health) or 0) > 0 and typeof(U.Model) == "Instance" and x(U.Model:FindFirstChild("Hitbox") or U.Model) or zu and(tonumber(zu.Health) or 0) > 0 and typeof(zu.Model) == "Instance" and x(zu.Model:FindFirstChild("Pivot", true) or zu.Model);
            if Tu then
            U = D[11];
            U(Wu and "Island Wars: shooting an enemy" or "Island Wars: shooting the enemy base");
            R(Vu);
            ju(Tu);
            zu = Vu:FindFirstChild("Handle") and Vu.Handle:FindFirstChild("Muzzle");
            local U, x = zu and zu:IsA("Attachment") and zu.WorldPosition;
              if U then
              x = U;
              else
              local U;
              U, x = D[28], fu.Position + D[28](0, 1.5, 0);
            end;
              if(Tu - x).Magnitude > 1 then
              K.shot = K.shot + 1;
              l("RE/IslandWars/Use", "Launch", K.shot, x,(Tu - x).Unit);
              K.cd.PumpkinLauncher = math.max(K.cd.PumpkinLauncher or 0, Gu + 1.25);
            end;
          end;
        end;
      end;
    end;
    N = D[23];
    N();
  end;
  return true;
end;
Su = Xu["Cursed Island Wars"];
local N = B("ciw", Su:Text("Cursed Island Wars Status", "Waiting for Cursed Island Wars"));
  P(Su, "Auto Play Cursed Island Wars", "ciw", true, function(U) o(U and K.held());
    if not(U) then
    uu(L);
  end;
end);
Du = D[25];
Du.ciwT = "Enemies and base";
  Su:Dropdown("Island Wars Target", { "Enemies And Base", "Walls And Crystal" }, "Enemies And Base", function(L) local o = D[25];
  o.ciwT = L == "Walls And Crystal" and "Walls and crystal" or "Enemies and base";
end);
local L = Lu({ name = "WarsInfo", gap = 1 });
  L.on = function() return au("Admin Abuse") or au("Event");
end;
  L.fn = function() local L, o, U = K.snap, K.me(), D[25];
  local K = U.ciw;
  N((if K then
  not K
  else
  "Off") or L and o and L.Phase .. " | Team " .. tostring(o.Team) .. " | " .. tostring(o.State) or L and "Watching, you are not on a team" or "Waiting for Cursed Island Wars");
end;
end);
  S("39_sky#1", function() local L = select(2, pcall(require, X.Shared.Util.StormheartCave));
  local K = select(2, pcall(require, X.Shared.Util.BlackMarket));
  local N, o = select(2, pcall(require, X.Data.BlackMarket)), D[39];
  local U, x = o:FindFirstChild("RE/StormheartCave/Rockfall"), D[39];
  local o, R = x:FindFirstChild("RE/StormheartCave/Rush"), D[28];
  local ju, Du = R(3200, 73, - 365), D[28];
  local zu, Su = Du(3032, 70, - 417), D[28];
  local Tu, fu, pu, Wu = Su(8455, 71, - 385), { }, { };
  local lu = Lu({ name = "Skyfall", mover = true, gap = 0.3, pri = 2 });
  local Gu = Lu({ name = "Storm", mover = true, gap = 0.5, pri = 3 });
  local Vu, Ku, hu = Lu({ name = "Market", mover = true, gap = 1, pri = 3 }), { }, { };
    for wu, yu in ipairs(type(N) == "table" and N.Items or { }) do
    x, Su = yu.StockMin or 1, yu.StockMax or 1;
    wu =(tostring(yu.DisplayName or yu.Id):gsub(" Mutation$", "") ..((yu.Kind == "Mutation" or yu.Kind == "Item") and " Mutation" or "")) .. " (" ..((Su > 1 and "x" ..(x < Su and x .. "-" or "") .. Su .. " - " or "") .. math.floor(yu.PriceHours * 10 + 0.5) / 10 .. "h of income") .. ")";
    Ku[#Ku + 1] = wu;
    hu[wu] = yu;
  end;
    local function x() local wu, yu = { }, D[25];
      for iu, ku in ipairs(yu.bmItems or { }) do
      iu = hu[ku];
        if iu then
        wu[iu.Id] = iu;
      end;
    end;
    return wu;
  end;
  local wu, yu = { { "Thunderstones", "rbxassetid://88230767796973", "#9EC2FF" }, { "Sparks", "rbxassetid://130172726226674", "#FFE066" }, { "Stormglass", "rbxassetid://114978474800693", "#7FD8FF" }, { "Thunderous", "rbxassetid://83094668121358", "#6C8CFF" } }, "Off";
  local iu, ku, Cu = Xu.Skyfall, Xu["Black Market"], { texts = { }, shown = { } };
    iu:Surface({ Name = "Skyfall Counters", ShowTitle = false, Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 4.4, MaxLines = 4.4, AutoHeight = true, BackgroundTransparency = 0.35, TextColor = Color3.fromRGB(255, 255, 255), TextStrokeTransparency = 0.6 }, Build = function(vu) Cu.st = vu:Text({ X = 0.7, Y = 0.2, Width = 1, Height = 1.5, Scale = 1.35, Wrap = false, Text = yu, Color = "#FFFFFF", TextStrokeTransparency = 0.6 });
    local Nu, qu = { }, 24;
      for tu, Yu in ipairs(wu) do
      Nu[tu] = vu:Image({ X = 0.7 +(tu - 1) * 5, Y = 1.95, Width = 2.2, Height = 2.2, Image = Yu[2], BackgroundTransparency = 1 });
      Cu.texts[Yu[1]] = vu:Text({ X = 3.1 +(tu - 1) * 5, Y = 2.2, Width = 2.5, Height = 1.7, Scale = 1.45, Wrap = false, Text = "0", Color = Yu[3], TextStrokeTransparency = 0.6 });
    end;
    vu:SetContentLines(4.4);
      function Cu.lay() local tu, Yu = { }, 0;
        for cu, nu in ipairs(wu) do
        tu[cu] = 2.5 + #(Cu.shown[nu[1]] or "0") * 0.8;
        Yu += tu[cu];
      end;
      local cu, nu = math.max(0.5,(qu - 1.4 - Yu) /(#wu - 1)), 0.7;
        for Yu, su in ipairs(wu) do
        Nu[Yu].Set({ X = nu });
        local wu, Nu = Cu.texts, su[1];
        local su, Eu = wu[Nu].Set, { X = nu + 2.5 };
        Eu.Width = tu[Yu] - 2.5 + 0.4;
        su(Eu);
        nu += tu[Yu] + cu;
      end;
    end;
    local wu;
      vu:OnResize(function(vu, vu, Nu) if vu ~= wu then
      wu = vu;
      qu = vu / math.max(Nu, 1);
      Cu.lay();
    end;
  end);
end
});
  local function wu(vu) yu = vu;
    O("skySt", function() if Cu.st then
    Cu.st.Set({ Text = vu });
  end;
end);
end;
  P(iu, "Auto Skyfall", "sky", false, function(yu) if not(yu) then
  uu(lu);
end;
end);
  P(iu, "Auto Start Storm Rush", "skyStart", false, function(yu) if not(yu) then
  local yu = D[25];
    if not(yu.skyJoin) then
    uu(Gu);
  end;
end;
end, "Starts it with your Stormglass, then collects Sparks");
  P(iu, "Auto Join Storm Rush", "skyJoin", false, function(yu) if not(yu) then
  local yu = D[25];
    if not(yu.skyStart) then
    uu(Gu);
  end;
end;
end, "Joins others' rushes and collects Sparks");
P(iu, "Auto Trade Sparks", "skyTrade", false);
P(iu, "Auto Buy Stormy Egg", "skyGacha", false);
  local function yu() local vu, Nu, qu = { }, ipairs, D[20];
  local tu = I[118](qu.ownedWeapons());
    for qu, Yu in Nu(I:Vy(tu)) do
    qu = D[20];
      if qu.weaponId[Yu] ~= "Raygun" then
      vu[#vu + 1] = Yu;
    end;
  end;
  return vu;
end;
  local function vu(Nu) local qu, tu, Yu = ipairs, { }, D[1];
  I:ly(tu, 0, Yu.Character, E());
    for Yu, Yu in qu(tu) do
      for qu, qu in ipairs(Yu and Yu:GetChildren() or { }) do
        if qu:IsA("Tool") then
          if qu:GetAttribute("GearName") == Nu then
          return qu;
        end;
      end;
    end;
  end;
end;
  local function Nu(qu, tu, Yu) local cu = D[1];
  local nu, su, Eu = "SAE_" .. Yu .. "_" .. cu.UserId .. ".txt", { };
      pcall(function() for Yu in readfile(nu):gmatch("[^\10]+") do
      su[Yu] = true;
    end;
  end);
    local function Yu() local cu = { };
      for ou, ou in ipairs(yu()) do
        if not(su[ou]) then
        cu[#cu + 1] = ou;
      end;
    end;
    return cu;
  end;
    local function cu() local ou = Yu();
    local Qu, Uu, Uu = table.concat(ou, "|"), D[25], table.concat(D[25][tu] or { }, "|");
      if Qu ~= Uu then
      local Qu = D[25];
      Qu[tu] = ou;
        pcall(function() Eu:Set(ou, true);
      end);
    end;
    return ou;
  end;
    local ou, ou, Qu = D[20], b(function() task.defer(cu);
    return yu();
  end, D[20].weaponIcon);
    Eu = F(qu, "Switch Weapons", tu, ou, Yu(), function(qu) if M.busy then
    return;
  end;
    for tu, Yu in ipairs(yu()) do
    tu = table.find(qu, Yu);
    su[Yu] = if tu then
    nil
    else
    not tu;
  end;
  qu = { };
    for yu in next, su, nil do
    qu[#qu + 1] = yu;
  end;
  pcall(writefile, nu, table.concat(qu, "\10"));
end, true);
Qu(Eu);
task.delay(5, cu);
local yu = { };
local qu = - 1;
  local function tu() local Yu = D[1];
  local nu, su = Yu.Character, V();
    if not(nu) then
    return;
  end;
    if os.clock() - qu > 0.5 then
    qu, yu = os.clock(), { };
    local qu, Eu = ipairs, I[118](cu());
      for cu, ou in qu(I:Vy(Eu)) do
      cu, Yu = yu, D[20];
      cu[#cu + 1] = vu(D[20].weaponId[ou] or ou);
    end;
      if #yu == 0 then
      qu = D[20];
      Eu = qu.bat();
        if Eu then
        local qu = D[20];
          if not(qu.raygun(Eu)) then
          yu[1] = Eu;
        end;
      end;
    end;
  end;
  local qu = yu;
    for yu, yu in ipairs(qu) do
      if yu.Parent ~= nu then
        if yu.Parent ~= nil then
        yu.Parent = nu;
      end;
    end;
      if yu.Parent == nu then
        if su >=(tonumber(yu:GetAttribute("CooldownEndTime")) or 0) then
        pcall(yu.Activate, yu);
      end;
    end;
  end;
end;
return tu;
end;
  local function yu() local qu = D[8];
  local tu = qu();
    if tu then
    pcall(tu.UnequipTools, tu);
  end;
end;
local qu, tu = Nu(iu, "skyW", "WeaponsOff"), D[20];
tu.wpick = Nu;
r(iu, "Tween Speed", "skySpd", 100, 700, 400, nil, 10);
P(iu, "Teleport", "skyTp", false, nil, "Teleport between rocks and Sparks instead of tween");
P(iu, "Fast Cave Trips", "skyFast", true, nil, "Enter and leave the Cave faster");
tu = { };
  for iu, Nu in next, hu, nil do
    if Nu.Id == "BlacklistedMutation" then
    tu[#tu + 1] = iu;
    elseif Nu.Id == "SpiritBloomMutation" then
    tu[#tu + 1] = iu;
  end;
end;
local iu = B("bm", ku:Text("Black Market Status", "Off"));
  P(ku, "Auto Buy Black Market", "bm", false, function(Nu) if not(Nu) then
  uu(Vu);
end;
end);
  N, Su = setmetatable, { __index = function(Nu, Nu) return hu[Nu] and hu[Nu].Icon;
end
};
F(ku, "Items To Buy", "bmItems", Ku, tu, nil, true).Icons = N({ }, Su);
r(ku, "Amount Per Item", "bmQty", 1, 5, 5, nil, 1);
r(ku, "Max Price", "bmMaxH", 0, 25, 0, "h", 1, nil, "Skip items that cost more than this many hours of your pet income (0 = any price)");
P(ku, "Unequip Pets For Lower Prices", "bmPets", false, nil, "Unequip before buying, Equip Best after");
P(ku, "Auto Use Free Rerolls", "bmRoll", false, nil, "Only uses rerolls you already have");
  if U then
    d(U.OnClientEvent, function(Su, Ku, hu) if Su == "Drop" then
    fu[Ku] = hu;
    elseif Su == "Collected" then
    fu[Ku] = nil;
    elseif Su == "DropGone" then
    fu[Ku] = nil;
    elseif Su == "Clear" then
    table.clear(fu);
  end;
end);
end;
  if o then
    d(o.OnClientEvent, function(Su, Ku) if Su == "Begin" and type(Ku) == "table" and Ku.Eligible == true then
    Wu, pu = Ku, { };
    local hu, ku = ipairs, type(Ku.Sparks) == "table" and Ku.Sparks or { };
      for Nu, tu in hu(ku) do
      Nu = L.DecodeSpark(tu);
        if Nu then
        tu = pu;
        tu[Nu.Id] = Nu;
      end;
    end;
    elseif Su == "Rejected" and Wu then
    local hu = Wu;
    hu.taken = hu.taken or { };
    hu = nil;
    hu, Wu.taken[Ku] = Wu, nil;
    hu.wait = nil;
    elseif Su == "Collected" and Wu then
      if Wu.wait then
      Wu.taken[Wu.wait] = true;
    end;
    Wu.wait = nil;
    elseif Su == "End" then
    Wu = nil;
    elseif Su == "Left" then
    Wu = nil;
  end;
end);
end;
  local function Su() local Ku, Ku, hu = D[34], pcall(D[34].Save.Peek);
  return Ku and type(hu) == "table" and hu or { };
end;
  local function Ku(hu) return tonumber((Su().Stormlands or { })[hu]) or 0;
end;
  local function hu() return tonumber((Su().GearInventory or { }).Stormglass) or 0;
end;
local ku = Lu({ name = "SkyInfo", gap = 1, info = true });
  ku.on = function() return au("Event");
end;
  ku.fn = function() local ku, Nu = Su(), D[20];
  local tu, Yu = Nu.mutItems;
    if tu then
    Nu = nil;
    Nu, Yu = D[20], select(2, D[20].mutItems());
    else
    Yu = tu;
  end;
  local Nu, tu = Yu or { }, { };
  tu.Thunderstones = C((ku.Stormlands or { }).Thunderstones or 0);
  tu.Sparks = C((ku.Stormlands or { }).Sparks or 0);
  tu.Stormglass = tostring((ku.GearInventory or { }).Stormglass or 0);
  tu.Thunderous = tostring(Nu.Thunderous or 0);
    O("skyCnt", function() local ku;
      for Nu, Yu in next, Cu.texts, nil do
        if Cu.shown[Nu] ~= tu[Nu] then
        Cu.shown[Nu] = tu[Nu];
        Yu.Set({ Text = tu[Nu] });
        ku = true;
        else
      end;
    end;
      if ku then
        if Cu.lay then
        Cu.lay();
      end;
    end;
  end);
end;
  local function ku(Cu) return workspace:GetAttribute(Cu);
end;
  local function Cu() return V() <(tonumber(ku("StormheartRockfallEndsAt")) or 0) and H() > 0;
end;
  local function Nu() local tu = D[1];
  return tu:GetAttribute("InStormheartCave") == true;
end;
  local function tu(Yu) return type(L) == "table" and L.Marker(L.LoadedMap(), Yu);
end;
  local function Yu(cu) local nu = D[8];
  local su = nu();
    if cu then
      if su then
      nu = D[1];
        if cu.Parent ~= nu.Character then
        pcall(su.EquipTool, su, cu);
      end;
    end;
  end;
  return cu;
end;
  local function cu(nu, su, Eu) local ou = D[8];
  local Qu, Uu = ou(), os.clock();
    if Qu then
    Qu.PlatformStand = true;
  end;
    repeat
    ou = D[26];
    ou(nu);
    Qu = D[23];
    Qu();
  until os.clock() - Uu >= su or Eu and Eu();
  nu = D[8];
  ou = nu();
    if ou then
    ou.PlatformStand = false;
  end;
end;
  local function nu(su, Eu, ou, Qu) local Uu = D[28];
  su += Uu(0, 3, 0);
  Uu = D[15];
  local Au = Uu();
  Uu = nil;
    if not(Qu) then
      if Au then
        if(Au.Position - su).Magnitude > 300 then
        mu(su, Eu);
      end;
    end;
    local Hu = D[15];
    Uu = Hu();
      if Uu then
        if(Uu.Position - su).Magnitude > 30 then
        local xu, Ru = D[26];
          if ou then
          Hu = D[27];
          Ru =(Hu(su, ou));
          else
          Ru = ou;
        end;
        local Hu;
          if Ru then
          Hu = Ru;
          else
          local Ru = D[27];
          Hu =(Ru(su));
        end;
        xu(Hu);
      end;
    end;
    return Eu();
  end;
  Qu = D[25];
    if Qu.skyTp then
    local Hu, xu = D[26];
      if ou then
      local Ru = D[27];
      xu =(Ru(su, ou));
      else
      xu = ou;
    end;
    local Ru;
      if xu then
      Ru = xu;
      else
      local xu = D[27];
      Ru =(xu(su));
    end;
    Hu(Ru);
    return Eu();
  end;
  Uu = Au;
    while Uu and(Eu()) and(Uu.Position - su).Magnitude > 2 do
    local Au, Hu, xu, Ru, Ru = su - Uu.Position, D[26], D[27], D[25], D[23];
    Hu(xu(Uu.Position + Au.Unit * math.min(Au.Magnitude, math.min(D[25].skySpd or 400, 700) * math.min(D[23](), 0.1))));
    xu = D[15];
    Uu =(xu());
  end;
    if ou then
    Uu, Qu = D[26], D[27];
    Uu(Qu(su, ou));
  end;
  return Eu();
end;
  local function su(Eu, ou) local Qu = D[15];
  local Uu = Qu();
  Qu = nil;
    if Uu then
    local Au = D[16];
    Qu = Au(Uu.Position);
    else
    Qu = Uu;
  end;
  local Au, Hu = not Qu;
    if Qu then
    Uu = D[17];
    Hu =(Uu(Eu, ou));
    else
    Hu = Au;
  end;
  return Hu;
end;
  local function Eu(ou) if ou and fireproximityprompt then
    pcall(function() ou.HoldDuration = 0;
    fireproximityprompt(ou);
  end);
end;
end;
  local function ou() local Qu = workspace:FindFirstChild("StormheartRockfallLocal");
  Qu = Qu and(Qu:FindFirstChild("Rocks"));
  local Uu = D[15];
  local Au = Uu();
  local Hu, xu;
    for Ru, Mu in ipairs(Qu and Qu:GetChildren() or { }) do
      if Au then
        if Mu:IsA("BasePart") then
        Uu = tonumber(Mu:GetAttribute("Health"));
          if Uu then
            if Uu > 0 then
              if Mu:HasTag("BatAutoSwing") then
              Ru =(Mu:FindFirstChild("InfusedCracks") and 100000 or 0) -(Mu.Position - Au.Position).Magnitude;
                if Hu then
                  if Ru > Hu then
                  Hu, xu = Ru, Mu;
                  else
                end;
                else
                Hu, xu = Ru, Mu;
              end;
              else
            end;
            else
          end;
          else
        end;
        else
      end;
      else
    end;
  end;
  return xu;
end;
  lu.on = function() local Qu = D[25];
    if not(Qu.sky) then
    return false;
  end;
    if Cu() then
      if D[4] ~= lu then
      wu(("Skyfall now, ends in %ds"):format(math.floor((tonumber(ku("StormheartRockfallEndsAt")) or 0) - V())));
    end;
    return true;
  end;
    if V() <(tonumber(ku("StormheartRockfallEndsAt")) or 0) then
    wu("Night, Skyfall waits for the day");
    return false;
  end;
  Qu = math.max((tonumber(ku("StormheartRockfallNextAt")) or 0) - V(), 0);
  wu(("Next Skyfall in %d:%02d"):format(math.floor(Qu / 60), math.floor(Qu % 60)));
  return false;
end;
  lu.want = function() local Qu = D[21];
    if not(Qu()) then
    return true;
  end;
end;
  lu.run = function(lu, Qu) if D[13](Qu) then
    if su(Qu, "Skyfall") then
      if not(nu(ju, Qu)) then
      return;
    end;
    else
    return;
  end;
  else
  return;
end;
lu = D[1];
local ju = lu.Character;
  local function Uu() local Au = Qu();
  local Qu;
    if Au then
    local Hu = D[1];
    Qu = Hu.Character == ju;
    else
    Qu = Au;
  end;
  return Qu;
end;
  while Uu() and(Cu()) do
  local Qu, Au = next(fu);
    if Qu and typeof(Au) == "Vector3" then
    wu("Picking up Stormglass");
    local Hu, xu = D[27], D[28];
    cu(Hu(Au + xu(0, 2, 0)), 0.3);
      if U then
      U:FireServer("Pickup", Qu);
    end;
    fu[Qu] = nil;
    else
    local U = ou();
      if U then
      wu(U:FindFirstChild("InfusedCracks") and "Smashing the lightning rock" or "Smashing rocks");
      local ou, ou = D[28], U.Position + D[28](0, 0, 6);
        if not(nu(ou, Uu, U.Position, true)) then
        break;
      end;
      ou = D[27];
        cu(ou(U.Position + D[28](0, 3, 6), U.Position), 4, function() qu();
        local qu = Uu();
        return(if qu then
        not U.Parent
        else
        not qu) or not U:HasTag("BatAutoSwing") or(tonumber(U:GetAttribute("Health")) or 0) <= 0 or next(fu) ~= nil;
      end);
      else
      wu("Waiting for rocks");
      lu = D[23];
      lu();
    end;
  end;
end;
yu();
lu = D[1];
  if lu.Character ~= ju then
  wu("Respawned, going back the normal way");
  return;
end;
wu("Skyfall over");
return true;
end;
  local function U() local ju, fu, lu, yu = ku("StormheartState"), tonumber(ku("StormheartPool")) or 0, tonumber(ku("StormheartCost")) or 3, D[25];
  local qu, ou = yu.skyStart and ju == "Idle" and hu() > 0 and fu + hu() >= lu;
    if qu then
    ou = qu;
    else
    yu, lu = ju == "Charging";
      if yu then
      lu = yu;
      else
      fu = ju == "Rush";
        if fu then
        local ju = D[1];
        lu = ju:GetAttribute("StormRushEligible") == true;
        else
        lu = fu;
      end;
    end;
      if lu then
      local ju = D[25];
      local fu = ju.skyStart and Nu();
        if fu then
        ou = fu;
        else
        ju = D[25];
        local fu = ju.skyJoin;
          if fu then
          local ju = Nu();
            if ju then
            ou = ju;
            else
            local ju = D[1];
            ou = ju:GetAttribute("StormRushEligible") == true;
          end;
          else
          ou = fu;
        end;
      end;
      else
      ou = lu;
    end;
  end;
  return ou;
end;
local ju, fu = 0;
R = D[39];
Du, N = R:FindFirstChild("RE/StormheartCave/Travel"), D[39];
local R, lu = N:FindFirstChild("RF/StormheartCave/Arrive"), D[39];
local N = lu:FindFirstChild("RF/StormheartCave/Leave");
  if Du then
    d(Du.OnClientEvent, function(Du, lu) if Du ~= "Enter" then
      if Du ~= "Exit" then
      return;
    end;
  end;
  ju = os.clock();
  local yu, qu = Du == "Exit" and N or R, D[25];
    if qu.skyFast then
      if yu then
        if type(lu) == "number" then
          if fu then
            if fu[1] == Du then
              if not(os.clock() - fu[2] < 25) then
              return;
            end;
            else
            return;
          end;
          else
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  fu = nil;
      task.spawn(function() for N = 1, 12, 1 do
      local N, R = pcall(yu.InvokeServer, yu, lu);
        if N and R == true then
        return;
        elseif Nu() ==(Du == "Enter") then
        return;
      end;
      task.wait(0.25);
    end;
  end);
end);
end;
  local function N(R) if Nu() then
  return true;
end;
wu("Entering the Stormheart Cave");
local Du = workspace.World.Build.Props:FindFirstChild("EnterZone", true);
local lu, yu = Du and Du:IsA("BasePart") and Du.Position;
  if lu then
  yu = lu;
  else
  Du = D[28];
  yu =(Du(3055, 76, - 420));
end;
Du = D[28];
local qu, ou = Du(yu.X, 70.7, yu.Z), D[28];
  if not(nu(qu - ou(0, 3, 0), R)) then
  return false;
end;
lu = workspace.World.Build.Props:FindFirstChild("StormheartCaveEnterPrompt", true);
lu = lu and(if lu:IsA("ProximityPrompt") then
lu
  else
  (lu:FindFirstChildWhichIsA("ProximityPrompt", true)));
  ou = ju;
  fu = { "Enter", os.clock() };
  yu = 0;
    while true do
    Du = Nu();
    local Qu =(if Du then
    not Du
    else
    yu < 6) and ju == ou;
      if not(Qu and R()) then
      break;
    end;
    local Qu, Uu = D[26], D[27];
    Qu(Uu(qu));
      if yu % 1 < 0.05 then
      Eu(lu);
    end;
    Uu = D[23];
    yu += Uu();
  end;
  yu = 0;
    while true do
    Du = Nu();
    qu =(if Du then
    not Du
    else
    ju ~= ou) and yu < 10;
      if not(qu and R()) then
      break;
    end;
    lu = D[23];
    yu += lu();
  end;
    if not(Nu()) then
    wu("Could not enter the cave");
    return false;
  end;
  yu = 0;
    while R() and yu < 2 do
    Du = D[23];
    yu += Du();
  end;
  return true;
end;
  local function R(Du) if not(Nu()) then
  return true;
end;
wu("Leaving the cave");
local lu = tu("ExitZone");
  if not(lu) then
  return false;
end;
local yu = D[28];
local qu, ou = yu(lu.Position.X, lu.Position.Y - lu.Size.Y / 2 + 3, lu.Position.Z), D[15];
yu =(ou());
  while yu and(Nu()) and(yu.Position - qu).Magnitude > 2 and(Du()) do
  local Qu, Uu, Au, Hu, Hu = qu - yu.Position, D[26], D[27], D[25], D[23];
  Uu(Au(yu.Position + Qu.Unit * math.min(Qu.Magnitude, math.min(D[25].skySpd or 400, 700) * math.min(D[23](), 0.1))));
  ou = D[15];
  yu =(ou());
end;
ou = ju;
fu = { "Exit", os.clock() };
lu = 0;
  while true do
  local fu = Nu() and lu < 20 and ju == ou;
    if not(fu and(Du())) then
    break;
  end;
  local fu, Qu = D[26], D[27];
  fu(Qu(qu));
  fu = D[23];
  lu += fu();
end;
lu = 0;
  while true do
  qu = Nu() and ju ~= ou and lu < 10;
    if not(qu and(Du())) then
    break;
  end;
  local ju = D[23];
  lu += ju();
end;
  if Nu() then
  return false;
end;
lu = 0;
  while lu < 1 and(Du()) do
  qu = D[23];
  lu += qu();
end;
ou = D[47];
local ju, ju, fu = D[28], ou() + D[28](0, 3, 0), D[15];
yu = fu();
  if yu then
  qu = D[16];
    if qu(yu.Position) then
    else
      if(yu.Position - ju).Magnitude > 300 then
      wu("Going home");
      mu(ju, Du);
      lu = D[15];
      yu =(lu());
      else
    end;
  end;
  else
end;
fu = nil;
  if yu then
  qu = D[16];
  fu = not qu(yu.Position);
  else
  fu = yu;
end;
  if fu then
  wu("Going home");
    while yu and(Du()) and(yu.Position - ju).Magnitude > 3 do
    local Du, fu, qu, ou, ou = ju - yu.Position, D[26], D[27], D[25], D[23];
    fu(qu(yu.Position + Du.Unit * math.min(Du.Magnitude, math.min(D[25].skySpd or 400, 700) * math.min(D[23](), 0.1))));
    lu = D[15];
    yu =(lu());
  end;
end;
return true;
end;
local ju = D[20];
  ju.caveGate = function(ju, Du) if ju == Gu then
  return true;
  elseif not(Nu()) then
  return true;
end;
return R(Du);
end;
  Gu.on = function() local ju = D[25];
    if not(ju.skyStart) then
    local Du = D[25];
      if not(Du.skyJoin) then
      local Du = D[25];
        if not(Du.skyTrade) then
        local Du = D[25];
          if not(Du.skyGacha) then
          return false;
        end;
      end;
    end;
  end;
  ju = D[25];
  local Du, fu = ju.skyStart;
    if Du then
    fu = Du;
    else
    ju = D[25];
    fu = ju.skyJoin;
  end;
  Du, ju = fu and(U() or Wu ~= nil);
    if Du then
    ju = Du;
    else
    fu = D[25];
    ju = fu.skyTrade and Ku("Sparks") >= 150;
  end;
  fu = nil;
    if ju then
    fu = ju;
    else
    Du = D[25];
    fu = Du.skyGacha and Ku("Thunderstones") >= 200 and(type(L) ~= "table" or L.GachaOpen());
  end;
  return fu;
end;
  Gu.want = function() local ju = D[21];
    if not(ju()) then
    local ju = D[25];
      if ju.sky then
        if not(Cu()) then
        return true;
      end;
      else
      return true;
    end;
  end;
end;
  Gu.run = function(ju, Du) if D[13](Du) then
    if not(Nu()) then
      if not(su(Du, "Storm Rush")) then
      return;
    end;
  end;
  else
  return;
end;
ju = D[25];
local fu, lu = ju.skyStart;
  if fu then
  lu = fu;
  else
  ju = D[25];
  lu = ju.skyJoin;
end;
fu = lu and(U() or Wu);
  if fu then
    if not(N(Du)) then
    return;
  end;
  ju = tu("Conductor");
    while true do
    lu = Du();
    local U;
      if lu then
      local Gu = D[25];
      U = Gu.skyStart;
      else
      U = lu;
    end;
      if not(U and ku("StormheartState") == "Idle" and hu() > 0 and ju) then
      break;
    end;
    wu("Inserting Stormglass");
    Yu(vu("Stormglass"));
    cu(ju.CFrame + D[28](0, 3, 6), 0.6);
    Eu(ju:FindFirstChild("InsertPrompt", true));
    cu(ju.CFrame + D[28](0, 3, 6), 0.6);
  end;
  local U = os.clock() + 90;
    while true do
    local Gu = Du() and os.clock() < U and(ku("StormheartState") == "Charging" or Wu);
      if not Gu then
      break;
    end;
    local U, hu = tu("FlightCenter"), V();
    local yu, ku;
      if Wu and U and hu <=(tonumber(Wu.EndsAt) or 0) then
      Gu = Wu;
      Gu.taken = Gu.taken or { };
      local Cu = D[15];
      local vu, qu = Cu(), pu;
        for pu, tu in next, qu, nil do
        Cu = Wu.taken[pu];
        if if Cu then
        not Cu
        else
          hu - tu.Born >= 0.85 then
          pu =(vu and(L.SparkPosition(tu, U.Position, hu) - vu.Position).Magnitude or 0) -(tu.Tier == "Golden" and 400 or tu.Tier == "Purple" and 120 or 0);
          if if ku then
          pu < ku
          else
            not ku then
            yu = tu;
            ku = pu;
            else
          end;
          else
        end;
      end;
      else
    end;
      if yu then
      wu("Catching Sparks (" .. Ku("Sparks") .. ")");
      Gu = D[15];
      local pu, Cu, vu = Gu(), os.clock(), D[25];
        if not(vu.skyTp) then
        hu = D[8];
        ku = hu();
          if ku then
          ku.PlatformStand = true;
        end;
      end;
        while true do
        vu = D[25];
        local Gu = vu.skyTp;
        local hu =(if Gu then
        not Gu
        else
        pu) and Wu and Du();
          if not(hu and os.clock() - Cu < 3) then
          break;
        end;
        Gu = L.SparkPosition(yu, U.Position, V()) - pu.Position;
          if Gu.Magnitude <= 4 then
          break;
        end;
        local ku, Cu, qu, qu = D[26], D[27], D[25], D[23];
        ku(Cu(pu.Position + Gu.Unit * math.min(Gu.Magnitude, math.min(D[25].skySpd or 400, 700) * math.min(D[23](), 0.1))));
        hu = D[15];
        pu =(hu());
      end;
        if not(Wu) then
        continue;
      end;
      vu = Wu;
      vu.wait = yu.Id;
      vu = D[27];
        cu(vu(L.SparkPosition(yu, U.Position, V())), 0.6, function() local L = if Wu then
        Wu.wait ~= yu.Id
        else
        not Wu;
        return L;
      end);
        if Wu then
          if Wu.wait == yu.Id then
          vu = nil;
          vu, Wu.taken[yu.Id] = Wu, true;
          vu.wait = nil;
        end;
      end;
      else
      wu(Wu and "Waiting for Sparks" or "Stormheart charging");
      local L = D[23];
      L();
    end;
  end;
end;
ju = D[25];
  if ju.skyTrade and Ku("Sparks") >= 150 and N(Du) then
  fu = nil;
    for L, L in ipairs(workspace:GetDescendants()) do
      if L:IsA("ProximityPrompt") then
        if L.Name == "TalkPrompt" then
          if L:FindFirstAncestor("Rumble") then
          fu = L;
          break;
        end;
      end;
    end;
  end;
  lu = fu and fu.Parent and fu.Parent:IsA("BasePart") and fu.Parent.Position;
    if lu then
    local L, N = D[27], D[28];
    cu(L(lu + N(0, 2, 5), lu), 0.4);
  end;
    while Ku("Sparks") >= 150 and(Du()) do
    wu("Trading Sparks");
    local L = D[9];
    local N, N = L("RF/StormheartCave/Trade");
      if not(N) then
      break;
    end;
  end;
end;
  if Du() then
  R(Du);
end;
  while true do
  ju = D[25];
    if not(ju.skyGacha and not Nu() and Ku("Thunderstones") >= 200 and(Du())) then
    break;
  end;
  wu("Buying a Stormy Egg");
    if not(nu(zu, Du)) then
    return;
  end;
  fu, lu = D[27], D[28];
  cu(fu(zu + lu(0, 3, 4)), 0.3);
  local L = D[9];
  local N, N = L("RF/StormheartCave/GachaBuy");
    if not(N) then
    return true;
  end;
end;
return true;
end;
  local function L() return type(K) == "table" and K.LiveVisit();
end;
local N, U = { }, D[1];
local R, ju = "ChilliLibrary/SAE_BMPets_" .. U.UserId .. ".txt", 0;
  local function Du() local zu, fu = pcall(isfile, R);
  return zu and fu;
end;
    local function zu() for fu = 1, 5, 1 do
    fu = D[9];
    fu("RF/Haul/WearBest");
    task.wait(1);
    fu = D[9];
    local pu, pu = fu("RF/Haul/FetchWearBestStatus");
      if not(pu) then
      break;
    end;
  end;
  pcall(delfile, R);
  table.clear(D[20].penOut);
end;
  if Du() then
  U = tostring(select(2, pcall(readfile, R)));
    for fu in U:gmatch("[^\10]+") do
    o = D[20];
    o.penOut[fu] = true;
  end;
end;
    task.spawn(function() while true do
    local o = D[56];
      if not o then
      break;
    end;
      if os.clock() > ju then
        if Du() then
        zu();
      end;
    end;
    task.wait(10);
  end;
end);
  local function o(U) local fu = x()[U.Id];
  local x, pu = fu and(U.Stock or 0) > 0;
    if x then
    local Wu;
    Wu, pu = D[25],(N[U.Id] or 0) <(D[25].bmQty or 5);
    else
    pu = x;
  end;
  x = nil;
    if pu then
    local Wu = D[25];
    local lu =(Wu.bmMaxH or 0) == 0;
      if lu then
      x = lu;
      else
      Wu = nil;
      Wu, x = D[25], fu.PriceHours <= D[25].bmMaxH;
    end;
    else
    x = pu;
  end;
  return x and(tonumber(Su().Money) or 0) >=(U.Price or 1 / 0);
end;
  local function U() local x, fu = L();
  local pu, Wu = Su().BlackMarket, D[25];
  return Wu.bmRoll and x and type(pu) == "table" and pu.VisitId == x and(tonumber(pu.RerollCredits) or 0) > 0 and K.CanReroll(fu);
end;
  local function x() local fu = Su().BlackMarket;
    if type(fu) ~= "table" then
    return true;
    elseif fu.VisitId ~= L() then
    return true;
  end;
    for pu, pu in ipairs(fu.Offer or { }) do
      if o(pu) then
      return true;
    end;
  end;
  return U();
end;
  Vu.on = function() local fu = D[25];
    if not(fu.bm) then
    return false;
  end;
  local fu, pu = L();
    if not(fu) then
    iu("Waiting for Slick Rick");
    return false;
  end;
    if fu ~= N.v then
    table.clear(N);
    N.v = fu;
  end;
  iu(("Slick Rick is here, leaves in %ds"):format(math.max(0, math.floor((pu or 0) - V()))));
  return(tonumber(Su().SpeedPower) or 0) >= 250000000000 and x();
end;
  Vu.want = function() local x = D[21];
    if not(x()) then
    return true;
  end;
end;
  Vu.run = function(x, fu) if D[13](fu) then
    if not(su(fu, "Black Market")) then
    return;
  end;
  else
  return;
end;
x = K.Station and K.Station();
local K = x and x.Position or Tu;
iu("Going to Slick Rick");
  if not(nu(K, fu)) then
  return;
end;
local Tu, pu = D[27], D[28];
cu(Tu(K + pu(0, 3, 6)), 0.4);
K, Tu, pu = Su().BlackMarket, L(), D[25];
x = pu.bmPets and type(K) == "table" and K.VisitId ~= Tu and table.clone(Su().EquippedAssets or { }) or { };
  if #x > 0 then
  ju = os.clock() + 120;
  pcall(writefile, R, table.concat(x, "\10"));
  iu("Taking pets out of the pen");
  K = ipairs;
    for L, L in K(x) do
    Tu = D[20];
    Tu.penOut[L] = true;
  end;
  pu = ipairs;
    for L, R in pu(x) do
    L = D[9];
    L("RF/PenRoster/AskDoff", R);
  end;
end;
pu = D[9];
Tu, x, K = pu("RF/BlackMarket/AskOpen");
  if not x then
  iu(tostring(K or "Slick Rick closed"));
  Vu.at = os.clock() + 30;
    if Du() then
    zu();
  end;
  ju = 0;
  return;
end;
  repeat
  pu, x = ipairs,(Su().BlackMarket or { }).Offer or { };
    for L, R in pu(x) do
      while fu() and(o(R)) do
      L = D[9];
      local o, o, x = L("RF/BlackMarket/AskBuy", R.Id);
      K = D[11];
      K(tostring(x or R.Id), o and "ok" or "warn");
        if not(o) then
        break;
      end;
      N[R.Id] =(N[R.Id] or 0) + 1;
      o = 0;
        while o < 0.5 do
        x = D[23];
        o += x();
      end;
        for L, L in ipairs((Su().BlackMarket or { }).Offer or { }) do
        R = if L.Id == R.Id then
        L
        else
        R;
      end;
    end;
  end;
    if fu() then
      if not(U()) then
      break;
    end;
    else
    break;
  end;
  local L = D[9];
  local K, K, o = L("RF/BlackMarket/AskReroll");
  L = D[11];
  L(tostring(o or "Rerolled"), K and "ok" or "warn");
    if not(K) then
    break;
  end;
  K = N.v;
  table.clear(N);
  N.v = K;
  o = 0;
    while o < 0.5 do
    L = D[23];
    o += L();
  end;
until false;
  if Du() then
  iu("Equipping best pets");
  zu();
end;
ju = 0;
return true;
end;
end);
  S("40_esp#1", function() local L = Xu.ESP;
  local K = gethui and gethui() or z("CoreGui");
  local N = Color3.fromRGB;
  local o = UDim2.fromScale;
  local U = UDim2.fromOffset;
  local x = Vector2.new;
  local R = ColorSequenceKeypoint.new;
  local ju = ColorSequence.new;
  local Du = math.floor;
  local zu = math.max;
  local Su = Color3.new(1, 1, 1);
  local Tu = Color3.new(0, 0, 0);
  local fu = 1 / 0;
  local pu = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold);
  local Wu = Font.new("rbxasset://fonts/families/FredokaOne.json", Enum.FontWeight.Regular);
  P(L, "Inventory Values", "espInv", true);
    local function lu(...) local Gu, Vu = { ... }, { };
      for Ku = 1, #Gu, 4 do
      Vu[#Vu + 1] = R(Gu[Ku], N(Gu[Ku + 1], Gu[Ku + 2], Gu[Ku + 3]));
    end;
    return ju(Vu);
  end;
  local Gu, Vu, Ku = lu(0, 8, 8, 8, 1, 8, 8, 8), { t = lu(0, 255, 231, 158, 0.4, 255, 196, 66, 1, 214, 142, 12), s = lu(0, 122, 76, 0, 0.55, 62, 38, 0, 1, 20, 12, 0), o = N(255, 232, 152) }, { };
  Ku.t = lu(0, 255, 198, 132, 0.4, 255, 146, 40, 1, 206, 92, 0);
  Ku.s = lu(0, 112, 54, 0, 0.55, 56, 27, 0, 1, 18, 8, 0);
  Ku.o = N(255, 194, 112);
  local hu, wu, yu = { t = lu(0, 255, 105, 105, 0.4, 255, 28, 40, 1, 184, 0, 18), s = lu(0, 124, 0, 15, 0.55, 61, 0, 9, 1, 18, 0, 3), o = N(255, 128, 138) }, { t = lu(0, 170, 255, 160, 0.45, 58, 255, 55, 1, 20, 109, 0), s = lu(0, 10, 52, 6, 1, 3, 16, 0), o = N(58, 255, 55) }, { };
  yu.t = lu(0, 255, 255, 255, 0.5, 222, 222, 222, 1, 255, 255, 255);
  yu.s = Gu;
    local function iu(ku) return { t = ju({ R(0, ku:Lerp(Su, 0.5)), R(0.4, ku:Lerp(Su, 0.1)), R(1, ku:Lerp(Tu, 0.25)) }), s = ju({ R(0, ku:Lerp(Tu, 0.55)), R(0.55, ku:Lerp(Tu, 0.75)), R(1, ku:Lerp(Tu, 0.92)) }) };
  end;
    local function R() local ju = workspace.CurrentCamera;
    return ju and ju.ViewportSize.Y or 1080;
  end;
    local function ju(ku) return zu(6, Du(math.clamp(R() * 0.014, 13, 19) * ku));
  end;
    local function ku(Cu, vu) return zu(30, Du(Cu * vu));
  end;
    local function Cu() return W("ScreenGui", { Parent = K, Archivable = false, ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 48 });
  end;
    local function K(vu) return vu and vu.Parent and vu or Cu();
  end;
    local function vu(Nu) local qu = W("BillboardGui", { Parent = Nu, AlwaysOnTop = true, LightInfluence = 0, MaxDistance = fu });
    Nu = W("Frame", { Parent = qu, BackgroundTransparency = 1, BorderSizePixel = 0, Size = o(1, 1) });
    W("UIListLayout", { Parent = Nu, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder });
    return qu, Nu;
  end;
    local function Nu(qu) qu.BackgroundTransparency = 1;
    qu.Text = "";
    qu.TextScaled = true;
    return W("TextLabel", qu);
  end;
    local function qu(tu, Yu, cu, nu, su, Eu) local ou = W("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, LineJoinMode = Enum.LineJoinMode.Round, Color = Su, Transparency = Yu });
      ou.Thickness = pcall(function() ou.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize;
    end) and cu or nu;
    ou.Parent = tu;
    return W("UIGradient", { Parent = ou, Rotation = 90, Color = su }), W("UIGradient", { Parent = tu, Rotation = 90, Color = Eu });
  end;
    local function tu(Yu, cu, nu, su) local Eu = W("Frame", { Parent = Yu, BackgroundTransparency = 1, BorderSizePixel = 0, Size = o(1, su), LayoutOrder = nu });
    nu, su = Nu({ Parent = Eu, Size = o(1, 1), ZIndex = 2, FontFace = cu, Position = U(1, 1), TextColor3 = Tu, TextTransparency = 0.1 }), Nu({ Parent = Eu, Size = o(1, 1), ZIndex = 3, FontFace = cu, TextColor3 = Su });
    cu, Yu = qu(su, 0.05, 0.05, 1.2);
    return { h = Eu, sh = nu, l = su, sg = cu, tg = Yu };
  end;
    local function Yu(cu, nu, su) if cu.l.Text ~= nu then
    cu.l.Text, cu.sh.Text = nu, nu;
  end;
    if cu.p ~= su then
    cu.p, cu.tg.Color, cu.tg.Rotation, cu.sg.Color = su, su.t, su.r or 90, su.s;
  end;
end;
  local function cu(nu, su, Eu, ou) return W("Highlight", { Adornee = nu, Parent = su, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, FillTransparency = 0.76, OutlineTransparency = 0.02, FillColor = Eu, OutlineColor = ou });
end;
    local function nu(su) for Eu, Eu in ipairs(su) do
      pcall(function() Eu:Disconnect();
    end);
  end;
  table.clear(su);
end;
  local function su(Eu, ou, Qu) local Uu, Au, Hu = false, false, false;
    local function xu() if Hu then
    return;
    elseif Uu == Au then
    return;
  end;
  Au = Uu;
    if Uu then
    ou();
    else
    Qu();
  end;
end;
  table.insert(D[20].cleanup, function() Hu = true;
  Qu();
end);
  local function ou(Qu) Uu = Qu;
  xu();
  task.delay(0.35, xu);
end;
return L:Toggle(Eu, false, ou);
end;
    local function Eu(ou, Qu, Uu) L:Slider(ou, 50, 200, 75, function(ou) Uu(ou / 100);
  end, "%", 5, nil, Qu);
end;
  do
  local ou = { 3.2, 1.35, 1.2, 1, 1.1, 1 };
  local Qu = Font.new("rbxassetid://12187365977", Enum.FontWeight.Bold);
  local Uu, Au = lu(0, 255, 255, 255, 0.2, 206, 212, 224, 0.42, 74, 80, 94, 0.58, 42, 46, 56, 0.78, 158, 166, 182, 1, 250, 252, 255), { };
  Au.t = lu(0, 255, 255, 255, 0.5, 222, 238, 255, 1, 255, 255, 255);
  Au.s = Gu;
  local Hu = iu(N(77, 255, 122));
  local xu, Ru = iu(N(143, 227, 255)), { Golden = Vu };
  Ru.Sakura = iu(N(255, 158, 216));
  Ru.GreatBloom = iu(N(124, 255, 196));
  Ru.Boss = iu(N(255, 122, 122));
  Ru.Monstrous = iu(N(192, 139, 255));
  Ru.Silver = { t = lu(0, 255, 255, 255, 0.45, 214, 222, 232, 1, 150, 160, 175), s = lu(0, 60, 66, 78, 0.55, 30, 33, 40, 1, 10, 11, 14) };
  Ru.Rainbow = { t = lu(0, 255, 107, 107, 0.2, 255, 179, 107, 0.4, 255, 240, 107, 0.6, 107, 255, 138, 0.8, 107, 200, 255, 1, 185, 107, 255), s = lu(0, 20, 20, 30, 1, 8, 8, 12), r = 0 };
  local Mu = D[39];
  local Ou, Bu, _u, Zu, Pu, Fu, bu, ru, Im, Lm, um, jm, Dm = Mu:FindFirstChild("RF/EggWorld/AskFieldEggSnapshot"), 0, 5, 0, { Icon = true, Name = true, Value = true }, 0.75, false, true, false, { }, { }, { };
  local mm, zm, gm, Xm, Jm = false, 0, 0, false;
  local Sm, am = false, false;
    local function Tm(em) local fm = um[em];
      if fm then
      return fm;
    end;
    local dm = v(em);
    dm = type(dm) == "table" and dm or nil;
    local pm = dm and type(dm.Rarity) == "table" and dm.Rarity or nil;
    local Wm, lm = iu(pm and typeof(pm.Color) == "Color3" and pm.Color or Su), pm and pm.RarityGradient;
      if pm then
        if typeof(lm) ~= "Instance" then
        local iu, Gm, Vm = ipairs, { "Assets", "UI", "RarityGradients", tostring(pm._id or pm.DisplayName or ""), "RarityGradient" }, X;
          for Km, Km in iu(Gm) do
          Vm = Vm and(Vm:FindFirstChild(Km));
        end;
        lm = Vm;
        else
      end;
      else
    end;
      if typeof(lm) == "Instance" then
        if lm:IsA("UIGradient") then
        Wm.t, Wm.r = lm.Color, lm.Rotation;
      end;
    end;
    local iu = pm and tostring(pm.DisplayName or pm._id or "") or "";
    fm = { n = pm and tonumber(pm.RarityNumber or pm.Rank) or 0, nm = iu, rp = iu:upper() == "SECRET" and { t = Uu, s = Wm.s, r = 90 } or Wm, dn = tostring(dm and dm.DisplayName or em), ic = dm and dm.Icon or nil };
    um[em] = fm;
    return fm;
  end;
    local function iu(Uu) local um, em = Uu.Model;
      if typeof(um) == "Instance" then
      em = um:FindFirstChild("Hitbox", true) or um:FindFirstChildWhichIsA("BasePart", true);
      else
      local fm = workspace:FindFirstChild("AreaEggSlotsClient");
      um = fm and fm:FindFirstChild(Uu.Uid);
      em = um and um:IsA("Model") and um:FindFirstChild("Hitbox");
    end;
    return em and em:IsA("BasePart") and em or nil;
  end;
    local function Uu(um) um = tonumber(um) or 0;
    local em = 0;
      while math.abs(um) >= 1000 and em < #k do
      um, em = um / 1000, em + 1;
    end;
    return(em == 0 and "%.0f" or "%.2f"):format(um) ..(k[em] or "");
  end;
    local function um(em) local fm = workspace.CurrentCamera;
    return fm and em * fm.ViewportSize.Y /(40 * math.tan(math.rad(fm.FieldOfView) * 0.5)) or fu;
  end;
    local function em(fm) local dm, pm = fm.v, 0;
      for Wm, lm in ipairs(ou) do
      pm = if dm[Wm] then
      pm + lm
      else
      pm;
    end;
    pm = zu(pm, 1);
      for Wm, lm in ipairs(fm.hs) do
      lm.Visible, lm.Size = dm[Wm], o(1, dm[Wm] and ou[Wm] / pm or 0);
    end;
    local ou, Wm, lm = ku(120, Fu), zu(1, Du(ju(Fu) * pm)), 4.5 * Fu;
      if fm.w ~= ou or fm.ht ~= Wm or fm.f ~= bu then
      dm = nil;
      dm, fm.w, fm.ht = bu, ou, Wm;
      fm.f = dm;
      fm.b.Size, fm.b.MaxDistance = bu and o(lm, lm * Wm / ou) or U(ou, Wm), bu and um(lm) or fu;
    end;
  end;
    local function ou() local um, fm = vu(Jm);
    local dm = W("Frame", { Parent = fm, BackgroundTransparency = 1, BorderSizePixel = 0 });
    local pm = W("ImageLabel", { Parent = dm, AnchorPoint = x(0.5, 1), BackgroundTransparency = 1, Position = o(0.5, 1), Size = o(1, 1), ScaleType = Enum.ScaleType.Fit });
    W("UIAspectRatioConstraint", { Parent = pm, DominantAxis = Enum.DominantAxis.Height });
    local Wm, lm = { b = um, ic = pm, r = { }, hs = { dm }, v = { false, true, false, false, false, false } }, { pu, Qu, pu, pu, pu };
      for Qu, um in ipairs(lm) do
      Wm.r[Qu] = tu(fm, um, Qu, 0);
      Wm.hs[Qu + 1] = Wm.r[Qu].h;
    end;
    em(Wm);
    return Wm;
  end;
    local function Qu(um) return t(um.AssetCategory, um.AssetScale, type(um.Mutations) == "table" and um.Mutations);
  end;
    local function um(fm, dm, pm) local Wm, lm = { }, workspace:FindFirstChild("PlacedEggRenders");
    local Gm;
      if lm then
      local Vm = D[22];
      Gm = Vm("Egg", "ReadOwnerEggs", fm.UserId);
      else
      Gm = lm;
    end;
      if type(Gm) ~= "table" then
      return Wm;
    end;
    local Vm, Km = tostring(fm.UserId), { };
      for hm, hm in ipairs(lm:GetChildren()) do
        if hm.Name:find(Vm, 1, true) then
        Km[#Km + 1] = hm;
      end;
    end;
      for hm, wm in next, Gm, nil do
        if type(wm) == "table" and wm.Placement ~= nil and type(wm.AssetCategory) == "string" then
        local Gm, ym = tostring(hm);
          for hm, hm in ipairs(Km) do
            if hm.Name:find(Gm, 1, true) or hm:GetAttribute("Uid") == Gm then
            ym = hm;
            break;
          end;
        end;
          if ym then
            lm, fm = pcall(function() return ym:IsA("Model") and ym:GetPivot() or ym.CFrame;
          end);
          Vm = type(wm.Mutations) == "table" and wm.Mutations or { };
          Wm[#Wm + 1] = { Uid = pm .. Gm, AssetCategory = wm.AssetCategory, AssetScale = wm.AssetScale, Mutations = Vm, BaseMutation = wm.BaseMutation or Vm[1], State = "Base", AreaId = dm, BottomCFrame = lm and fm or nil, Model = ym };
        end;
      end;
    end;
    return Wm;
  end;
    local function fm(dm, pm) local Wm = dm.State ~= "Claimed" and pm.n >= _u and not(Zu > 0 and Qu(dm) < Zu);
    return Wm;
  end;
    local function dm(pm, Wm, lm) local Gm, Vm, Km, hm, wm, ym = iu(Wm), Wm.BottomCFrame, pm.r, { }, { }, { };
    local iu = typeof(Vm) == "CFrame";
      if iu then
      local im = Gm or workspace.Terrain;
        if pm.a ~= im or pm.cf ~= Vm then
        pm.a, pm.cf, pm.b.Adornee = im, Vm, im;
        local km;
        km, pm.b.StudsOffsetWorldSpace = D[28], Vm.Position - im.Position + D[28](0,(Gm and Gm.Position.Y - Vm.Position.Y or 1) + 0.8, 0);
      end;
    end;
      local function im(km) if type(km) == "string" then
        if km ~= "" then
          if km ~= "Normal" then
            if not(wm[km]) then
            wm[km] = true;
            hm[#hm + 1] = km;
          end;
        end;
      end;
    end;
  end;
  im(Wm.BaseMutation);
    for wm, km in next, type(Wm.Mutations) == "table" and Wm.Mutations or { }, nil do
    im(type(wm) == "string" and km == true and wm or km);
  end;
  local wm, km, Cm, vm, Nm, qm, tm = tonumber(Wm.AssetScale) or 1, { }, Pu.Icon == true and lm.ic ~= nil, Pu.Name == true, Pu.Rarity == true and lm.nm ~= "", Pu.Mutation == true and hm[1] ~= nil, Pu.Value;
  I:ly(km, 0, Cm, vm, Nm, qm, tm == true, false);
    if km[1] then
      if pm.ic.Image ~= tostring(lm.ic) then
      pm.ic.Image = tostring(lm.ic);
    end;
  end;
    if km[2] then
    Yu(Km[1], lm.dn, Au);
  end;
    if km[3] then
    Yu(Km[2], lm.nm:upper(), lm.rp);
  end;
    if km[4] then
    Gm = { };
      for Au, lm in ipairs(hm) do
      Gm[Au] =(i[lm] or lm):gsub("%s*[Mm]utation$", ""):upper();
    end;
    Yu(Km[3], table.concat(Gm, " + "), Ru[hm[1]] or xu);
  end;
    if km[5] then
    Yu(Km[4], "$" .. Uu(Qu(Wm)) .. "/s", Hu);
  end;
  vm, tm = Pu.Weight;
    if vm then
    Cm = D[22];
    tm = Cm("Rec", "WeightKgForScale", Wm.AssetCategory, wm);
    else
    tm = vm;
  end;
    if tonumber(tm) then
    ym[#ym + 1] = Uu(tm) .. " kg";
  end;
    if Pu.Size then
    ym[#ym + 1] =("x%.2f"):format(wm);
  end;
  Gm = Pu["Sell Price"];
    if Gm then
    im = D[22];
    tm =(im("Rec", "SellPrice", Wm));
    else
    tm = Gm;
  end;
    if tonumber(tm) then
    ym[#ym + 1] = "$" .. Uu(tm);
  end;
  vm, qm = Pu.Distance and iu;
    if vm then
    wm = D[15];
    qm =(wm());
    else
    qm = vm;
  end;
    if qm then
    ym[#ym + 1] =("%dm"):format(Du((qm.Position - Vm.Position).Magnitude + 0.5));
  end;
    if Pu.Area then
      if Wm.AreaId ~= nil then
      ym[#ym + 1] = tostring(Wm.AreaId);
    end;
  end;
    if Pu.State then
      if Wm.State ~= nil then
        if Wm.State ~= "Slot" then
        ym[#ym + 1] = tostring(Wm.State);
      end;
    end;
  end;
  km[6] = #ym > 0;
    if km[6] then
    Yu(Km[5], table.concat(ym, "  |  "), yu);
  end;
    for iu, Qu in ipairs(pm.v) do
      if Qu ~= km[iu] then
      pm.v = km;
      em(pm);
      break;
    end;
  end;
end;
  local function iu(Qu, Uu, Au) Jm = K(Jm);
  local Hu = { };
  local xu = os.clock();
    local function Ru(pm) local Wm = Tm(pm.AssetCategory);
      if mm then
        if fm(pm, Wm) then
        Hu[pm.Uid] = true;
        local Tm, fm, lm = Lm, pm.Uid, Lm;
        Tm[fm] = lm[pm.Uid] or(ou());
        Tm = Lm;
        dm(Tm[pm.Uid], pm, Wm);
      end;
    end;
  end;
      local function ou(Tm, fm, dm) for pm, pm in ipairs(um(Tm, fm, dm)) do
      Ru(pm);
    end;
  end;
  local um = next;
    for Tm, Tm in um, Qu, nil do
      if type(Tm) == "table" then
        if type(Tm.Uid) == "string" then
          if type(Tm.AssetCategory) == "string" then
          Ru(Tm);
        end;
      end;
    end;
      if os.clock() - xu > 0.002 then
      Tm = D[23];
      Tm();
      xu = os.clock();
        if Uu ~= gm then
        return;
        elseif Au ~= zm then
        return;
        elseif not(mm) then
        return;
      end;
      else
    end;
  end;
    if mm then
      if ru then
      Qu = D[1];
      ou(Qu, "Your Base", "base:");
    end;
  end;
    if mm and Im then
    Au, Uu = ipairs, I[118](g:GetPlayers());
      for xu, xu in Au(I:Vy(Uu)) do
      Qu = D[1];
        if xu ~= Qu then
        ou(xu, xu.DisplayName .. " Base", "base" .. xu.UserId .. ":");
      end;
    end;
  end;
  Uu = Lm;
    for ou, Qu in next, Uu, nil do
      if not(Hu[ou]) then
      Lm[ou] = nil;
      Qu.b:Destroy();
    end;
  end;
  return true;
end;
  local function ou() if mm then
    if not(Dm) then
    return;
  end;
  else
  return;
end;
Sm = true;
  if am then
  return;
end;
am = true;
    task.defer(function() while true do
    local Qu = mm and Dm and Sm;
      if not Qu then
      break;
    end;
    Sm = false;
    gm += 1;
    local Qu, Uu = pcall(iu, Dm, gm, zm);
      if Qu then
        if Uu ~= true then
        Sm = true;
      end;
    end;
    Uu = D[23];
    Uu();
  end;
  am = false;
end);
end;
  local function iu(Qu) return type(Qu) == "table" and type(Qu.Records) == "table" and Qu.Records or nil;
end;
  local function Qu() local Uu = zm;
    if Dm then
      if next(Lm) == nil then
      ou();
    end;
  end;
  local Au = D[22];
  local Hu = iu(Au("Egg", "ReadFieldEggs"));
    if Hu then
    else
      if Ou then
        if os.clock() >= Bu then
        Bu = os.clock() + 30;
        local Au, xu = pcall(Ou.InvokeServer, Ou);
        Hu = Au and iu(xu) or nil;
        else
      end;
      else
    end;
  end;
    if Uu ~= zm then
    return;
    elseif not(mm) then
    return;
  end;
    if Hu then
    Dm = { };
      for iu, Uu in next, Hu, nil do
      Dm[iu] = Uu;
    end;
  end;
    if Dm then
    ou();
  end;
end;
  local function iu() if Xm then
  return;
end;
Xm = true;
  task.delay(0.5, function() Xm = false;
    if mm then
    task.spawn(pcall, Qu);
  end;
end);
end;
  local function Uu() local Au = Lm;
    for Hu, Hu in next, Au, nil do
    Hu.w = nil;
    em(Hu);
  end;
end;
  local function Au() mm = true;
  local Hu, xu = zm, D[34];
  local Ru = xu.Egg or { };
        local function Ou(Bu, um) task.spawn(function() while true do
        local Dm = zm;
          if not(Hu == Dm) then
          break;
        end;
        task.wait(Bu);
          if Hu == zm then
          um();
        end;
      end;
    end);
  end;
  xu = { "FieldRefreshed", "FieldShifted", "FieldGone", "FieldClaimed", "SnapshotRefreshed" };
    for Hu, Bu in ipairs(xu) do
    Hu = Ru[Bu];
      if type(Hu) == "table" then
        if Hu.Connect then
        local Bu, um = pcall(Hu.Connect, Hu, iu);
          if Bu then
            if um then
            jm[#jm + 1] = um;
          end;
        end;
      end;
    end;
  end;
  Ru = { "AreaEggSlotsClient", "PlacedEggRenders" };
    for Hu, Hu in ipairs(Ru) do
    xu = workspace:FindFirstChild(Hu);
      if xu then
      jm[#jm + 1] = xu.ChildAdded:Connect(iu);
      jm[#jm + 1] = xu.ChildRemoved:Connect(iu);
    end;
  end;
  Ou(10, iu);
    Ou(1, function() if Pu.Distance then
    ou();
  end;
end);
task.spawn(pcall, Qu);
end;
  local function iu() mm = false;
  zm += 1;
  gm += 1;
  nu(jm);
  local Qu, Hu = Lm, Jm;
  local xu = os.clock();
  Lm, Jm = { }, nil;
    task.spawn(function() local Ru = next;
      for Ou, Ou in Ru, Qu, nil do
      Ou.b:Destroy();
        if os.clock() - xu > 0.002 then
        Ou = D[23];
        Ou();
        xu = os.clock();
      end;
    end;
      if Hu then
      Hu:Destroy();
    end;
  end);
end;
Mu = su("ESP Eggs", Au, iu);
  L:Toggle("ESP Fixed Size", false, function(Qu) if bu ~= Qu then
  bu = Qu;
  Uu();
end;
end, nil, Mu);
  L:Toggle("ESP Own Base Eggs", true, function(Qu) ru = Qu;
  ou();
end, "Also show the eggs placed in your own base", Mu);
  L:Toggle("ESP Other Base Eggs", false, function(Qu) Im = Qu;
  ou();
end, "Also show the eggs placed in other players bases", Mu);
local Qu, Hu, xu, Ru, Ou, Bu = { "Any" }, { Any = 0 }, { }, { }, next, D[34];
Au, iu = Bu.Assets;
  if Au then
  Bu = D[34];
  iu = Bu.Assets.Directory;
  else
  iu = Au;
end;
  for bu, bu in Ou, iu or { }, nil do
  Bu = type(bu) == "table" and bu.Rarity;
  Au = type(Bu) == "table" and tonumber(Bu.RarityNumber or Bu.Rank);
    if Au then
      if not(xu[Au]) then
      xu[Au] = tostring(Bu.DisplayName or Bu._id or Au);
      Ru[#Ru + 1] = Au;
    end;
  end;
end;
table.sort(Ru);
Ou = "Any";
  for Au, Au in ipairs(Ru) do
  iu =("%d - %s"):format(Au, xu[Au]);
  Qu[#Qu + 1] = iu;
  Hu[iu] = Au;
  Ou = if Au == 5 then
  iu
  else
  Ou;
end;
  L:Dropdown("ESP Min Rarity", Qu, Ou, function(iu) _u = Hu[iu] or 0;
  ou();
end, false, "Show eggs of the chosen rarity and every rarity above it", Mu);
  L:Dropdown("ESP Show Info", { "Icon", "Name", "Rarity", "Mutation", "Value", "Weight", "Size", "Sell Price", "Distance", "Area", "State" }, { "Icon", "Name", "Value" }, function(iu) Pu = A(iu) or { };
  ou();
end, true, nil, Mu);
  L:Slider("Min ESP Value", 0, 0, 0, function(iu) Zu = zu(0, Du(iu / 1000)) * 1000;
  ou();
end, "log", nil, nil, Mu);
  Eu("ESP Egg Size", Mu, function(iu) Fu = iu;
  Uu();
end);
end;
  do
  local iu, ou, Qu, Uu = { Sleeping = wu, Waking = Vu, Chasing = hu }, { }, { };
  local Vu = 0.75;
    local function wu(Au) local Hu, xu = Au:GetAttribute("GuardState"), Au:GetAttribute("TargetPlayer");
      if Hu == "Waking" then
      return "Waking Up";
    end;
      if Hu == "Chasing" then
      local Au, Au = D[1], tostring(D[1].UserId);
        if xu == Au then
        return "Chasing You";
      end;
      Au = tonumber(xu) and g:GetPlayerByUserId(tonumber(xu));
      return Au and "Chasing " .. Au.DisplayName or "Chasing";
    end;
    return Hu and tostring(Hu) or "Awake";
  end;
    local function Au(Hu, xu) local Ru = iu[xu:GetAttribute("GuardState")] or Ku;
    Hu.hl.FillColor, Hu.hl.OutlineColor = Ru.o, Ru.o;
    Yu(Hu.sr, wu(xu), Ru);
  end;
    local function Ku(wu) wu.b.Size = U(ku(115, Vu), Du(ju(Vu) * 1.6));
  end;
    local function ju(wu) local iu = ou[wu];
      if not(iu) then
      return;
    end;
    ou[wu] = nil;
    nu(iu.cs);
    iu.hl:Destroy();
    iu.b:Destroy();
  end;
    local function wu(iu, ku) if ou[ku] then
    return;
  end;
  local Hu = ku:FindFirstChild("HumanoidRootPart");
  Hu = Hu and Hu:IsA("BasePart") and Hu or ku.PrimaryPart or ku:FindFirstChildWhichIsA("BasePart", true);
    if not(Hu) then
    return;
  end;
  Uu = K(Uu);
  local xu, Ru, Mu, Ou = cu(ku, Uu), pcall(ku.GetBoundingBox, ku);
  local Bu, _u, Zu = if Ru then
    if typeof(Mu) == "CFrame" then
    Mu.Position.Y + Ou.Y * 0.5 - Hu.Position.Y + 1
    else
    6
    else
    6, vu(Uu);
    Ou = D[28];
    _u.Adornee, _u.StudsOffsetWorldSpace = Hu, Ou(0, Bu, 0);
    Mu, Ou = tu(Zu, Wu, 1, 0.45), tu(Zu, Wu, 2, 0.55);
    Yu(Mu, tostring(iu) .. " Guard", yu);
    local Wu = { hl = xu, b = _u, sr = Ou, cs = { } };
    ou[ku] = Wu;
    Ku(Wu);
    Au(Wu, ku);
      local function yu() Au(Wu, ku);
    end;
    Wu.cs[1], Wu.cs[2] = ku:GetAttributeChangedSignal("GuardState"):Connect(yu), ku:GetAttributeChangedSignal("TargetPlayer"):Connect(yu);
      Wu.cs[3] = ku.AncestryChanged:Connect(function() local Wu = workspace;
        if not(ku:IsDescendantOf(Wu)) then
        ju(ku);
      end;
    end);
  end;
    Gu = su("ESP Guards", function() local Wu = D[54];
    local yu = Wu("Areas", "GuardAreas");
      if not(yu) then
      return;
    end;
        local function Wu(iu) local function ku(vu) if vu then
          if vu.Name == "Guard" then
            if vu:IsA("Model") then
            wu(iu.Name, vu);
          end;
        end;
      end;
    end;
    ku(iu:FindFirstChild("Guard"));
    Qu[#Qu + 1] = iu.ChildAdded:Connect(ku);
  end;
    for wu, wu in ipairs(yu:GetChildren()) do
    Wu(wu);
  end;
  Qu[#Qu + 1] = yu.ChildAdded:Connect(Wu);
  end, function() nu(Qu);
    for Wu in next, ou, nil do
    ju(Wu);
  end;
    if Uu then
    Uu:Destroy();
    Uu = nil;
  end;
end);
  Eu("ESP Guard Size", Gu, function(ju) Vu = ju;
    for ju, ju in next, ou, nil do
    Ku(ju);
  end;
end);
end;
  do
  local ju = z("TextService");
  local Wu = lu(0, 138, 255, 205, 0.5, 125, 225, 255, 1, 210, 135, 255);
  local Gu, Vu, Ku, wu = lu(0, 7, 73, 66, 1, 35, 17, 79), false, 0;
  local lu, yu, iu, ku, vu, tu = { }, { }, { }, { }, 0.75, { Name = true, Tool = true };
    local function Yu(ou) ou = tostring(ou or "");
    return ou:match("^%d+$") and "rbxassetid://" .. ou or ou;
  end;
    local function ou(Qu) if not(Qu) then
    return "";
  end;
  local Uu = Yu(Qu.TextureId);
    if Uu ~= "" then
    return Uu;
  end;
  local Au = { "Icon", "Image", "Thumbnail", "TextureId" };
    for Hu, xu in ipairs(Au) do
    Hu = Qu:GetAttribute(xu);
      if type(Hu) == "string" then
        if Yu(Hu) ~= "" then
        return Yu(Hu);
      end;
    end;
  end;
    for Au, Au in ipairs(Qu:GetDescendants()) do
    Uu = if Au:IsA("Decal") then
    Yu(Au.Texture)
    else
      if Au:IsA("Texture") then
      Yu(Au.Texture)
      else
        if Au:IsA("ImageLabel") then
        Yu(Au.Image)
        else
          if Au:IsA("ImageButton") then
          Yu(Au.Image)
          else
          Uu;
            if Uu ~= "" then
            return Uu;
          end;
        end;
        return "";
      end;
        local function Yu(Qu, Uu) local Au = Qu .. "@" .. Uu;
          if ku[Au] then
          return ku[Au];
        end;
        local Hu = W("GetTextBoundsParams", { Text = Qu, Font = pu, Size = Uu, Width = 1000 });
        local xu, Ru = pcall(ju.GetTextBoundsAsync, ju, Hu);
        Hu:Destroy();
        ku[Au] = xu and Ru.X or(utf8.len(Qu) or #Qu) * Uu * 0.56;
        return ku[Au];
      end;
        local function ju(ku, Qu, Uu, Au) return Nu({ Parent = ku, AnchorPoint = x(0, 0.5), FontFace = pu, ZIndex = Qu, TextColor3 = Uu, TextTransparency = Au });
      end;
        local function pu(ku, Nu) local Qu = W("ImageLabel", { Parent = ku, AnchorPoint = x(0, 0.5), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = Nu });
        W("UIAspectRatioConstraint", { Parent = Qu });
        return Qu;
      end;
        local function x(ku) local Nu, Qu, Uu, Au = zu(1, Du(math.clamp(R() * 0.024, 26, 35) * vu)), tu.Name == true or tu.Username == true, tu.Avatar == true, tu.Tool == true and ku.ti.Image ~= "";
        local R, Hu, xu, Ru, Mu = Uu and Du(Nu * 0.72) or 0, Au and Du(Nu * 0.82) or 0, Du(Nu * 0.7), zu(1, Du(Nu * 0.04)), tu.Username == true and ku.pl.Name or ku.pl.DisplayName;
        ku.n.Text, ku.s.Text = Mu, Mu;
        local Ou, Bu = Qu and Du(math.clamp(Yu(Mu, xu) + 4, xu, 230)) or 0, R > 0 and R + Ru or 0;
        Mu = Qu and Bu + Ou or R;
        local Du = Mu > 0 and Mu + Ru or 0;
        Ru = zu(Au and Du + Hu or Mu, 1);
        local zu, Yu, Mu, _u = 1 / Ru, 1 / Nu, o(Ou / Ru, xu / Nu), o(Hu / Ru, Hu / Nu);
        ku.b.Size, ku.a.Visible, ku.n.Visible, ku.s.Visible, ku.ti.Visible, ku.ts.Visible = U(Ru, Nu), Uu, Qu, Qu, Au, Au;
        ku.a.Position, ku.a.Size = o(0, 0.5), o(R / Ru, R / Nu);
        ku.n.Position, ku.n.Size = o(Bu / Ru, 0.5), Mu;
        ku.s.Position, ku.s.Size = o(Bu / Ru + zu, 0.5 + Yu), Mu;
        ku.ti.Position, ku.ti.Size = o(Du / Ru, 0.5), _u;
        ku.ts.Position, ku.ts.Size = o(Du / Ru + zu, 0.5 + Yu), _u;
      end;
        local function R(Du, zu, ku, Nu) local Yu, Qu = cu(zu, wu, N(0, 67, 148), N(72, 207, 255)), Nu or ku;
        zu, Nu = { Parent = wu, Adornee = Qu, AlwaysOnTop = true, LightInfluence = 0, MaxDistance = fu, Size = U(1, 1) }, D[28];
        zu.StudsOffsetWorldSpace = Nu(0, Qu ~= ku and math.clamp(ku.Position.Y - Qu.Position.Y + 3.1, 3.8, 6) or 3.1, 0);
        ku = W("BillboardGui", zu);
        zu = W("Frame", { Parent = ku, Size = o(1, 1), BackgroundTransparency = 1 });
        Nu = pu(zu, 2);
        Nu.ScaleType = Enum.ScaleType.Crop;
        W("UICorner", { Parent = Nu, CornerRadius = UDim.new(1, 0) });
        local o, U = ju(zu, 1, N(7, 19, 34), 0.05), ju(zu, 2, Su);
        qu(U, 0, 0.044, 1.4, Gu, Wu);
        Qu = pu(zu, 1);
        Qu.ImageColor3 = Tu;
        Qu.ImageTransparency = 0.35;
        local N = { pl = Du, hl = Yu, b = ku, a = Nu, s = o, n = U, ts = Qu, ti = pu(zu, 2) };
        x(N);
        return N;
      end;
        local function N(o) if o.nh then
          if o.nh.Parent then
          o.nh.NameDisplayDistance = o.nd;
        end;
      end;
      o.nh = nil;
      o.nd = nil;
    end;
      local function o(U, ju) local Du = ju:FindFirstChildOfClass("Humanoid");
        if not(Du) then
        return;
      end;
        if U.nh ~= Du then
        N(U);
        U.nh, U.nd = Du, Du.NameDisplayDistance;
      end;
      Du.NameDisplayDistance = 0;
    end;
      local function U(ju) nu(ju.cc);
        if ju.t then
        ju.t.hl:Destroy();
        ju.t.b:Destroy();
        ju.t = nil;
      end;
      N(ju);
      ju.ch = nil;
    end;
      local function N(ju) ju.v = ju.v + 1;
      U(ju);
    end;
      local function U(ju) if ju.t then
        if not(ju.ch) then
        return;
      end;
      else
      return;
    end;
    local Du = ou(ju.ch:FindFirstChildOfClass("Tool"));
    ju.t.ti.Image, ju.t.ts.Image = Du, Du;
    x(ju.t);
  end;
    local function ju(Du, zu, Su) N(Du);
    local Tu = Du.v;
      if Vu then
        if not Su then
        return;
      end;
      else
      return;
    end;
    Du.ch = Su;
      task.spawn(function() local fu = Su:FindFirstChild("Head") or Su:WaitForChild("Head", 5);
        if Vu then
          if Du.v ~= Tu then
          return;
          elseif fu then
            if fu:IsA("BasePart") then
            local pu = workspace;
              if not(Su:IsDescendantOf(pu)) then
              return;
            end;
            else
            return;
          end;
          else
          return;
        end;
        else
        return;
      end;
      wu = K(wu);
      local K = Su:FindFirstChild("HumanoidRootPart");
      Du.t = R(zu, Su, fu, K and K:IsA("BasePart") and K or nil);
      o(Du, Su);
      fu = Du.cc;
          local function R() task.defer(function() if Vu then
            if Du.v == Tu then
            U(Du);
          end;
        end;
      end);
    end;
      fu[#fu + 1] = Su.ChildAdded:Connect(function(pu) if pu:IsA("Tool") then
      R();
      elseif pu:IsA("Humanoid") then
      o(Du, Su);
    end;
  end);
    fu[#fu + 1] = Su.ChildRemoved:Connect(function(o) if o:IsA("Tool") then
    R();
  end;
end);
  fu[#fu + 1] = Su.AncestryChanged:Connect(function() if Du.v == Tu then
  local o = workspace;
    if not(Su:IsDescendantOf(o)) then
    N(Du);
  end;
end;
end);
U(Du);
K, fu = zu.UserId, iu[zu.UserId];
  if fu == nil then
  local o, U = pcall(g.GetUserThumbnailAsync, g, K, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100);
  fu = o and U or "";
  iu[K] = fu;
  else
end;
  if Vu then
    if Du.v == Tu then
      if Du.t then
      Du.t.a.Image = fu;
    end;
  end;
end;
end);
end;
  local function K(o) local U = lu[o];
    if not(U) then
    return;
  end;
  N(U);
  nu(U.pc);
  lu[o] = nil;
end;
  local function o(U) local R = D[1];
    if U == R then
    return;
    elseif lu[U] then
    return;
  end;
  local R = { v = 0, cc = { }, pc = { } };
  lu[U] = R;
    R.pc[1] = U.CharacterAdded:Connect(function(Du) ju(R, U, Du);
  end);
    R.pc[2] = U.CharacterRemoving:Connect(function(Du) if R.ch == Du then
    N(R);
  end;
end);
ju(R, U, U.Character);
end;
    local function N() for U, U in next, lu, nil do
      if U.t then
      x(U.t);
    end;
  end;
end;
  hu = su("ESP Players", function() Vu = true;
  Ku += 1;
  local U = Ku;
  wu = Cu();
    for x, x in ipairs(g:GetPlayers()) do
    o(x);
  end;
  yu[#yu + 1] = g.PlayerAdded:Connect(o);
  yu[#yu + 1] = g.PlayerRemoving:Connect(K);
  local o = workspace.CurrentCamera;
    if o then
    yu[#yu + 1] = o:GetPropertyChangedSignal("ViewportSize"):Connect(N);
  end;
      task.spawn(function() while true do
      local o = Ku;
        if not(U == o) then
        break;
      end;
      task.wait(1);
        if U == Ku then
          for U, x in next, lu, nil do
          local R, Du = U.Character, x.t and x.t.b;
          o = Du and Du.Parent and Du.Adornee and Du.Adornee:IsDescendantOf(workspace);
            if R then
            Du = workspace;
              if R:IsDescendantOf(Du) then
                if x.ch ~= R then
                ju(x, U, R);
                elseif o then
                else
                ju(x, U, R);
              end;
            end;
          end;
        end;
      end;
    end;
  end);
  end, function() Vu = false;
  Ku += 1;
  nu(yu);
    for o in next, lu, nil do
    K(o);
  end;
    if wu then
    wu:Destroy();
    wu = nil;
  end;
end);
  L:Dropdown("ESP Player Info", { "Name", "Username", "Avatar", "Tool" }, { "Name", "Tool" }, function(L) tu = A(L) or { };
  N();
end, true, nil, hu);
  Eu("ESP Player Size", hu, function(L) vu = L;
  N();
end);
end;
end);
  S("40_esp#2", function() local L = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold);
  local K, N, o;
    local function U() K = W("ScreenGui", { Parent = gethui and gethui() or z("CoreGui"), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 49, Enabled = false });
    N, o = W("Frame", { Parent = K, BackgroundTransparency = 1, ClipsDescendants = true }), { };
  end;
  U();
  local x = false;
    table.insert(D[20].cleanup, function() x = true;
    K:Destroy();
  end);
  local R, ju = setmetatable, { __mode = "k" };
  local Du = R({ }, ju);
  local zu;
  local Su, Tu = 0, { "K", "M", "B", "T", "Qa", "Qi" };
    local function fu(pu) local Wu = 0;
      while pu >= 1000 and Wu < #Tu do
      pu, Wu = pu / 1000, Wu + 1;
    end;
    return(pu >= 100 and tostring(math.floor(pu + 0.5)) or("%.1f"):format(pu):gsub("%.0$", "")) ..(Tu[Wu] or "") .. "/s";
  end;
  R, ju = setmetatable, { __mode = "k" };
  local Tu = R({ }, ju);
    local function ju(pu, Wu, lu, Gu) if lu > 4 then
    return;
    elseif Gu[pu] then
    return;
  end;
  Gu[pu] = true;
    if type(pu) == "function" then
      if islclosure then
        if not(islclosure(pu)) then
        return;
      end;
    end;
    local Vu, Ku = pcall(debug.getupvalues, pu);
      for hu, wu in next, Vu and Ku or { }, nil do
      hu = ju(wu, Wu, lu + 1, Gu);
        if hu then
        return hu;
      end;
    end;
    elseif type(pu) == "table" then
      if rawget(pu, "Frame") == Wu then
      return pu;
    end;
      for Vu, Ku in next, pu, nil do
        if type(Ku) == "table" or type(Ku) == "function" then
        Vu = ju(Ku, Wu, lu + 1, Gu);
          if Vu then
          return Vu;
        end;
      end;
    end;
  end;
end;
  local function pu() local Wu = D[1];
  local lu = Wu.PlayerGui:FindFirstChild("BackpackGui");
  Wu = lu and(lu:FindFirstChild("Backpack"));
    if Wu then
      if getconnections then
        if debug then
          if not(debug.getupvalues) then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  local Gu, Vu = { }, Wu:FindFirstChild("Main");
  Vu = Vu and(Vu:FindFirstChild("Inventory"));
  Vu = Vu and(Vu:FindFirstChild("ScrollingFrame"));
  local Ku, hu = ipairs, { Wu:FindFirstChild("Hotbar"), Vu };
    for Vu, wu in Ku(hu) do
      for Ku, Ku in ipairs(wu and wu:GetChildren() or { }) do
        if Ku:IsA("GuiButton") then
        Vu = Tu[Ku];
          if Vu == nil or type(Vu) == "number" and os.clock() - Vu > 30 then
          Wu, lu = pcall(getconnections, Ku.Activated);
            for hu, hu in ipairs(Wu and lu or { }) do
            Vu = hu.Function and ju(hu.Function, Ku, 0, { });
              if Vu then
              break;
            end;
          end;
          Tu[Ku] = Vu or os.clock();
          else
        end;
          if type(Vu) == "table" then
          Gu[#Gu + 1] = Vu;
        end;
      end;
    end;
  end;
  return Gu;
end;
  local function ju(Tu, Wu) local lu, Gu = pcall(Tu.GetAttribute, Tu, Wu);
  return lu and Gu or nil;
end;
  local function Tu(Wu) local lu, Gu =("%s|%s|%s|%s"):format(tostring(ju(Wu, "Category")), tostring(ju(Wu, "Scale")), tostring(ju(Wu, "BaseMutation")), tostring(ju(Wu, "Mutations"))), Du[Wu];
    if Gu then
      if Gu[1] == lu then
      return Gu[2];
    end;
  end;
  local Vu, Ku = { }, { };
    local function hu(wu) wu = type(wu) == "string" and wu:match("^%s*(.-)%s*$") or "";
      if wu ~= "" then
        if wu ~= "Normal" then
          if wu ~= "None" then
            if not(Ku[wu]) then
            Ku[wu] = true;
            Vu[#Vu + 1] = wu;
          end;
        end;
      end;
    end;
  end;
  hu(ju(Wu, "BaseMutation"));
    for Ku in tostring(ju(Wu, "Mutations") or ""):gmatch("[^,]+") do
    hu(Ku);
  end;
  hu = ju(Wu, "Scale");
    if hu then
    else
    local Ku, wu, wu = tonumber(ju(Wu, "Weight")), D[22], tonumber(D[22]("Rec", "WeightKgForScale", ju(Wu, "Category"), 1));
    hu = Ku and wu and wu > 0 and(Ku / wu) ^ 0.3333333333333333 or 1;
  end;
  Gu = t(ju(Wu, "Category"), hu, Vu);
  Du[Wu] = { lu, Gu };
  return Gu;
end;
  local function Du() local Wu = W("TextLabel", { BackgroundTransparency = 1, FontFace = L, TextScaled = true, TextColor3 = Color3.new(1, 1, 1), Text = "", ZIndex = 5 });
  W("UIGradient", { Parent = Wu, Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(196, 255, 176)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(88, 255, 74)), ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 176, 14)) }) });
  local L = W("UIStroke", { Parent = Wu, Color = Color3.new(1, 1, 1), Thickness = 1.6, Transparency = 0.05, LineJoinMode = Enum.LineJoinMode.Round });
  W("UIGradient", { Parent = L, Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(10, 70, 0), Color3.fromRGB(2, 22, 0)) });
  return { l = Wu, k = L };
end;
    local function L(Wu, lu) while Wu and Wu ~= lu do
      if Wu:IsA("GuiObject") then
        if not(Wu.Visible) then
        return false;
      end;
    end;
    Wu = Wu.Parent;
  end;
  return Wu == lu;
end;
R = D[61];
  d(R.RenderStepped, function() if x then
  return;
end;
  if K.Parent == nil or N.Parent ~= K then
  pcall(K.Destroy, K);
  U();
end;
local U = D[1];
local x = U:FindFirstChildOfClass("PlayerGui");
local R, Wu = x and(x:FindFirstChild("BackpackGui")), D[25];
  if not(Wu.espInv and R and R:IsA("ScreenGui") and R.Enabled) then
    if K.Enabled then
    K.Enabled = false;
  end;
  return;
end;
  if os.clock() > Su then
  Su = os.clock() + 2;
  zu = pu() or zu;
end;
  if not(zu) then
  return;
end;
local Su, pu, lu, Gu, Vu, Ku, hu = K, K, K, K, R.IgnoreGuiInset, R.ScreenInsets, R.DisplayOrder + 1;
Su.Enabled = true;
pu.IgnoreGuiInset = Vu;
lu.ScreenInsets = Ku;
Gu.DisplayOrder = hu;
Gu = R:FindFirstChild("Backpack");
Gu = Gu and(Gu:FindFirstChild("Main"));
Gu = Gu and(Gu:FindFirstChild("Inventory"));
Gu = Gu and(Gu:FindFirstChild("ScrollingFrame"));
Vu, U = Gu ~= nil and L(Gu, R), K.AbsolutePosition;
N.Visible = Vu;
  if Vu then
  x, lu, pu, Ku = Gu.AbsolutePosition - U, Gu.AbsoluteSize, N, N;
  hu, Wu = UDim2.fromOffset(x.X, x.Y), UDim2.fromOffset(lu.X, lu.Y);
  pu.Position = hu;
  Ku.Size = Wu;
end;
hu, Wu = { }, zu;
  for zu, wu in next, Wu, nil do
  lu, zu = type(wu) == "table" and rawget(wu, "Frame"), type(wu) == "table" and rawget(wu, "Tool");
  pu = typeof(lu) == "Instance" and(typeof(zu) == "Instance" and zu.Parent ~= nil or type(zu) == "table" and type(rawget(zu, "GetAttribute")) == "function");
    if pu and(ju(zu, "ItemType") or "Asset"):sub(1, 5) == "Asset" and ju(zu, "Category") then
    Su = Gu ~= nil and lu:IsDescendantOf(Gu);
    Ku =(if Su then
    Vu
    else
    not Su) and L(lu, R) and Tu(zu) or 0;
      if Ku > 0 then
      local L = o[wu] or Du();
      o[wu] = L;
      hu[wu] = true;
      local R = Su and N or K;
        if L.l.Parent ~= R then
          if not(pcall(function() L.l.Parent = R;
          end)) then
          o[wu] = nil;
          continue;
        end;
      end;
      local K, N = lu.AbsolutePosition -(Su and Gu.AbsolutePosition or U), lu.AbsoluteSize;
      L.l.Position, L.l.Size = UDim2.fromOffset(K.X + N.X * 0.06, K.Y + N.Y * 0.05), UDim2.fromOffset(N.X * 0.88, N.Y * 0.23);
      L.k.Thickness = math.clamp(N.Y / 52, 1, 2.2);
      K = fu(Ku);
        if L.l.Text ~= K then
        L.l.Text = K;
      end;
      L.l.Visible = true;
    end;
  end;
end;
x = o;
  for L, K in next, x, nil do
    if not(hu[L]) then
      if K.l.Visible then
      K.l.Visible = false;
    end;
  end;
end;
end);
end);
  S("41_move#1", function() local L, K = Xu.Movement, false;
      P(L, "Speed Boost", "boostOn", false, function(N) Ju("boost", N and e, function() local N = D[8];
      local o, U = N(), D[15];
      N = U();
        if D[4] then
        K = false;
        return;
        elseif o then
          if N then
            if N.Anchored then
            K = false;
            return;
            elseif o.Sit then
            K = false;
            return;
            elseif o.PlatformStand then
            K = false;
            return;
            else
            U = D[29];
              if U() then
              K = false;
              return;
            end;
          end;
          else
          K = false;
          return;
        end;
        else
        K = false;
        return;
      end;
      local x, R = o.MoveDirection, N.AssemblyLinearVelocity.Y;
        if x.Magnitude > 0.1 then
        local ju, Du, zu, zu, zu = D[28], x.X, D[25], D[28];
        zu, K = ju(Du, 0, x.Z).Unit * D[25].boost + D[28](0, R, 0), true;
        N.AssemblyLinearVelocity = zu;
        elseif K then
        U, o = D[28];
        o, K = U(0, R, 0), false;
        N.AssemblyLinearVelocity = o;
      end;
    end);
  end);
  r(L, "Boost Speed", "boost", 20, 1000, 350, "studs/s", 5);
  local K, N = false, 0;
    d(e, function() local o = D[8];
    local U, x = o(), D[15];
    local R, ju = x(), U and U.Jump or false;
    o, x = ju and R;
      if o then
      local Du = K;
      local zu = not Du;
        if Du then
        local Du = D[25];
        x = Du.jump and os.clock() > N;
        else
        x = zu;
      end;
      else
      x = o;
    end;
      if x then
      N = os.clock() + 0.25;
      local N, x = R.Anchored and not D[4];
        if N then
        o = D[20];
        x =(o.hold or 0) == 0;
        else
        x = N;
      end;
      N = nil;
        if x then
        local o;
        o, N = D[20], os.clock() >(D[20].doffAt or 0) + 0.6;
        else
        N = x;
      end;
        if N then
        x = D[20];
        x.doffAt = os.clock();
        task.spawn(D[9], "RF/Treadmill/AskDoff");
        else
        local N = D[25];
          if N.jump then
            if not(R.Anchored) then
            U:ChangeState(Enum.HumanoidStateType.Jumping);
          end;
        end;
      end;
    end;
    K = ju;
  end);
  P(L, "Infinite Jump", "jump", false);
  L = D[25];
  L.god = false;
  local K, N = pcall(require, X.Shared.Modules.Ragdoll);
  local o = { };
  o[Enum.HumanoidStateType.Physics] = true;
  o[Enum.HumanoidStateType.Ragdoll] = true;
  o[Enum.HumanoidStateType.FallingDown] = true;
    local function U() local x = D[1];
    local R, ju = x.Character, D[8];
    local Du, zu = ju(), D[15];
    x = zu();
      if R then
        if Du then
          if x then
          zu = D[20];
            if zu.agBusy then
            return;
          end;
          else
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    zu, ju = x.AssemblyLinearVelocity, D[28];
    local Su, Tu = ju(zu.X, 0, zu.Z), D[44];
    ju = Tu() + 5;
    Su = if Su.Magnitude > ju then
    Su.Unit * ju
    else
    Su;
    Tu = D[28];
    x.AssemblyLinearVelocity = Tu(Su.X, math.min(zu.Y, 0), Su.Z);
      if K then
      pcall(N.ClearClientRagdoll);
      pcall(N.Unragdoll, R);
    end;
      for x, x in ipairs(R:GetDescendants()) do
        if x:IsA("BallSocketConstraint") then
        x:Destroy();
        elseif x:IsA("NoCollisionConstraint") then
        x:Destroy();
        elseif x:IsA("HingeConstraint") then
        x:Destroy();
        elseif x:IsA("Motor6D") then
          if not(x.Enabled) then
          x.Enabled = true;
        end;
        elseif x:IsA("AnimationConstraint") then
          if not(x.Enabled) then
          x.Enabled = true;
        end;
      end;
    end;
      if o[Du:GetState()] then
      Du:ChangeState(Enum.HumanoidStateType.Running);
    end;
      if not D[4] then
      Du.PlatformStand = false;
    end;
    workspace.CurrentCamera.CameraSubject = Du;
  end;
    local function o() local x = D[20];
      if x.rag then
      return;
    end;
        task.spawn(function() for x = 1, 15, 1 do
        pcall(U);
        task.wait(0.033);
      end;
    end);
  end;
  L = D[20];
  L.burst = o;
  local U, x = Xu.Character, D[20];
  x.prot = U;
    P(U, "Invisibility", "invis", false, function(x) local R = D[20];
      if R.invPin then
      local R = D[20];
      R.invPin(x);
    end;
  end, "Makes you invisible to other players");
    P(U, "Anti Ragdoll", "antiRag", true, function(x) local R;
      if x then
      local ju = D[1];
      R =(ju:GetAttributeChangedSignal("RagdollEndTime"));
      else
      R = x;
    end;
      Ju("ragAttr", R, function() local R = D[29];
        if R() then
        o();
      end;
    end);
    Ju("ragRemote", x and K and N.ClientRagdollRemote and N.ClientRagdollRemote.OnClientEvent, o);
  end);
  local K = { };
    local function N(o) local x = D[1];
      if o:GetAttribute("Owner") == x.Name then
      return;
    end;
    local x, R = ipairs, { o, table.unpack(o:GetDescendants()) };
      for o, o in x(R) do
        if o:IsA("BasePart") then
          if o.CanTouch then
          K[o] = true;
          o.CanTouch = false;
        end;
      end;
    end;
  end;
  local o = z("CollectionService");
      P(U, "Anti Trap", "traps", true, function(x) Ju("trap", x and o:GetInstanceAddedSignal("PlacedTrap"), function(R) task.defer(pcall, N, R);
    end);
      if x then
        for x, x in ipairs(o:GetTagged("PlacedTrap")) do
        pcall(N, x);
      end;
      else
      local N = K;
        for o in next, N, nil do
          if o.Parent then
          o.CanTouch = true;
        end;
      end;
      K = { };
    end;
  end, "Traps from other players cannot catch you");
  local K, N, o, x = { }, { ClaimLostPart = true, CatchPrompt = true }, { }, false;
    local function R(ju) if not(ju:IsA("ProximityPrompt")) then
    return;
  end;
    if ju.Name == "CatchPrompt" then
    local Du, zu = ipairs, getconnections and getconnections(ju.PromptButtonHoldEnded) or { };
      for Su, Su in Du(zu) do
        if not(o[Su]) then
        o[Su] = true;
        pcall(Su.Disable, Su);
      end;
    end;
    elseif ju.HoldDuration > 0 then
      if not(N[ju.Name]) then
      local N = K;
      N[ju] = N[ju] or ju.HoldDuration;
      ju.HoldDuration = 0;
    end;
  end;
end;
  local function N(ju) if ju.Name ~= "CatchPrompt" then
  return;
  elseif x then
  return;
end;
R(ju);
x = true;
  task.spawn(function() local Du = D[9];
  local zu, Su = Du("RF/ShootingStar/AskState");
    if zu and type(Su) == "table" and Su.Id then
    local zu, Tu = os.clock(), true;
      while true do
      local fu, pu = os.clock() - zu, tonumber;
        if not(fu <(pu(Su.HoldSeconds) or 1.6) + 0.3) then
        break;
      end;
      pu = D[15];
      Du, fu = pu(), ju.Parent;
      pu = Du and fu and fu:IsA("BasePart");
      if if pu then
      (Du.Position - fu.Position).Magnitude > ju.MaxActivationDistance + 2
      else
        not pu then
        Tu = false;
        break;
      end;
      task.wait(0.1);
    end;
      if Tu then
      l("RE/ShootingStar/Catch", Su.Id);
      else
      l("RE/ShootingStar/Hold", Su.Id, false);
    end;
  end;
  x = false;
end);
end;
  P(U, "Instant Prompts", "prompts", true, function(U) local x = z("ProximityPromptService");
  Ju("prompt", U and x.PromptShown, R);
  Ju("starTap", U and x.PromptButtonHoldBegan, N);
    if not(U) then
    x = K;
      for N, U in next, x, nil do
        if N.Parent then
        N.HoldDuration = U;
      end;
    end;
    local N = o;
      for U in next, N, nil do
      pcall(U.Enable, U);
    end;
    K, o = { }, { };
  end;
end);
local K = { idle = { } };
  local function N() K.act = { };
  local o, o, U = D[1], pcall(getconnections, D[1].Idled);
    for x, x in ipairs(o and U or { }) do
    local R, ju = pcall(debug.getupvalues, x.Function);
      for x, x in next, R and ju or { }, nil do
        if typeof(x) == "Instance" then
          if x.ClassName == "TeleportService" then
          return;
        end;
      end;
    end;
  end;
  U, o = pcall(getgc, false);
    for x, R in ipairs(U and o or { }) do
      if x % 120 == 0 then
      task.wait();
    end;
      if type(R) == "function" then
        if islclosure(R) then
        local o, U = pcall(debug.info, R, "s");
          if o then
            if type(U) == "string" then
              if U:find("AntiAFK", 1, true) then
              local o, o = pcall(debug.info, R, "n");
                if o == "markActive" or o == "reportActiveFromInput" then
                K.act[#K.act + 1] = R;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
  local function o(U) if U then
  local U, x, R = ipairs, getconnections;
    if x then
    local ju;
    ju, R = D[1], getconnections(D[1].Idled);
    else
    R = x;
  end;
    for x, x in U(R or { }) do
      if pcall(x.Disable, x) then
      K.idle[#K.idle + 1] = x;
    end;
  end;
  return;
end;
  for U, U in ipairs(K.idle) do
  pcall(U.Enable, U);
end;
K.idle = { };
K.act = nil;
end;
P(Xu.Utility, "Anti AFK", "afk", true, o);
  table.insert(D[20].cleanup, function() o(false);
end);
local U = Lu({ name = "Afk", gap = 120, at = os.clock() + 60 });
  U.on = function() local x = D[25];
  return x.afk;
end;
  U.fn = function() o(true);
    if not(K.act) then
    N();
  end;
    for N, N in ipairs(K.act) do
    pcall(N);
  end;
end;
L = D[1];
  d(L.CharacterAdded, function() local L = D[25];
    if L.afk then
    task.delay(1, o, true);
  end;
end);
end);
  S("41_move#2", function() local L = D[20];
  local K, K = L.prot;
  local N, o = false;
  local U = D[20];
    U.invPin = function(U) Ju("invisPin", U and e, K);
  end;
    local function U() local x = D[1];
    local R = x.Character;
    return R ~= nil and R:GetAttribute("InvisApplied") == true;
  end;
  local x, R = D[20], D[20];
  x.invisible = U;
  R.keepVis = 0;
    local function x(ju) local Du = D[8];
    local zu = Du();
      if zu then
      pcall(zu.UnequipTools, zu);
    end;
      for Du, Du in ipairs(ju:GetChildren()) do
        if Du:IsA("Tool") then
          if E() then
          Du.Parent = E();
        end;
      end;
    end;
      for ju = 1, 3, 1 do
      zu = D[23];
      zu();
    end;
  end;
    local function ju() local Du = D[1];
    local zu, Su = Du.Character, D[8];
    local Tu = Su();
      if not(zu and Tu) then
      return;
    end;
    Du, Su = D[20], D[20];
    Du.invisBusy, Su.respawnAt = true, os.clock();
    eu();
    x(zu);
    Su = D[9];
    Su("RF/Treadmill/AskDoff");
      pcall(function() Tu:SetStateEnabled(Enum.HumanoidStateType.Dead, true);
      Tu.BreakJointsOnDeath = true;
      Tu.RequiresNeck = true;
      Tu.Health = 0;
      Tu:ChangeState(Enum.HumanoidStateType.Dead);
      zu:BreakJoints();
    end);
    Su = os.clock() + 60;
      while true do
      Du = D[1];
        if not(Du.Character == zu and os.clock() < Su) then
        break;
      end;
      l("RE/RigSync/AskRigWipe", zu);
      local x = os.clock() + 8;
        while true do
        local Du = D[1];
          if not(Du.Character == zu and os.clock() < x) then
          break;
        end;
        task.wait(0.2);
      end;
    end;
    Su = D[20];
    Su.invisBusy = N;
  end;
  R = D[20];
  R.respawn = ju;
  local x = false;
    local function Du() if x then
    return;
  end;
  x = true;
  local x, zu = ipairs, { "RE/GearSatchel/Lost", "RE/GearSatchel/Gained", "RE/RigSync/ProbeSatchel", "RE/RigSync/SeedSatchel", "RE/RigSync/CorrectionBegan", "RE/RigSync/Refresh", "RE/ToolTrigger/Trigger", "RE/BatSwing/Trigger" };
    for Su, Tu in x(zu) do
    Su = D[39];
    local zu = Su:FindFirstChild(Tu);
      if zu then
        d(zu.OnClientEvent, function()
      end);
    end;
  end;
  x = E();
    if x then
      d(x.ChildAdded, function()
    end);
      d(x.ChildRemoved, function()
    end);
  end;
end;
  local function x(zu) local Su = D[20];
  Su.invisBusy = true;
  local Tu, fu = zu:WaitForChild("Humanoid", 10), zu:WaitForChild("HumanoidRootPart", 10);
  zu:WaitForChild("Head", 10);
    if Tu then
      if not(fu) then
      Su = D[20];
      N = false;
      Su.invisBusy = false;
      return;
    end;
    else
    local pu = D[20];
    N = false;
    pu.invisBusy = false;
    return;
  end;
  task.wait(0.05);
  pcall(Tu.UnequipTools, Tu);
  pcall(Tu.UnequipTools, Tu);
    for pu = 1, 2, 1 do
    pcall(replicatesignal, Tu.ServerBreakJoints);
  end;
  local pu, Wu = Tu.HipHeight, fu.CFrame;
  fu.Anchored = true;
  Tu.HipHeight = 999;
    for lu, lu in ipairs(zu:GetDescendants()) do
      if lu:IsA("Accessory") then
      lu.Parent = nil;
      elseif lu:IsA("BasePart") then
        if lu ~= fu then
          if not(lu:FindFirstAncestorOfClass("Accessory")) then
          lu.Parent = nil;
        end;
      end;
    end;
  end;
  task.wait(0.12);
  Su, Tu = Instance.new("Part"), D[28];
  Su.Name, Su.Size = "RightHand", Tu(0.2, 0.2, 0.2);
  Su.Transparency = 1;
  Su.CanCollide = false;
  Su.CanTouch = false;
  Su.CanQuery = false;
  Su.Massless = true;
  Su.Parent = zu;
  local Tu, lu = Instance.new("Motor6D"), D[27];
  Tu.Name, Tu.C0 = "RightWrist", lu(1.2, 0, 0);
  Tu.Part0 = fu;
  Tu.Part1 = Su;
  Tu.Parent = fu;
  fu.CanCollide = false;
    task.delay(0.2, function() if fu.Parent then
    fu.CanCollide = true;
  end;
end);
  for Su, Su in ipairs(zu:GetChildren()) do
    if Su:IsA("Humanoid") then
    Su.AutomaticScalingEnabled = false;
    Su.HipHeight = pu;
  end;
end;
zu:SetAttribute("InvisHip", pu);
  if fu.Position.Y > Wu.Y + 5 then
  fu.CFrame = Wu;
end;
Tu = D[33];
fu.AssemblyLinearVelocity = Tu;
fu.Anchored = false;
zu:SetAttribute("InvisApplied", true);
Tu = D[20];
Tu.invisSettle = os.clock() + 1;
Wu = D[20];
N = false;
Wu.invisBusy = false;
task.delay(1, Du);
end;
  local function Du() local zu, Su = D[4];
    if zu then
    Su = zu;
    else
    local Tu = D[20];
    local fu = Tu.queue;
      if fu then
      Tu = D[20];
      Su = Tu.queue[1];
      else
      Su = fu;
    end;
  end;
  local Tu, fu = Su ~= nil;
    if Tu then
    zu = D[20];
    fu = zu.needVis ~= nil;
    else
    fu = Tu;
  end;
  Tu = nil;
    if fu then
    zu = D[20];
    Tu = zu.needVis(Su, Su.plan);
    else
    Tu = fu;
  end;
  return Tu;
end;
  local function zu() local Su = D[25];
  local Tu, fu = Su.invis;
    if Tu then
    Su = nil;
    Su, fu = D[20], os.clock() >= D[20].keepVis;
    else
    fu = Tu;
  end;
  Su = nil;
    if fu then
    Tu = nil;
    Tu, Su = D[20], os.clock() -(D[20].flipAt or - 99) > 20;
    else
    Su = fu;
  end;
  fu = nil;
    if Su then
    Tu = D[20];
    local pu, Wu = Tu.lock;
      if pu then
      local Tu = D[20];
      Wu = Tu.lock();
      else
      Wu = pu;
    end;
    fu = not Wu;
    else
    fu = Su;
  end;
  return fu and not Du();
end;
R = D[20];
R.invisWant = zu;
local R = D[20];
  R.needBody = function() local R, Su = D[20];
  Su, R.keepVis = D[20], math.max(D[20].keepVis, os.clock() +(U() and 25 or 5));
  return not U();
end;
local R, Su = { }, D[20];
  Su.body = function(Su) if U() == Su then
  return true;
end;
local Tu = os.clock();
  while R[1] and Tu - R[1] > 60 do
  table.remove(R, 1);
end;
local fu;
  if Su then
  local pu = D[25];
  fu = not pu.invis;
  else
  fu = Su;
end;
  if fu then
  return false;
  else
  local pu = D[21];
    if pu() then
    return false;
    elseif #R >= 6 then
    return false;
  end;
end;
fu = nil;
fu, R[#R + 1] = D[20], Tu;
o = Su;
fu.flipAt = Tu;
fu = D[11];
fu(Su and "Turning invisible" or "Turning visible");
ju();
Tu = os.clock() + 15;
  while true do
  local R, ju = D[56] and os.clock() < Tu;
    if R then
    fu = D[20];
    local Tu = fu.invisBusy or N;
      if Tu then
      ju = Tu;
      else
      local Tu;
      Tu, ju = D[20], os.clock() <(D[20].invisSettle or 0);
    end;
    else
    ju = R;
  end;
    if not ju then
    break;
  end;
  task.wait(0.1);
end;
return U() == Su;
end;
L = D[1];
  d(L.CharacterAdded, function(L) local R, ju = D[20];
  ju, R.invisSettle = D[20], math.max(D[20].invisSettle or 0, os.clock() + 1);
  R = o;
  o = nil;
  R = if R == nil then
  (zu())
  else
  R;
    if R then
    ju = D[20];
    N = true;
    ju.invisBusy = true;
      task.defer(function() if not(pcall(x, L)) then
      local L = D[20];
      N = false;
      L.invisBusy = false;
    end;
  end);
end;
end);
  K = function() local L = D[1];
  local K = L.Character;
    if K then
      if not(K:GetAttribute("InvisApplied")) then
      return;
    end;
    else
    return;
  end;
  local o, x = K:FindFirstChild("RightHand"), K:FindFirstChildOfClass("Tool");
  L = x and(x:FindFirstChild("Handle"));
    if o and L then
      for R, R in ipairs(o:GetChildren()) do
        if R:IsA("JointInstance") then
          if R.Name == "RightGrip" then
          R.Enabled = false;
        end;
      end;
    end;
    L.CFrame = o.CFrame;
    x = D[33];
    L.AssemblyLinearVelocity = x;
  end;
  L = D[8];
  o, x = L(), D[15];
  K = x();
    if o then
      if K then
        if D[4] then
          if o then
          o.AutoRotate = true;
        end;
        elseif K.Anchored then
          if o then
          o.AutoRotate = true;
        end;
        elseif o.MoveDirection.Magnitude > 0.1 then
        o.AutoRotate = false;
        K.CFrame = CFrame.lookAt(K.Position, K.Position + o.MoveDirection);
        elseif o then
        o.AutoRotate = true;
      end;
      elseif o then
      o.AutoRotate = true;
    end;
    elseif o then
    o.AutoRotate = true;
  end;
end;
local L = Lu({ name = "Invis", gap = 1 });
  L.on = function() local K = D[25];
  return K.invis or U();
end;
  L.fn = function() local L, K = D[4];
    if L then
    K = L;
    else
    local o = D[20];
    K = o.invisBusy;
  end;
  local o, x = K or N or carrying();
    if o then
    x = o;
    else
    K = D[20];
    L = K.lock;
      if L then
      local N = D[20];
      x = N.lock();
      else
      x = L;
    end;
  end;
    if x then
    return;
    else
    L, K = D[20], os.clock() -(D[20].mvEnd or 0);
      if K < 1 then
      return;
      else
      local L, N = D[20], D[20];
        if(L.queueAt or 0) <(N.mvEnd or 0) + 0.2 then
        return;
      end;
    end;
  end;
    if U() then
    o = D[25];
      if o.invis then
      x = D[20];
        if os.clock() < x.keepVis then
        K = D[20];
        K.body(false);
        elseif Du() then
        local L = D[20];
        L.body(false);
      end;
      else
      local L = D[20];
      L.body(false);
    end;
    elseif zu() then
    local L = D[20];
    L.body(true);
  end;
end;
end);
  S("42_combat#1", function() local L, K, N, o, U, x = Xu.Combat, D[25], D[25], D[25], D[25], D[25];
  K.skipFr = true;
  N.hitLead = - 275;
  o.hitSweep = 60;
  U.hitMax = 750;
  x.chase = 400;
  local R, ju, Du = 0, 0, 0;
    local function zu(Su, Tu) local fu = D[1];
      if Su == fu then
      return;
      elseif Su.Parent ~= g then
      return;
    end;
    fu = Su.Character;
    local pu, Wu = fu and(fu:FindFirstChildOfClass("Humanoid")), fu and(fu:FindFirstChild("HumanoidRootPart"));
      if pu then
        if Wu then
          if pu.Health <= 0 then
          return;
          elseif fu:GetAttribute("IsTrapped") then
          return;
          elseif Su:GetAttribute("InBossArena") then
          return;
          else
          local fu = D[16];
            if fu(Wu.Position) then
            return;
          end;
        end;
        else
        return;
      end;
      else
      return;
    end;
      if not(Tu) then
        if(tonumber(Su:GetAttribute("RagdollEndTime")) or 0) > V() then
        return;
      end;
    end;
    return Wu;
  end;
    local function Su(Tu) if Tu then
    else
    local fu = D[20];
    local pu, pu = fu.bat();
    Tu = pu;
  end;
  return(17 +(Tu or 0)) *(workspace:GetAttribute("DragonEggEventActive") and 2.5 or 1) - 1;
end;
  local function Tu(fu, pu) if workspace:GetAttribute("PvPDisabled") then
  return;
end;
local Wu = D[20];
local lu, Gu = Wu.bat();
Wu = D[15];
local Vu, Ku = Wu(), Su(Gu);
  if lu then
    if Vu then
    Gu = D[20];
      if not(Gu.needBody()) then
      return;
    end;
    else
    return;
  end;
  else
  return;
end;
Gu = D[8];
local hu, wu = Gu(), D[1];
  if lu.Parent ~= wu.Character then
    if hu then
    pcall(hu.EquipTool, hu, lu);
  end;
end;
Wu = D[1];
  if lu.Parent ~= Wu.Character then
  return;
end;
wu = D[20];
  if wu.scrambler(lu) then
    if os.clock() - Du > 0.3 then
    Du = os.clock();
    pcall(lu.Activate, lu);
  end;
  return;
end;
wu = D[20];
  if wu.raygun(lu) then
  Wu = D[20];
    if Wu.wReady(lu) then
      if(pu.Position - Vu.Position).Magnitude < 19 then
        if os.clock() - Du > 0.3 then
        Du = os.clock();
        pcall(lu.Activate, lu);
      end;
    end;
  end;
  return;
end;
Gu = D[32];
wu, Wu = Gu(), Vu.Position - Vu.AssemblyLinearVelocity * 0.18;
  if(pu.Position + pu.AssemblyLinearVelocity * wu - Wu).Magnitude > Ku then
    if(pu.Position - Wu).Magnitude > Ku then
    return;
  end;
end;
  if V() <(tonumber(lu:GetAttribute("CooldownEndTime")) or 0) - wu * 0.5 then
  return;
end;
  if os.clock() - ju < math.max(0.12, wu * 1.5) then
  return;
end;
ju = os.clock();
R += 1;
pu = D[1];
l("RE/BatSwing/Trigger", fu,("%d:%d:%d"):format(pu.UserId, R, math.floor(V() * 1000)));
pcall(lu.Activate, lu);
end;
local R = D[20];
  R.chase = function(R, ju) local Du, fu = zu(R, ju), D[15];
  local pu, Wu = fu(), D[8];
  ju = Wu();
    if Du then
      if pu then
        if not ju then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  ju.PlatformStand = true;
  Wu, fu, ju = D[32], D[28], Du.Position + Du.AssemblyLinearVelocity *(D[32]() + 0.2) + D[28](0, 1.5, 0);
  local fu, Wu = Du.AssemblyLinearVelocity +(ju - pu.Position) / 0.12, D[25];
    if fu.Magnitude > Wu.chase * 1.8 then
    ju = nil;
    ju, fu = D[25], fu.Unit * D[25].chase * 1.8;
    else
  end;
  ju = nil;
  ju, pu.CFrame = D[28], CFrame.lookAt(pu.Position, D[28](Du.Position.X, pu.Position.Y, Du.Position.Z));
  Wu = D[33];
  pu.AssemblyLinearVelocity = fu;
  pu.AssemblyAngularVelocity = Wu;
  Tu(R, Du);
  return true;
end;
K, U = setmetatable, { __mode = "k" };
local R, ju = K({ }, U), D[20];
  ju.huntStep = function(ju, Du, fu) local pu = D[15];
  local Wu, lu = pu(), D[8];
  pu = lu();
    if Wu then
      if not pu then
      return;
    end;
    else
    return;
  end;
  pu.PlatformStand = true;
  pu = R[ju] or { };
  R[ju] = pu;
  local R, R = D[28], Du.AssemblyLinearVelocity * D[28](1, 0, 1);
  pu.s = pu.s and pu.s:Lerp(R, 0.25) or R;
    if pu.s.Magnitude > 1 then
    pu.hd =(pu.hd and pu.hd:Lerp(pu.s.Unit, 0.25) or pu.s.Unit).Unit;
  end;
  local Gu, Vu, Vu, Ku, hu = pu.s.Magnitude, D[28],(Wu.Position - Du.Position) * D[28](1, 0, 1), pu.hd;
    if Ku then
    hu = Ku;
    else
    R = Vu.Magnitude > 0.1 and Vu.Unit;
      if R then
      hu = R;
      else
      lu = D[28];
      hu =(lu(0, 0, 1));
    end;
  end;
  R, lu = D[32], D[25];
  local wu, yu, iu = Du.Position + pu.s *(R() + 0.38 + lu.hitLead / 1000), Gu > 1 and pu.s.Unit * 3.6;
    if yu then
    iu = yu;
    else
    lu = D[33];
    iu = lu;
  end;
  lu, R = wu + iu, D[28];
  wu = R(- hu.Z, 0, hu.X);
  wu = if wu:Dot(Wu.Position - lu) < 0 then
  - wu
  else
  wu;
  yu = os.clock() * 2 * 3.141592653589793;
  local ku, ku, ku, Cu = D[25], D[28], lu + hu *(math.sin(yu / 1.1) * 0.5 + 0.5) * math.max(5, math.min(Su() * 0.7, 6 + Gu * 0.07)) * D[25].hitSweep / 100 + wu *(Gu < 35 and 3 or 1.5) + D[28](0, math.sin(yu / 0.8) * 2.5, 0), D[29];
  iu, R = Cu() and 1500 or Vu.Magnitude > 60 and 1000;
    if iu then
    R = iu;
    else
    wu, lu, Vu = nil;
    wu, lu, Vu, R = D[25], D[25], D[25], math.min(D[25].chase + Gu, math.max(D[25].chase, D[25].hitMax));
  end;
  iu = pu.s +(ku - Wu.Position) / math.max(0.12, fu);
  iu = if iu.Magnitude > R then
  iu.Unit * R
  else
  iu;
  Ku, Gu = D[28],(Du.Position - Wu.Position) * D[28](1, 0, 1);
    if Gu.Magnitude > 0.05 then
    Wu.CFrame = CFrame.lookAt(Wu.Position, Wu.Position + Gu.Unit);
  end;
  R, pu = D[28];
  pu, Wu.AssemblyLinearVelocity = D[33], iu + R(0, workspace.Gravity * fu * 0.5, 0);
  Wu.AssemblyAngularVelocity = pu;
  Tu(ju, Du);
end;
o, x = setmetatable, { __mode = "k" };
local R = o({ }, x);
    local function o(ju) task.spawn(function() local Du, Du, Du, fu = D[1], D[1], pcall(D[1].IsFriendsWith, D[1], ju.UserId);
    R[ju] = Du and fu;
  end);
end;
Ju("friends", g.PlayerAdded, o);
  for ju, ju in ipairs(g:GetPlayers()) do
  o(ju);
end;
  local function ju(Du) local fu = D[25];
  return not(fu.skipFr and R[Du]);
end;
  local function R(Du, fu) local pu = D[15];
  local Wu, lu = pu(), Du or 1 / 0;
    if not(Wu) then
    return;
  end;
  Du, pu = nil;
    for Gu, Vu in ipairs(g:GetPlayers()) do
    Gu =(if fu then
    fu[Vu]
    else
    not fu) and ju(Vu) and zu(Vu);
      if Gu then
        if(Gu.Position - Wu.Position).Magnitude < lu then
        local ju =(Gu.Position - Wu.Position).Magnitude;
        lu, Du, pu = ju, Vu, Gu;
        else
      end;
      else
    end;
  end;
  return Du, pu;
end;
local ju = 0;
local Du = Lu({ name = "Combat", mover = true, gap = 0.5, pri = 7, soft = true });
local zu, fu, pu = B("hitSt", L:Text("Hit Status", "Idle")), { };
  local function Wu(lu, Gu) if lu.Value then
  local Vu = D[25];
    if Vu.invis then
      O("hg" .. Gu, function() lu:Set(false);
    end);
    c(Gu, "Turn off Invisibility first, both cannot be on at the same time");
    return true;
  end;
end;
end;
    local function lu(Gu) for Vu, Vu in ipairs(fu) do
      if Vu ~= Gu then
        if Vu.Value then
        Vu:Set(false);
      end;
    end;
  end;
end;
local Gu = { "Nearest player", "Egg holders", "Chosen player" };
  local function Vu() local Ku, hu = D[25], D[25];
  Ku.combat = false;
  hu.hitWho = nil;
  hu = ipairs;
    for wu, yu in hu(fu) do
      if yu.Value then
        if wu <= 3 then
        local hu, yu = D[25], D[25];
        hu.combat, yu.hitWho = true, Gu[wu];
      end;
    end;
  end;
  Ku = D[25];
    if not(Ku.combat) then
    uu(Du);
  end;
  Z();
end;
U = { "Auto Hit Nearest Player", "Auto Hit Egg Holders", "Auto Hit Specific Player" };
  for Z, Gu in ipairs(U) do
  local Ku;
    Ku = L:Toggle(Gu, false, function(hu) if Wu(Ku, Gu) then
    return;
  end;
    if hu then
    lu(Ku);
  end;
  Vu();
end);
fu[Z] = Ku;
end;
  local function Z() local Gu, Vu, Ku = { }, ipairs, I[118](g:GetPlayers());
    for hu, wu in Vu(I:Vy(Ku)) do
    hu = D[1];
      if wu ~= hu then
      Gu[#Gu + 1] = wu.Name;
    end;
  end;
  table.sort(Gu);
  return #Gu > 0 and Gu or { "No Players" };
end;
  L:Dropdown("Hit Player", Z, nil, function(Gu) pu = Gu;
end, false, nil, fu[3]);
local Gu;
  Gu = L:Toggle("Hit Aura", false, function(Vu) if Wu(Gu, "Hit Aura") then
  return;
end;
  if Vu then
  lu(Gu);
end;
local Wu = D[25];
Wu.aura = Vu;
  Ju("aura", Vu and e, function() if os.clock() - ju < 0.05 then
  return;
  elseif D[4] then
    if D[4].name == "Steal" then
    return;
    elseif D[4].name == "Bloom" then
    return;
  end;
end;
ju = os.clock();
local ju, Wu = R(Su() + 6);
  if ju then
  Tu(ju, Wu);
end;
end);
end);
fu[4] = Gu;
Z = D[20];
K, x, o = D[20], b(Z.ownedWeapons, D[20].weaponIcon);
  local function K(Z) local ju = D[25];
  ju.weap = nil;
  ju = ipairs;
    for Su, Tu in ju(Z) do
      if Su <= 2 then
      local Z, ju = D[25], D[25];
      Z.weap = ju.weap or { };
      ju, Z = D[25];
      Z, ju.weap[D[20].weaponId[Tu] or Tu] = D[20], true;
    end;
  end;
end;
U = L:Dropdown("Swap Weapons", x, { }, K, true, "Pick up to 2 weapons you own to switch between while hitting (empty = best bat only)");
o(U);
N = D[25];
N.swapT = 0.35;
  L:Slider("Weapon 1 Hold", 0.2, 1.5, 0.3, function(K) local N = D[25];
  N.swapT = K;
end, "s", 0.01, nil, U);
  L:Slider("Weapon 2 Hold", 0.2, 1.5, 0.4, function(K) local N = D[25];
  N.swapT2 = K;
end, "s", 0.01, nil, U);
U = L:Label("Chase Settings", "Chase Settings");
r(L, "Hit Tween Speed", "chase", 100, 1000, 400, "studs/s", 10, nil, nil, U);
r(L, "Hit Max Speed", "hitMax", 100, 1000, 750, "studs/s", 10, nil, nil, U);
r(L, "Hit Lead", "hitLead", - 400, 100, - 275, nil, 1, nil, "Stand further ahead of the target (+) or closer to them (-)", U);
r(L, "Hit Sweep", "hitSweep", 0, 250, 60, "%", 1, nil, "How far you move back and forth in front of the target", U);
  L:Button("Add/Remove Hits On Quick Bar 2", "Add", function() local L, K = M:State("Quick Pinned Features", { }), M:State("Quick Pin Groups", { });
  local N, o, U, x, Z, ju = table.clone(type(L.Value) == "table" and L.Value or { }), table.clone(type(K.Value) == "table" and K.Value or { }), { }, ipairs, { fu[1], fu[2], Gu }, true;
    for Su, Su in x(Z) do
    U[#U + 1] = Su.Path;
    ju = if table.find(N, Su.Path) then
      if tonumber(o[Su.Path]) == 2 then
      ju
      else
      false
      else
      false;
    end;
      for x, Z in ipairs(U) do
      x = table.find(N, Z);
        if ju then
          if x then
          table.remove(N, x);
        end;
        o[Z] = nil;
        else
          if not x then
          N[#N + 1] = Z;
        end;
        o[Z] = 2;
      end;
    end;
    K.Value = o;
    L:Set(N);
  end, "Pin or unpin the hit toggles on Quick Bar 2", "Done!");
  local L = Lu({ name = "HitInfo", gap = 1, info = true });
    L.on = function() return au("Player");
  end;
    L.fn = function() local L, K = D[4] == Du and "Chasing";
      if L then
      K = L;
      else
      local N = D[25];
      K = N.combat and "Looking for a target";
    end;
    L = nil;
      if K then
      L = K;
      else
      local K = D[25];
      L = K.aura and "Hit Aura on";
    end;
    zu(L or "Idle");
  end;
    local function L() local K, N, o = { }, pairs, D[18];
    local U = I[118](o());
      for x, Z in N(I:Vy(U)) do
      x, o = type(Z) == "table" and Z.State == "Carried" and tonumber(Z.CarrierUserId);
        if x then
        Z = D[1];
        o = x ~= Z.UserId;
        else
        o = x;
      end;
      Z = o and(g:GetPlayerByUserId(x));
        if Z then
        K[Z] = true;
      end;
    end;
    return K;
  end;
    local function K() local N = D[25];
      if N.hitWho == "Egg holders" then
      return R(nil, L());
    end;
    N = D[25];
      if N.hitWho == "Chosen player" then
      local L = pu and g:FindFirstChild(pu);
      return L and R(nil, {[L] = true });
    end;
    return R();
  end;
    Du.on = function() local L = D[25];
    return L.combat;
  end;
    Du.want = function() return K();
  end;
    Du.run = function(L, N) local o = D[20];
      if o.needBody() then
        if D[13](N) then
        local U = D[14];
          if not(U(N)) then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    o = os.clock();
      while N() do
        if os.clock() - o > 0.3 then
        o, L = os.clock(), K();
          if not(L) then
          break;
        end;
        else
      end;
      local K = D[20];
        if not(K.chase(L)) then
        break;
      end;
      K = D[23];
      K();
    end;
    N = D[8];
    o = N();
      if o then
      o.PlatformStand = false;
    end;
  end;
end);
  S("43_alien#1", function() local L, K = { }, D[20];
  K.Alien = L;
    local function N(o) local U = X;
      for x in o:gmatch("[^.]+") do
      U = U and(U:FindFirstChild(x));
    end;
    local o, x = pcall(require, U);
    return o and x or nil;
  end;
  local o = N("Shared.Util.Fishing");
  local U = N("Shared.Util.AlienRods");
  local x = N("Shared.Util.AlienLagoon");
  local R = N("Shared.Util.AlienGate");
  local Z = N("Data.FishingMastery");
  local ju = N("Shared.Flags.AlienLagoonFlags");
  local Du = Lu({ name = "Fish", mover = true, gap = 1, pri = 12, soft = true, vis = true });
  local zu = Lu({ name = "Relic", mover = true, gap = 3, pri = 11, vis = true });
  local Su, Su = { { "Fish", "rbxassetid://96888243646490" }, { "Pearls", x and x.VoidPearl and x.VoidPearl.Icon or "rbxassetid://71951635524856" }, { "Relics", "rbxassetid://80751573593122" } }, Xu["Alien Biome"];
  local Tu = B("alien", Su:Text("Alien Status", "Off"));
  P(Su, "Auto Cosmic Eclipse", "alEclipse", false, nil, "Goes into the Lagoon and fishes whenever the Kraken shows up");
    L.fishT = P(Su, "Auto Fishing", "fish", false, function(fu) if not(fu) then
    uu(Du);
  end;
end);
F(Su, "Cast Luck", "alLuck", { "x1.5 Perfect", "x1.2", "x1.1", "x1.0 Fastest" }, "x1.5 Perfect");
  L.dd = F(Su, "Fishing Spot", "alSpot", { "Alien Dock", "Alien Lagoon", "Spot 1", "Spot 2", "Spot 3" }, "Alien Dock", function() L.sp = nil;
end);
  Su:Button("Save Spot Here", "Save", function() L.save();
end, nil, "");
P(Su, "Auto Claim Mastery", "alClaim", false);
P(Su, "Auto Trade Pearls", "alTrade", false);
  P(Su, "Auto Socket Relics", "alRelic", false, function(fu) if not(fu) then
  uu(zu);
end;
end);
P(Su, "Auto Get Alien Rod", "alRod", false);
P(Su, "Fast Lagoon Trips", "alFast", true, nil, "Enter and leave the Lagoon faster");
K = Xu["Priority Rotation"];
local fu = B("alRot", K:Text("Rotation Status", "Off"));
  local pu, Wu = P(K, "Priority Rotation", "rot", false, function(lu) if lu then
  L.ask();
end;
end), D[20];
Wu.rotOpt = pu;
Wu = F(K, "Rotate Between", "rotSet", { "Fishing", "Tundra Frost Hearts", "Treadmill" }, { "Fishing", "Treadmill" }, nil, true, nil, pu);
F(K, "Rotation Switch", "rotMode", { "Timer", "Every Day" }, "Timer", nil, nil, nil, pu);
    local function lu(Gu) local function Vu() local Ku, Ku = D[25], table.find(D[25].rotSet or { }, Gu);
    return Ku ~= nil;
  end;
  return Vu;
end;
r(K, "Fishing Minutes", "rotFishMin", 1, 120, 5, " min", 1, nil, nil, pu):When(Wu,(lu("Fishing")));
r(K, "Tundra Minutes", "rotTundraMin", 1, 120, 5, " min", 1, nil, nil, pu):When(Wu,(lu("Tundra Frost Hearts")));
r(K, "Treadmill Minutes", "rotTreadMin", 1, 120, 5, " min", 1, nil, nil, pu):When(Wu,(lu("Treadmill")));
L.t0 = os.clock();
  L.ask = function() local K = D[25];
  local Gu, Vu, Ku = K.rotSet or { }, { }, { };
    if table.find(Gu, "Fishing") then
    K = D[25];
      if not(K.fish) then
      Vu[#Vu + 1], Ku[#Ku + 1] = "Auto Fishing", L.fishT;
    end;
  end;
    if table.find(Gu, "Tundra Frost Hearts") then
    K = D[25];
      if not(K.tb) then
      local hu = D[25];
        if not(hu.tbFarm) then
        local hu;
        hu, Vu[#Vu + 1], Ku[#Ku + 1] = D[20], "Auto Farm Frostbound", D[20].tbF;
      end;
    end;
  end;
    if table.find(Gu, "Treadmill") then
    K = D[20];
    local hu, wu = K.treadOn;
      if hu then
      local K = D[20];
      wu = K.treadOn();
      else
      wu = hu;
    end;
      if not(wu) then
      hu = nil;
      hu, Vu[#Vu + 1], Ku[#Ku + 1] = D[20], "Auto Treadmill", D[20].treadT;
    end;
  end;
    if os.clock() - L.t0 < 8 then
    return;
    elseif #Vu == 0 then
    return;
  end;
      local function K() for hu, hu in ipairs(Ku) do
        if hu then
        hu:Set(true);
      end;
    end;
  end;
  Gu = table.concat(Vu, " and ") ..(#Vu > 1 and " are" or " is") .. " off. Turn " ..(#Vu > 1 and "them" or "it") .. " on now so Priority Rotation can start?";
  M:Dialog({ Title = "Priority Rotation", Warn = "Not ready yet", Body = Gu, Cancel = "Not Now", Accept = "Turn On", ok = K });
end;
  local function K() return tostring(workspace:GetAttribute("LiveEventFlag_AlienBiomeOpen")) == "true";
end;
  local function Gu(Vu, Ku) local hu = ju and ju[Vu];
  return type(hu) == "table" and tonumber(hu.Value) or Ku;
end;
  local function ju() local Vu = D[67];
  local Ku = Vu();
  return Ku ~= nil and(tonumber(Ku.SpeedPower) or 0) >= Gu("MinSpeedPower", 250000000000);
end;
  local function Vu() local Ku = D[67];
  local hu = Ku();
  return U ~= nil and hu ~= nil and(U.OwnedTier(hu.GearInventory or { }) or 0) >= 1;
end;
  local function Ku(hu) local wu, yu, iu, ku, Cu = { }, ipairs, { }, D[1], D[1];
  I:ly(iu, 0, ku.Character, Cu:FindFirstChildOfClass("Backpack"));
    for ku, ku in yu(iu) do
      for yu, yu in ipairs(ku and ku:GetChildren() or { }) do
        if yu:IsA("Tool") then
          if hu(yu) then
          wu[#wu + 1] = yu;
        end;
      end;
    end;
  end;
  return wu;
end;
Wu = D[1];
local hu, wu, yu = "SAE_AlienFishLog_" .. Wu.UserId .. ".json";
  local function Wu() pcall(writefile, hu, T:JSONEncode(wu));
    if L.onLog then
    pcall(L.onLog, wu);
  end;
end;
  local function iu() if wu then
  local ku = wu;
  return ku;
end;
  local ku, Cu = pcall(function() local vu = I[118](readfile(hu));
  return T:JSONDecode(I:Vy(vu));
end);
wu = ku and type(Cu) == "table" and Cu or { };
Cu = { "eggs", "muts", "pets", "top", "img" };
  for hu, vu in ipairs(Cu) do
  hu = wu;
  hu[vu] = type(wu[vu]) == "table" and wu[vu] or { };
end;
local hu, vu, Nu, qu = wu, wu, tonumber(wu.n) or 0, tonumber(wu.pearls) or 0;
hu.n = Nu;
vu.pearls = qu;
hu, Nu = next, type(wu.it) == "table" and wu.it or { };
  for tu, Yu in hu, Nu, nil do
  qu = tu:find("Egg$") and wu.eggs or tu:find("Mutation") and wu.muts;
  vu = qu or wu.pets;
  vu[tu] =(vu[tu] or 0) +(tonumber(Yu.c) or 0);
  wu.img[tu] = Yu.img;
end;
wu.it = nil;
L.seen = { };
ku, Nu, Cu = next, Q();
  for hu in ku, Nu, Cu do
  L.seen[hu] = true;
end;
vu = wu;
return vu;
end;
  local function hu() local ku = D[67];
  local Cu =(ku() or { }).AlienLagoon or { };
  return tonumber(Cu.VoidPearls), tonumber(Cu.MutationConsumables);
end;
  local function ku(Cu) if not(yu) then
  yu = { };
  local vu, Nu = next, D[34];
  local qu, tu = Nu.Assets;
    if qu then
    Nu = D[34];
    tu = Nu.Assets.Directory;
    else
    tu = qu;
  end;
  Nu = tu or { };
    for Yu, cu in vu, Nu, nil do
    tu = type(cu) == "table" and type(cu.Egg) == "table" and cu.Egg;
      if tu then
        if tu.DisplayName then
        local nu, su, Eu = yu, tu.DisplayName, { img = cu.Icon or tu.Icon, cat = Yu };
        Eu.rar, nu[su] = type(cu.Rarity) == "table" and cu.Rarity.DisplayName or nil, Eu;
      end;
    end;
  end;
  Nu, qu = next, D[34];
  vu, tu = qu.Gears;
    if vu then
    qu = D[34];
    tu = qu.Gears.Directory;
    else
    tu = vu;
  end;
  vu = tu or { };
    for Yu, cu in Nu, vu, nil do
      if type(cu) == "table" then
        if cu.DisplayName then
        qu, tu, Yu = yu, cu.DisplayName, yu;
        qu[tu] = Yu[cu.DisplayName] or { img = cu.Icon };
      end;
    end;
  end;
end;
local vu = yu[Cu] or { };
local yu = vu.img or wu and wu.img[Cu];
return type(yu) == "number" and "rbxassetid://" .. yu or yu and tostring(yu) or "", vu.rar or Cu:find("Relic") and "Relic" or Cu:find("Mutation") and "Mutation" or nil, vu.cat;
end;
  local function yu(Cu) local vu, vu, vu = ku(Cu);
  local Nu, qu, tu = next, Q();
    for Yu, cu in Nu, qu, tu do
      if not(L.seen[Yu]) then
      L.seen[Yu] = true;
        if type(cu) == "table" then
          if vu then
            if tostring(cu.AssetCategory) == vu then
            local Nu = D[34];
              local qu, tu, Yu, nu = Nu.Assets.Directory[vu], tonumber(cu.AssetScale) or 1, pcall(function() return require(X.Shared.Modules.Mutations).EarningsFor(cu.Mutations or { });
            end);
              local vu, su, Eu =(tonumber(qu and qu.EarningRate) or 0) *(tu > 5 and(tu / 5) ^ 1.2 * 19.637875755794113 or tu ^ 1.85) *(Yu and tonumber(nu) or 1), pcall(function() return require(X.Shared.Util.EggRecords).WeightKg(cu);
            end);
            Nu = wu.top[Cu];
              if type(Nu) ~= "table" or vu >(tonumber(Nu.v) or 0) then
              qu, Yu = wu.top, { v = vu, s = tu };
              Yu.kg, qu[Cu] = su and tonumber(Eu) or nil, Yu;
              Wu();
            end;
            su = D[20];
              if su.fishPost then
              Yu = D[20];
              Yu.fishPost(cu);
            end;
            return;
          end;
        end;
      end;
    end;
  end;
end;
  local function wu(Cu) local vu, Nu, qu, tu = iu(), tostring(Cu.DisplayName or "?"), tonumber(Cu.Amount) or 1, Cu.Icon;
  vu.n = vu.n + 1;
    if tu then
      if not(vu.img[Nu]) then
      vu.img[Nu] = type(tu) == "number" and "rbxassetid://" .. tu or tostring(tu);
    end;
  end;
    if Nu:find("Pearl") then
    vu.pearls = vu.pearls + qu;
    elseif Nu:find("Egg$") then
    vu.eggs[Nu] =(vu.eggs[Nu] or 0) + qu;
    task.delay(0.8, yu, Nu);
    else
    Cu = Nu:find("Mutation") and vu.muts or vu.pets;
    Cu[Nu] =(Cu[Nu] or 0) + qu;
  end;
  Wu();
end;
  local function Wu(yu) local Cu, vu, Nu = - 1;
    for qu, tu in next, yu.top, nil do
    if type(tu) == "table" and(if vu then
    (tonumber(tu.v) or 0) > vu
    else
      not vu) then
      vu, Nu = tonumber(tu.v) or 0, qu;
      else
    end;
  end;
    if Nu then
    else
    local vu, qu = next, yu.eggs;
      for tu in vu, qu, nil do
      local vu, vu, vu = ku(tu);
      local qu;
        if vu then
        local Yu = D[34];
        qu = Yu.Assets;
        else
        qu = vu;
      end;
      local Yu;
        if qu then
        local cu = D[34];
        Yu = cu.Assets.Directory[vu];
        else
        Yu = qu;
      end;
      vu = Yu and type(Yu.Rarity) == "table" and tonumber(Yu.Rarity.RarityNumber or Yu.Rarity.Rank) or 0;
        if vu > Cu then
        Cu, Nu = vu, tu;
        else
      end;
    end;
  end;
    if not(Nu) then
    return nil;
  end;
  local Cu, vu, qu = ku(Nu);
  return Nu:gsub(" Egg$", ""), vu, yu.top[Nu], Cu, qu;
end;
  local function yu(Cu) Cu = tonumber(Cu) or 0;
  local vu, Nu, qu = { "", "K", "M", "B", "T", "Qa", "Qi" }, 1, Cu >= 1 and math.floor(math.log10(Cu)) + 1 or 1;
    if qu >= 4 then
    Nu = math.min(math.floor((qu - 3) / 3) + 2, #vu);
    Cu = Cu / 1000 ^(Nu - 1);
    else
  end;
  return(Nu == 1 and("%d"):format(Cu) or("%.2f"):format(Cu)) .. vu[Nu];
end;
  local function Cu(vu) return "$" .. yu(vu) .. "/s";
end;
  local function vu(Nu) return(tonumber(Nu.kg) or 0) > 0 and yu(Nu.kg) .. " kg" or("x%.2f"):format(Nu.s);
end;
  local function yu(Nu) return(tostring(math.floor(tonumber(Nu) or 0)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""));
end;
  local function Nu(qu) local tu = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal);
  local Yu, cu, nu, su, Eu, ou, Qu, Uu, Au, Hu, xu = Font.new("rbxassetid://12187365977", Enum.FontWeight.Bold, Enum.FontStyle.Normal), 0.7, 2.1, 2.6, 4.6, 0.95, 0.0909, "#9AA3B5", 12, { { 131116540264095, "Catches", "FFFFFF" }, { 71951635524856, "Pearls", "D59BFF" }, { 97499770821177, "Eggs", "8CE8FF" }, { 93377699933947, "Mutations", "B48CFF" } }, { W = 0, U = 0, Want = true, Rows = { }, Stats = { }, N = 0 };
    local function Ru(Mu) return(tostring(Mu or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"));
  end;
      local function Mu(Ou) pcall(function() local Bu = Ou.Get();
        if Bu then
          if Bu:IsA("TextLabel") then
          Bu.TextTruncate = Enum.TextTruncate.AtEnd;
        end;
      end;
    end);
  end;
    local function Ou(Bu) local _u;
      if Bu then
      local Zu = D[34];
      _u = Zu.Assets;
      else
      _u = Bu;
    end;
    local Zu;
      if _u then
      local Pu = D[34];
      Zu = Pu.Assets.Directory[Bu];
      else
      Zu = _u;
    end;
    _u = Zu and type(Zu.Rarity) == "table" and Zu.Rarity.Color;
      if typeof(_u) ~= "Color3" then
      return "#FFFFFF";
    end;
    local Bu, Zu, Pu = _u:ToHSV();
    return "#" ..(if Pu < 0.7 then
    Color3.fromHSV(Bu, math.min(Zu, 0.6), Zu < 0.15 and 1 or 0.95)
    else
    _u):ToHex();
  end;
    local function Bu(_u) local Zu = { Icon = _u:Image({ Parent = xu.Frame, X = 0, Y = 0, Width = nu, Height = nu, Corner = 0.35, Background = "#000000", BackgroundTransparency = 0.45, StrokeThickness = Qu, StrokeTransparency = 0, Visible = false }), Name = _u:Text({ Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 1.1, Scale = 1.05, Wrap = false, Font = tu, TextStrokeTransparency = 1, Visible = false }), Chip = _u:Frame({ Parent = xu.Frame, X = 0, Y = 0, Width = Eu, Height = ou, Corner = 0.3, Background = "#000000", BackgroundTransparency = 0.35, StrokeThickness = Qu, StrokeTransparency = 0, Visible = false }) };
    Zu.ChipText = _u:Text({ Parent = Zu.Chip, X = 0, Y = 0, Width = Eu, Height = ou, Scale = 0.78, Wrap = false, Align = "Center", VAlign = "center", Font = Yu, TextStrokeTransparency = 1 });
    Zu.Detail = _u:Text({ Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 1, Scale = 0.92, Wrap = false, Visible = false });
    Mu(Zu.Name);
    Mu(Zu.Detail);
    return Zu;
  end;
    local function Qu(Mu, _u, Zu, Pu, Fu) Mu.Icon.Set({ Visible = Fu, X = cu, Y = _u + 0.25, Width = nu, Height = nu });
    local bu, ru = Mu.Name.Set, { Visible = Fu, X = Zu, Y = _u + 0.3 };
    ru.Width, ru.Height = math.max(1, Pu - Eu - 0.3), 1.1;
    bu(ru);
    Mu.Chip.Set({ Visible = Fu, X = Zu + Pu - Eu, Y = _u + 0.35, Width = Eu, Height = ou });
    Mu.ChipText.Set({ X = 0, Y = 0, Width = Eu, Height = ou });
    Mu.Detail.Set({ Visible = Fu, X = Zu, Y = _u + 1.4, Width = Pu, Height = 1 });
  end;
    local function Eu() if xu.S then
      if xu.U <= 0 then
      return;
    end;
    else
    return;
  end;
  local ou = math.max(4, xu.U - cu * 2);
  local Mu = ou / 4;
    for _u, Zu in ipairs(xu.Stats) do
    local Pu = cu +(_u - 1) * Mu;
    Zu.Icon.Set({ X = Pu, Y = 0.35, Width = 1.7, Height = 1.7 });
    local Fu, bu = Zu.Val.Set, { X = Pu + 2, Y = 0.25 };
    bu.Width, bu.Height = math.max(1, Mu - 2.1), 1.1;
    Fu(bu);
    bu, _u = Zu.Lab.Set, { X = Pu + 2, Y = 1.3 };
    _u.Width, _u.Height = math.max(1, Mu - 2.1), 0.9;
    bu(_u);
  end;
  Mu = cu + nu + 0.5;
  local nu, _u = math.max(1, xu.U - Mu - 0.5), 2.6;
  xu.Div1.Set({ X = cu, Y = 2.45, Width = ou, Height = 0.06 });
  xu.BestTag.Set({ Visible = xu.HasBest, X = cu, Y = 2.7, Width = ou, Height = 1 });
  xu.BestBg.Set({ Visible = xu.HasBest, X = cu - 0.25, Y = 3.6500000000000004, Width = ou + 0.5, Height = su + 0.15 });
    if xu.HasBest then
    Qu(xu.Best, 3.7, Mu, nu, true);
    _u += 1.1 + su + 0.75;
    else
    Qu(xu.Best, _u, Mu, nu, false);
  end;
  xu.Div2.Set({ Visible = xu.HasBest and xu.N > 0, X = cu, Y = _u - 0.35, Width = ou, Height = 0.06 });
  xu.EggTag.Set({ Visible = xu.N > 0, X = cu, Y = _u - 0.1, Width = ou, Height = 1 });
  _u = if xu.N > 0 then
  _u + 1
  else
  _u;
    for Zu, Pu in ipairs(xu.Rows) do
    Qu(Pu, _u +(Zu - 1) * su, Mu, nu, Zu <= xu.N);
  end;
  nu = _u + math.max(xu.N, xu.HasBest and 0 or 1) * su + 0.15;
  xu.Empty.Set({ Visible = xu.N == 0 and not xu.HasBest, X = cu, Y = _u + 0.6, Width = ou, Height = 1 });
  xu.Frame.Set({ X = 0, Y = 0, Width = xu.U, Height = nu });
    if math.abs(nu -(xu.H or - 1)) > 0.01 then
    xu.H = nu;
    xu.S:SetContentLines(nu);
  end;
end;
  local function cu(nu) local su, ou = { }, 0;
    for Qu, Qu in next, nu.muts, nil do
    ou += Qu;
  end;
  local Qu = 0;
    for Mu, Mu in next, nu.eggs, nil do
    Qu += Mu;
  end;
  local Mu, _u = hu();
  local hu, Zu = ipairs, { nu.n, Mu or nu.pearls, Qu, _u or ou };
    for ou, Qu in hu(Zu) do
    Mu, _u = xu.Stats[ou].Val.Set, { };
    _u.Text = "<font color=\"#" .. Hu[ou][3] .. "\"><b>" .. yu(Qu) .. "</b></font>";
    Mu(_u);
  end;
  _u, hu = ipairs, { nu.eggs, nu.pets };
    for ou, Qu in _u(hu) do
      for Pu, Fu in next, Qu, nil do
      Zu, ou, Mu = ku(Pu);
      su[#su + 1] = { n = Pu, k = Fu, img = Zu, rar = ou, col = Ou(Mu) };
    end;
  end;
    table.sort(su, function(ku, ou) return ku.k > ou.k or ku.k == ou.k and ku.n < ou.n;
  end);
  local ku, ou, Qu, Pu, Fu = Wu(nu);
  xu.HasBest = ku ~= nil;
    if ku then
    hu, Zu, Mu = Ou(Fu), xu.Best.Icon.Set, { };
    Mu.Image, Mu.StrokeColor = Pu or "", hu;
    Zu(Mu);
    _u, nu = xu.Best.Name.Set, { };
    nu.Text = "<b>" .. Ru(ku) .. "</b>";
    _u(nu);
    xu.Best.Chip.Set({ StrokeColor = hu });
    xu.Best.ChipText.Set({ Text = Ru(ou or ""), Color = Color3.fromHex(hu) });
    local Wu, ou = xu.Best.Detail.Set, { };
    ou.Text = Qu and "<font color=\"#3CFF5A\"><b>" .. Cu(Qu.v) .. "</b></font>" ..(Qu.s and "  <font color=\"" .. Uu .. "\">" .. vu(Qu) .. "</font>" or "") or "";
    Wu(ou);
  end;
  xu.N = math.min(#su, Au);
    for Wu = 1, xu.N, 1 do
    Mu, Pu = su[Wu], xu.Rows[Wu];
    Pu.Icon.Set({ Image = Mu.img or "", StrokeColor = Mu.col });
    Wu, nu = Pu.Name.Set, { };
    nu.Text = "<b>" .. Ru(Mu.n) .. "</b>";
    Wu(nu);
    Pu.Chip.Set({ StrokeColor = Mu.col });
    hu, Fu = Pu.ChipText.Set, { Text = "x" .. yu(Mu.k) };
    Fu.Color = Color3.fromHex(Mu.col);
    hu(Fu);
    ku, Zu = Pu.Detail.Set, { };
    Zu.Text = "<font color=\"" .. Mu.col .. "\"><b>" .. Ru(Mu.rar or "") .. "</b></font>";
    ku(Zu);
  end;
  xu.Want = true;
end;
  xu.Canvas = qu:Surface({ Name = "Fishing History", Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 2, MaxLines = 40, AutoHeight = true, BackgroundTransparency = 0.5, TextColor = Color3.fromRGB(255, 255, 255), TextStrokeTransparency = 0.7 }, Build = function(Wu) xu.S = Wu;
  xu.Frame = Wu:Frame({ X = 0, Y = 0, Width = 1, Height = 2, Background = "#000000", BackgroundTransparency = 1 });
    for hu, yu in ipairs(Hu) do
    local ku, Cu, vu = xu.Stats, { }, { Parent = xu.Frame, X = 0, Y = 0, Width = 1.7, Height = 1.7, Image = "rbxassetid://" .. yu[1], Background = "#000000", BackgroundTransparency = 1 };
    Cu.Icon = Wu:Image(vu);
    vu = { Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 1.1, Scale = 1.1, Wrap = false, Font = tu, TextStrokeTransparency = 1 };
    Cu.Val = Wu:Text(vu);
    vu = { Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 0.9, Scale = 0.78, Wrap = false, Text = "<font color=\"" .. Uu .. "\">" .. yu[2] .. "</font>", TextStrokeTransparency = 1 };
    Cu.Lab = Wu:Text(vu);
    ku[hu] = Cu;
  end;
  xu.Div1 = Wu:Frame({ Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 0.06, Background = "#FFFFFF", BackgroundTransparency = 0.85 });
  xu.BestTag = Wu:Text({ Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 1, Scale = 0.82, Wrap = false, Font = Yu, Text = "<font color=\"#FFD27A\">BEST EGG</font>", TextStrokeTransparency = 1, Visible = false });
  xu.BestBg = Wu:Frame({ Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 1, Corner = 0.4, Background = "#FFD27A", BackgroundTransparency = 0.88, StrokeColor = "#FFD27A", StrokeThickness = 0.0909, StrokeTransparency = 0.35, Visible = false });
  xu.Best = Bu(Wu);
  xu.EggTag = Wu:Text({ Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 1, Scale = 0.82, Wrap = false, Font = Yu, Text = "<font color=\"#8CE8FF\">EGGS CAUGHT</font>", TextStrokeTransparency = 1, Visible = false });
  xu.Div2 = Wu:Frame({ Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 0.06, Background = "#FFFFFF", BackgroundTransparency = 0.85, Visible = false });
    for hu = 1, Au, 1 do
    xu.Rows[hu] = Bu(Wu);
  end;
  xu.Empty = Wu:Text({ Parent = xu.Frame, X = 0, Y = 0, Width = 1, Height = 1, Scale = 0.92, Wrap = false, Align = "Center", Text = "<font color=\"" .. Uu .. "\">No eggs caught yet</font>", Visible = false });
    Wu:OnResize(function(Wu, Wu, hu) if Wu ~= xu.W then
    xu.W, xu.U = Wu, Wu / math.max(hu, 1);
    xu.Want = true;
  end;
end);
xu.Dirty = xu.L ~= nil;
end
});
qu = D[61];
  d(qu.Heartbeat, function() if xu.Dirty then
    if xu.S then
      if xu.L then
      xu.Dirty = false;
      pcall(cu, xu.L);
    end;
  end;
end;
  if xu.Want then
    if xu.S then
    xu.Want = false;
    pcall(Eu);
  end;
end;
end);
  return function(Wu) xu.L = Wu;
  xu.Dirty = true;
end;
end;
L.onLog = Nu(Xu["Alien Biome"]);
L.onLog((iu()));
local Wu, hu = { { "fish", "Fishing", "rotFishMin" }, { "tundra", "Tundra Frost Hearts", "rotTundraMin" }, { "tread", "Treadmill", "rotTreadMin" } }, { Fish = "fish", Tundra = "tundra", Treadmill = "tread" };
  local function yu(ku) if ku == "fish" then
  local Cu = D[25];
  return Cu.fish and K() and ju() and Vu();
  elseif ku == "tundra" then
  local ku = D[20];
  local Cu, vu = ku.tundraAvail ~= nil;
    if Cu then
    ku = D[20];
    vu = ku.tundraAvail();
    else
    vu = Cu;
  end;
  return vu;
  else
  local ku = D[20];
  local Cu, vu = ku.treadOn ~= nil;
    if Cu then
    ku = D[20];
    vu = ku.treadOn();
    else
    vu = Cu;
  end;
  return vu;
end;
end;
  local function ku() local Cu = D[25];
    if not(Cu.rot) then
    L.cur = nil;
    L.left = nil;
    L.nx = nil;
    L.skip = nil;
    return nil;
  end;
  local vu, Nu, qu = { }, { }, ipairs;
    for tu, Yu in qu(Wu) do
    tu = D[25];
      if table.find(tu.rotSet or { }, Yu[2]) then
        if yu(Yu[1]) then
        vu[#vu + 1] = Yu;
        else
        Nu[#Nu + 1] = Yu[2];
      end;
    end;
  end;
  L.skip = #Nu > 0 and table.concat(Nu, ", ") or nil;
    if #vu == 0 then
    L.cur = nil;
    L.left = nil;
    L.nx = nil;
    return nil;
  end;
  Nu = nil;
    for Wu, yu in ipairs(vu) do
    Nu = if yu[1] == L.cur then
    Wu
    else
    Nu;
  end;
    if Nu then
    Cu = D[25];
      if Cu.rotMode == "Every Day" then
      qu = math.floor(V() / 300);
        if L.day ~= qu then
        Nu = Nu % #vu + 1;
        L.day = qu;
        else
      end;
      else
        if os.clock() >=(L.endAt or 0) then
        Nu = Nu % #vu + 1;
        local Wu;
        Wu, L.endAt = D[25], os.clock() +(tonumber(D[25][vu[Nu][3]]) or 5) * 60;
        else
      end;
    end;
    else
    local Wu = ipairs;
    Nu = 1;
      for yu, Cu in Wu(vu) do
      Nu = if D[4] then
        if hu[D[4].name] == Cu[1] then
        yu
        else
        Nu
        else
        Nu;
      end;
      Wu = nil;
      Wu, L.endAt, L.day = D[25], os.clock() +(tonumber(D[25][vu[Nu][3]]) or 5) * 60, math.floor(V() / 300);
    end;
    L.cur, L.nx = vu[Nu][1], #vu > 1 and vu[Nu % #vu + 1][2] or nil;
    vu = D[25];
    L.left = vu.rotMode ~= "Every Day" and math.max((L.endAt or 0) - os.clock(), 0) or nil;
    return L.cur;
  end;
  lu = D[20];
  lu.rotTurn = ku;
    local function Wu(lu, hu) local yu = os.clock() + lu;
      while os.clock() < yu do
        if not(hu()) then
        return false;
      end;
      lu = D[23];
      lu();
    end;
    return true;
  end;
    local function lu() local hu = D[1];
    return hu:GetAttribute("InAlienLagoon") == true;
  end;
    L.tripBusy = function() local hu = L.trip;
      if not(hu) then
      return false;
    end;
      if hu.k == "Enter" == lu() then
      L.trip = nil;
      return false;
      elseif os.clock() - hu.at > 45 then
      L.trip = nil;
      return false;
    end;
    return true;
  end;
  local hu, yu = { }, D[61];
    d(yu.Stepped, function() if L.nc then
    local Cu, vu = ipairs, D[1];
    local Nu, qu = vu.Character;
      if Nu then
      vu = D[1];
      qu = vu.Character:GetDescendants();
      else
      qu = Nu;
    end;
      for vu, vu in Cu(qu or { }) do
        if vu:IsA("BasePart") then
          if vu.CanCollide then
          hu[vu] = true;
          vu.CanCollide = false;
        end;
      end;
    end;
  end;
    if D[4] == Du then
    local Cu, vu = ipairs, I[118](g:GetPlayers());
      for Nu, qu in Cu(I:Vy(vu)) do
      Nu = D[1];
        if qu ~= Nu and qu.Character then
          for Cu, Cu in ipairs(qu.Character:GetChildren()) do
            if Cu:IsA("BasePart") then
              if Cu.CanCollide then
              Cu.CanCollide = false;
            end;
          end;
        end;
      end;
    end;
  end;
end);
  local function Cu(vu, Nu, qu) L.nc = true;
  local tu, tu, Yu = D[44], math.min(D[44]() * 0.9, 150), 0.016666666666666666;
    while Nu() and(lu()) do
    local cu = D[15];
    local nu = cu();
      if not(nu) then
      break;
    end;
    cu = vu - nu.Position;
      if cu.Magnitude <=(qu or 3) then
      local su, Eu = D[26], D[27];
      su(Eu(vu) * nu.CFrame.Rotation);
      break;
    end;
    local su = D[33];
    nu.AssemblyLinearVelocity = su;
    local su, Eu = D[26], D[27];
    su(Eu(nu.Position + cu.Unit * math.min(tu * Yu, cu.Magnitude)) * nu.CFrame.Rotation);
    nu = nil;
    nu, Yu = D[23], math.clamp(D[23](), 0.004166666666666667, 0.05);
  end;
  L.nc = false;
    for Yu in next, hu, nil do
      if Yu.Parent then
      Yu.CanCollide = true;
    end;
  end;
  table.clear(hu);
  tu = D[15];
  local hu = tu();
  return Nu() and hu ~= nil and(vu - hu.Position).Magnitude <=(qu or 3) + 1;
end;
  do
  Su = D[39];
  yu, pu = Su:FindFirstChild("RE/AlienLagoon/Travel"), D[39];
  local hu, vu = pu:FindFirstChild("RF/AlienLagoon/Arrive"), D[39];
  local pu = vu:FindFirstChild("RF/AlienLagoon/Leave");
    if yu then
      d(yu.OnClientEvent, function(vu) if vu == "Cancel" then
      L.trip = nil;
    end;
  end);
end;
  if yu then
    if hu then
      d(yu.OnClientEvent, function(yu, vu) if type(vu) ~= "number" then
      return;
      else
      local Nu = D[25];
        if not(Nu.alFast) then
        return;
      end;
    end;
    local Nu = L.ownTrip;
      if Nu then
        if Nu.k == yu then
          if not(os.clock() - Nu.at < 10) then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    L.ownTrip = nil;
      if yu == "Exit" then
        if pu then
          task.spawn(function() pcall(pu.InvokeServer, pu, vu);
        end);
        return;
      end;
    end;
      if yu ~= "Enter" then
      return;
    end;
        task.spawn(function() for pu = 1, 24, 1 do
        local pu, yu = pcall(hu.InvokeServer, hu, vu);
          if pu then
            if yu == true then
            return;
            elseif lu() then
            return;
          end;
          elseif lu() then
          return;
        end;
        task.wait(0.25);
      end;
    end);
  end);
end;
end;
end;
  L.leave = function(pu) local hu = workspace:FindFirstChild("AlienLagoonGuide");
  local yu = hu and(hu.PrimaryPart or hu:FindFirstChild("RootPart"));
    if not(yu) then
    return false;
  end;
    if os.clock() -(L.exitAt or - 99) < 20 then
      while lu() and os.clock() - L.exitAt < 20 do
        if not(pu()) then
        return false;
      end;
      hu = D[23];
      hu();
    end;
      if not(lu()) then
      return Wu(1, pu);
    end;
  end;
  hu = D[11];
  hu("Leaving the Alien Lagoon");
    for vu = 1, 10, 1 do
      if not(lu()) then
      return Wu(1, pu);
    end;
    hu, vu = D[28], yu.Position + D[28](0, 3, 0);
      if not(Cu(vu, pu, 4)) then
        if not(lu()) then
        return Wu(1, pu);
      end;
      return false;
    end;
      if not(Wu(0.3, pu)) then
      return false;
    end;
    vu = D[9];
    local hu, hu, yu = vu("RF/AlienLagoon/Request");
      if hu == "Exit" then
      L.ownTrip, L.trip = { k = "Exit", at = os.clock() }, { k = "Exit", at = os.clock() };
      L.exitAt = os.clock();
        while L.tripBusy() do
          if not(pu()) then
          return false;
        end;
        vu = D[23];
        vu();
      end;
      local Nu = lu();
      return if Nu then
      not Nu
      else
      Wu(1, pu);
    end;
      if hu ~= "TooFar" then
        if hu ~= "Busy" then
          if not(tostring(yu):lower():find("recover")) then
          vu = D[11];
          vu("Lagoon: " .. tostring(yu or hu), "warn");
          return false;
        end;
      end;
    end;
  end;
  return false;
end;
  local function pu(hu, yu, vu) local Nu = D[15];
  local qu = Nu();
    if lu() then
      if qu then
        if(qu.Position - hu).Magnitude < 3000 then
        return Cu(hu, yu, vu or 6);
      end;
    end;
      if not(L.leave(yu)) then
      return false;
    end;
  end;
  Nu = D[1];
  local Cu = Nu.Character;
    local function tu() local Yu = yu();
    local yu;
      if Yu then
      local cu = D[1];
      yu = cu.Character == Cu;
      else
      yu = Yu;
    end;
    return yu;
  end;
    if D[13](tu) then
    qu = D[14];
      if not(qu(tu)) then
      return false;
    end;
    else
    return false;
  end;
  Nu = D[15];
  qu = Nu();
    if qu then
    Nu = D[16];
      if Nu(qu.Position) then
      local yu = D[17];
        if not(yu(tu, "Alien")) then
        return false;
      end;
    end;
  end;
  Nu = D[15];
  qu = Nu();
    if qu then
      if(qu.Position - hu).Magnitude > 300 then
      Nu = D[28];
      mu(hu + Nu(0, 3, 0), tu);
    end;
  end;
  return tu() and gu(hu, tu, vu or 6, 40);
end;
local gu = {["x1.5 Perfect"] = 0.875,["x1.2"] = 1,["x1.1"] = 0.5,["x1.0 Fastest"] = 0.02 };
  local function hu() local yu = D[25];
  return 1.2 *(gu[yu.alLuck] or 0.875) ^ 0.7142857142857143;
end;
  local function gu(yu) local Cu, vu = pcall(require, X.Controllers.Game.FishingController[yu]);
  return Cu and vu or nil;
end;
  local function yu(Cu) local vu, Nu = pcall(Cu and Cu.Acquire);
    return vu and type(Nu) == "function" and Nu or function()
  end;
end;
  local function Cu(vu) local Nu = workspace.CurrentCamera;
  local qu = Nu:WorldToViewportPoint(vu);
  return Vector2.new(qu.X / Nu.ViewportSize.X, qu.Y / Nu.ViewportSize.Y);
end;
Su = D[1];
local vu = "SAE_AlienSpots_" .. Su.UserId .. ".json";
  local Su, Nu = pcall(function() local qu = I[118](readfile(vu));
  return T:JSONDecode(I:Vy(qu));
end);
local qu = Su and type(Nu) == "table" and Nu or { };
    local function Su(Nu) for tu = 0, 15, 1 do
    local Yu, cu, nu = o.Probe, o.Aim, CFrame.Angles;
    local su, Eu = nu(0, tu * 3.141592653589793 / 8, 0).LookVector, o.ChargeAt;
    local tu, nu, ou = cu(Nu, su, Eu(hu())), { }, D[1];
    I:ly(nu, 0, D[1].Character, L.deck);
    su = Yu(tu, nu);
      if su.Water then
      return su.Point;
    end;
  end;
end;
  local function Nu() local tu, Yu, cu = tostring, L.dd and L.dd.Value;
    if Yu then
    cu = Yu;
    else
    local Yu = D[25];
    cu = Yu.alSpot;
  end;
  return tu(cu);
end;
local tu = N("Shared.Util.CosmicEclipse");
  local function N() local Yu = D[25];
    if Yu.alEclipse then
      if not(tu) then
      return;
    end;
    else
    return;
  end;
  local cu, nu = pcall(tu.Current);
    if cu then
      if type(nu) == "table" then
        if nu.Active then
        local su, Eu = pcall(tu.StockLeft);
          if su then
            if Eu == 0 then
            return nil;
          end;
        end;
        return nu;
      end;
    end;
  end;
  Yu, nu = pcall(tu.ScheduledWindow, V());
  cu = Yu and type(nu) == "table" and tonumber(nu.StartsAt);
  cu = cu and(if V() >=(tonumber(nu.EndsAt) or 0) then
  cu + 1800
  else
  cu);
  return cu and cu > V() and cu - V() <= 30 and { StartsAt = cu } or nil;
end;
  local function Yu(cu) local nu = N();
  local su = nu and not nu.Active and tonumber(nu.StartsAt);
    if su then
      if su - V() > math.max(7,(L.cyc or 7.5) + 0.5) then
      return true;
    end;
    else
    return true;
  end;
  nu = D[11];
  nu("Kraken soon: waiting to cast");
    while true do
      if not(cu()) then
      return false;
    end;
    local nu, Eu = pcall(tu.Current);
      if nu and type(Eu) == "table" and Eu.Active then
      break;
      elseif V() > su + 5 then
      break;
    end;
    nu = D[23];
    nu();
  end;
  return Wu(0.5, cu);
end;
  local function cu() local nu = qu[Nu():match("%d") or ""];
  return Nu() == "Alien Lagoon" or type(nu) == "table" and(tonumber(nu[1]) or 0) <= - 10000 or N() ~= nil;
end;
  L.save = function() local nu = D[15];
  local su, Eu = nu(), Nu():match("%d");
    if Eu then
    else
    Eu = "1";
      for ou = 3, 1, - 1 do
      Eu = if qu[tostring(ou)] then
      Eu
      else
      tostring(ou);
    end;
  end;
    if not(su and o and Su(su.Position)) then
    return c("Fishing", "No water in reach here", "warn");
  end;
  qu[Eu] = { su.Position.X, su.Position.Y, su.Position.Z };
  pcall(writefile, vu, T:JSONEncode(qu));
  nu = D[25];
  nu.alSpot = "Spot " .. Eu;
  L.sp = nil;
  pcall(L.dd.Set, L.dd, D[25].alSpot);
  c("Fishing", "Spot " .. Eu .. " saved" ..(lu() and " in the Alien Lagoon" or ""), "ok");
end;
  local function vu(nu) local su;
    for Eu, Eu in ipairs(nu and nu:GetDescendants() or { }) do
    su = if Eu:IsA("BasePart") then
      if su then
        if Eu.Size.X * Eu.Size.Z > su.Size.X * su.Size.Z then
        Eu
        else
        su
        else
        Eu
        else
        su;
      end;
      return su;
    end;
    local nu = RaycastParams.new();
    nu.FilterType = Enum.RaycastFilterType.Exclude;
    nu.RespectCanCollide = true;
      local function su() local Eu, ou = lu(), D[15];
      local Qu = ou();
      local Uu, Au = N() ~= nil, D[25];
      local Hu = Au.alLuck .. Nu() .. tostring(Eu) .. tostring(Uu);
      ou =(if Uu then
      not Uu
      else
      qu[Nu():match("%d") or ""]) or nil;
        if L.sp then
          if L.sp.k == Hu then
            if L.sp.pad then
              if L.deck then
                if L.deck.Parent then
                return L.sp;
              end;
            end;
            else
            return L.sp;
          end;
        end;
      end;
      Au = type(ou) == "table" and tonumber(ou[3]) and(ou[1] > - 10000 or Eu);
        if Au then
        Uu = D[28];
        local qu = Uu(ou[1], ou[2], ou[3]);
        local xu = o and(Su(qu));
        L.sp = xu and { at = qu, aim = xu, k = Hu } or nil;
        return L.sp;
      end;
        if cu() then
          if not(Eu) then
          return;
        end;
          local function qu() local xu = o and Qu and Su(Qu.Position);
            if xu then
            L.sp = { at = Qu.Position, aim = xu, k = Hu };
            return L.sp;
          end;
        end;
        Au = workspace:FindFirstChild("AlienLagoon");
        ou, Uu = Au and(Au:FindFirstChild("Water", true)), D[28];
        local Qu, xu, Ru, Mu = Uu(- 14000, 0, 16000), ipairs, ou and ou:GetDescendants() or { };
          for Uu, Uu in xu(Ru) do
            if Uu:IsA("BasePart") then
              if Mu then
              local Ou, Bu = D[28];
              Bu, Mu = D[28], if Ou(Uu.Position.X - Qu.X, 0, Uu.Position.Z - Qu.Z).Magnitude < D[28](Mu.Position.X - Qu.X, 0, Mu.Position.Z - Qu.Z).Magnitude then
              Uu
              else
              Mu;
              else
              Mu = Uu;
            end;
            else
          end;
        end;
          if o then
            if not(Mu) then
            return qu();
          end;
          else
          return qu();
        end;
        Qu, Ru = { }, D[1];
        I:ly(Qu, 0, Ru.Character, ou);
        nu.FilterDescendantsInstances = Qu;
        xu, Ru, Qu = math.max(Mu.Size.X, Mu.Size.Z) / 2, ipairs, { 5, 10, 16 };
          for Uu, Ou in Ru(Qu) do
            for Qu = 0, 345, 15 do
            Uu = CFrame.Angles(0, math.rad(Qu), 0).LookVector;
            local Ru, Ru, Ru = D[28], D[28], workspace:Raycast(D[28](Mu.Position.X, Mu.Position.Y + 80, Mu.Position.Z) + Uu *(xu + Ou), D[28](0, - 160, 0), nu);
            Qu = nil;
              if Ru then
              local nu;
              nu, Qu = D[28], Su(Ru.Position + D[28](0, 3, 0));
              else
              Qu = Ru;
            end;
              if Qu then
              local nu, Uu = { };
              Uu, nu.at = D[28], Ru.Position + D[28](0, 3, 0);
              nu.aim = Qu;
              nu.k = Hu;
              L.sp = nu;
              return L.sp;
            end;
          end;
        end;
        return qu();
      end;
      ou = workspace.World.Build:FindFirstChild("AlienBiomeZone");
      Eu = vu(ou and ou:FindFirstChild("Dock", true));
        if o then
          if not Eu then
          return;
        end;
        else
        return;
      end;
        if L.deck ~= Eu then
        L.deck, L.dc0 = Eu, Eu.CanCollide;
      end;
      local vu, qu, nu, Qu, Uu = math.max(Eu.Size.X, Eu.Size.Z), Eu.Position.Y + Eu.Size.Y / 2 + 3, Eu.Size.X > Eu.Size.Z and Eu.CFrame.RightVector or Eu.CFrame.LookVector, ipairs, { 0.4, - 0.4, 0, 0.2, - 0.2 };
        for xu, Ru in Qu(Uu) do
        xu = D[28];
        Au, ou = D[28], xu(Eu.Position.X, qu, Eu.Position.Z) + D[28](nu.X, 0, nu.Z) * vu * Ru;
        xu = Su(ou);
          if xu then
          L.sp = { at = ou, aim = xu, k = Hu, pad = true };
          return L.sp;
        end;
      end;
    end;
      table.insert(D[20].cleanup, function() if L.deck then
        pcall(function() L.deck.CanCollide = L.dc0;
      end);
    end;
  end);
    local function Su(vu, qu) local nu = D[8];
    local Eu, ou = nu(), D[15];
    local Qu, Uu, Au = ou(), - 1;
      for Hu, xu in ipairs(Ku(o.IsRod)) do
      Hu = U and U.TierOf(xu:GetAttribute("GearName")) or 0;
        if Hu > Uu then
        Uu, Au = Hu, xu;
        else
      end;
    end;
      if Eu then
        if Qu then
          if not(Au) then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    nu = D[1];
      if Au.Parent ~= nu.Character then
      pcall(Eu.EquipTool, Eu, Au);
        if not(Wu(0.3, qu)) then
        return;
      end;
    end;
      if vu.pad then
        if L.deck then
        L.deck.CanCollide = true;
      end;
    end;
    Qu, Eu = D[26], D[27];
    Qu(Eu(vu.at, D[28](vu.aim.X, vu.at.Y, vu.aim.Z)));
    local U, Uu, Hu = hu(), gu("Ui"), gu("Line");
    local gu = yu(Uu);
    nu, Eu = pcall(require, X.Shared.Flags.FishingFlags);
    l("RE/Fishing/Hold");
    Qu, ou = os.clock(), false;
      while os.clock() - Qu < U do
        if not(qu()) then
          if Uu then
          pcall(Uu.ShowCharge, false);
        end;
        gu();
        l("RE/Fishing/Cancel");
        return;
      end;
      local hu, yu =(os.clock() - Qu - U + 0.25) / 0.2, D[1];
      local xu, Ru = yu.Character;
        if xu then
        yu = D[1];
        Ru = yu.Character:FindFirstChild("Head");
        else
        Ru = xu;
      end;
        if Uu then
          if hu >= 0 then
            if Ru then
              if ou then
              else
              pcall(Uu.ShowCharge, true, nu and Eu.PerfectMin:Get() or 0.8, nu and Eu.PerfectMax:Get() or 0.95);
              ou = true;
            end;
            xu = o.ChargeAt(U) * math.min(hu, 1);
            pcall(Uu.SetCharge, xu, o.LuckText(o.LuckFor(xu)), o.IsPerfect(xu), Cu(Ru.Position));
            else
          end;
          else
        end;
        else
      end;
      Ru = D[23];
      Ru();
    end;
    Eu = D[1];
    Qu, nu = Eu.Character;
      if Qu then
      ou = D[1];
      nu = ou.Character:FindFirstChild("Head");
      else
      nu = Qu;
    end;
      if Uu then
      pcall(Uu.ShowCharge, false);
        if nu then
          if o.IsPerfect(o.ChargeAt(U)) then
          pcall(Uu.Perfect, Cu(nu.Position + D[28](0, 2.6, 0)));
        end;
      end;
    end;
    nu = D[9];
    Qu, Eu, ou = nu("RF/Fishing/Cast", U, vu.aim);
      if type(Eu) ~= "table" then
      gu();
      L.fail =(L.fail or 0) + 1;
      L.sp = nil;
      nu = D[11];
      nu("Fishing: " .. tostring(ou or "no answer"), "warn");
      return;
    end;
    L.fail = 0;
    local o = Au:FindFirstChild("RodTip", true);
    local hu, yu = o and o:IsA("Attachment") and o.WorldPosition;
      if hu then
      yu = hu;
      else
      ou = nil;
      ou, yu = D[28], vu.at + D[28](0, 4, 0);
    end;
    local Cu, Qu = false;
      if Hu then
      Cu, Qu = pcall(Hu.Spawn, o, yu);
      else
    end;
    Qu = Cu and Qu;
    local Cu, Au, xu = Qu or nil, true, false;
      if Cu then
          task.spawn(function() pcall(Hu.Fly, Cu, yu, vu.aim, 0.75, function() local yu = Au;
          return yu;
        end);
        local yu = os.clock();
          while true do
          local Qu = Au and Cu.Parent;
            if not Qu then
            break;
          end;
          pcall(xu and Hu.Thrash or Hu.Float, Cu, vu.aim, xu and 1 or os.clock() - yu, 0);
          task.wait(xu and 0.06 or nil);
        end;
      end);
    end;
      local function yu(vu) Au = false;
        if Cu then
          task.spawn(function() pcall(Hu.Return, Cu, o, 0.3);
          Cu:Destroy();
        end);
      end;
      task.delay(vu and 3 or 0.8, gu);
    end;
      if not(Wu(tonumber(Eu.Wait) or 4, qu)) then
      l("RE/Fishing/Cancel", Eu.Id);
      yu();
      return;
    end;
      if Eu.Mode == "Nothing" or Eu.Mode == "Hint" or Eu.Mode == "Quest" or Eu.Mode == "GhostFish" then
      l("RE/Fishing/Cancel", Eu.Id);
      yu();
      nu = D[11];
      nu("Nothing bit this time");
      return Wu(1.05, qu);
    end;
    xu = true;
    ou, hu, nu = 0.9 + math.random() * 0.4, os.clock(), false;
      while os.clock() - hu < ou do
        if not(qu()) then
          if Uu then
          pcall(Uu.ShowReel, false);
        end;
        l("RE/Fishing/Cancel", Eu.Id);
        yu();
        return;
      end;
      U = math.min((os.clock() - hu - ou + 0.3) / 0.3, 1);
        if Uu then
          if U >= 0 then
            if nu then
            else
            pcall(Uu.ShowReel, true, "Click Fast!");
            nu = true;
          end;
          pcall(Uu.SetReel, U, math.floor(U * 16), "Click Fast!");
          pcall(Uu.PunchReel);
          else
        end;
        else
      end;
      local o = D[23];
      o();
    end;
      if Uu then
      pcall(Uu.ShowReel, false);
    end;
    U = D[9];
    local o, o, gu = U("RF/Fishing/Reel", Eu.Id, "Caught", math.ceil((0.7 + 0.3 * ou) / 0.075) + 2);
    ou = o and type(gu) == "table";
      if not ou then
      o = D[11];
      o("The fish got away", "warn");
    end;
      if ou then
      wu(gu);
      L.n =(L.n or 0) + 1;
      o = D[11];
      o(("Caught %s x%s"):format(tostring(gu.DisplayName), tostring(gu.Amount or 1)), "ok");
        if Uu then
        task.spawn(pcall, Uu.Reveal, gu, 2.6);
      end;
    end;
    yu(ou);
    return Wu(1.05, qu);
  end;
  local o = D[20];
      o.lagoonGate = function(o, U) while L.tripBusy() do
        if not(U()) then
        return false;
      end;
      local gu = D[23];
      gu();
    end;
      if o == Du then
      return true;
      elseif not(lu()) then
      return true;
    end;
      if o.name == "Steal" then
      local o = D[20];
      o.lagoonSteal = true;
    end;
    return L.leave(U);
  end;
    local function o() if K() then
      if ju() then
        if lu() then
        local U = D[21];
          if U() then
          return;
        end;
        elseif H() > 0 then
        local U = D[21];
          if U() then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
    if not(Vu()) then
    local U = D[25];
    return U.alRod and x and "rod" or nil;
  end;
  local U = D[25];
    if not(U.fish) then
      if not(N()) then
      return;
    end;
  end;
  U = D[67];
  local gu = U();
    if cu() then
      if not(lu()) then
        if x then
          if((gu and gu.FishingMastery or { }).Caught or 0) >= Gu("FishRequired", 20) then
          local hu, wu = os.clock() >(L.enterNo or 0);
            if hu then
            U = D[20];
            wu = not U.better(Du);
            else
            wu = hu;
          end;
          return wu and "enter" or nil;
        end;
      end;
    end;
  end;
  gu = su();
    if not gu then
      if lu() then
        if cu() then
        return "load";
      end;
    end;
  end;
  return gu;
end;
  Du.on = function() local U = D[25];
  local gu, hu = U.fish;
    if gu then
    hu = gu;
    else
    U = D[25];
    hu = U.alRod;
  end;
  gu = nil;
    if hu then
    gu = hu;
    else
    U = D[25];
    gu = U.alEclipse;
  end;
  return gu and(K());
end;
  Du.ready = function() local U, gu = ku(), D[20];
  local hu, wu = gu.rank or { }, N();
    if U and U ~= "fish" and not wu then
    return false;
    elseif os.clock() <=(L.retry or 0) then
    return false;
    elseif o() == nil then
    return false;
  end;
    if wu then
    return hu.Eclipse or(hu.Steal or 1) + 0.1;
  end;
  return U == "fish" and math.min(hu.Fish or 12,(hu.Treadmill or 9) - 0.5) or true;
end;
  Du.want = function() return o();
end;
  Du.run = function(o, U) local Du = D[20];
  Du.lagoonSteal = nil;
    local function gu() local hu = ku();
    return U() and((if hu then
    hu == "fish"
    else
    not hu) or N() ~= nil);
  end;
    if o == "rod" then
    Du = x.Ferryman();
      if Du then
        if pu(Du:GetPivot().Position, gu, 8) then
          if not(Wu(0.6, gu)) then
          return;
        end;
        else
        return;
      end;
      else
      return;
    end;
    l("RE/AlienLagoon/MetFerryman");
    Wu(2, gu);
    local N = D[11];
    N(Vu() and "Got the Alien Rod" or "The Ferryman gave no rod yet", Vu() and "ok" or "warn");
    return true;
  end;
    if o == "enter" then
    local N = gu;
      local function U() return N() and(lu() or H() > 0);
    end;
    Du = workspace.World.Build:FindFirstChild("AlienBiomeZone");
    local hu = Du and(Du:FindFirstChild("LagoonFerry"));
    local wu, yu = hu and(hu:FindFirstChild("Landing")), x.Boat and x.Boat();
      if wu then
        if not(yu) then
        return;
      end;
      else
      return;
    end;
    local x, x, Cu, vu, qu = D[28], wu.Position + D[28](0, 3, 0), yu:GetPivot().Position, {[Enum.HumanoidStateType.Ragdoll] = 1,[Enum.HumanoidStateType.FallingDown] = 1,[Enum.HumanoidStateType.Physics] = 1 }, D[28];
    local cu = x:Lerp(qu(Cu.X, x.Y, Cu.Z), 0.6);
      local function nu() local Eu = D[15];
      local ou = Eu();
      Eu = nil;
        if ou then
        local Qu = D[28];
        Eu = Qu(ou.Position.X - cu.X, 0, ou.Position.Z - cu.Z).Magnitude;
        else
        Eu = ou;
      end;
        if Eu then
          if Eu > 3 then
            if Eu < 100 then
            local Qu = D[33];
            ou.AssemblyLinearVelocity = Qu;
            local Qu, Uu = D[26], D[27];
            Qu(Uu(cu) * ou.CFrame.Rotation);
          end;
        end;
      end;
      return Eu;
    end;
      local function Eu(ou) local Qu = os.clock() + ou;
        while os.clock() < Qu do
          if not(U()) then
          return false;
        end;
        nu();
        ou = D[23];
        ou();
      end;
      return true;
    end;
    qu, yu = false;
      for ou = 1, 20, 1 do
      ou = nu();
        if ou then
          if ou >= 100 then
            if not(pu(cu, U, 2)) then
            return;
          end;
        end;
        elseif not(pu(cu, U, 2)) then
        return;
      end;
      ou = os.clock() + 4;
        while os.clock() < ou do
        x = D[8];
        wu = x();
          if wu then
            if not(wu.PlatformStand) then
              if not(vu[wu:GetState()]) then
              break;
            end;
          end;
        end;
          if not(U()) then
          return;
        end;
        nu();
        Cu = D[23];
        Cu();
      end;
      ou, hu = D[1], tonumber(D[1]:GetAttribute("RagdollEndTime"));
        while hu and V() < hu + 0.3 do
          if not(U()) then
          return;
        end;
        nu();
        local U = D[23];
        U();
      end;
      local U = D[9];
      local x, x, hu = U("RF/AlienLagoon/Request");
        if x == "Enter" then
        L.ownTrip, L.trip = { k = "Enter", at = os.clock() }, { k = "Enter", at = os.clock() };
        qu = true;
        break;
      end;
      yu = hu or x;
        if x ~= "TooFar" then
          if x ~= "Busy" then
            if not(tostring(hu):lower():find("recover")) then
            L.enterNo = os.clock() + 5;
            U = D[11];
            U("Lagoon: " .. tostring(yu), "warn");
            return true;
          end;
        end;
      end;
        if not(Eu(1)) then
        return;
      end;
    end;
      if not qu then
      L.enterNo = os.clock() + 2;
      Cu = D[11];
      Cu("Lagoon: " .. tostring(yu or "no answer") .. ", trying again", "warn");
      return true;
    end;
      while L.tripBusy() do
        if not(N()) then
        return;
      end;
      qu = D[23];
      qu();
    end;
      if not(lu()) then
      L.enterNo = os.clock() + 3;
    end;
    return true;
  end;
    if o == "load" then
    L.ld =(L.ld or 0) + 1;
    Du = D[11];
    Du("Waiting for the Alien Lagoon map to load");
    local N = os.clock() + 6;
      while os.clock() < N and(lu()) and not su() do
        if not(Wu(0.25, gu)) then
        return;
      end;
    end;
      if not(su()) then
        if L.ld >= 10 then
        L.ld, L.retry = 0, os.clock() + 60;
        N = D[11];
        N("No fishing spot in the Lagoon, retry in 60 s", "warn");
      end;
    end;
    return true;
  end;
  L.ld = 0;
    if not(pu(o.at, gu, 4)) then
    return;
  end;
    for N = 1, 25, 1 do
    N = gu();
    local U, x = not N;
      if N then
      Du = lu();
      x = if Du then
      not Du
      else
      H() <= 0;
      else
      x = U;
    end;
      if x then
      break;
      elseif su() ~= o then
      break;
    end;
      if not(Yu(gu)) then
      break;
    end;
    x, N = os.clock(), Su(o, gu);
      if N then
      L.cyc = math.max(os.clock() - x,(L.cyc or 0) * 0.9);
    end;
      if not N then
      U = L.fail;
        if U then
          if U >= 3 then
          L.retry = os.clock() + 60;
          x = D[11];
          x("Fishing stopped: 3 casts failed, retry in 60 s", "warn");
          break;
        end;
      end;
    end;
  end;
    if L.deck then
    L.deck.CanCollide = L.dc0;
  end;
  return true;
end;
  local function N() if not(R) then
  return { };
end;
local o = D[67];
local U, x = o(), { };
    pcall(function() for o, Du in next, R.SocketedOf(U) or { }, nil do
    x[type(o) == "number" and Du or o] = true;
  end;
end);
  return Ku(function(o) return o:GetAttribute("ItemType") == R.ItemType and not x[o:GetAttribute(R.Attributes.Relic)];
end);
end;
  zu.on = function() local o = D[25];
  return o.alRelic and K() and R ~= nil;
end;
  local function o() local U = R.Gate();
  local x = U and(U:FindFirstChild("DoorAnchor"));
  return x and x:IsA("BasePart") and x.Position or nil;
end;
  zu.ready = function() local U, x = os.clock() >(L.relicNo or 0);
    if U then
    local Du = D[21];
    x = not Du();
    else
    x = U;
  end;
  return x and #N() > 0 and H() > 15 and o() ~= nil;
end;
  zu.want = function() return zu.ready() and o() or nil;
end;
  zu.run = function(o, U) if not(pu(o, U, 6)) then
  return;
end;
o = D[8];
local x, Du, zu, gu = o(), ipairs, I[118](N()), false;
  for N, Su in Du(I:Vy(zu)) do
    if U() then
      if not(x) then
      return;
    end;
    else
    return;
  end;
  pcall(x.EquipTool, x, Su);
  o = os.clock() + 1.5;
    while true do
    local x, Du = Su.Parent, D[1];
    N = x ~= D[1].Character;
      if not(N and os.clock() < o) then
      break;
    end;
      if not(U()) then
      return;
    end;
    x = D[23];
    x();
  end;
    if not(Wu(0.3, U)) then
    return;
  end;
  local o, x, Du;
    for zu = 1, 2, 1 do
    zu = D[9];
    local Su, Su, pu, Ku = zu("RF/AlienGate/Socket");
    o = Su == true;
      if o then
      x, Du = pu, Ku;
      break;
      elseif not(Wu(1.5, U)) then
      x, Du = pu, Ku;
      break;
    end;
    x, Du = pu, Ku;
  end;
  gu = gu or o;
  N = D[11];
  N(o and("Relic placed (%s/%d)"):format(tostring(Du or "?"), #R.Sockets) or "Relic was not accepted: " .. tostring(x or "no reason"), o and "ok" or "warn");
    if not(Wu(2.2, U)) then
    return;
  end;
end;
  if not(gu) then
  L.relicNo = os.clock() + 120;
end;
return true;
end;
local N = Lu({ name = "AlienInfo", gap = 1 });
  N.on = function() local o = D[25];
  local U, x = o.fish;
    if U then
    x = U;
    else
    o = D[25];
    x = o.alRod;
  end;
  U = nil;
    if x then
    U = x;
    else
    o = D[25];
    U = o.alClaim;
  end;
  x = nil;
    if U then
    x = U;
    else
    o = D[25];
    x = o.alTrade;
  end;
  o = nil;
    if x then
    o = x;
    else
    U = D[25];
    o = U.alRelic;
  end;
  U = nil;
    if o then
    U = o;
    else
    x = D[25];
    U = x.rot;
  end;
  x = nil;
    if U then
    x = U;
    else
    o = D[25];
    x = o.alEclipse;
  end;
  return x == true;
end;
  N.fn = function() local N, o, U = ku(), { fish = "Fishing", tundra = "Tundra Frost Hearts", tread = "Treadmill" }, D[25];
  fu(N and o[N] ..(L.left and " " .. h(L.left) or "") ..(L.nx and L.nx ~= o[N] and " | next " .. L.nx or "") ..(L.skip and " | skipped " .. L.skip or "") or(U.rot and not N and(L.skip and "Nothing to rotate: " .. L.skip .. " cannot run" or "Pick tasks to rotate") or "Off"));
  o = D[67];
  local x = o();
    if not(x and(K())) then
    return Tu(K() and "Loading" or "Alien biome is closed");
  end;
  N, o = x.FishingMastery or { }, x.AlienLagoon or { };
  U = tostring(o.VoidPearls) .. "/" .. tostring(o.MutationConsumables);
    if U ~= L.hs then
    L.hs = U;
      if L.onLog then
      L.onLog(iu());
    end;
  end;
  U = D[25];
    if U.alClaim and Z and Z.IsOpen(workspace:GetServerTimeNow()) then
    local K, Du = ipairs, Z.Milestones;
      for zu, gu in K(Du) do
        if(N.Caught or 0) >= gu.Fish then
          if not((N.ClaimedMilestoneIds or { })[gu.Id]) then
          zu = D[9];
            if zu("RF/Fishing/AskClaimMastery", gu.Id) then
            local K = D[11];
            K("Mastery reward " .. gu.Id, "ok");
          end;
          break;
        end;
      end;
    end;
  end;
  U = D[25];
    if U.alTrade then
      if(o.VoidPearls or 0) >= Gu("TradePearlCost", 1750) then
        if os.clock() >(L.tradeAt or 0) then
        local K = D[9];
        local Du, Du, zu = K("RF/AlienLagoon/Trade");
        L.tradeAt = os.clock() +(Du and 2 or 60);
        K = D[11];
        K(Du and "Traded pearls for Dark Matter" or "Pearl trade: " .. tostring(zu), Du and "ok" or "warn");
      end;
    end;
  end;
  local K = 0;
    pcall(function() K = R.PlacedCount(x);
  end);
  U = ju();
  local ju, Du = if U then
  not U
  else
  ("Need 250B Speed (%s)"):format(C(x.SpeedPower or 0));
    if ju then
    Du = ju;
    else
    o = Vu();
    Du = if o then
    not o
    else
    "No Alien Rod yet";
  end;
  ju = nil;
    if Du then
    ju = Du;
    else
    U = D[25];
    ju = U.fish and Nu() == "Alien Lagoon" and not lu() and(N.Caught or 0) < Gu("FishRequired", 20) and("Catch %d fish to open the Lagoon"):format(Gu("FishRequired", 20));
  end;
  U = nil;
    for x, x in ipairs(Z and Z.Milestones or { }) do
      if(N.Caught or 0) < x.Fish then
      U = x.Fish;
      break;
    end;
  end;
  Du = K .. "/" ..(R and #R.Sockets or 7);
  L.caught = N.Caught or 0;
  L.placed = K;
  o = nil;
  local L = D[25];
    if L.alEclipse then
      if tu then
      local K, x = pcall(tu.ScheduledWindow, V());
        if K then
          if type(x) == "table" then
            if V() >=(tonumber(x.EndsAt) or 0) then
            K, x = pcall(tu.ScheduledWindow,(tonumber(x.StartsAt) or V()) + 1800);
            else
          end;
          else
        end;
        else
      end;
      o = if K then
        if type(x) == "table" then
        V() <(tonumber(x.StartsAt) or 0) and "Eclipse in " .. h(x.StartsAt - V()) or "Eclipse " .. h(math.max((tonumber(x.EndsAt) or 0) - V(), 0)) .. " left"
        else
        o
        else
        o;
        else
      end;
      else
    end;
    L = nil;
      if ju then
      L = ju;
      else
      local K, x = N.Caught or 0, o and "  |  " .. o or U and "  |  Next reward " .. U;
      L =("Fish %d  |  Relics %s%s"):format(K, Du, x or "");
    end;
    Tu(L);
  end;
end);
    S("44_tundra#1", function() local function L() local K = workspace:FindFirstChild("FrozenCrossing");
    return K and(K:FindFirstChild("Map"));
  end;
    local function K() local N = L();
    local o = N and(N:FindFirstChild("State"));
    return o and(o:GetAttribute("Phase"));
  end;
    local function N() local o = L();
    return o and(o:FindFirstChild("Markers", true));
  end;
    local o = Lu({ name = "Crossing", mover = true, gap = 0.25, pri = - 1, urgent = true, ev = function() return true;
  end
  });
  local U = Xu["Frozen Crossing"];
  local x = B("fc", U:Text("Frozen Crossing Status", "Off"));
    P(U, "Auto Frozen Crossing", "fc", false, function(R) if not(R) then
    uu(o);
  end;
end, "Flies the course checkpoint to checkpoint, reward Sleet Colossus");
  local function R() local B = D[1];
  local Z, ju = B:GetAttribute("FCInEvent") == true;
    if Z then
    B = nil;
    B, ju = D[1],(tonumber(D[1]:GetAttribute("FCFinished")) or 0) == 0;
    else
    ju = Z;
  end;
  return ju;
end;
  o.on = function() local B = D[25];
    if not(B.fc) then
    x("Off");
    return false;
  end;
    if not(L()) then
    x("Waiting for Frozen Crossing");
    return false;
  end;
    if not(R()) then
    local L, L, R = D[1],(tonumber(D[1]:GetAttribute("FCFinished")) or 0) > 0;
      if L then
      B = nil;
      B, R = D[1], "Finished #" .. tostring(D[1]:GetAttribute("FCPlace") or "?");
      else
      R = L;
    end;
    x(R or "Frozen Crossing is on, waiting to be let in");
    return false;
  end;
  return K() == "Run";
end;
  o.want = function() return N() ~= nil;
end;
  local function L(K, N, R) local B = D[15];
  local Z = B();
    if not(Z) then
    return false;
  end;
  local ju, Du, zu = Z.Position, os.clock(), D[8];
  B = zu();
    if B then
    B.PlatformStand = true;
  end;
    while R() do
    zu, B, Z = math.min((os.clock() - Du) / N, 1), D[26], D[27];
    B(Z(ju:Lerp(K, zu), K + D[28](0, 0, - 1)));
      if zu >= 1 then
      break;
    end;
    local K = D[23];
    K();
  end;
  return R();
end;
  local function K(N, R, B, Z) local ju = os.clock();
    while Z() and os.clock() - ju < R and not B() do
    local R, Z = D[26], D[27];
    R(Z(N));
    R = D[23];
    R();
  end;
  return B();
end;
  o.run = function(N, R) local B, Z = N:FindFirstChild("Checkpoints"), N:FindFirstChild("Finish");
    if B then
      if not(Z) then
      return;
    end;
    else
    return;
  end;
  local ju, Du, Du = #B:GetChildren(), D[1],(tonumber(D[1]:GetAttribute("FCCheckpoint")) or 0) + 1;
    for zu = Du, ju, 1 do
    N = B:FindFirstChild(tostring(zu));
      if N then
        if not(N:IsA("BasePart")) then
        return;
      end;
      else
      return;
    end;
    x(("Checkpoint %d / %d"):format(zu, ju));
      if not(L(N.Position, 3, R)) then
      return;
    end;
      if not(K(N.Position, 2.5, function() local ju, ju = D[1], tonumber(D[1]:GetAttribute("FCCheckpoint")) or 0;
      return ju >= zu;
      end, R)) then
      x("Checkpoint " .. zu .. " not counted, retrying");
      return;
    end;
  end;
  x("Going to the finish");
    if not(L(Z.Position, 3, R)) then
    return;
  end;
    K(Z.Position, 4, function() local L, L = D[1], tonumber(D[1]:GetAttribute("FCFinished")) or 0;
    return L > 0;
  end, R);
  N = D[8];
  B = N();
    if B then
    B.PlatformStand = false;
  end;
  x("Finished #" .. tostring(D[1]:GetAttribute("FCPlace") or "?"));
  return true;
end;
  local function L(K, N) local x = os.clock() + K;
    while os.clock() < x do
      if not(N()) then
      return false;
    end;
    K = D[23];
    K();
  end;
  return true;
end;
  local K =(function(N) local x = X;
    for R in N:gmatch("[^.]+") do
    x = x and(x:FindFirstChild(R));
  end;
  local N, R = pcall(require, x);
  return N and R or nil;
end)("Data.AbandonedLaboratory");
local N = Lu({ name = "Lab", mover = true, gap = 1, pri = 2 });
U = Xu.Tundra;
  local function x()
end;
  local function R() local B = D[67];
  local Z = B();
  return type(Z) == "table" and type(Z.AbandonedLaboratory) == "table" and Z.AbandonedLaboratory or { };
end;
  local function B() local Z = D[54];
  return Z("Build", "AbandonedLaboratory");
end;
  local function Z() local ju = D[1];
  return ju:GetAttribute("InAbandonedLab") == true;
end;
  local function ju(...) local Du, zu = { ... },(B());
    for gu, gu in ipairs(Du) do
    zu = zu and(zu:FindFirstChild(gu));
  end;
  return zu and(zu:FindFirstChildWhichIsA("ProximityPrompt", true));
end;
  local function Du(zu) local gu = zu and zu.Parent;
  return gu and(gu:IsA("Attachment") and gu.WorldPosition or gu:IsA("BasePart") and gu.Position);
end;
  N.on = function() local zu = D[25];
    if not(zu.lab) then
    x("Off");
    return false;
  end;
    if K then
      if pcall(K.Live) then
        if not(K.Live()) then
        x("The lab is not open yet");
        return false;
      end;
      else
      x("The lab is not open yet");
      return false;
    end;
    else
    x("The lab is not open yet");
    return false;
  end;
    if R().Corebreaker then
    x("Done, Cryo Drill unlocked");
    return false;
  end;
  return H() > 0 or Z();
end;
  N.want = function() return B() ~= nil;
end;
  local function K(B, zu) local gu = D[9];
  local Su, Su = gu("RF/AbandonedLaboratory/Ask", B, zu);
  return Su == true;
end;
  local function B(zu, gu, Su, Tu) local fu = Du(zu);
    if not(fu) then
    return false;
  end;
  local zu, pu, Wu = D[26], D[27], D[28];
  zu(pu(fu + Wu(0, 1, 3)));
    if not(L(0.4, Tu)) then
    return false;
  end;
    for zu = 1, 3, 1 do
      if K(gu, Su) then
      return true;
    end;
      if not(L(0.8, Tu)) then
      return false;
    end;
  end;
  return false;
end;
local K = D[20];
  K.labGate = function(K) return K == N or not Z();
end;
  N.run = function(K, zu) if not(Z()) then
  local gu = ju("TeleportFrom");
  K = Du(gu);
    if not K then
    x("Lab entrance not found");
    return;
  end;
  x("Going to the lab entrance");
  local Du = D[15];
  local Su = Du();
    if Su then
    Du = D[16];
      if Du(Su.Position) then
      local Tu = D[17];
        if not(Tu(zu, "Abandoned Lab")) then
        return;
      end;
    end;
  end;
  Du = D[15];
  Su = Du();
    if Su then
      if(Su.Position - K).Magnitude > 300 then
      Du = D[28];
      mu(K + Du(0, 3, 0), zu);
    end;
  end;
  local Du, Su, Tu = D[26], D[27], D[28];
  Du(Su(K + Tu(0, 3, 0)));
  Du = os.clock() + 8;
    while zu() and not Z() and os.clock() < Du do
      if fireproximityprompt then
        pcall(function() gu.HoldDuration = 0;
        fireproximityprompt(gu);
      end);
    end;
    L(0.6, zu);
  end;
    if not(Z()) then
    x("Could not enter the lab, trying again");
    return;
  end;
  L(1.5, zu);
end;
  if not(R().CoreTaken) then
  x("Inspecting the robot");
    if not(B(ju("Quest", "Robot"), "Robot", nil, zu)) then
    x("Robot step failed");
    return;
  end;
end;
  if not(R().CodeCracked) then
  x("Entering the computer code");
  local K = workspace:GetAttribute("AbandonedLabCode");
    if type(K) ~= "string" then
    x("Code step failed");
    return;
    elseif not(B(ju("Quest", "Computer"), "Code", K, zu)) then
    x("Code step failed");
    return;
  end;
end;
  if not(R().RecordingWatched) then
  x("Watching the recording");
      pcall(function() require(X.Controllers.Game.AbandonedLaboratoryController.Tape).Play(require(X.Client.GUI).AbandonedLaboratoryUI(), function()
    end);
  end);
    if L(9, zu) then
      if not(B(ju("Quest", "Computer"), "Recording", nil, zu)) then
      x("Recording step failed");
      return;
    end;
    else
    x("Recording step failed");
    return;
  end;
end;
  if not(R().ShelfOpened) then
  x("Searching the bookshelf");
    if not(B(ju("Quest", "Bookshelf"), "Shelf", nil, zu)) then
    x("Bookshelf step failed");
    return;
  end;
  L(2.5, zu);
end;
x("Taking the Cryo Drill");
  if not(B(ju("Quest", "Compartment", "Pedestal"), "Drill", nil, zu)) then
  x("Drill step failed");
  return;
end;
  pcall(function() local L = require(X.Client.GUI).AbandonedLaboratoryUI():FindFirstChild("TapeRecording");
    if L then
    L.Visible = false;
  end;
end);
x("Done, Cryo Drill unlocked");
return true;
end;
local L, K = pcall(require, X.Shared.Util.TundraBoss);
local x;
  if L then
  x = K;
  else
  K = nil;
  x = K;
end;
local K = Lu({ name = "Tundra", mover = true, gap = 0.5, pri = 2.5 });
local R = Lu({ name = "TundraForge", mover = true, gap = 1, pri = 2.6 });
local B, Z, ju, Du = Lu({ name = "TundraThaw", mover = true, gap = 0.5, pri = 2.5 }), { "Special Frostbound (+1 Frost Heart)", "Big Frostbound (+2-3 Arctic)", "Small Frostbound (+1-2 Arctic)" }, { Frost = { "Arctic Mutation", "Whiteout Ryu", "Frost Base Skin", "Ice Blade" }, BlackIce = { "Frostbite Mutation", "Blackglass Wyvern", "Shadow Base Skin", "Obsidian Axe" }, Aurora = { "Aurora Mutation", "Borealis Hydra", "Tide Base Skin", "Dragon Axe" } }, { Frost = "Arctic", BlackIce = "Frostbite", Aurora = "Aurora" };
  local function zu(gu) local Su, Tu = pcall(require, X.Shared.Util.TundraKit);
    for fu, pu in next, Su and ju or { }, nil do
    local Su = table.find(pu, gu);
      if Su then
      local gu, pu = pcall(Tu.ForgeItems, fu);
      return gu and pu[({ "Mutation", "Egg", "BaseSkin", "Weapon" })[Su]], fu;
    end;
  end;
end;
  local function gu(Su) local Tu = zu(Su);
  return Tu and Tu.Icon;
end;
  local function Su(Tu) local fu, pu = zu(Tu);
  return fu and("%d %s Fragments"):format(tonumber(fu.Price) or 0, Du[pu]);
end;
local Du = { Arctic = "rbxassetid://131777461113935", Frostbite = "rbxassetid://132101056152404", Aurora = "rbxassetid://82177152167933" };
  local function zu(Tu) local fu = require(X.Shared.Flags.TundraBossFlags).SnowflakeExchangeCosts:Get()[({ Arctic = "Frost", Frostbite = "BlackIce", Aurora = "Aurora" })[Tu]];
  return fu and(("%d Snowflakes = 1 Fragment"):format(fu));
end;
  local function Tu(fu, pu, Wu, lu, ...) local Gu, Vu = b(lu, gu, Su);
  return Vu(F(fu, pu, Wu, Gu, { lu[1] }, nil, true, ...));
end;
local gu, Su, fu = { "Arctic", "Frostbite", "Aurora" }, { { "Frost Hearts", "rbxassetid://113164218087736", "#9EE7FF" }, { "Snowflakes", "rbxassetid://138991301048894", "#FFFFFF" }, { "Arctic", "rbxassetid://131777461113935", "#7FD8FF" }, { "Frostbite", "rbxassetid://132101056152404", "#6C8CFF" }, { "Aurora", "rbxassetid://82177152167933", "#C59BFF" }, { "Dragons", "rbxassetid://93513326664004", "#FFE066" } }, { };
I:ly(fu, 0, Su[2], Su[3], Su[4], Su[5]);
local pu, Wu = "Off", { texts = { }, shown = { } };
  U:Surface({ Name = "Tundra Counters", ShowTitle = false, Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 4.4, MaxLines = 4.4, AutoHeight = true, BackgroundTransparency = 0.35, TextColor = Color3.fromRGB(255, 255, 255), TextStrokeTransparency = 0.6 }, Build = function(lu) Wu.st = lu:Text({ X = 0.7, Y = 0.2, Width = 1, Height = 1.5, Scale = 1.35, Wrap = false, Text = pu, Color = "#FFFFFF", TextStrokeTransparency = 0.6 });
  local Gu, Vu = { }, 24;
    for Ku, hu in ipairs(fu) do
    Gu[Ku] = lu:Image({ X = 0.7, Y = 1.95, Width = 2, Height = 2, Image = hu[2], BackgroundTransparency = 1 });
    Wu.texts[hu[1]] = lu:Text({ X = 2.9, Y = 2.15, Width = 2.5, Height = 1.6, Scale = 1.35, Wrap = false, Text = "0", Color = hu[3], TextStrokeTransparency = 0.6 });
  end;
  lu:SetContentLines(4.4);
    function Wu.lay() local Ku, hu = { }, 0;
      for wu, yu in ipairs(fu) do
      Ku[wu] = 2.3 + #(Wu.shown[yu[1]] or "0") * 0.75;
      hu += Ku[wu];
    end;
    local wu, yu = math.max(0.3,(Vu - 1.4 - hu) /(#fu - 1)), 0.7;
      for hu, iu in ipairs(fu) do
      Gu[hu].Set({ X = yu });
      local fu, Gu = Wu.texts, iu[1];
      local iu, ku = fu[Gu].Set, { X = yu + 2.25 };
      ku.Width = Ku[hu] - 2.25 + 0.4;
      iu(ku);
      yu += Ku[hu] + wu;
    end;
  end;
  local fu;
    lu:OnResize(function(lu, lu, Gu) if lu ~= fu then
    fu = lu;
    Vu = lu / math.max(Gu, 1);
    Wu.lay();
  end;
end);
end
});
  local function fu(lu) pu = lu;
    O("tb", function() if Wu.st then
    Wu.st.Set({ Text = lu });
  end;
end);
end;
Su = D[20];
  Su.tbF = P(U, "Auto Farm Frostbound", "tbFarm", false, function(pu) if not(pu) then
  uu(K);
end;
end);
L = D[20];
  L.tbT = P(U, "Auto Tundra Boss", "tb", false, function(pu) if not(pu) then
  uu(K);
end;
end);
  P(U, "Auto Join Tundra Boss", "tbJoin", false, function(pu) if not(pu) then
  uu(K);
end;
end, "Joins the fight when someone in your server summons the Tundra Boss");
L = D[20];
local pu = L.wpick(U, "tbW", "TundraWeaponsOff");
P(U, "Combine Spears", "tbMix", false);
r(U, "Tween Speed", "tbSpd", 100, 700, 400, nil, 10);
P(U, "Teleport", "tbTp", false);
F(U, "Frostbound To Hit", "tbMobs", Z, Z, nil, true).Icons = {[Z[1]] = "rbxassetid://113164218087736",[Z[2]] = "rbxassetid://131777461113935",[Z[3]] = "rbxassetid://131777461113935" };
Su = P(U, "Auto Forge", "tbForge", false);
Tu(U, "Arctic Forge", "tbFgA", ju.Frost, nil, Su);
Tu(U, "Frostbite Forge", "tbFgF", ju.BlackIce, nil, Su);
Tu(U, "Aurora Forge", "tbFgU", ju.Aurora, nil, Su);
  Su, Tu, L = P(U, "Auto Snowflake Exchange", "tbSnow", false), b(gu, function(b) return Du[b];
end, zu);
L(F(U, "Snowflakes To", "tbSnowM", Tu, { "Arctic" }, nil, true, nil, Su));
P(U, "Auto Claim Dragon Pass", "tbPass", false);
  P(U, "Auto Abandoned Lab", "lab", false, function(L) if not(L) then
  uu(N);
end;
end);
  P(U, "Auto Unlock Frozen Frontier", "tbThaw", false, function(L) if not(L) then
  uu(B);
end;
end);
  U:Button("Combine With Fishing & Treadmill", "Open", function() local L = D[20];
    if L.rotOpt then
    local L = D[20];
    M:Goto(L.rotOpt);
  end;
end);
  local function L() local U = D[67];
  local b = U();
  return type(b) == "table" and type(b.TundraBoss) == "table" and b.TundraBoss or { };
end;
local U = Lu({ name = "TundraInfo", gap = 1, info = true });
  U.on = function() return au("Event");
end;
  U.fn = function() local U = L();
  local b, Du, gu = type(U.Fragments) == "table" and U.Fragments or { }, type(U.Defeats) == "table" and U.Defeats or { }, { };
  gu["Frost Hearts"] = tostring(U.FrostHearts or 0);
  gu.Snowflakes = C(U.Snowflakes or 0);
  gu.Arctic = C(b.Frost or 0);
  gu.Frostbite = C(b.BlackIce or 0);
  gu.Aurora = C(b.Aurora or 0);
  gu.Dragons = tostring((Du.Frost or 0) +(Du.BlackIce or 0) +(Du.Aurora or 0));
    O("tbCnt", function() local U;
      for b, Du in next, Wu.texts, nil do
        if Wu.shown[b] ~= gu[b] then
        Wu.shown[b] = gu[b];
        Du.Set({ Text = gu[b] });
        U = true;
        else
      end;
    end;
      if U then
        if Wu.lay then
        Wu.lay();
      end;
    end;
  end);
end;
local U = z("CollectionService");
  local function b(Du) local gu = 0;
    for au = 0, 2, 1 do
    gu = if bit32.btest(Du.Podiums or 0, bit32.lshift(1, au)) then
    gu + 1
    else
    gu;
  end;
  return gu;
end;
  local function Du() local gu = D[15];
  local au, Tu = gu(), D[1];
  return Tu:GetAttribute("TundraInFrontier") == true or au ~= nil and x ~= nil and x.InFrontier(au.Position);
end;
local gu, au, Tu, Wu = { }, 0, 0, D[39];
Su = Wu:FindFirstChild("RE/TundraBoss/Fx");
  if Su then
    d(Su.OnClientEvent, function(Wu, lu) if Wu == "Shielded" then
    au = os.clock() + 4;
    return;
  end;
    if Wu == "Hurt" then
      if type(lu) == "table" then
      local Gu = D[1];
        if lu.By == Gu.UserId then
          if lu.Spear == false then
          Tu = os.clock();
          return;
        end;
      end;
    end;
  end;
    if type(lu) ~= "table" then
    return;
    elseif lu.Id == nil then
    return;
  end;
    if Wu == "Spear" then
      if typeof(lu.At) == "Vector3" then
      local Gu, Vu = lu.Id, { at = lu.At };
      Vu.exp, gu[Gu] = tonumber(lu.ExpiresAt) or V() + 25, Vu;
      elseif Wu == "Picked" then
      gu[lu.Id] = nil;
    end;
    elseif Wu == "Picked" then
    gu[lu.Id] = nil;
  end;
end);
end;
local Wu, lu = pcall(require, X.Shared.Util.TundraDragonAttacks);
local Gu, Vu, Ku = { }, { }, 4;
  local function hu(wu) return tonumber(wu) or 0;
end;
  local function wu(yu) local iu, ku = typeof(yu) == "Vector3";
    if iu then
    local Cu = D[28];
    ku = Cu(yu.X, 0, yu.Z);
    else
    ku = iu;
  end;
  iu = nil;
    if ku then
    iu = ku;
    else
    local Cu = typeof(yu) == "CFrame";
      if Cu then
      local vu = D[28];
      iu = vu(yu.Position.X, 0, yu.Position.Z);
      else
      iu = Cu;
    end;
  end;
  ku = nil;
    if iu then
    ku = iu;
    else
    local iu = typeof(yu) == "Vector2";
      if iu then
      local Cu = D[28];
      ku = Cu(yu.X, 0, yu.Y);
      else
      ku = iu;
    end;
  end;
  return ku or nil;
end;
  local function yu(iu) local ku = typeof(iu) == "CFrame" and iu.LookVector or typeof(iu) == "Vector3" and iu or nil;
    if not(ku) then
    return nil;
  end;
  iu = D[28];
  ku = iu(ku.X, 0, ku.Z);
  return ku.Magnitude > 0.001 and ku.Unit or nil;
end;
  local function iu(ku, Cu, vu) local Nu = D[28];
  local qu = Nu(vu.X - ku.X, 0, vu.Z - ku.Z);
  ku, Nu = qu:Dot(Cu), D[28];
  vu = I[118](Nu(0, 1, 0));
  Nu = I[118](Cu:Cross(I:Vy(vu)));
  return ku, qu:Dot(I:Vy(Nu));
end;
  if Su then
    d(Su.OnClientEvent, function(ku, Cu) if type(Cu) ~= "table" then
    return;
  end;
    if(ku == "Icicle" or ku == "AttackStep") and typeof(Cu.At) == "Vector3" then
    Vu[#Vu + 1] = { at = wu(Cu.At), r = hu(Cu.Radius) > 0 and hu(Cu.Radius) or 14, t = hu(Cu.ImpactAt) > 0 and hu(Cu.ImpactAt) + 0.2 or V() + 2 };
    elseif ku == "Attack" and Cu.Seq ~= nil then
    Gu[Cu.Seq] = { n = Cu.Name, q = type(Cu.Params) == "table" and Cu.Params or { }, b = hu(Cu.StartsAt), e = hu(Cu.EndsAt) > 0 and hu(Cu.EndsAt) or hu(Cu.StartsAt) + 10 };
    elseif ku == "AttackEnd" then
      if Cu.Seq ~= nil then
      local ku = Gu[Cu.Seq];
        if ku then
        ku.e = math.min(ku.e, V() + 0.3);
      end;
    end;
  end;
end);
end;
  local ku = { GlacierGates = function(Cu, vu, Nu) local qu, tu, Yu = wu(Cu.Origin), yu(Cu.Forward), hu(Cu.Depth) > 0 and hu(Cu.Depth) or 18;
    if qu then
      if not(tu) then
      return false;
    end;
    else
    return false;
  end;
    for cu, nu in ipairs(type(Cu.Waves) == "table" and Cu.Waves or { }) do
    cu = hu(nu.EruptAt);
      if Nu > cu - 0.6 and Nu < cu +(hu(Cu.Stand) > 0 and hu(Cu.Stand) or 1.1) + 0.45 then
      local Cu, Nu = iu(qu, tu, vu);
        for vu, vu in ipairs(type(nu.Rows) == "table" and nu.Rows or { }) do
        local qu, tu, cu = hu(vu[1] or vu.Along), hu(vu[2] or vu.From), hu(vu[3] or vu.To);
          if math.abs(Cu - qu) <= Yu / 2 + Ku then
            if Nu >= math.min(tu, cu) - Ku then
              if Nu <= math.max(tu, cu) + Ku then
              return true;
            end;
          end;
        end;
      end;
    end;
  end;
  return false;
  end, Whiteout = function(Cu, vu, Nu) local qu, tu = type(Cu.Rocks) == "table" and Cu.Rocks or { }, hu(Cu.RockRadius) > 0 and hu(Cu.RockRadius) or 15;
    if Nu > hu(Cu.DropAt) - 0.2 and Nu < hu(Cu.LandAt) + 0.3 then
      for Yu, cu in ipairs(qu) do
      Yu = wu(cu);
        if Yu then
          if(vu - Yu).Magnitude <= tu + Ku then
          return true;
        end;
      end;
    end;
  end;
    if Nu >= hu(Cu.RedAt) - 0.3 and Nu <= hu(Cu.ClearAt) + 0.2 then
    tu = wu(Cu.Mouth);
      for Nu, Yu in ipairs(qu) do
      Nu = wu(Yu);
        if tu then
          if Nu then
            if Wu then
              if lu.InShadow(tu, Nu,(hu(Cu.RockHalf) > 0 and hu(Cu.RockHalf) or 13) - Ku, hu(Cu.RockDepth) > 0 and hu(Cu.RockDepth) or 11, vu) then
              return false;
            end;
          end;
        end;
      end;
    end;
    return true;
  end;
  return false;
  end, AvalancheDive = function(Cu, vu, Nu) local qu, tu = wu(Cu.Center), hu(Cu.LandAt);
    if not(qu) then
    return false;
  end;
  local Yu =(vu - qu).Magnitude;
    if Nu > tu - 0.8 then
      if Nu < tu + 0.3 then
        if Yu <= hu(Cu.Radius) + Ku then
        return true;
      end;
    end;
  end;
  return Nu >= tu and Nu <= hu(Cu.SpinAt) + hu(Cu.SpinSeconds) + 0.2 and Yu <=(hu(Cu.CrackTo) > 0 and hu(Cu.CrackTo) or 135) + Ku;
  end, SilentHead = function(Cu, vu, Nu) local qu, tu = wu(Cu.Origin), yu(Cu.Forward);
    if qu then
      if not(tu) then
      return false;
    end;
    else
    return false;
  end;
  local Yu, cu, nu = math.clamp(math.floor(hu(Cu.Lanes) > 0 and hu(Cu.Lanes) or 5), 1, 9), hu(Cu.Width) > 0 and hu(Cu.Width) or 36, hu(Cu.Length) > 0 and hu(Cu.Length) or 300;
    for su, Eu in ipairs(type(Cu.Volleys) == "table" and Cu.Volleys or { }) do
    su = hu(Eu.FireAt);
      if Nu > su - 0.5 then
        if Nu < su +(hu(Cu.Fire) > 0 and hu(Cu.Fire) or 0.9) + 0.2 then
        local Cu, Nu = iu(qu, tu, vu);
          if Cu >= - Ku then
            if Cu <= nu + Ku then
              if math.abs(Nu) <= Yu * cu / 2 + Ku then
                if math.abs(Nu -(hu(Eu.Silent) -(Yu + 1) / 2) * cu) >= cu / 2 - Ku then
                return true;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  return false;
  end, AuroraCrossfire = function(Cu, vu, Nu) local qu, tu, Yu = wu(Cu.Origin), yu(Cu.Forward), hu(Cu.FireAt);
    if qu then
      if tu then
        if Nu < Yu - 0.3 then
        return false;
        elseif Nu > Yu +(hu(Cu.Sweep) > 0 and hu(Cu.Sweep) or 2.8) + 0.2 then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  Yu = iu(qu, tu, vu);
  return Yu > -((hu(Cu.Width) > 0 and hu(Cu.Width) or 18) / 2 + Ku) and Yu <(hu(Cu.Length) > 0 and hu(Cu.Length) or 320) + Ku;
  end, NorthernLights = function(Cu, vu, Nu) local qu, tu, Yu = wu(Cu.Origin), yu(Cu.Forward), type(Cu.Ribbons) == "table" and Cu.Ribbons or { };
  local yu = hu(Yu.ActiveAt);
    if qu then
      if tu then
        if Nu < yu - 0.3 then
        return false;
        elseif Nu > yu +(hu(Cu.Active) > 0 and hu(Cu.Active) or 4.2) + 0.2 then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  yu, Nu = iu(qu, tu, vu);
  vu = hu(Yu.Spacing) *(math.max(hu(Yu.Ribbons), 1) - 1) / 2 + hu(Yu.Amp) +(hu(Cu.Width) > 0 and hu(Cu.Width) or 16) / 2 + Ku;
  return yu >= - Ku and yu <=(hu(Cu.Length) > 0 and hu(Cu.Length) or 300) + Ku and math.abs(Nu) <= vu;
  end, FrostPulse = function(yu, iu, Cu) local vu = wu(yu.Center);
    if not(vu) then
    return false;
  end;
  local Nu, qu, tu, Yu =(iu - vu).Magnitude, hu(yu.Start) > 0 and hu(yu.Start) or 18, hu(yu.Width) > 0 and hu(yu.Width) or 5, hu(yu.Reach) > 0 and hu(yu.Reach) or 260;
    for iu, cu in ipairs(type(yu.Rings) == "table" and yu.Rings or { }) do
    iu = Cu - hu(cu.StartAt);
      if iu > - 0.5 then
      vu = qu + math.max(iu, 0) *(hu(cu.Speed) > 0 and hu(cu.Speed) or 45);
        if vu <= Yu then
          if math.abs(Nu - vu) <= tu / 2 + Ku + 4 then
          return true;
        end;
      end;
    end;
  end;
  return false;
  end, ShardRain = function(yu, iu, Cu) local vu = hu(yu.Radius) > 0 and hu(yu.Radius) or 10;
    for Nu, qu in ipairs(type(yu.Waves) == "table" and yu.Waves or { }) do
    Nu = hu(qu.ImpactAt);
      if Cu > Nu - 1.4 and Cu < Nu + 0.2 then
        for yu, Cu in ipairs(type(qu.Cells) == "table" and qu.Cells or { }) do
        yu = wu(Cu);
          if yu then
            if(iu - yu).Magnitude <= vu + Ku then
            return true;
          end;
        end;
      end;
    end;
  end;
  return false;
  end, IcePrison = function(yu, iu, Cu) if Cu < hu(yu.SlamAt) - 0.3 then
  return false;
  elseif Cu > hu(yu.DetonateAt) + 0.3 then
  return false;
end;
  for vu, vu in ipairs(type(yu.Prisons) == "table" and yu.Prisons or { }) do
  Cu = wu(vu.Center);
    if Cu then
      if(iu - Cu).Magnitude <= hu(vu.Radius) + Ku then
      return true;
    end;
  end;
end;
return false;
  end, BlackIceBreath = function(yu, iu, Cu) local vu, Nu = wu(yu.Center), hu(yu.SpinAt);
    if vu then
      if Wu then
        if Cu < Nu - 0.3 then
        return false;
        elseif Cu > Nu + hu(yu.Seconds) * math.max(hu(yu.Turns), 1) + 0.2 then
        return false;
      end;
      else
      return false;
    end;
    else
    return false;
  end;
  local Wu = iu - vu;
  iu, vu = Wu.Magnitude, math.atan2(Wu.Z, Wu.X);
    if iu <(hu(yu.MouthGap) > 0 and hu(yu.MouthGap) or 30) - Ku then
    return false;
  end;
  Wu = { 0, 0.5 };
    for wu, wu in ipairs(Wu) do
    local Wu, qu = pcall(lu.BreathAngle, hu(yu.Base), hu(yu.Direction) ~= 0 and hu(yu.Direction) or 1, Nu, hu(yu.Seconds), math.max(hu(yu.Turns), 1), Cu + wu);
      if Wu then
        if type(qu) == "number" then
          if math.cos(vu - qu) > 0 then
            if iu * math.abs(math.sin(vu - qu)) <=(hu(yu.Width) > 0 and hu(yu.Width) or 9) / 2 + Ku then
            return true;
          end;
        end;
      end;
    end;
  end;
  return false;
end
};
  local function Wu(lu) local hu = V();
    for wu = #Vu, 1, - 1 do
    local yu = Vu[wu];
      if hu > yu.t then
      table.remove(Vu, wu);
      elseif(lu - yu.at).Magnitude <= yu.r + Ku then
      return true;
    end;
  end;
    for Vu, Ku in next, Gu, nil do
      if hu > Ku.e + 1 then
      Gu[Vu] = nil;
      elseif hu >= Ku.b - 0.5 then
        if ku[Ku.n] then
        local Gu, Vu = pcall(ku[Ku.n], Ku.q, lu, hu);
          if Gu then
            if Vu then
            return true;
          end;
        end;
      end;
    end;
  end;
  return false;
end;
  local function lu(...) l("RE/TundraBoss/Act", ...);
end;
local l = { };
local Gu = - 9;
  local function Vu() if os.clock() - Gu > 2 then
  Gu = os.clock();
  local Ku = D[9];
  local hu, hu = Ku("RF/TundraBoss/AskState");
  l = type(hu) == "table" and hu or { };
end;
local Ku = l;
return Ku;
end;
Su, zu = setmetatable, { __mode = "k" };
local l = Su({ }, zu);
  local function Ku(hu) local wu = tonumber(hu:GetAttribute("Health")) or 0;
  l[hu] = math.max(l[hu] or 0, wu);
    if l[hu] > 4 then
    return 3;
  end;
  wu = x and x.MobHitbox and x.MobHitbox.Big;
  return wu and(hu.Size - wu).Magnitude < 1 and 2 or 1;
end;
zu, Su = setmetatable, { __mode = "k" };
local l = zu({ }, Su);
  local function zu(Su) local hu = D[15];
  local wu, yu, iu, ku = hu(), Su == "TundraFrostboundSwing", { }, 4;
    if yu then
    hu = D[25];
      for Cu, vu in ipairs(hu.tbMobs or Z) do
      Cu =({ Special = 3, Big = 2, Small = 1 })[tostring(vu):match("^%a+")];
        if Cu then
        iu[Cu] = true;
        ku = math.min(ku, Cu);
        else
      end;
    end;
    else
  end;
  local Z, Cu;
    for vu, Nu in ipairs(U:GetTagged("BatAutoSwing")) do
      if Nu.Name == Su then
        if Nu:IsA("BasePart") then
          if Nu.Parent then
            if(tonumber(Nu:GetAttribute("Health")) or 1) > 0 then
              if(l[Nu] or 0) < os.clock() then
              vu, hu = wu and(Nu.Position - wu.Position).Magnitude or 0, yu and Ku(Nu) or 0;
              vu = if yu then
              vu -(iu[hu] and 3000000 or hu < ku and 1000000 or 0) - hu * 100000
              else
              vu;
                if Z then
                  if vu < Z then
                  Z, Cu = vu, Nu;
                  else
                end;
                else
                Z, Cu = vu, Nu;
              end;
              else
            end;
            else
          end;
          else
        end;
        else
      end;
      else
    end;
  end;
  return Cu;
end;
  local function U() local Z = workspace:FindFirstChild("TundraBossClient");
  local Su = Z and(Z:FindFirstChild("GemMeteor"));
  Z = Su and(Su:FindFirstChild("Swing", true));
  return Z and Z:IsA("BasePart") and Z:HasTag("BatAutoSwing") and Z or nil;
end;
  local function Z(Su) local Ku, hu, wu = ipairs, { }, D[1];
  I:ly(hu, 0, wu.Character, E());
    for wu, wu in Ku(hu) do
      for Ku, Ku in ipairs(wu and wu:GetChildren() or { }) do
        if Ku:IsA("Tool") then
          if Ku:GetAttribute("TundraItem") == Su then
          return Ku;
        end;
      end;
    end;
  end;
end;
  local function Su(Ku) local hu, wu = Z(Ku), D[8];
  Ku = wu();
    if hu then
      if Ku then
      wu = D[1];
        if hu.Parent ~= wu.Character then
        pcall(Ku.UnequipTools, Ku);
        pcall(Ku.EquipTool, Ku, hu);
      end;
    end;
  end;
  return hu;
end;
  local function Ku(hu, wu) local yu = os.clock() + hu;
    while os.clock() < yu do
      if not(wu()) then
      return false;
    end;
    hu = D[23];
    hu();
  end;
  return true;
end;
  local function hu(wu, yu) local iu = D[15];
  local ku = iu();
    if ku then
    iu = D[16];
      if iu(ku.Position) then
      local Cu = D[17];
        if not(Cu(yu, "Tundra Boss")) then
        return false;
      end;
    end;
  end;
  iu = D[15];
  ku = iu();
    if ku then
      if(ku.Position - wu).Magnitude > 300 then
      mu(wu, yu);
    end;
  end;
  local mu, iu = D[26], D[27];
  mu(iu(wu));
  return yu();
end;
local mu;
  local function wu(yu, iu) local ku = D[15];
  local Cu = ku();
    if Cu then
      if yu then
        if(yu - iu).Magnitude < 20 then
        mu = nil;
        return false;
        elseif(Cu.Position - yu).Magnitude > 2 then
        mu = nil;
        return false;
      end;
      else
      mu = nil;
      return false;
    end;
    else
    mu = nil;
    return false;
  end;
  mu = mu or os.clock();
    if os.clock() - mu < 8 then
    return false;
  end;
  mu = nil;
  fu("Stuck in place, respawning");
  yu = D[8];
  Cu = yu();
    if Cu then
    Cu.Health = 0;
  end;
  return true;
end;
  local function mu(yu, iu, ku) local Cu = D[15];
  local vu = Cu();
  local Nu, qu = vu and vu.Position, D[25];
    if qu.tbTp then
      if not(ku) then
      local tu, Yu, cu = D[26], D[27], D[28];
      tu(Yu(yu, yu + cu(0, 0, - 1)));
      cu = D[23];
      cu();
      Cu = D[23];
      Cu();
      Yu = wu(Nu, yu);
      return if Yu then
      not Yu
      else
      iu();
    end;
  end;
  ku, qu = D[25], os.clock() +(vu and(vu.Position - yu).Magnitude or 0) / math.min(D[25].tbSpd or 400, 700) + 3;
    while iu() and vu and(vu.Position - yu).Magnitude > 3 and os.clock() < qu do
    local ku, qu, tu, Yu, Yu, Yu = yu - vu.Position, D[26], D[27], D[25], D[23], D[28];
    qu(tu(vu.Position + ku.Unit * math.min(ku.Magnitude, math.min(D[25].tbSpd or 400, 700) * math.min(D[23](), 0.1)), yu + D[28](0, 0, - 1)));
    tu = D[15];
    vu =(tu());
  end;
  Cu = wu(Nu, yu);
  return if Cu then
  not Cu
  else
  iu();
end;
  local function wu(yu, iu, ku, Cu) local vu = os.clock();
    while iu() and yu.Parent and(tonumber(yu:GetAttribute("Health")) or 1) > 0 and os.clock() - vu <(Cu or 20) and not(ku and ku()) do
    local iu, iu, ku, Cu = D[28], yu.Position + D[28](0, yu.Size.Y / 2 + 3, 0), D[26], D[27];
    ku(Cu(iu, iu + yu.CFrame.LookVector));
    pu();
    ku = D[23];
    ku();
  end;
end;
  local function yu() local iu = workspace:GetAttribute("TundraFightPhase");
  return iu ~= nil and iu ~= "Defeated" and iu ~= "Escaped";
end;
  local function iu() local ku = D[25];
  local Cu, vu = ku.tb;
    if Cu then
    vu = Cu;
    else
    ku = D[25];
    vu = ku.tbJoin;
  end;
  return vu;
end;
  local function ku() local Cu = D[25];
  local vu, Nu = Cu.tbJoin;
    if vu then
    Cu = D[25];
    local qu, tu = Cu.tb;
      if qu then
      tu = qu;
      else
      local Cu = D[25];
      tu = Cu.tbFarm;
    end;
    Nu = not tu;
    else
    Nu = vu;
  end;
  return Nu;
end;
  task.delay(6, function() local Cu = D[1];
  local vu = "ChilliLibrary/SAE_tbFarm3_" .. Cu.UserId .. ".txt";
    if isfile then
      if isfile(vu) then
      return;
    end;
  end;
  Cu = D[25];
    if Cu.tb then
    local Cu = D[25];
      if not(Cu.tbFarm) then
      local Cu = D[20];
        if Cu.tbF then
          pcall(function() local Cu = D[20];
          Cu.tbF:Set(true);
        end);
      end;
    end;
  end;
  pcall(writefile, vu, "1");
end);
  local function Cu(vu) if not(R.busy) then
  fu(vu);
end;
end;
  K.on = function() local vu = D[25];
    if not(vu.tb) then
    local Nu = D[25];
      if not(Nu.tbJoin) then
      local Nu = D[25];
        if not(Nu.tbFarm) then
        local Nu = D[25];
          if not(Nu.tbThaw) then
          Cu("Off");
        end;
        return false;
      end;
    end;
  end;
    if ku() then
      if not(L().Thawed) then
      Cu("Auto Join Tundra Boss needs the Frontier thawed (Auto Tundra Boss does it)");
      return false;
    end;
      if not(yu()) then
      Cu("Waiting for someone to summon the Tundra Boss");
      return false;
    end;
    return true;
  end;
    if x then
      if not(tostring(workspace:GetAttribute("LiveEventFlag_TundraBiomeOpen")) == "true") then
      Cu("Tundra is not open");
      return false;
    end;
    else
    Cu("Tundra is not open");
    return false;
  end;
    if Du() then
    return true;
  end;
  vu = L();
    if not(vu.Thawed) then
      if(vu.GemsHeld or 0) <= 0 then
        if not(U()) then
        Cu(("Waiting for a Fire Gem meteor | %d/3 podiums"):format(b(vu)));
        return false;
      end;
    end;
  end;
    if vu.Thawed then
      if workspace:GetAttribute("TundraFrontierOpen") ~= true then
      Cu("The Frozen Frontier is closed");
      return false;
    end;
  end;
  return H() > 0;
end;
  local function Cu() local vu = D[20];
  local Nu, qu = vu.rotTurn;
    if Nu then
    vu = D[20];
    qu = vu.rotTurn();
    else
    qu = Nu;
  end;
  return qu;
end;
  local function vu() if yu() then
    if iu() then
    local Nu = D[20];
    return Nu.rank.TundraFight or 2.5;
  end;
end;
local Nu = D[20];
local qu = Nu.rank.Tundra or 15;
  if Cu() == "tundra" then
  Nu = nil;
  Nu, qu = D[20], math.min(qu,(D[20].rank.Treadmill or 9) - 0.5);
  else
end;
return qu;
end;
local Nu = D[20];
  Nu.tundraAvail = function() local Nu = D[25];
  local qu, tu = Nu.tb;
    if qu then
    tu = qu;
    else
    Nu = D[25];
    tu = Nu.tbFarm;
  end;
  return tu and x ~= nil and tostring(workspace:GetAttribute("LiveEventFlag_TundraBiomeOpen")) == "true" and L().Thawed == true and workspace:GetAttribute("TundraFrontierOpen") == true;
end;
local Nu, qu = 0;
  K.ready = function() if os.clock() < Nu then
    if not(yu()) then
    return false;
  end;
end;
local tu = Cu();
  if tu then
    if tu ~= "tundra" then
      if not(yu()) then
      local tu = D[25];
        if table.find(tu.rotSet or { }, "Tundra Frost Hearts") then
        return false;
      end;
    end;
  end;
end;
return K.want() ~= nil and vu();
end;
  K.want = function() local tu = L();
    if ku() then
    return "frontier";
  end;
    if Du() then
    return "frontier";
    elseif tu.Thawed then
    return "frontier";
  end;
  local Yu = tu.GemsHeld;
    if Yu then
      if Yu > 0 then
      return "place";
    end;
  end;
    if U() then
    return "meteor";
  end;
end;
    local function tu(Yu) for cu = 1, 3, 1 do
    local nu = L();
      if nu.Thawed then
      break;
      else
      local su = nu.GemsHeld;
        if su then
          if su <= 0 then
          break;
        end;
        else
        break;
      end;
    end;
      if not(bit32.btest(nu.Podiums or 0, bit32.lshift(1, cu - 1))) then
      fu("Placing a Fire Gem on podium " .. cu);
      local su, su = D[28], x.Podiums[cu] + D[28](0, 3, 6);
        if hu(su, Yu) then
          if not(Ku(0.4, Yu)) then
          return;
        end;
        else
        return;
      end;
      Su("FireGem");
      local su, Eu = nu.GemsHeld or 0, os.clock() + 6;
        while Yu() and(L().GemsHeld or 0) >= su and os.clock() < Eu do
        local nu, su = D[26], D[27];
        nu(su(x.Podiums[cu] + D[28](0, 3, 6), x.Podiums[cu]));
        lu("Place", cu);
          if not(Ku(1, Yu)) then
          return;
        end;
      end;
    end;
  end;
  fu(L().Thawed and "Thawed, the Frozen Frontier is open for you" or("Podiums %d/3"):format(b(L())));
end;
    local function Yu(cu) local function nu() local su = D[1];
    return su:GetAttribute("TundraInFrontier") == true;
  end;
  local su = os.clock() + 15;
    while cu() and(nu()) and os.clock() < su do
    local Eu = D[15];
    local ou = Eu();
    Eu = ou ~= nil and x.InIceCave(ou.Position);
    ou = Eu and x.CaveExitCenter or x.ReturnCenter;
    fu(Eu and "Leaving the Ice Cave" or "Leaving the Frozen Frontier");
    lu("Travel", Eu and "CaveOut" or "Out");
    Eu = os.clock() + 0.3;
      while cu() and(nu()) and os.clock() < Eu do
      local Eu, Qu = D[26], D[27];
      Eu(Qu(ou));
      Qu = D[23];
      Qu();
    end;
  end;
  su = os.clock() + 4;
    while cu() and(Du()) and os.clock() < su do
    nu = D[23];
    nu();
  end;
    if not(Du()) then
    Ku(0.5, cu);
  end;
  return not Du();
end;
local cu = D[20];
  cu.tundraGate = function(cu, nu) if cu == K then
  return true;
  elseif cu == R then
  return true;
  elseif not(Du()) then
  return true;
end;
return Yu(nu);
end;
  local function Yu() return x.Perch.Y + 35;
end;
  local function cu() local nu = workspace:GetAttribute("TundraFightPhase");
  return nu ~= nil and nu ~= "Defeated" and nu ~= "Escaped";
end;
local nu, su = 0, false;
local Eu, ou, Qu = - 1, 0;
local Uu, Au = 0, false;
  local function Hu() local xu = D[1];
  local Ru, Mu = xu.Character, Z("FrostSpear");
  xu = nil;
    if Mu then
    xu = Mu;
    else
    local Ou = D[1];
    local Bu = Ou.Character;
      if Bu then
      Ou = D[1];
      xu = Ou.Character:FindFirstChild("Frost Spear");
      else
      xu = Bu;
    end;
  end;
  Mu = xu or E() and E():FindFirstChild("Frost Spear");
    if Ru then
      if Mu then
        if Mu.Parent ~= Ru then
        Mu.Parent = Ru;
      end;
    end;
  end;
end;
  local function E(xu) Hu();
  lu("Throw", xu);
end;
  local xu, Ru = pcall(function() return require(X.Shared.Flags.TundraBossFlags);
end);
    local function Mu() local Ou, Bu = pcall(function() return Ru.SpearThrowCooldownSeconds:Get();
  end);
  return xu and Ou and tonumber(Bu) or 0.45;
end;
local xu, Ru = pcall(require, X.Shared.Util.TundraKit);
local Ou, Bu = { "Mutation", "Egg", "BaseSkin", "Weapon" }, { Frost = "tbFgA", BlackIce = "tbFgF", Aurora = "tbFgU" };
    local function _u(Zu, Pu) for Fu, Fu in ipairs(Zu or { }) do
      if Fu == Pu then
      return true;
      elseif tostring(Fu):gsub(" %(%d+%)$", "") == Pu then
      return true;
    end;
  end;
end;
  local function Zu(Pu) local Fu, bu, ru = { }, ipairs, ju[Pu];
    for ju, Im in bu(ru) do
    local bu = D[25];
      if _u(bu[Bu[Pu]], Im) then
      Fu[#Fu + 1] = Ou[ju];
    end;
  end;
  return Fu;
end;
local ju, Ou, Bu = 0, 0, 0;
  local function _u(Pu, Fu) local bu = D[67];
  local ru = bu();
    if ru then
      if not(Fu) then
      return false;
    end;
    else
    return false;
  end;
    if Pu == "Weapon" then
    bu = type(ru.Items) == "table" and ru.Items[Fu.Reward];
    return type(bu) == "table" and(tonumber(bu.Amount) or 0) > 0;
  end;
    if Pu == "BaseSkin" then
    return type(ru.OwnedBaseSkins) == "table" and ru.OwnedBaseSkins[Fu.Reward] == true;
  end;
  return false;
end;
  local function Pu() local Fu = D[25];
    if Fu.tbForge then
      if xu then
        if os.clock() < ju then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  local xu, bu = L().Fragments or { }, { "Aurora", "BlackIce", "Frost" };
    for ru, Im in ipairs(bu) do
    ru, Fu = pcall(Ru.ForgeItems, Im);
      for Ru, bu in ipairs(ru and Zu(Im) or { }) do
      Ru = Fu[bu];
        if Ru then
          if(tonumber(xu[Im]) or 0) >=(tonumber(Ru.Price) or 1 / 0) then
            if not(_u(bu, Ru)) then
            return bu, Im, Ru;
          end;
        end;
      end;
    end;
  end;
end;
local xu, Ru = { Arctic = "Frost", Frostbite = "BlackIce", Aurora = "Aurora" }, { Frost = "Arctic", BlackIce = "Frostbite", Aurora = "Aurora" };
    local function _u() local Zu, Fu = pcall(function() return require(X.Shared.Flags.TundraBossFlags).SnowflakeExchangeCosts:Get();
  end);
  local bu, ru, Im, Lm, um, um, jm = { }, tonumber(L().Snowflakes) or 0, { }, ipairs, D[25], type(D[25].tbSnowM) == "table";
    if um then
    local Dm = D[25];
    jm = Dm.tbSnowM;
    else
    jm = um;
  end;
    for Dm, Dm in Lm(jm or { }) do
      if xu[Dm] then
      bu[#bu + 1] = xu[Dm];
    end;
  end;
  um = false;
    for xu, Lm in ipairs(bu) do
    xu = Zu and type(Fu) == "table" and tonumber(Fu[Lm]);
      if xu then
        if xu > 0 then
          if math.floor(ru / #bu / xu) > 0 then
          Im[Lm] = math.floor(ru / #bu / xu);
          um = true;
          else
        end;
        else
      end;
      else
    end;
  end;
  return um and Im or nil;
end;
  local function xu() local Zu = D[25];
  local Fu = Zu.tbSnow and os.clock() >= Ou and(tonumber(L().Snowflakes) or 0) >= 500 and _u() ~= nil;
  return Fu;
end;
  local function Zu(Fu) if Du() then
  return true;
end;
fu("Going through the Frozen Frontier arch");
local bu, bu = D[28], x.ArchPrompt + D[28](0, 2, 0);
  if not(hu(bu, Fu)) then
  return;
end;
local ru, Im = os.clock() + 20, 0;
  while Fu() and not Du() and os.clock() < ru do
  local ru = D[15];
  local Lm = ru();
  ru = nil;
    if Lm then
    local um = D[28];
    ru = um(Lm.Position.X - bu.X, 0, Lm.Position.Z - bu.Z).Magnitude;
    else
    ru = Lm;
  end;
    if ru and ru > 300 then
      if not(hu(bu, Fu)) then
      return;
    end;
    elseif ru then
      if ru > 3 then
      local ru = D[33];
      Lm.AssemblyLinearVelocity = ru;
      local ru, um = D[26], D[27];
      ru(um(bu));
    end;
  end;
    if os.clock() >= Im then
    Im = os.clock() + 0.1;
    lu("Travel", "In");
    else
  end;
  Lm = D[23];
  Lm();
end;
  if not(Du()) then
  fu("The arch did not take us, trying again");
  return false;
end;
return Ku(0.5, Fu) ~= false and Du();
end;
  local function Fu() if Pu() then
  return "forge";
end;
  if xu() then
  return "snow";
end;
end;
  local function xu(bu, ru, Im, ...) local Lm, um, jm, Dm = table.pack(...), 0, 0;
  local mm, zm = os.clock() + 30, 0;
    while true do
    local gm = bu() and zm < Im and not Dm;
      if not(gm and os.clock() < mm) then
      break;
    end;
      while true do
      gm = zm < Im and zm - um < 150 and not Dm;
        if not gm then
        break;
      end;
      zm += 1;
        task.spawn(function() local Xm = D[9];
        local Jm, Jm = Xm(ru, table.unpack(Lm, 1, Lm.n));
          if type(Jm) == "table" and Jm.Ok then
          jm += 1;
          else
          Dm = type(Jm) == "table" and Jm.Reason or "no answer";
        end;
        um += 1;
      end);
    end;
    gm = D[23];
    gm();
  end;
  bu = os.clock() + 5;
    while true do
    mm = um < zm;
      if not(mm and os.clock() < bu) then
      break;
    end;
    Im = D[23];
    Im();
  end;
  bu, mm = jm, Dm;
  return bu, mm;
end;
  local function bu(ru, Im) if ru == "forge" then
  local ru, Lm, um = Pu();
  local Pu =(ru == "Weapon" or ru == "BaseSkin") and 1 or math.clamp(math.floor((tonumber((L().Fragments or { })[Lm]) or 0) /(tonumber(um.Price) or 1 / 0)), 1, 40);
  fu(("Forging %d %s"):format(Pu, tostring(um.Name)));
  local jm, jm = D[28], x.ForgeSpot + D[28](0, 3, 0);
    if mu(jm, Im) then
      if not(Ku(0.2, Im)) then
      return false;
    end;
    else
    return false;
  end;
  jm, um = xu(Im, "RF/TundraBoss/Forge", Pu, ru, Lm);
    if jm == 0 then
    ju = os.clock() + 60;
    fu("Forge: " .. tostring(um));
    Ku(1, Im);
  end;
  else
  local ju, ju = D[28], x.MammothSpot.Position + D[28](0, 3, 0);
    if mu(ju, Im) then
      if not(Ku(0.2, Im)) then
      return false;
    end;
    else
    return false;
  end;
  ju = _u() or { };
    while next(ju) and(Im()) do
      for _u, Pu in next, ju, nil do
      K.beat, R.beat = os.clock(), os.clock();
      local ru = math.min(Pu, 1000);
      fu(("Trading snowflakes for %d %s Fragments"):format(ru, Ru[_u]));
      local Ru, Lm = xu(Im, "RF/TundraBoss/Exchange", ru, _u);
        if Ru == 0 then
        Ou = os.clock() + 120;
        fu("Snowflake exchange: " .. tostring(Lm));
        return true;
      end;
        if Lm then
        return true;
      end;
      ju[_u] = Pu > ru and Pu - ru or nil;
    end;
  end;
end;
return true;
end;
  R.on = function() local ju = D[25];
  local xu, Ru = ju.tbForge;
    if xu then
    Ru = xu;
    else
    ju = D[25];
    Ru = ju.tbSnow;
  end;
  return Ru;
end;
  R.ready = function() local ju, xu = x ~= nil and(Du() or L().Thawed == true and workspace:GetAttribute("TundraFrontierOpen") == true and tostring(workspace:GetAttribute("LiveEventFlag_TundraBiomeOpen")) == "true") and Fu() ~= nil;
    if ju then
    local Ru = D[20];
    xu = Ru.rank.TundraForge or 16;
    else
    xu = ju;
  end;
  return xu;
end;
  R.want = function() return Fu() and true or nil;
end;
  R.run = function(ju, ju) if not(Zu(ju)) then
  return;
end;
  for xu = 1, 20, 1 do
  xu = ju() and Fu();
    if xu then
      if not(bu(xu, ju)) then
      break;
    end;
    else
    break;
  end;
end;
return true;
end;
  local function ju() local xu = os.clock() >= Bu and not L().CaveOpen and Z("Drill") ~= nil;
  return xu;
end;
local Z, xu = pcall(require, X.Data.Battlepasses);
local Ru = Lu({ name = "DragonPass", gap = 20, info = true });
  Ru.on = function() local Ou = D[25];
  return Ou.tbPass and Z;
end;
  Ru.fn = function() local Z = D[67];
  local Ru = Z();
  local Ou, _u, Pu = Ru and type(Ru.Battlepasses) == "table" and Ru.Battlepasses.TundraDragons, pcall(xu.Get, "TundraDragons");
    if type(Ou) ~= "table" then
    return;
    elseif _u then
    else
    return;
  end;
  Z, _u, Ru = D[1], pcall(xu.PlayerOwnsPaid, Pu, D[1]);
  local Z, _u = pcall(xu.Claimable, Pu, Ou, Ru == true);
  Ru, Ou = ipairs, Z and _u or { };
    for Z, xu in Ru(Ou) do
    Z = D[9];
    Z("RF/Battlepass/AskClaim", Pu.Id, xu.Level, xu.Track);
  end;
end;
  K.maxRun = function() return cu() and 600 or 180;
end;
B.maxRun = 120;
R.maxRun = 120;
N.maxRun = 180;
o.maxRun = 180;
  K.run = function(N, o) if N == "meteor" then
  local R = U();
    if not(R) then
    return;
  end;
  fu("Smashing the Fire Gem meteor");
  local Z, Z = D[28], R.Position + D[28](0, 6, 7);
    if not(hu(Z, o)) then
    return;
  end;
  wu(R, o, nil, 30);
  Ku(0.5, o);
  return tu(o) or true;
end;
  if N == "place" then
  tu(o);
  return true;
end;
  if not(Zu(o)) then
  return;
end;
qu = nil;
  while o() and(Du()) do
  K.beat = os.clock();
  K.rank = vu();
  K.erank = K.rank;
  N = D[20];
    if N.better(K) then
    fu("A higher task is waiting");
    break;
  end;
  local N = Cu();
    if N then
      if N ~= "tundra" then
        if not(yu()) then
        local R = D[25];
          if table.find(R.rotSet or { }, "Tundra Frost Hearts") then
          fu("Priority Rotation: next task");
          break;
        end;
      end;
    end;
  end;
    if ku() then
      if not(yu()) then
      fu("Tundra Boss fight over");
      break;
    end;
  end;
  local R, Z = L(), Vu();
    if cu() then
    Gu = math.min(Gu, os.clock() - 1.5);
  end;
  N = D[15];
  local Du = N();
    if cu() and iu() and Du and not x.InArena(Du.Position) then
    fu("Back to the Tundra Boss");
    mu(x.GroundEntry() + D[28](0, 3, 0), o);
    Ku(0.5, o);
    elseif cu() and iu() then
    N = zu("TundraDragonSwing");
    fu("Fighting the Tundra Boss | " .. tostring(workspace:GetAttribute("TundraFightVariant") or ""));
    local Vu, hu = type(Z.Fight) == "table" and Z.Fight or { };
      if tostring(Vu.Phase or "") == "Icefall" then
        for yu, yu in ipairs(type(Vu.WeakPoints) == "table" and Vu.WeakPoints or { }) do
          if type(yu) == "table" and not yu.Broken then
          hu = { Shard = yu.Id };
          break;
        end;
      end;
      else
    end;
    local yu = false;
    local ku;
      for Cu, vu in ipairs(type(Vu.Towers) == "table" and Vu.Towers or { }) do
        if type(vu) == "table" then
          if vu.Alive then
          Cu = true;
            if hu then
            else
              if(tonumber(vu.RisingAt) or 0) + 2.6 <= V() then
              local tu, xu = vu.Id, typeof(vu.Top) == "Vector3" and vu.Top or typeof(vu.At) == "Vector3" and vu.At;
              hu, ku = tu, xu or nil;
              else
            end;
          end;
          yu = Cu;
          else
        end;
        else
      end;
    end;
    local Cu, Cu = D[1], tonumber(D[1]:GetAttribute("TundraSpears")) or 0;
      if Cu > 0 then
      Hu();
    end;
    local vu = workspace:FindFirstChild("TundraBossClient");
    local tu, Hu;
    local xu = false;
      local function Ru(Ou) local _u, Zu = Du and(Ou - Du.Position).Magnitude, D[28];
        if Wu(Zu(Ou.X, 0, Ou.Z)) then
        xu = true;
        elseif _u then
          if Hu then
            if _u < Hu then
            tu, Hu = Ou, _u;
          end;
          else
          tu, Hu = Ou, _u;
        end;
      end;
    end;
    local Wu = next;
      for Hu, Ou in Wu, gu, nil do
        if V() > Ou.exp then
        gu[Hu] = nil;
        else
        Ru(Ou.at + D[28](0, 4.5, 0));
      end;
    end;
      if not(next(gu)) then
        for gu, gu in ipairs(vu and vu:GetChildren() or { }) do
          if gu.Name == "Spear" then
            if gu:IsA("Model") then
              if gu:GetScale() < 1.1 then
                if not(gu:FindFirstChildWhichIsA("Trail", true)) then
                Ru(gu:GetPivot().Position);
              end;
            end;
          end;
        end;
      end;
    end;
      if Cu >= 6 then
      su = Cu > 0;
      elseif not tu then
      su = Cu > 0;
      elseif Cu == 0 then
      su = false;
    end;
      if Cu ~= Eu then
      Ru = nil;
      Ru, Eu = os.clock(), Cu;
      ou = Ru;
    end;
    vu = su and Cu > 0 and os.clock() - ou;
      if vu then
        if vu > 4 then
        Ru, Wu = nil;
        hu, ku = Ru, Wu;
        else
      end;
      else
    end;
    vu = N ~= nil and(N.Position.Y - x.Perch.Y >= 40 or(tonumber(N:GetAttribute("Health")) or 1) <= 0);
    Wu = N ~= nil and not vu and(tonumber(Vu.Shield) or 0) <= 0 and not yu and os.clock() > au and os.clock() > Uu;
      if Wu then
      Qu = Qu or os.clock();
        if os.clock() - Qu > 3 then
          if Tu < Qu then
          Uu, Qu, Wu = os.clock() + 8, nil, false;
          else
        end;
        else
      end;
      else
      Qu = nil;
    end;
    Vu, vu = nil;
      if Wu then
      Ru = D[25];
        if Ru.tbMix then
          if Cu > 0 then
            if os.clock() > nu then
            nu = os.clock() + Mu();
            E(hu or "Dragon");
          end;
        end;
      end;
      local gu = D[25];
        if gu.tbMix then
          if Cu >= 6 then
          Au = false;
          elseif not tu then
          Au = false;
          elseif Cu == 0 then
          Au = true;
        end;
        else
        Au = false;
      end;
        if Au then
        gu = D[28];
        Vu, Qu = tu - gu(0, 1.5, 0), nil;
        vu = true;
        else
        local gu;
        gu, Vu = D[28], N.Position + D[28](0, N.Size.Y / 2 + 3, 0);
      end;
      else
        if su then
          if os.clock() > nu then
          nu = os.clock() + Mu();
          E(hu or "Dragon");
        end;
        local E, gu, au = Du and Du.Position or N and N.Position, ku or N and N.Position, ku and 120 or 200;
          if E then
            if gu then
            local Tu = D[28];
              if Tu(E.X - gu.X, 0, E.Z - gu.Z).Magnitude > au then
              local Tu = D[28];
              local hu = Tu(E.X - gu.X, 0, E.Z - gu.Z);
              local yu, ku = hu.Magnitude > 0.1 and hu.Unit;
                if yu then
                ku = yu;
                else
                Tu = D[28];
                ku =(Tu(1, 0, 0));
              end;
              E = gu + ku *(au - 20);
              else
            end;
            else
          end;
          else
        end;
          if E then
          au = D[28];
          Vu = au(E.X, Yu(), E.Z);
          else
        end;
        else
          if tu then
          local E = D[28];
          Vu, vu = tu - E(0, 1.5, 0), true;
          else
            if xu and Du then
            local E = D[28];
            Vu = E(Du.Position.X, Yu(), Du.Position.Z);
            else
              if N then
              local E;
              E, Vu = D[28], N.Position + D[28](0, N.Size.Y / 2 + 3, 0);
              else
            end;
          end;
        end;
      end;
    end;
      if N then
      pu();
    end;
      if Vu then
        if Du then
        Wu = nil;
          if N then
          Ru = D[28];
          Wu = Ru(N.Position.X, Vu.Y, N.Position.Z);
          else
          Wu = N;
        end;
        Cu = nil;
          if Wu then
          Cu = Wu;
          else
          local N = D[28];
          Cu = Vu + N(0, 0, - 1);
        end;
          if(Cu - Vu).Magnitude < 0.1 then
          local N = D[28];
          Cu = Vu + N(0, 0, - 1);
          else
        end;
        local N =(Vu - Du.Position).Magnitude;
        local E = vu and N <= 400 or(if vu then
        not vu
        else
        N <= 60);
          if E then
          local N, E = D[26], D[27];
          N(E(Vu, Cu));
          else
          mu(Vu, o);
        end;
      end;
    end;
    Cu = D[23];
    Cu();
    else
    local N = D[25];
      if N.tb and type(Z.Altar) == "table" and Z.Altar.Phase == "Open" and(R.FrostHearts or 0) > 0 and(R.FrostHearts or 0) >= 6 -(tonumber(Z.Altar.Count) or 0) then
      fu("Summoning the Tundra Boss (6 Frost Hearts)");
      local N = type(Z.Altar.Sockets) == "table" and Z.Altar.Sockets or { };
        for E = 1, 6, 1 do
          if not(N[E]) then
            if not(N[tostring(E)]) then
            local N = L().FrostHearts;
              if N then
                if N > 0 then
                local N, N, Z = D[28], x.AltarSockets[E] + D[28](0, 3, 0), D[15];
                local Du = Z();
                  if Du then
                    if(Du.Position - N).Magnitude < 150 then
                    local Du, gu, au = D[26], D[27], D[28];
                    Du(gu(N, N + au(0, 0, - 1)));
                    Z = D[23];
                    Z();
                    elseif not(mu(N, o, true)) then
                    return;
                  end;
                  elseif not(mu(N, o, true)) then
                  return;
                end;
                Su("FrostHeart");
                Ku(0.3, o);
                lu("Socket", E);
                Ku(0.6, o);
              end;
            end;
          end;
        end;
      end;
      Gu = - 9;
      Ku(2, o);
      elseif Fu() then
      bu(Fu(), o);
      elseif ju() then
      fu("Drilling open the Ice Cave");
      local N, E = x.CaveDoor.Position + x.CaveDoor.LookVector * 20, D[28];
        if not(mu(E(N.X, x.CaveDoor.Position.Y, N.Z), o)) then
        return;
      end;
      Su("Drill");
      Ku(0.5, o);
      lu("Drill");
      N = os.clock() + 6;
        while o() and not L().CaveOpen and os.clock() < N do
        E = D[23];
        E();
      end;
        if not(L().CaveOpen) then
        Bu = os.clock() + 120;
        fu("The Ice Cave did not open");
      end;
      else
      local N = zu("TundraFrostboundSwing");
      fu(("Farming the Frontier | %d hearts, %d Frost"):format(R.FrostHearts or 0, type(R.Fragments) == "table" and R.Fragments.Frost or 0));
        if N then
        qu = nil;
        else
        qu = qu or os.clock();
          if os.clock() - qu > 8 then
          local E;
          E, qu = os.clock() + 30, nil;
          Nu = E;
          fu("No Frostbound to hit, next task");
          break;
        end;
      end;
        if N then
        local E = D[15];
        local R = E();
          if R then
            if(N.Position - R.Position).Magnitude > 20 then
            mu(N.Position + D[28](0, N.Size.Y / 2 + 3, 0), o);
          end;
        end;
        R = tonumber(N:GetAttribute("Health"));
          wu(N, o, function() return cu() and iu();
        end, 6);
          if o() then
            if R then
              if N.Parent then
                if not(cu() and iu()) then
                  if(tonumber(N:GetAttribute("Health")) or 0) >= R then
                  l[N] = os.clock() + 60;
                end;
              end;
            end;
          end;
        end;
      end;
      N = D[23];
      N();
    end;
  end;
end;
return true;
end;
  B.on = function() local l = D[25];
    if l.tbThaw then
    local N = D[25];
      if N.tb then
      return false;
      else
      local N = D[25];
        if N.tbFarm then
        return false;
      end;
    end;
    else
    return false;
  end;
    if x then
      if not(tostring(workspace:GetAttribute("LiveEventFlag_TundraBiomeOpen")) == "true") then
      fu("Tundra is not open");
      return false;
    end;
    else
    fu("Tundra is not open");
    return false;
  end;
  l = L();
    if l.Thawed then
    fu("Thawed, the Frozen Frontier is open for you");
    return false;
  end;
    if(l.GemsHeld or 0) <= 0 then
      if not(U()) then
      fu(("Waiting for a Fire Gem meteor | %d/3 podiums"):format(b(l)));
      return false;
    end;
  end;
  return H() > 0;
end;
  B.want = function() local l = L();
    if l.Thawed then
    return;
  end;
  local L = l.GemsHeld;
    if L then
      if L > 0 then
      return "place";
    end;
  end;
    if U() then
    return "meteor";
  end;
end;
  B.run = function(L, l) return K.run(L, l);
end;
end);
  S("47_farmhud#1", function() local L = Enum;
  local l, l = j.N, Color3.fromRGB;
  local K = UDim2.new;
  local N = UDim2.fromScale;
  local E = UDim2.fromOffset;
  local o = Vector2.new;
  local U = UDim.new;
  local H = z("UserInputService");
  local x = z("Stats");
  local R = os.clock;
  local B, Z, b = math.floor, tostring, tonumber;
  local ju = Color3.new(1, 1, 1);
  local Du = Color3.new(0, 0, 0);
  local mu = u[2]("logo");
  local zu = gethui and gethui() or z("CoreGui");
  local gu = L.AutomaticSize.X;
  local Su = L.AutomaticSize.XY;
  local au = L.TextXAlignment.Left;
  local Tu = L.TextXAlignment.Center;
  local fu = L.TextXAlignment.Right;
  local pu = L.TextTruncate.None;
  local Wu = L.ApplyStrokeMode.Border;
  local lu = L.ScaleType.Fit;
  local Gu = L.SortOrder.LayoutOrder;
  local Vu = L.FillDirection.Horizontal;
  local Ku = l(120, 255, 90);
  local hu = l(255, 214, 84);
  local wu = l(255, 96, 96);
  local yu = l(232, 232, 246);
  local iu, ku, Cu = l(18, 18, 26), "rbxassetid://78137530993637", "rbxassetid://72512465543867";
  local vu = "   <font color=\"#" .. Ku:ToHex() .. "\">";
  local Nu = Font.new("rbxassetid://12187365977", L.FontWeight.Bold);
    local function qu(tu, Yu, cu, nu) return W("UIGradient", { Parent = tu, Color = ColorSequence.new(Yu, cu), Rotation = nu or 90 });
  end;
    local function tu(Yu) return type(Yu) == "table";
  end;
    local function Yu(cu) return tu(cu) and cu or { };
  end;
  local cu, nu = { "", "K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc" }, { };
    for su, Eu in ipairs(cu) do
    nu[Eu:lower()] = 10 ^((su - 1) * 3);
  end;
    local function su(Eu) Eu = math.abs(b(Eu) or 0);
    local ou = 1;
      while Eu >= 1000 and ou < #cu do
      Eu, ou = Eu / 1000, ou + 1;
    end;
    return ou == 1 and Z(B(Eu + 0.5)) or(Eu >= 100 and "%.0f%s" or Eu >= 10 and "%.1f%s" or "%.2f%s"):format(Eu, cu[ou]);
  end;
    local function cu(Eu) return "$" .. su(Eu) .. "/s";
  end;
    local function Eu(ou) if type(ou) ~= "string" then
    return;
  end;
  local Qu, Uu = ou:gsub("<[^>]->", ""):gsub("[^%w%./]", ""):match("^([%d%.]+)(%a*)");
  Qu = b(Qu);
  ou = Qu and nu[Uu:lower()];
  return ou and Qu * ou;
end;
  local function nu(ou) ou = math.max(0, B(ou));
  return("%02d:%02d:%02d"):format(ou // 3600, ou % 3600 // 60, ou % 60);
end;
  local function ou() local Qu = D[1];
  local Uu = Qu:FindFirstChild("PlayerGui");
  return Uu and(Uu:FindFirstChild("HUD"));
end;
local Qu, Uu = { }, { };
  local function Au(Hu) local xu = Qu[Hu];
    if xu then
      if xu.Parent then
        if xu.Text ~= "" then
        return xu.Text;
      end;
    end;
  end;
  Qu[Hu] = nil;
    if R() <(Uu[Hu] or 0) then
    return;
  end;
  Uu[Hu] = R() + 2;
  xu = ou();
    for Ru, Mu in ipairs(xu and { "GameHUD", "TradmilHud" } or { }) do
    Ru = xu:FindFirstChild(Mu);
    Mu = Ru and(Ru:FindFirstChild(Hu, true));
    Ru = Mu and(Mu:FindFirstChild("Value"));
      if Ru then
        if Ru:IsA("TextLabel") then
          if Ru.Text ~= "" then
          Qu[Hu] = Ru;
          Uu[Hu] = nil;
          return Ru.Text;
        end;
      end;
    end;
  end;
end;
  local function Qu(Uu) local Hu = D[1];
  local xu = Hu:FindFirstChild("leaderstats");
  Hu = xu and(xu:FindFirstChild(Uu));
  return Hu and(b(Hu.Value) or Eu(Hu.Value));
end;
  local function Uu(Hu) local xu = Hu and Hu.Rarity;
    if not(tu(xu)) then
    return "", 0;
  end;
  return Z(xu.DisplayName or xu._id or ""), b(xu.Rank or xu.RarityNumber) or 0, xu;
end;
  local function Hu(xu, Ru, Mu) local Ou, Bu = t(xu, Ru,(q({ Mutations = Mu }))), v(xu);
  return Ou > 0 and Ou or Bu and b(Bu.EarningRate) or 0;
end;
local q, xu, Ru = M:State("Farm HUD Stolen Eggs", { }), { }, 0;
local Mu = - 1;
local Ou = R();
local Bu, _u, Zu, Pu, Fu, bu = Qu("Speed"), 0;
  local function ru(Im) if not(tu(Im)) then
  return;
end;
table.clear(xu);
local Lm;
Lm, bu = b(Im.Count) or 0, true;
Ru = Lm;
  if tu(Im.History) then
    for Lm, Lm in ipairs(Im.History) do
      if tu(Lm) then
        if #xu < 20 then
        table.insert(xu, Lm);
      end;
    end;
  end;
end;
  if tu(Im.Best) then
  local Lm, um, jm = Im.Best, Im.Best;
  jm, Fu = b(um.Rank) or - 1, Lm;
  Mu = jm;
end;
end;
ru(q:Get());
  table.insert(q.ls, function(Im) if tu(Im) then
    if Im.History ~= xu then
    ru(Im);
  end;
end;
end);
local ru = D[34];
local Im, Lm = ru.Egg, D[39];
ru = Lm:FindFirstChild("RE/EggWorld/FieldEggRedeemVerdict");
  if Im then
    if Im.CarryChanged then
      pcall(d, Im.CarryChanged, function(Im) if tu(Im) then
        if Im.IsCarrying ~= true then
        return;
        elseif type(Im.Uid) ~= "string" then
        return;
      end;
      else
      return;
    end;
    local Lm = Im.Uid;
      task.spawn(function() local um = D[18];
      local jm = um();
      um = jm[Lm];
        if tu(um) then
        else
        um = nil;
          for Dm, Dm in next, jm, nil do
            if tu(Dm) then
              if Dm.Uid == Lm then
              um = Dm;
              break;
            end;
          end;
        end;
      end;
      Pu = { Cat = Z(Im.AssetCategory or um and um.AssetCategory or ""), Scale = b(um and um.AssetScale or Im.AssetScale), Mut = um and tu(um.Mutations) and um.Mutations or Yu(Im.Mutations) };
    end);
  end);
end;
end;
  if ru then
    d(ru.OnClientEvent, function(ru) _u += 1;
    Ru += 1;
      if tu(ru) then
      local Im, Lm, um, jm = Z(ru.AssetCategory or ""), Z(ru.DisplayName or ru.AssetCategory or "Egg"), Uu(v(ru.AssetCategory));
      um = um ~= "" and um or Z(ru.Rarity or "");
        if jm >= Mu then
        local ru;
        ru, Mu = { Name = Lm, Rarity = um, Category = Im, Rank = jm }, jm;
        Fu = ru;
      end;
      local Mu, ru, Dm = Pu;
      Pu = nil;
        if Mu then
          if Mu.Cat == Im then
            if Mu.Scale then
            local Pu, mm = Mu.Scale, Hu(Im, Mu.Scale, Mu.Mut);
            ru, Dm = Pu, mm;
            else
          end;
          else
        end;
        else
      end;
      Mu, jm = table.insert, { Name = Lm, Category = Im, Rarity = um, Scale = ru, Value = Dm };
      jm.At = os.time();
      Mu(xu, 1, jm);
        while #xu > 20 do
        table.remove(xu);
      end;
    end;
    bu = true;
    q:Set({ Count = Ru, Best = Fu, History = xu });
  end);
end;
  local function q(Mu) return Mu / math.max((R() - Ou) / 3600, 0.016666666666666666);
end;
  local function Mu(Pu) return Pu > 0 and "+" .. su(q(Pu)) .. "/h" or "";
end;
  local function Pu(ru, Im) local Lm = Im.Placement;
    if not(tu(Lm)) then
    return;
  end;
    if Lm.ReadyAt ~= nil then
    return "Ready";
  end;
  local um, jm;
      task.spawn(function() um, jm = pcall(function() local Dm = D[34];
      local mm, zm = Dm.Rec, D[34];
      Dm = zm.Egg;
      local gm, Xm = Dm and Dm.ReadOwnedEgg;
        if gm then
        zm = nil;
        zm, Xm = D[1], Dm.ReadOwnedEgg(D[1].UserId, ru);
        else
        Xm = gm;
      end;
      local ru, Dm, zm, gm = tu(Xm) and Xm.Placement and Xm or Im, tu(Xm) and b(Xm.GrowthSpeedMultiplier) or 1, V(), D[1];
      return mm.WallSecondsRemaining(ru, zm, Dm, mm.CurrentNightCredit(ru, zm, Dm, gm));
    end);
  end);
    if not um or type(jm) ~= "number" then
    return;
  end;
  Lm = jm <= 0 and "Ready" or h(jm);
  return Lm;
end;
    local function h(ru) local Im, Lm = pcall(function() local um = D[34];
    return um.Rec.EggIcon(ru);
  end);
    if Im then
      if type(Lm) == "string" then
        if Lm ~= "" then
        return Lm;
      end;
    end;
  end;
  Im = v(ru.AssetCategory);
  return Im and tu(Im.Egg) and Im.Egg.Icon or Im and Im.Icon or "";
end;
local ru, Im, Lm, um, jm = false, { At = 0,["Top Pets"] = { },["Top Eggs"] = { } }, { }, { }, 0;
  local function Dm(mm, zm, gm, Xm, Jm, Sm) local am = gm.Mutations;
  local Tm, em = tu(am) and #am or 0, mm[zm];
    if em then
      if em.Rec == gm then
        if em.Cat == Xm then
          if em.Scale == Jm then
            if em.Mut == am then
              if em.N == Tm then
              return em;
            end;
          end;
        end;
      end;
    end;
  end;
  local fm = v(Xm);
  local dm, dm = Uu(fm);
  em = { Uid = zm, Rec = gm, En = fm, Rank = dm, Cat = Xm, Scale = Jm, Mut = am, N = Tm, Size = b(Jm) or Sm, Rate = Hu(Xm, Jm, am) };
  mm[zm] = em;
  return em;
end;
  local function Hu(mm, zm) return mm.Rate > zm.Rate or mm.Rate == zm.Rate and mm.Uid < zm.Uid;
end;
  local function mm(zm, gm) return zm.Rank > gm.Rank or zm.Rank == gm.Rank and(zm.Size > gm.Size or zm.Size == gm.Size and zm.Uid < gm.Uid);
end;
  local function zm(gm, Xm, Jm) local Sm = #gm;
    if Sm >= 6 then
      if not(Jm(Xm, gm[Sm])) then
      return;
    end;
  end;
  local am = Sm + 1;
    while am > 1 and Jm(Xm, gm[am - 1]) do
    am -= 1;
  end;
  table.insert(gm, am, Xm);
    if #gm > 6 then
    gm[#gm] = nil;
  end;
end;
  local function gm() if R() - Im.At < 3 then
  return Im;
end;
Im.At = R();
local Xm = D[67];
local Jm = Xm();
  if not Jm then
  return Im;
end;
  if R() >= jm then
  jm = R() + 300;
  table.clear(Lm);
  table.clear(um);
end;
local jm, Sm, am, Tm, em = { }, { }, next, Yu(Jm.EquippedAssets);
Xm = 0;
  for fm in am, Tm, em do
  Xm += 1;
end;
em, Tm, am = next, Yu(Jm.Inventory);
local fm = 0;
  for dm, pm in em, Tm, am do
    if tu(pm) then
    fm += 1;
    zm(jm, Dm(Lm, dm, pm, pm.Category, pm.Scale, 1), Hu);
    else
  end;
end;
em, Tm, am = next, Yu(Jm.EggInventory);
local Yu, Hu = 0, 0;
  for Lm, dm in em, Tm, am do
    if tu(dm) then
    Yu += 1;
    Hu = if dm.Placement then
    Hu + 1
    else
    Hu;
    zm(Sm, Dm(um, Lm, dm, dm.AssetCategory, dm.AssetScale, 0), mm);
    else
  end;
end;
Im.Pets = fm;
Im.Placed = Xm;
Im.Eggs = Yu;
Im.Grow = Hu;
Im["Top Pets"] = jm;
Im["Top Eggs"] = Sm;
Im.Tread = nil;
  pcall(function() local Yu = D[34];
  local Hu, Lm = Yu.Tread, b(Jm.TreadmillUpgradeLevel) or 0;
  Yu = Hu.GetByUpgradeLevel(Lm);
    if not(tu(Yu)) then
    return;
  end;
  local um, jm = pcall(Hu.GetByUpgradeLevel, Lm + 1);
    local function Hu(Lm) return(Z(Lm.DisplayName or Lm._id or "Treadmill"):gsub("%s*Treadmill$", ""));
  end;
  Im.Tread = { Name = Hu(Yu), Mult = b(Yu.SpeedMultiplier) or 1, Icon = Yu.Icon and Z(Yu.Icon), Note = um and tu(jm) and "next " .. Hu(jm) .. " $" .. su(b(jm.Price) or 0) or "max treadmill" };
end);
return Im;
end;
local Yu, Hu, Im = 0;
  local function Lm() if not(Hu and Hu.Parent and Im and Im.Parent) then
  Hu, Im = nil, nil;
    if R() >= Yu then
    Yu = R() + 2;
    local Yu = ou();
    Hu = Yu and Yu:FindFirstChild("ReadyNotification", true);
    Im = Hu and Hu:FindFirstChildWhichIsA("TextLabel", true);
  end;
end;
local Yu = Hu and Hu.Visible and Im and b(Im.Text) or 0;
return Yu;
end;
  local function Yu() local ou = D[20];
  local Hu, Im, um, jm = ou.doing or "Idle", D[4] and D[4].name, D[4];
    if um then
    ou = D[20];
    jm = ou.status;
    else
    jm = um;
  end;
  um = nil;
    if jm then
    ou = D[20];
    um = ou.status ~= "";
    else
    um = jm;
  end;
  jm = nil;
    if um then
    ou = D[20];
    jm = ou.status;
    else
    jm = um;
  end;
  local um, Dm, mm = jm or Hu, Im == "Steal";
    if Dm then
    mm = Dm;
    else
    jm = D[21];
    mm =(jm());
  end;
    if mm then
    jm = D[21];
    return um, jm() and "Stealing  |  carrying" or "Stealing", s.egg;
  end;
    if Im == "Place" then
    return um, "Placing Eggs", Cu;
  end;
    if Im == "Mutate" then
    return um, "Auto Mutate", "rbxassetid://103838374075457";
  end;
    if Im == "Combat" then
    return "Fighting a player", "Combat", "rbxassetid://135238935953633";
  end;
    if Im == "Fish" then
    return um, "Alien Fishing", "rbxassetid://96888243646490";
  end;
    if Im == "Relic" then
    return um, "Socketing Relics", "rbxassetid://80751573593122";
  end;
  ou = D[20];
    if ou.invisBusy then
    return "Turning invisible", "Invisibility", s.night;
  end;
  jm, mm = Im == "Treadmill";
    if jm then
    mm = jm;
    else
    Dm = nil;
    Dm, mm = D[20], R() -(D[20].treadAt or 0) < 3;
  end;
    if mm then
    jm = Qu("Speed");
    Dm = jm and Bu and jm - Bu or 0;
    return "Running on the treadmill", Dm > 0 and "Treadmill  |  +" .. su(q(Dm)) .. " speed/h" or "Treadmill", ku;
  end;
    if Im then
    return um, Hu, s.egg;
  end;
  return "Nothing running", "Idle", s.egg;
end;
  local function q(ou, Hu, Im, um, jm, Dm, mm, zm, Xm, Jm) return { Id = ou, Icon = Hu, A = l(Im, um, jm), B = l(Dm, mm, zm), Read = Xm, Wide = Jm };
end;
  local function ou(Hu, Im, um, jm, Dm, mm, zm, Xm, ...) return { Id = Hu, Col = Im, A = l(um, jm, Dm), B = l(mm, zm, Xm), Items = { ... } };
end;
local Hu = { };
  local Im, um, jm, Dm, mm = ou("Economy", "Left", 60, 255, 0, 136, 255, 0, q("Money", s.money, 150, 255, 110, 26, 220, 0, function() local zm = Au("Money");
  local Xm = Eu(zm);
    if Xm then
    Zu = Zu or Xm;
  end;
  local Eu, Jm = zm or "-", Xm and Zu and Xm - Zu or 0;
  return Eu, Mu(Jm);
  end), q("Income", "rbxassetid://70598530577515", 255, 240, 140, 255, 196, 0, function() local Eu = Qu("Money/s");
  return Eu and cu(Eu) or "-", Eu and "$" .. su(Eu * 3600) .. "/h" or "";
  end), q("Speed", ku, 120, 255, 240, 0, 220, 255, function() local Eu = Qu("Speed");
    if Eu then
    Bu = Bu or Eu;
  end;
  local Qu, Zu = Eu and su(Eu) or "-", Eu and Bu and Eu - Bu or 0;
  return Qu, Mu(Zu);
  end),(q("Treadmill", ku, 255, 255, 255, 170, 230, 255, function() local ku = gm().Tread;
    if not(ku) then
    return "-", "";
  end;
  local Eu = ku.Mult;
  return ku.Name .. "  x" ..(Eu < 100000 and Z(B(Eu + 0.5)) or su(Eu)), ku.Note, ku.Icon;
  end))), ou("Stealing", "Left", 255, 0, 4, 255, 83, 86, q("Eggs Stolen", s.egg, 255, 150, 150, 255, 40, 60, function() local ku, Eu = su(Ru), _u > 0 and "+" .. _u .. " this session" or "";
  return ku, Eu;
  end),(q("Best Steal", Cu, 225, 195, 255, 160, 100, 240, function() if not(Fu) then
  return "None yet", "";
end;
local ku, Cu, su = v(Fu.Category), Z(Fu.Name), Z(Fu.Rarity or "");
return Cu, su, ku and ku.Icon;
  end))), ou("World", "Right", 70, 110, 255, 140, 190, 255, q("Night Timer", s.night, 255, 255, 255, 200, 212, 255, function() return Au("NightTimer") or "-", "eggs reset";
  end),(q("Session Time", s.night, 255, 255, 255, 215, 215, 230, function() return nu(R() - Ou), #g:GetPlayers() .. " players";
  end))), ou("Status", "Center", 255, 204, 0, 255, 150, 30,(q("Activity", s.egg, 255, 240, 170, 255, 170, 60, Yu, true))), ou("Events", "Right", 255, 212, 82, 255, 150, 40, q("Shooting Star", "rbxassetid://118070800707365", 255, 250, 200, 255, 220, 90, function() local ku = D[20];
  local Cu = ku.SS;
  local Yu, su =(Cu.caught or 0) > 0 and Cu.caught .. " caught" or "", Cu.pay;
    if not(su) then
    return "None", Yu;
  end;
  ku = V();
  Cu = b(su.LandAt) or ku;
    if ku < Cu then
    return "Falling", nu(Cu - ku) .. " to land";
  end;
  su = D[4] and D[4].name == "Star" and "catching" or Yu;
  return "Landed", su;
  end),(q("Alien Fishing", "rbxassetid://96888243646490", 225, 205, 255, 150, 100, 255, function() local ku = D[20];
  local Cu = ku.Alien or { };
    if not(Cu.caught) then
    ku = D[25];
    return ku.fish and "Waiting" or "Off", "";
  end;
  ku = D[25];
  local Yu = ku.rot and Cu.cur and(({ fish = "Fishing", tundra = "Tundra", tread = "Treadmill" })[Cu.cur] or "") ..(Cu.left and " " .. nu(Cu.left) or "");
  return Z(Cu.caught) .. " fish", Yu or("Relics %d/7"):format(Cu.placed or 0);
end)));
  I:ly(Hu, 0, Im, um, jm, Dm, mm,(ou("Collection", "Right", 255, 116, 16, 255, 185, 87, q("Pets", s.pet, 255, 225, 170, 255, 150, 60, function() local ku = gm();
  return Z(ku.Pets or 0),(ku.Placed or 0) .. " placed";
  end),(q("Eggs", s.egg, 255, 200, 200, 255, 90, 100, function() local q = gm();
  local ku, Cu = Z(q.Eggs or 0), Lm();
  return ku,("%d ready  %d growing"):format(Cu, q.Grow or 0);
end)))));
local q = { };
I:ly(q, 0, ou("Top Pets", "Center", 255, 116, 16, 255, 185, 87),(ou("Top Eggs", "Center", 255, 0, 4, 255, 83, 86)));
q[2].Egg = true;
  local function ku(Cu) return M:State("Farm HUD " .. Cu .. " Position", { });
end;
local Cu = { };
  for Yu, Yu in ipairs(Hu) do
  ku(Yu.Id);
    for nu, nu in ipairs(Yu.Items) do
    Cu[#Cu + 1] = nu.Id;
  end;
end;
  for Yu, Yu in ipairs(q) do
  ku(Yu.Id);
  Cu[#Cu + 1] = Yu.Id;
end;
Cu[#Cu + 1] = "Steal History";
ku("Steal History");
local Yu, nu, su = A(Cu), false, true;
local Eu = H.TouchEnabled and not H.KeyboardEnabled and not H.MouseEnabled and 70 or 90;
local Qu, Au, Ru, Mu, Ou, Bu, _u, Zu, Fu, Im = Eu / 100, 4, { }, { }, { }, { }, { }, { };
  local function Lm(um, jm) Ru[#Ru + 1] = um:Connect(jm);
end;
  local function um(jm, Dm) if jm.On ~= Dm then
  jm.On = Dm;
  jm.F.Visible = Dm;
end;
end;
  local function jm(Dm, mm, zm) zm.Parent = mm;
  zm.BackgroundTransparency = 1;
  return W(Dm, zm);
end;
  local function Dm(mm, zm, Xm, Jm) Jm.Parent = mm;
  Jm.BackgroundColor3 = zm;
  Jm.BackgroundTransparency = Xm;
  Jm.BorderSizePixel = 0;
  return W("Frame", Jm);
end;
  local function mm(zm, Xm) W("UICorner", { Parent = zm, CornerRadius = U(0, Xm) });
end;
  local function zm(Xm, Jm, Sm, am, Tm) return W("UIStroke", { Parent = Xm, Color = Jm, Thickness = Sm, ApplyStrokeMode = am, Transparency = Tm });
end;
  local function Xm(Jm, Sm, am) jm("ImageLabel", Jm, { Image = "rbxassetid://90325592797235", ImageTransparency = Sm, ScaleType = L.ScaleType.Tile, TileSize = E(am, am), Size = N(1, 1) });
end;
  local function Jm(Sm, am) W("UIListLayout", { Parent = Sm, SortOrder = Gu, Padding = U(0, am) });
end;
  local function Sm(am, Tm, em) local fm = Tm and Tm.RarityGradient;
    if typeof(fm) == "Instance" then
      if fm:IsA("UIGradient") then
      local dm = fm:Clone();
      dm.Name, dm.Rotation, dm.Offset = T:GenerateGUID(false), em or dm.Rotation, Vector2.zero;
      dm.Parent = am;
      return dm;
    end;
  end;
  fm = Tm and typeof(Tm.Color) == "Color3" and Tm.Color or l(200, 200, 210);
  return qu(am, fm:Lerp(ju, 0.35), fm, em);
end;
    local function am(Tm, em) for fm, fm in ipairs(Tm.G) do
    fm:Destroy();
  end;
  Tm.G = { Sm(Tm.Stroke, em, 45), Sm(Tm.Rarity, em) };
    if Tm.Glow then
    Tm.G[3] = Sm(Tm.Glow, em);
  end;
end;
  local function Sm(Tm, em, fm, dm) local pm = jm("TextLabel", Tm, { TextColor3 = ju, TextSize = em, TextXAlignment = au, TextTruncate = L.TextTruncate.AtEnd, Text = "", FontFace = Nu });
    for au, Nu in next, fm, nil do
    pm[au] = Nu;
  end;
  W("UIStroke", { Parent = pm, Color = Du, Thickness = dm and 1.8 or 2.4, LineJoinMode = L.LineJoinMode.Round });
  return pm;
end;
  local function au() local Nu = workspace.CurrentCamera;
  local Tm = Nu and Nu.ViewportSize or o(1280, 720);
  return Tm.Y < 1 and o(1280, 720) or Tm;
end;
  local function Nu() local Tm = au();
  local em, fm = math.clamp(math.min(Tm.Y / 900, Tm.X / 1500), 0.6, 1.7), Qu;
  return em * fm;
end;
  local function Tm(em, fm) local dm = Fu.AbsoluteSize;
    if dm.X <= 0 then
    return;
    elseif dm.Y <= 0 then
    return;
  end;
  local pm, Wm, lm = em.AbsolutePosition - Fu.AbsolutePosition, em.AbsoluteSize, fm and B(14 * Nu()) or 0;
  local fm, Gm = pm.X < 0 and - pm.X or pm.X + Wm.X > dm.X and dm.X - Wm.X - pm.X or 0, pm.Y - lm < 0 and lm - pm.Y or pm.Y + Wm.Y > dm.Y and dm.Y - Wm.Y - pm.Y or 0;
    if fm ~= 0 or Gm ~= 0 then
    em.Position = em.Position + E(B(fm), B(Gm));
  end;
end;
  local function em(fm, dm) local pm, Wm, lm, Gm;
    local function Vm(Km, hm) local wm = pm and(Wm and Km == Wm or(if Wm then
    not Wm
    else
    Km.UserInputType == hm));
    return wm;
  end;
    Lm(jm("TextButton", fm, { Active = true, AutoButtonColor = false, Position = E(- 12, - 36), Size = K(1, 24, 1, 45), Text = "", ZIndex = 30 }).InputBegan, function(Km) if pm then
    return;
    elseif Km.UserInputState ~= L.UserInputState.Begin then
    return;
    else
    local hm = D[20];
      if not(hm.press(Km)) then
      return;
    end;
  end;
  local hm, wm, ym = Km.UserInputType == L.UserInputType.Touch and Km or nil, o(Km.Position.X, Km.Position.Y), fm.Position;
  pm, Wm, lm, Gm = true, hm, wm, ym;
end);
  Lm(H.InputChanged, function(Km) if Vm(Km, L.UserInputType.MouseMovement) then
  local hm = o(Km.Position.X, Km.Position.Y) - lm;
  fm.Position = K(Gm.X.Scale, Gm.X.Offset + hm.X, Gm.Y.Scale, Gm.Y.Offset + hm.Y);
  Tm(fm, true);
end;
end);
  Lm(H.InputEnded, function(H) if Vm(H, L.UserInputType.MouseButton1) then
  local H = fm.Position;
  pm, Wm = false, nil;
  ku(dm):Set({ XScale = H.X.Scale, XOffset = H.X.Offset, YScale = H.Y.Scale, YOffset = H.Y.Offset, Unit = Nu(), Top = 16 });
end;
end);
end;
  local function H(fm, dm) local pm, Wm = fm.Id, fm.Col;
  local lm = Dm(Fu, l(24, 24, 34), 0.22, { Active = true, AnchorPoint = o(Wm == "Left" and 1 or Wm == "Right" and 0 or 0.5, 0), AutomaticSize = Su, Size = E(0, 0) });
  mm(lm, 14);
  zm(lm, l(82, 82, 107), 1.6, Wu, 0.3);
  W("UIPadding", { Parent = lm, PaddingTop = U(0, 24), PaddingBottom = U(0, 9), PaddingLeft = U(0, 12), PaddingRight = U(0, 12) });
  Mu[#Mu + 1] = W("UIScale", { Parent = lm });
  local Gm = Dm(lm, ju, nil, { AutomaticSize = gu, Position = K(0, - 2, 0, - 36), Size = E(0, 24) });
  mm(Gm, 8);
  zm(Gm, Du, 2, Wu, 0.15);
  qu(Gm, fm.A, fm.B, - 90);
  Xm(Gm, 0.55, 28);
  W("UIPadding", { Parent = Gm, PaddingLeft = U(0, 10), PaddingRight = U(0, 10) });
  Sm(Gm, 15, { AutomaticSize = gu, Text = pm:upper(), Size = E(0, 24), TextTruncate = pu });
  fm = { Id = pm, F = lm, Col = Wm, Order = dm, Body = jm("Frame", lm, { AutomaticSize = Su, Size = E(0, 0) }) };
  Ou[#Ou + 1] = fm;
  em(lm, pm);
  return fm;
end;
local Su = { };
Su.Value = { l(170, 255, 140), l(40, 230, 90) };
Su.Size = { l(255, 244, 200), l(235, 190, 95) };
Su.Time = { l(255, 200, 170), l(255, 120, 80) };
  local function em(fm, dm, pm, Wm) local lm = Dm(fm, nil, 1, { AutomaticSize = gu, LayoutOrder = pm, Size = E(0, Wm + 5), Visible = false });
  pm = Sm(lm, Wm, { AutomaticSize = gu, Size = N(0, 1), TextXAlignment = Tu, TextTruncate = pu });
  qu(pm, Su[dm][1], Su[dm][2]);
  return { F = lm, Text = pm };
end;
  local function Su(fm, dm) dm = dm and Z(dm) or "";
    if fm.Last ~= dm then
    fm.Last, fm.Text.Text, fm.F.Visible = dm, dm, dm ~= "";
  end;
end;
  local function fm(dm, pm, Wm, lm) local Gm = jm("Frame", dm, { Position = K(0, lm and 4 or 52, 0, pm), Size = K(1, lm and - 8 or - 146, 0, Wm) });
  W("UIListLayout", { Parent = Gm, FillDirection = Vu, HorizontalAlignment = lm and L.HorizontalAlignment.Center or L.HorizontalAlignment.Left, VerticalAlignment = L.VerticalAlignment.Center, SortOrder = Gu, Padding = U(0, 5) });
  return Gm;
end;
  local function dm(pm, Wm, lm, Gm, Vm) local Km = fm(pm, Wm, lm, Vm);
  Vm = Sm(Km, 17, { AutomaticSize = gu, LayoutOrder = 1, Size = E(0, 21) });
  W("UISizeConstraint", { Parent = Vm, MaxSize = o(Gm, 21) });
  return Vm, em(Km, "Size", 2, 16);
end;
  local function pm(Wm, lm) local Gm = Dm(Wm, iu, 0.02, { LayoutOrder = lm, Size = E(180, 200), Visible = false });
  mm(Gm, 14);
  Wm, lm = zm(Gm, ju, 3, Wu), Dm(Gm, ju, 0.7, { Size = K(1, 0, 0, 136) });
  mm(lm, 14);
  Xm(lm, 0.82, 30);
  local Vm, Km = jm("ImageLabel", Gm, { AnchorPoint = o(0.5, 0), Position = K(0.5, 0, 0, 6), ScaleType = lu, Size = E(126, 126) }), Dm(Gm, iu, nil, { Position = E(7, 7), Size = E(32, 24) });
  mm(Km, 7);
  zm(Km, Du, 1.6);
  local Du, iu, hm, wm = Sm(Km, 15, { Size = N(1, 1), TextXAlignment = Tu }), Sm(Gm, 13, { AnchorPoint = o(1, 0), Position = K(1, - 7, 0, 10), Size = K(1, - 46, 0, 16), TextXAlignment = fu, TextColor3 = l(255, 230, 120) }), dm(Gm, 135, 20, 108, true);
  local Km, ym = Sm(Gm, 15, { Position = K(0, 6, 0, 155), Size = K(1, - 12, 0, 16), TextXAlignment = Tu }), fm(Gm, 172, 23, true);
  return { F = Gm, Stroke = Wm, Glow = lm, Image = Vm, Rank = Du, Mu = iu, Name = hm, Rarity = Km, SC = wm, VC = em(ym, "Value", 1, 18), HC = em(ym, "Time", 2, 16), G = { } };
end;
  local function Du(iu, Wm) local lm = Dm(iu, l(14, 14, 20), 0.25, { LayoutOrder = Wm, Size = E(330, 52), Visible = false });
  mm(lm, 10);
  local Wm, Gm, Vm, Km = zm(lm, ju, 2, Wu), jm("ImageLabel", lm, { Position = E(4, 3), ScaleType = lu, Size = E(46, 46) }), dm(lm, 3, 22, 122);
  iu = fm(lm, 27, 22);
  local fm, dm, hm = Sm(iu, 14, { AutomaticSize = gu, LayoutOrder = 1, Size = E(0, 18), TextTruncate = pu }), em(iu, "Value", 2, 16), Sm(lm, 15, { AnchorPoint = o(1, 0.5), Position = K(1, - 10, 0.5, 0), Size = E(84, 20), TextXAlignment = fu, TextColor3 = l(255, 194, 77) });
  return { F = lm, Stroke = Wm, Image = Gm, Name = Vm, Rarity = fm, SC = Km, VC = dm, When = { F = hm, Text = hm }, G = { } };
end;
  local function gu(fu, pu, iu, em) local fm = Z(iu.Uid) .. "|" .. em;
  um(fu, true);
    if fu.Key ~= fm then
    local dm, Wm = iu.En, iu.Rec.Mutations;
    local lm, Gm, Gm = Uu(dm);
    fu.Key = fm;
    am(fu, Gm);
    local fm, Gm = fu.Image, pu.Egg and not(ru and dm and dm.Icon) and h(iu.Rec) or dm and dm.Icon;
    fm.Image = Z(Gm or "");
    fu.Rank.Text, fu.Mu.Text, fu.Name.Text, fu.Rarity.Text = "#" .. em, tu(Wm) and table.concat(Wm, " ") or "", Z(dm and dm.DisplayName or iu.Cat), lm:upper();
  end;
  Su(fu.VC, cu(iu.Rate));
  Su(fu.SC,("x%.2f"):format(iu.Size));
  Su(fu.HC, pu.Egg and Pu(iu.Uid, iu.Rec));
end;
  local function h(fu) local pu = math.max(0, os.time() -(b(fu) or os.time()));
  return pu < 60 and pu .. "s ago" or pu < 3600 and pu // 60 .. "m ago" or pu < 86400 and pu // 3600 .. "h ago" or pu // 86400 .. "d ago";
end;
    local function fu() for pu, iu in ipairs(_u) do
    pu = Yu;
    local Pu = pu[iu.Show.Id] == true;
    um(iu.Panel, Pu);
      if Pu then
      local Pu, em, fm = gm()[iu.Show.Id], ipairs, iu.Cards;
        for gm, dm in em(fm) do
        pu = Pu[gm];
          if pu then
            if gm <= Au then
            gu(dm, iu.Show, pu, gm);
            else
            um(dm, false);
          end;
          else
          um(dm, false);
        end;
      end;
    end;
  end;
  local gu = Im;
    if not(gu) then
    return;
  end;
  um(gu, Yu["Steal History"] == true);
  local pu = false;
    for iu, Pu in ipairs(Zu) do
    local gm = xu[iu];
      if gm then
        if iu <= Au + 1 then
        um(Pu, true);
        local iu = Z(gm.At) .. "|" .. Z(gm.Category) .. "|" .. Z(ru);
          if Pu.Key ~= iu then
          local xu = v(gm.Category);
          local em, em, em = Uu(xu);
          Pu.Key = iu;
          am(Pu, em);
          local iu, Uu = Pu.Image, ru and xu and xu.Icon and Z(xu.Icon) or xu and tu(xu.Egg) and Z(xu.Egg.Icon or "");
          iu.Image = Uu or xu and Z(xu.Icon or "") or "";
          Pu.Name.Text, Pu.Rarity.Text = Z(gm.Name or gm.Category), Z(gm.Rarity or ""):upper();
          Su(Pu.VC, b(gm.Value) and cu(gm.Value) or "");
          Su(Pu.SC, b(gm.Scale) and("x%.2f"):format(b(gm.Scale)) or "");
        end;
        Su(Pu.When, h(gm.At));
        pu = true;
        else
        um(Pu, false);
      end;
      else
      um(Pu, false);
    end;
  end;
  um(gu.E, not pu);
end;
    local function h() for gu, Su in next, Bu, nil do
    um(Su, Yu[gu] == true);
  end;
    for gu, gu in ipairs(Ou) do
      if gu.Group then
      local Su, pu, iu = ipairs, gu.Group.Items, false;
        for cu, Uu in Su(pu) do
        cu = Yu;
        iu = if cu[Uu.Id] then
        true
        else
        iu;
      end;
      um(gu, iu);
    end;
  end;
  fu();
end;
  local function gu() local Su = Dm(Fu, l(20, 18, 24), 0.12, { Active = true, AnchorPoint = o(0.5, 0), Size = E(470, 62) });
  local o, pu = l(255, 196, 60), l(255, 60, 40);
  mm(Su, 16);
  qu(zm(Su, ju, 2.4, Wu), o, pu, 0);
  Xm(Su, 0.9, 40);
  Mu[#Mu + 1] = W("UIScale", { Parent = Su });
  local Wu = Dm(Su, l(30, 24, 30), nil, { Position = E(9, 8), Size = E(46, 46) });
  mm(Wu, 12);
  qu(zm(Wu, ju, 2), o, pu, 45);
  mm(jm("ImageLabel", Wu, { Image = mu, ScaleType = L.ScaleType.Crop, Size = N(1, 1) }), 12);
  qu(Sm(Su, 24, { Text = "TRINITY", Position = E(64, 8), Size = E(200, 26) }), l(255, 226, 120), l(255, 80, 40));
  Sm(Su, 12, { Text = "FARM STATS  |  STEAL AN EGG", TextColor3 = yu, Position = E(65, 36), Size = E(200, 16) }, true);
  W("UICorner", { Parent = Dm(Su, ju, 0.82, { Position = E(282, 12), Size = E(2, 38) }), CornerRadius = U(1, 0) });
    local function l(N, o, ju) local mu = Sm(Su, 26, { Position = E(N, 6), Size = E(o, 30), TextXAlignment = Tu, TextColor3 = Ku });
    Sm(Su, 12, { Text = ju, TextColor3 = yu, Position = E(N, 38), Size = E(o, 14), TextXAlignment = Tu }, true);
    return mu;
  end;
  Ou[1] = { F = Su, Order = 0 };
  return l(296, 78, "FPS"),(l(380, 80, "PING MS"));
end;
  local function l(N, o, ju) local mu = ku(N):Get();
    if tu(mu) then
      if type(mu.XOffset) == "number" then
        if type(mu.YOffset) == "number" then
        N = b(mu.Unit);
        local Su = N and N > 0 and o / N or 1;
        return K(b(mu.XScale) or 0, B(mu.XOffset * Su + 0.5), 0, B(16 +((b(mu.YScale) or 0) * ju + mu.YOffset -(b(mu.Top) or 16)) * Su + 0.5));
      end;
    end;
  end;
end;
  local function N() local o, b = Nu(), 0;
    for ju, ju in ipairs(Ou) do
    b = if ju.Col == "Center" then
      if ju.F.Visible then
      math.max(b, ju.F.AbsoluteSize.X)
      else
      b
      else
      b;
    end;
    local ju, mu = B(b / 2 + 26 * o), Ou[1].F;
    mu.Position = K(0.5, 0, 0, 16);
    local b = 16 + mu.AbsoluteSize.Y + B(46 * o);
    local Su, Tu = { Left = b, Right = b, Center = b }, au().Y;
      for au = 2, #Ou, 1 do
      mu = Ou[au];
      au, b = mu.Col, mu.F;
      local pu = Su[au];
      b.Position = l(mu.Id, o, Tu) or K(0.5, au == "Left" and - ju or au == "Right" and ju or 0, 0, pu);
        if b.Visible then
        Su[au] = pu + b.AbsoluteSize.Y + B(42 * o);
      end;
    end;
  end;
  local l = 0;
    local function o() if not(Fu) then
    return;
  end;
  l += 1;
  local b = l;
  local ju = Nu();
    for mu, mu in ipairs(Mu) do
    mu.Scale = ju;
  end;
    task.defer(function() local ju = D[23];
    ju();
    ju = D[23];
    ju();
      if b ~= l then
      return;
      elseif not(Fu) then
      return;
    end;
    N();
    ju = D[23];
    ju();
      if b ~= l then
      return;
      elseif not(Fu) then
      return;
    end;
      for l, l in ipairs(Ou) do
      Tm(l.F, l.Id);
    end;
  end);
end;
    local function l() for N, N in ipairs(Ru) do
    N:Disconnect();
  end;
    if Fu then
    Fu:Destroy();
  end;
  Fu, Im = nil, nil;
  local N = { Ru, Mu, Ou, Bu, _u, Zu };
    for b, b in ipairs(N) do
    table.clear(b);
  end;
end;
  local function N() l();
  Fu = W("ScreenGui", { Archivable = false, DisplayOrder = - 101, IgnoreGuiInset = true, ResetOnSpawn = false, ZIndexBehavior = L.ZIndexBehavior.Sibling });
  local L, b = gu();
    for ju, mu in ipairs(Hu) do
    local gu = H(mu, ju);
    gu.Group = mu;
    Jm(gu.Body, 4);
      for ju, Su in ipairs(mu.Items) do
      local mu, au = jm("Frame", gu.Body, { LayoutOrder = ju, Size = E(Su.Wide and 380 or 250, 46) }), Su.Id:upper();
      local ju, gu, Tu = jm("ImageLabel", mu, { Image = Su.Icon, Position = E(0, 2), ScaleType = lu, Size = E(42, 42) }), Sm(mu, 13, { RichText = true, Text = au, TextColor3 = yu, Position = E(50, 3), Size = K(1, - 50, 0, 14) }, true), Sm(mu, Su.Wide and 18 or 24, { Position = E(50, 18), Size = K(1, - 50, 0, 26) });
      qu(Tu, Su.A, Su.B);
      Bu[Su.Id] = { F = mu, Icon = ju, Value = Tu, Cap = gu, Title = au, Item = Su };
    end;
  end;
    for K, ju in ipairs(q) do
    local q, mu = H(ju, 100 + K), { };
    W("UIListLayout", { Parent = q.Body, FillDirection = Vu, SortOrder = Gu, Padding = U(0, 10) });
      for K = 1, 6, 1 do
      mu[K] = pm(q.Body, K);
    end;
    _u[#_u + 1] = { Panel = q, Show = ju, Cards = mu };
  end;
  Im = H(ou("Steal History", "Left", 255, 60, 90, 255, 140, 160), 2.5);
  Jm(Im.Body, 6);
    for K = 1, 7, 1 do
    Zu[K] = Du(Im.Body, K);
  end;
  local K, q = Im, { };
  q.F, K.E = Sm(K.Body, 16, { LayoutOrder = 99, Text = "No steals yet", TextColor3 = yu, Size = E(330, 30) }), q;
    table.sort(Ou, function(K, E) return K.Order < E.Order;
  end);
  h();
  Fu.Parent = zu;
  o();
  q = workspace.CurrentCamera;
    if q then
    Lm(q:GetPropertyChangedSignal("ViewportSize"), o);
  end;
  local K, E, U, H, ju, Du = 0, 0, 0, 0;
  q = D[61];
    Lm(q.RenderStepped, function(q) q = math.clamp(q, 0.001, 1);
    local mu, zu = K <= 0 and 1 / q;
      if mu then
      zu = mu;
      else
      local gu = K;
      zu = gu +(1 / q - K) *(1 - math.exp(- q * 8));
    end;
    K = zu;
    zu = R();
      if zu < E then
      return;
    end;
    E = zu + 0.25;
    mu = B(K + 0.5);
      if mu ~= ju then
      ju = mu;
      L.Text, L.TextColor3 = Z(mu), mu >= 100 and Ku or mu >= 50 and hu or wu;
    end;
      zu, mu = pcall(function() return x.Network.ServerStatsItem["Data Ping"]:GetValue();
    end);
    mu = B((zu and mu or 0) + 0.5);
      if mu ~= Du then
      Du = mu;
      b.Text, b.TextColor3 = Z(mu), mu <= 90 and Ku or mu <= 180 and hu or wu;
    end;
  end);
    Lm(e, function() local L = R();
      if L < U then
      return;
    end;
    U = L + 0.5;
      for K, q in next, Bu, nil do
        if Yu[K] then
        local K, E, U, x = pcall(q.Item.Read);
          if K then
          E, U, x = Z(E or "-"), Z(U or ""), x or q.Item.Icon;
            if E ~= q.LV then
            q.LV = E;
            q.Value.Text = E;
          end;
            if U ~= q.LQ then
            q.LQ = U;
            q.Cap.Text = q.Title ..(U ~= "" and vu .. U .. "</font>" or "");
          end;
            if x ~= q.LI then
            q.LI = x;
            q.Icon.Image = x;
          end;
        end;
      end;
    end;
      if L >= H or bu then
      H, bu = L + 1, false;
      pcall(fu);
    end;
  end);
end;
  local function L() local K = D[20];
  K.hideUI(su and nu);
end;
local K = D[20];
    K.hudUI = function(K) local q = P(K, "Farm HUD", "farmHud", false, function(E) nu = E;
    local U, H = pcall, D[20];
    local x, R, B = H.fpsShow, not E;
      if E then
      B = R;
      else
      H = D[25];
      B = H.fpsHud ~= false;
    end;
    U(x, B);
      if E then
      N();
      else
      l();
    end;
    L();
  end, "Drag any panel to place it where you like");
    K:Toggle("Hide Game UI", true, function(N) su = N;
    L();
  end, nil, q):When(q);
    K:Dropdown("HUD Items", Cu, Cu, function(N) Yu = A(N) or A(Cu);
    h();
    o();
  end, true, nil, q):When(q);
    K:Slider("Showcase Cards", 1, 6, 4, function(h) Au = h;
    pcall(fu);
  end, nil, 1, nil, q):When(q);
    K:Slider("HUD Size", 50, 120, Eu, function(h) Qu = h / 100;
    o();
  end, "%", 1, nil, q):When(q);
    K:Dropdown("Egg Card Image", { "Egg Image", "Pet Image" }, "Egg Image", function(K) ru = K == "Pet Image";
      for K, K in ipairs(_u) do
        for h, h in ipairs(K.Cards) do
        h.Key = nil;
      end;
    end;
    pcall(fu);
  end, false, "Picture used for Top Eggs and Steal History", q):When(q);
end;
  table.insert(D[20].cleanup, function() nu = false;
  l();
  L();
end);
end);
  S("49_lang#1", function() local L, l, K = { c = { }, n = 0 }, setmetatable, { __mode = "k" };
  L.src = l({ }, K);
  K, l = setmetatable, { __mode = "k" };
  L.out = K({ }, l);
  K, l = setmetatable, { __mode = "k" };
  L.ph = K({ }, l);
  L.roots = { };
  local K, h, N, q, E, o = "https://chillihub.pro/lang/", { "English", "Ti\225\186\191ng Vi\225\187\135t", "Bahasa Indonesia", "Filipino", "\224\184\160\224\184\178\224\184\169\224\184\178\224\185\132\224\184\151\224\184\162", "Portugu\195\170s", "Fran\195\167ais", "\208\160\209\131\209\129\209\129\208\186\208\184\208\185", "\224\164\185\224\164\191\224\164\168\224\165\141\224\164\166\224\165\128", "\216\167\217\132\216\185\216\177\216\168\217\138\216\169", "Espa\195\177ol", "\228\184\173\230\150\135" }, { "en", "vi", "id", "fil", "th", "pt", "fr", "ru", "hi", "ar", "es", "zh" }, "ChilliLibrary/lang", D[20], D[20];
  E.L = L;
  o.LANGS = h;
    local function o(U, H) local x, R = { }, 0;
      local B = U:gsub("(%d+)([.,]?)(%d*)", function(Z, b, ju) if b ~= "" then
        if ju == "" then
        x[#x + 1] = Z;
        return "#" .. b;
      end;
    end;
    x[#x + 1] = Z .. b .. ju;
    return "#";
  end);
  U = #x > 0 and H[B];
    H = U and U:gsub("#", function() R += 1;
    local U = x[R] or "#";
    return U;
  end);
  return H;
end;
  local function U(H) local x = utf8.charpattern;
    local function R(B) local Z = utf8.codepoint(B);
      if Z < 128 then
      return B:upper();
    end;
    Z = if Z >= 224 and Z <= 254 and Z ~= 247 then
    Z - 32
    else
      if Z >= 256 and Z <= 382 then
        if Z % 2 == 1 ==(Z < 312 or Z > 329 and Z < 376) then
        Z - 1
        else
        Z
        else
          if Z == 417 then
          Z - 1
          else
            if Z == 432 then
            Z - 1
            else
              if Z >= 7680 and Z <= 7935 and Z % 2 == 1 then
              Z - 1
              else
                if Z >= 1072 and Z <= 1103 then
                Z - 32
                else
                  if Z >= 1104 then
                    if Z <= 1119 then
                    Z - 80
                    else
                    Z
                    else
                    Z;
                    return utf8.char(Z);
                  end;
                  return(H:gsub(x, R));
                end;
                  local function H(x, R) local B = R[x];
                    if B then
                    return B;
                  end;
                  local Z, b, ju = x:match("^(%s*)(.-)(%s*)$");
                  B = R[b] or o(b, R);
                    if B then
                    else
                      if b:find("%u") then
                        if b:find("%l") then
                        else
                          if not(L.U) then
                          L.U = { };
                            for o, Du in next, R, nil do
                            L.U[o:upper()] = Du;
                          end;
                        end;
                        B = L.U[b] and U(L.U[b]);
                      end;
                      else
                    end;
                  end;
                  return B and Z .. B .. ju or x;
                end;
                  local function o(U) local x = L.d;
                    if not x or U == "" then
                    return U;
                  end;
                  local R = L.c[U];
                    if R then
                    return R;
                  end;
                    R = U:find("<", 1, true) and U:gsub("([^<>]+)(<?)", function(B, Z) return H(B, x) .. Z;
                  end) or H(U, x);
                    if L.n > 4000 then
                    table.clear(L.c);
                    L.n = 0;
                  end;
                  L.c[U], L.n = R, L.n + 1;
                  return R;
                end;
                E = D[20];
                E.tr = o;
                  local function E(U) local H = o(L.src[U]);
                  L.out[U] = H;
                    if U.Text ~= H then
                    U.Text = H;
                  end;
                end;
                  local function U(H) if H:IsA("TextBox") then
                  L.ph[H] = L.ph[H] or H.PlaceholderText;
                  local x = o(L.ph[H]);
                    if H.PlaceholderText ~= x then
                    H.PlaceholderText = x;
                  end;
                  elseif H:IsA("TextLabel") or H:IsA("TextButton") then
                    if not(L.src[H]) then
                    L.src[H] = H.Text;
                      local function o() local x = H.Text;
                        if x == L.out[H] then
                        return;
                      end;
                      L.src[H] = x;
                        if L.d then
                        E(H);
                        else
                        L.out[H] = x;
                      end;
                    end;
                    H:GetPropertyChangedSignal("Text"):Connect(o);
                    E(H);
                  end;
                end;
              end;
                local function o(H) local x, R = H:GetDescendants(), 0;
                  for B = 1, #x, 1 do
                  H = x[B];
                    if L.src[H] then
                    E(H);
                    elseif L.d then
                    U(H);
                    elseif L.ph[H] then
                    H.PlaceholderText = L.ph[H];
                  end;
                  R += 1;
                    if R >= 250 then
                    task.wait();
                    R = 0;
                    else
                  end;
                end;
              end;
              local E = D[20];
                E.langRoot = function(E) if E then
                  if L.roots[E] then
                  return;
                end;
                else
                return;
              end;
              L.roots[E] = true;
                d(E.DescendantAdded, function(H) if L.d then
                  task.defer(function() if H.Parent then
                  U(H);
                end;
              end);
            end;
          end);
            if L.d then
            task.spawn(o, E);
          end;
        end;
            local function E() local function U(H) if H:IsA("ScreenGui") then
              if H:GetAttribute("ChilliRB") then
              local x = D[20];
              x.langRoot(H);
            end;
          end;
        end;
          for H, H in ipairs(M.par:GetChildren()) do
          U(H);
        end;
          if not(L.pc) then
            L.pc = d(M.par.ChildAdded, function(H) task.defer(U, H);
          end);
        end;
        local U = D[20];
        U.langRoot(M.dlg);
      end;
        local function U(H) if not(H) then
          if not(L.d) then
          return;
        end;
      end;
      L.d = H;
      L.c = { };
      L.n = 0;
      L.U = nil;
      E();
        for E in next, L.roots, nil do
          if E.Parent then
          task.spawn(o, E);
        end;
      end;
    end;
    local E = D[20];
      E.lang = function(E) local o = N[table.find(h, E) or 1];
        if L.code == o then
        return;
      end;
      pcall(makefolder, q);
      pcall(writefile, q .. ".txt", E);
      L.code = o;
        if o == "en" then
        return U(nil);
      end;
      E = q .. "/" .. o .. ".json";
        local function N(H) local x, R = pcall(T.JSONDecode, T, H);
          if x then
            if type(R) == "table" then
              if L.code == o then
              U(R);
              return true;
            end;
          end;
        end;
      end;
      local o, H = pcall(readfile, E .. ".v");
      L.have = isfile and isfile(E) and N(readfile(E)) and(o and tonumber(H) or 0) or nil;
      H = D[20];
      H.langSync();
    end;
    local N = D[20];
      N.langSync = function() local N = L.code;
      local E = tonumber(f.ChilliLangVer);
        if not N or N == "en" then
        return;
        elseif L.busy then
        return;
        elseif L.have then
        local o = not E;
          if o then
            if o then
            return;
          end;
          elseif E == L.have then
          return;
        end;
      end;
      L.busy = true;
        task.spawn(function() local o, H = pcall(m.HttpGet, m, K .. N .. ".js?v=" .. tostring(E or 0));
          if o then
            if type(H) == "string" then
              if H:sub(1, 1) == "{" then
                if L.code == N then
                local K, x = pcall(T.JSONDecode, T, H);
                  if K then
                    if type(x) == "table" then
                    U(x);
                    L.have = E or 0;
                    pcall(writefile, q .. "/" .. N .. ".json", H);
                    pcall(writefile, q .. "/" .. N .. ".json.v", tostring(L.have));
                  end;
                end;
              end;
            end;
          end;
        end;
        L.busy = false;
        o = tonumber(f.ChilliLangVer);
          if L.have then
            if o then
              if o ~= L.have then
              H = D[20];
              H.langSync();
            end;
          end;
        end;
      end);
    end;
    l = D[20];
    f.ChilliLangPing = l.langSync;
    local L = D[20];
      L.langUI = function() local L, l = pcall(readfile, q .. ".txt");
      l = if L then
        if type(l) == "string" then
        l:gsub(" %(BR%)$", "")
        else
        l
        else
        l;
        l = L and table.find(h, l) and l or "English";
        local K;
          K = M:TopPick(l, h, l, function(h) local N = D[20];
          N.lang(h);
          K(h);
        end);
          if l ~= "English" then
          L = D[20];
          L.lang(l);
        end;
      end;
    end);
      S("50_system#1", function() local L, l, K = Xu.Server, queue_on_teleport or queueonteleport or syn and syn.queue_on_teleport or fluxus and fluxus.queue_on_teleport, "local ok, on = pcall(function() return game:GetService(\"TeleportService\"):GetTeleportSetting(\"__ChilliAutoLoadScriptEnabled\") end)\10if ok and on == true then\10  if not game:IsLoaded() then game.Loaded:Wait() end\10  pcall(function() loadstring(game:HttpGet(\"https://raw.githubusercontent.com/trinityO1/TRINITY/main/TRINITY.lua\"))() end)\10end";
          local function h(N) pcall(function() a:SetTeleportSetting("__ChilliAutoLoadScriptEnabled", N == true);
        end);
          if N and l then
            if rawget(_G, "__ChilliAutoLoadQueued") ~= true then
              if pcall(l, K) then
              _G.__ChilliAutoLoadQueued = true;
            end;
          end;
        end;
      end;
        P(L, "Auto Load Script", "autoExec", true, function(K) h(K);
          if K then
            if not(l) then
              if M.ready then
              c("Auto Load", "This executor cannot queue a script for the next server");
            end;
          end;
        end;
      end);
      local l = D[20];
        l.beforeTeleport = function() local l = D[25];
        h(l.autoExec);
      end;
      local l = D[1];
        d(l.OnTeleport, function(K) if K == Enum.TeleportState.Started then
        local K = D[20];
        K.beforeTeleport();
      end;
    end);
    F(L, "Server Hop Mode", "hopMode", { "Most Players", "Random", "Least Players" }, "Least Players");
      L:Button("Server Hop", "Hop", function() task.spawn(D[20].hop);
    end);
    local K = L:Input("Job ID", "Paste a server Job ID...");
    K.Skip = true;
      L:Button("Join Job ID", "Join", function() local h = tostring(K.Value):match("%x+%-%x+%-%x+%-%x+%-%x+");
        if h then
        pcall(a.TeleportToPlaceInstance, a, m.PlaceId, h, D[1]);
        else
        c("Join Job ID", "Paste a valid Job ID first");
      end;
    end);
      L:Button("Copy Current Job ID", "Copy", function() pcall(setclipboard, m.JobId);
      c("Job ID Copied", m.JobId);
    end);
      L:Button("Rejoin Server", "Rejoin", function() pcall(a.TeleportToPlaceInstance, a, m.PlaceId, m.JobId, D[1]);
    end);
    local K, h = false, 0;
      local function N() local q, E = pcall(a.GetTeleportSetting, a, "__ChilliFinderAt");
      return q and tonumber(E) and os.time() - E < 120;
    end;
    l = D[1];
      d(l.OnTeleport, function() h = os.clock();
    end);
        P(L, "Auto Rejoin When Disconnect", "rejoin", true, function(L) Ju("kick", L and z("GuiService").ErrorMessageChanged, function(L) local l = tostring(L):lower();
          if K then
          return;
          else
          local L = D[20];
            if L.hopping then
            return;
            elseif l == "" then
            return;
            elseif l:find("teleport") then
            return;
            elseif l:find("full") then
            return;
            elseif l:find("ban") then
            return;
            elseif l:find("same account") then
            return;
            elseif l:find("duplicate") then
            return;
            elseif os.clock() - h < 60 then
            return;
            elseif os.clock() -(f.ChilliFinderJoinAt or - 10000) < 90 then
            return;
            elseif N() then
            return;
          end;
        end;
          local L, h = pcall(function() return z("GuiService"):GetErrorCode().Value;
        end);
          if L then
            if h >= 769 then
              if h <= 779 then
              return;
            end;
          end;
        end;
        K = true;
          task.spawn(function() local L = l:find("shut") or l:find("no longer") or l:find("closed");
            for l = 1, 1000, 1 do
              if N() then
              K = false;
              return;
            end;
              if L or l > 2 then
              pcall(a.Teleport, a, m.PlaceId, D[1]);
              else
              pcall(a.TeleportToPlaceInstance, a, m.PlaceId, m.JobId, D[1]);
            end;
            task.wait(L and 5 or 4);
          end;
        end);
      end);
    end);
  end);
    S("50_system#2", function() local L, l = Xu["Discord Webhook"], "https://media.discordapp.net/attachments/1181785068637790221/1551685385665380432/chilli.png?ex=6ab2df20&is=6ab18da0&hm=5ca4b16854493c689912c068c29354752a0f2ea0490d5b22cbd9acf7d26ed7eb&=&format=webp&quality=lossless";
      local K = L:Input("Webhook URL", "https://discord.com/api/webhooks/...", function(h) j.wr("ChilliLibrary/SAE_Webhook.txt", h);
    end);
    local h = j.rd("ChilliLibrary/SAE_Webhook.txt");
      if h then
        if h ~= "" then
        K:Set(h, true);
      end;
    end;
    P(L, "Ping @everyone", "whPing", false);
    h = D[20];
    local j = h.nostat;
      local function h() return(tostring(K.Value):match("^%s*(.-)%s*$"));
    end;
    local K, N, q, E, o = 0, { }, D[25], D[25], D[25];
    q.whSteal = true;
    E.whFuse = true;
    o.whFull = true;
      L:Dropdown("Notify On", { "Egg Stolen", "Egg Fused", "Inventory Full" }, { "Egg Stolen", "Egg Fused", "Inventory Full" }, function(E) local o, U, H = D[25], D[25], D[25];
      o.whSteal, U.whFuse, H.whFull = table.find(E, "Egg Stolen") ~= nil, table.find(E, "Egg Fused") ~= nil, table.find(E, "Inventory Full") ~= nil;
    end, true, "Pick which events post to the webhook");
    q = D[20];
      local function E(o) local U = D[20];
      N.rar = U.minRar(o);
    end;
    L:Dropdown("Webhook Min Rarity", q.RANY, "Any", E, false, "Only post eggs of this rarity and above");
      L:Slider("Webhook Min Value", 0, 0, 0, function(E) N.minV = E > 0 and E or nil;
    end, "log", nil, "Only post eggs worth at least this. Drag or type 250k, 50m, 1.5b");
    q = D[20];
      local function E(o) local U = D[20];
      N.sp = U.names(o);
    end;
    L:Dropdown("Webhook Eggs", q.eggList, { }, E, true, "Only post these eggs (empty = all)");
    local E = { };
    P(L, "Post Fished Eggs", "whFish", false);
      L:Slider("Fished Egg Min Value", 0, 0, 0, function(L) E.minV = L > 0 and L or nil;
    end, "log", nil, "Only post fished eggs worth at least this. Drag or type 250k, 50m, 1.5b");
    local L, o, U, H, x, R = request or http_request or syn and syn.request or http and http.request, { }, false, { }, { };
    local B = { };
      for Z = 0, 255, 1 do
      q = Z;
        for b = 1, 8, 1 do
        q = bit32.band(q, 1) == 1 and bit32.bxor(3988292384, bit32.rshift(q, 1)) or bit32.rshift(q, 1);
      end;
      B[Z] = q;
    end;
      local function Z(b, ju, Du) local mu = 4294967295;
        for zu = ju, Du, 1 do
        mu = bit32.bxor(B[bit32.band(bit32.bxor(mu, buffer.readu8(b, zu)), 255)], bit32.rshift(mu, 8));
      end;
      return bit32.bxor(mu, 4294967295);
    end;
      local function B(b, ju, Du) local mu = ju * 4 + 1;
      local zu = mu * Du;
      local gu = 2 + math.ceil(zu / 65535) * 5 + zu + 4;
      local Su, au = buffer.create(45 + gu + 12), 0;
        local function Tu(fu) buffer.writeu8(Su, au, fu);
        au += 1;
      end;
          local function fu(pu) for Wu = 24, 0, - 8 do
          Tu(bit32.band(bit32.rshift(pu, Wu), 255));
        end;
      end;
      local pu = { 137, 80, 78, 71, 13, 10, 26, 10 };
        for Wu, Wu in ipairs(pu) do
        Tu(Wu);
      end;
      fu(13);
      pu = au;
      fu(1229472850);
      fu(ju);
      fu(Du);
      local Wu = { 8, 6, 0, 0, 0 };
        for lu, lu in ipairs(Wu) do
        Tu(lu);
      end;
      fu(Z(Su, pu, au - 1));
      Wu = buffer.create(zu);
        for lu = 0, Du - 1, 1 do
        buffer.copy(Wu, lu * mu + 1, b, lu * ju * 4, ju * 4);
      end;
      fu(gu);
      pu = au;
      fu(1229209940);
      Tu(120);
      Tu(1);
      ju = 0;
        while ju < zu do
        mu = math.min(65535, zu - ju);
        Tu(ju + mu >= zu and 1 or 0);
        Tu(bit32.band(mu, 255));
        Tu(bit32.rshift(mu, 8));
        gu = bit32.band(bit32.bnot(mu), 65535);
        Tu(bit32.band(gu, 255));
        Tu(bit32.rshift(gu, 8));
        buffer.copy(Su, au, Wu, ju, mu);
        au += mu;
        ju = ju + mu;
      end;
      gu, Du = 1, 0;
        for b = 0, zu - 1, 1 do
        gu =(gu + buffer.readu8(Wu, b)) % 65521;
        Du =(Du + gu) % 65521;
      end;
      fu(Du * 65536 + gu);
      fu(Z(Su, pu, au - 1));
      fu(0);
      pu = au;
      fu(1229278788);
      fu(Z(Su, pu, au - 1));
      return buffer.tostring(Su);
    end;
      local function Z(b) if H[b] == nil then
        local ju, Du = pcall(function() local mu = z("AssetService"):CreateEditableImageAsync(Content.fromUri("rbxassetid://" .. b));
        local zu = mu.Size;
        local gu, Su, au = math.floor(zu.X), math.floor(zu.Y), mu:ReadPixelsBuffer(Vector2.zero, zu);
        pcall(mu.Destroy, mu);
        zu = math.min(1, 200 / math.max(gu, Su));
        local Tu, fu = math.max(1, math.floor(gu * zu)), math.max(1, math.floor(Su * zu));
        mu = buffer.create(Tu * fu * 4);
          for pu = 0, fu - 1, 1 do
          local Wu = math.min(Su - 1, math.floor(pu / zu));
            for Su = 0, Tu - 1, 1 do
            buffer.copy(mu,(pu * Tu + Su) * 4, au,(Wu * gu + math.min(gu - 1, math.floor(Su / zu))) * 4, 4);
          end;
        end;
        return B(mu, Tu, fu);
      end);
      H[b] = ju and type(Du) == "string" and Du or false;
    end;
    return H[b] or nil;
  end;
    local function H(B, b) local ju, Du = pcall(m.HttpGet, m, B);
    local mu, zu = pcall(T.JSONDecode, T, ju and Du or "");
    ju = mu and type(zu) == "table" and type(zu.data) == "table" and zu.data[1];
    B = type(ju) == "table" and ju.state == "Completed" and ju.imageUrl;
    return type(B) == "string" and(if b then
    B:find("/Image/", 1, true)
    else
    not b) and B or nil;
  end;
    local function B(b) if x[b] == nil then
    x[b] = H("https://thumbnails.roblox.com/v1/assets?assetIds=" .. b .. "&returnPolicy=PlaceHolder&size=420x420&format=Png&isCircular=false", true) or false;
  end;
  return x[b] or nil;
end;
  local function x() if R == nil then
  local b = D[1];
  R = H("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=" .. b.UserId .. "&size=150x150&format=Png&isCircular=false") or false;
end;
local H = R or nil;
return H;
end;
  local function H() if U then
  return;
end;
U = true;
  while #o > 0 do
  local R, b = table.remove(o, 1), { Url = h(), Method = "POST" };
    if R.png then
    local ju = "Chilli" .. T:GenerateGUID(false):gsub("-", "");
    b.Headers = {["Content-Type"] = "multipart/form-data; boundary=" .. ju };
    b.Body = table.concat({ "--", ju, "\13\10Content-Disposition: form-data; name=\"payload_json\"\13\10Content-Type: application/json\13\10\13\10", T:JSONEncode(R.p), "\13\10--", ju, "\13\10Content-Disposition: form-data; name=\"files[0]\"; filename=\"egg.png\"\13\10Content-Type: image/png\13\10\13\10", R.png, "\13\10--", ju, "--\13\10" });
    else
    b.Headers = {["Content-Type"] = "application/json" };
    b.Body = T:JSONEncode(R.p);
  end;
  local ju, Du = pcall(L, b);
  b = ju and type(Du) == "table" and tonumber(Du.StatusCode);
    if b == 429 and(R.n or 0) < 3 then
    R.n =(R.n or 0) + 1;
    table.insert(o, 1, R);
    task.wait(3);
    elseif b ~= 200 then
      if b ~= 204 then
        if R.png then
        R.png, R.p.attachments = nil, nil;
        R.p.embeds[1].thumbnail = R.alt and { url = R.alt } or nil;
        table.insert(o, 1, R);
        else
        K += 1;
      end;
      else
      K += 1;
    end;
    else
    K += 1;
  end;
  task.wait(1.2);
  _("wst", j, { Posted = tostring(K), Waiting = tostring(#o) });
end;
U = false;
end;
local j = "  " .. utf8.char(183) .. "  ";
  local function K(U) local R = U >= 1000 and("%.0f"):format(U) or("%.2f"):format(U);
  local U, _ = R:match("^(%d+)(.*)$");
  return U:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. _ .. " kg";
end;
  local function U(R) local _ = D[34];
  local b, ju = _.Areas;
    if b then
    _ = D[34];
    ju = _.Areas.Directory;
    else
    ju = b;
  end;
  b = type(ju) == "table" and R and ju[R];
  return type(b) == "table" and tostring(b.DisplayName or R) or R and tostring(R) or "Field";
end;
  local function R() return L and h():match("^https://[%w%.]*discord[%w]*%.com/api/webhooks/%d+/[%w%-_]+/?%??[%w=&_%-]*$");
end;
  local function L(h, _) local b, ju = { }, D[1];
  b.name = ju.DisplayName;
  b.icon_url = x();
  h.author = b;
  ju, b = DateTime.now():ToIsoDate(), { };
  b.text, b.icon_url, h.timestamp = "TRINITY" .. j .. "Steal An Egg", l, ju;
  h.footer = b;
  local x, ju, Du = { username = "TRINITY", avatar_url = l, embeds = { h } }, _ and(Z(_)), _ and(B(_));
    if ju then
    h.thumbnail = { url = "attachment://egg.png" };
    x.attachments = { { id = 0, filename = "egg.png" } };
    elseif Du then
    h.thumbnail = { url = Du };
  end;
  b = D[25];
    if b.whPing then
    x.content, x.allowed_mentions = "@everyone", { parse = { "everyone" } };
  end;
  x.content =(x.content and x.content .. "\10" or "") .. game.JobId;
    if #o >= 20 then
    table.remove(o, 1);
  end;
  o[#o + 1] = { p = x, png = ju, alt = Du };
  task.spawn(H);
end;
local l = D[20];
  l.post = function(l, h, o, H) if not(R()) then
  return false;
end;
  task.spawn(function() local x = v(h.cat);
  local B, _ = x and x.Rarity and x.Rarity.Color, { };
    for Z, Z in ipairs(h.m) do
    _[#_ + 1] = i[Z] or Z;
  end;
  local i, Z, Z =("x%.2f"):format(h.s), D[22], tonumber(D[22]("Rec", "WeightKgForScale", h.cat, h.s));
  i = if Z then
  i .. j .. K(Z)
  else
  i;
  local K, b, ju, Du, mu, zu = x and(H and x.Egg and x.Egg.Icon or x.Icon), { title = l, color = typeof(B) == "Color3" and math.floor(B.R * 255 + 0.5) * 65536 + math.floor(B.G * 255 + 0.5) * 256 + math.floor(B.B * 255 + 0.5) or 9134335 }, table.concat, { }, h.n, w[h.r];
  Z, B =("**%s**%s%s"):format(mu, j, zu or "?"), I[118](C(h.v));
  x, zu, mu =("<:sae_value:1551645680718581871> **Value:** $%s/s"):format(I:Vy(B)),("<:sae_size:1551645444285800558> **Size:** %s"):format(i), #_ > 0 and table.concat(_, ", ");
  B, _ =("<:sae_mutation:1551677914146275478> **Mutation:** %s"):format(mu or "None"), I[118](U(o));
  I:ly(Du, 0, Z, x, zu, B,("<:sae_area:1551675973328441416> **Area:** %s"):format(I:Vy(_)));
  b.description = ju(Du, "\10");
  L(b, tonumber(tostring(K or ""):match("%d+")));
end);
end;
local j;
  task.spawn(function() local l = D[34];
  local K = l.Egg;
    if K then
      if K.CarryChanged then
        d(K.CarryChanged, function(l) if type(l) ~= "table" then
        return;
        elseif l.IsCarrying then
          if type(l.Uid) ~= "string" then
          return;
          elseif j then
            if j.r.Uid == l.Uid then
            return;
          end;
        end;
        else
        return;
      end;
      local K, h = next, D[18];
      local w, i = h();
        for h, h in K, w, i do
          if type(h) == "table" then
            if h.Uid == l.Uid then
            j = { r = h, area = l.AreaId };
            return;
          end;
        end;
      end;
    end);
  end;
end;
end);
q = D[20];
local l, K = q.onSteal, D[20];
  K.onSteal = function(K) if l then
  l(K);
end;
local l = D[25];
  if l.whSteal then
    if type(K) ~= "table" then
    return;
  end;
  else
  return;
end;
local h, w = j, K.AssetCategory;
j = nil;
K = h and(if w then
tostring(h.r.AssetCategory) == tostring(w)
  else
  not w) and h.r;
  l = K and Y(K) or w and Y({ }, w);
    if l then
    w = D[70];
      if w(N, l) then
      local j = D[20];
      local w, i = j.post, h and h.area or K and K.AreaId;
      w("Egg Stolen!", l, i);
    end;
  end;
end;
local j = D[20];
  j.fishPost = function(j) local l = D[25];
    if l.whFish then
      if type(j) ~= "table" then
      return;
    end;
    else
    return;
  end;
  l = Y(j);
    if l then
    j = D[70];
      if j(E, l) then
      local j = D[20];
      j.post("Egg Fished!", l, "Alien Biome");
    end;
  end;
end;
local j = false;
local l = Lu({ name = "WebhookFull", gap = 2 });
  l.on = function() local K = D[25];
  return K.whFull;
end;
  l.fn = function() local l = D[67];
  local K, h = l(), 0;
    for w in next, K and type(K.EggInventory) == "table" and K.EggInventory or { }, nil do
    h += 1;
  end;
  l = D[20];
  K = h >=(l.bagMax or 115);
    if K then
      if not(j) then
        if R() then
        local l, w = { title = "Egg Bag Full!", color = 16732245 }, D[20];
        l.description =("**Eggs:** %d / %d\10Place, hatch or sell to make room."):format(h, w.bagMax or 115);
        L(l);
      end;
    end;
  end;
  j = K;
end;
local L = { };
  for j in pairs(Q()) do
  L[j] = true;
end;
local j = Lu({ name = "Webhook", gap = 2 });
  j.on = function() local l = D[25];
  return l.whFuse;
end;
  j.fn = function() local j = D[67];
  local l = j();
  local K, h = l and type(l.FusionEggReward) == "table" and l.FusionEggReward;
    if K then
    h = K;
    else
    l = D[20];
    h = l.fuseRw;
  end;
  l = D[20];
  l.fuseRw = nil;
  l = h and h.Uid;
    if l then
      if L[l] then
      return;
    end;
    else
    return;
  end;
  L[l] = true;
  j = Q()[l] or h.Egg;
    if type(j) == "table" then
    K, l = Y(j), D[70];
      if l(N, K) then
      h = D[20];
      h.post("Egg Fused!", K, "Fuse machine", true);
    end;
  end;
end;
end);
  S("50_system#3", function() local L = Xu.Performance;
    r(L, "FPS Cap", "fpsCap", 10, 1000, 240, " FPS", 1, function(j) pcall(setfpscap, D[25].no3d and math.min(j, 40) or j);
  end);
  local j, l, K = { }, setmetatable, { __mode = "k" };
  local h, w, i = l({ }, K), setmetatable, { __mode = "k" };
  local l, K, C = w({ }, i), setmetatable, { __mode = "k" };
  local N, q, Y, E, o, Q, U, H, x = K({ }, C), { }, { ParticleEmitter = "Enabled", Trail = "Enabled", Beam = "Enabled", Fire = "Enabled", Smoke = "Enabled", Sparkles = "Enabled", PointLight = "Enabled", SpotLight = "Enabled", SurfaceLight = "Enabled", Explosion = "Visible" }, { Part = 1, MeshPart = 1, UnionOperation = 1, WedgePart = 1, CornerWedgePart = 1, TrussPart = 1 }, { "LeaderboardsController", "KrakenController", "Mushrooms", "Scenery", "WorkspaceRainbowPartsController", "SubBiomesController", "PlotSignManagerController", "AssetHoverDataDisplay", "AssetBillboardController", "WallTimer", "StaffTagController" }, { "PlacedEggRenderer", "OfflineMoneyInPlotUIController", "EggHolders" }, { "Heartbeat", "RenderStepped", "Stepped", "PreRender", "PreSimulation", "PostSimulation", "PreAnimation" }, "Strong", 0;
  local K, R = Enum.Material.SmoothPlastic;
      local function B(_, Z, b) local r, ju = pcall(function() return _[Z];
    end);
      if r then
        if ju ~= b then
        j[#j + 1] = { _, Z, ju };
          pcall(function() _[Z] = b;
        end);
      end;
    end;
  end;
    local function _(Z, b, r) local ju = h[Z];
      if ju then
      else
      ju = { };
      h[Z] = ju;
    end;
      if ju[b] == nil then
      ju[b] = r;
    end;
  end;
    local function Z(b, r, ju) local Du = b[r];
      if Du ~= ju then
      _(b, r, Du);
      b[r] = ju;
    end;
  end;
      local function b(r) for ju, Du in ipairs(g:GetPlayers()) do
      ju = Du.Character;
        if ju then
          if r == ju then
          return true;
          elseif r:IsDescendantOf(ju) then
          return true;
        end;
      end;
    end;
  end;
  local r = Enum.Material.ForceField;
    local function ju(Du) local mu = Du.ClassName;
      if E[mu] then
      Z(Du, "CastShadow", false);
        if x >= 2 then
        local zu = Du.Material;
          if zu ~= K then
            if zu ~= r then
            _(Du, "Material", zu);
            Du.Material = K;
          end;
        end;
          if Du.Reflectance > 0 then
          Z(Du, "Reflectance", 0);
        end;
      end;
        if x >= 3 then
          if mu == "MeshPart" then
          Z(Du, "TextureID", "");
        end;
      end;
      elseif Y[mu] then
      Z(Du, Y[mu], false);
      elseif mu == "Animator" then
      l[Du] = true;
      else
      local K = x >= 2 and(mu == "Decal" or mu == "Texture");
        if K then
        Z(Du, "Transparency", 1);
        elseif x >= 2 and mu == "Highlight" then
        Z(Du, "Enabled", false);
        elseif x >= 3 and mu == "SpecialMesh" then
        Z(Du, "TextureId", "");
        elseif x >= 3 then
          if mu == "SurfaceAppearance" then
          Z(Du, "Parent", nil);
        end;
      end;
    end;
  end;
  local K, _ = { }, 1;
    local function Z() if R then
    return;
  end;
  local r = D[61];
    R = r.Heartbeat:Connect(function() local r = os.clock();
      while true do
      local Du = _;
      local mu = Du <= #K;
        if not(mu and os.clock() - r < 0.001) then
        break;
      end;
      mu = K[_];
      _ += 1;
        if type(mu) == "function" then
        mu();
        elseif mu.Parent and not(mu:IsA("Model") and g:GetPlayerFromCharacter(mu)) then
        local Du, zu = ipairs, I[118](mu:GetChildren());
          for gu, Su in Du(I:Vy(zu)) do
          gu = K;
          gu[#gu + 1] = Su;
        end;
          if x > 0 then
            if mu ~= workspace then
            pcall(ju, mu);
          end;
        end;
      end;
    end;
    r = _;
      if r > #K then
      K, _ = { }, 1;
      R:Disconnect();
      R = nil;
    end;
  end);
end;
  local function R(r) local Du, mu = x > 0;
    if Du then
    local zu = E[r.ClassName] or Y[r.ClassName] or r.ClassName == "Animator" or x >= 2 and(r.ClassName == "Decal" or r.ClassName == "Texture" or r.ClassName == "Highlight");
    mu = zu or x >= 3 and(r.ClassName == "SpecialMesh" or r.ClassName == "SurfaceAppearance");
    else
    mu = Du;
  end;
    if mu then
      if not(b(r)) then
      pcall(ju, r);
    end;
  end;
end;
    local function Y(E) for b, r in next, q, nil do
      if not(E and E[r]) then
      pcall(b.Enable, b);
      q[b] = nil;
    end;
  end;
    if E then
      if not(getconnections) then
      return;
    end;
    else
    return;
  end;
  local b = ipairs;
    for r, ju in b(U) do
    local U, U, b = D[61], pcall(getconnections, D[61][ju]);
      for Du, mu in ipairs(U and b or { }) do
      r = mu.Function;
      ju = r and select(2, pcall(debug.info, r, "s"));
      Du = type(ju) == "string" and ju:match("([%w_]+)$");
        if Du then
          if E[Du] then
            if not(q[mu]) then
              if pcall(mu.Disable, mu) then
              q[mu] = Du;
            end;
          end;
        end;
      end;
    end;
  end;
end;
  local function q(E, U) local b, r = workspace.CurrentCamera, D[1];
  local ju, Du = r.Character, b and b.CFrame.Position;
    for mu in next, l, nil do
    r = mu.Parent and mu:FindFirstAncestorOfClass("Model");
      if r then
      b = E and Du and not(ju and r:IsDescendantOf(ju)) and(r:GetPivot().Position - Du).Magnitude > U;
        for U, U in ipairs(mu:GetPlayingAnimationTracks()) do
          if b and not N[U] then
          N[U] = U.Speed;
          U:AdjustSpeed(0);
          elseif b then
          elseif N[U] then
          U:AdjustSpeed(N[U]);
          N[U] = nil;
        end;
      end;
      else
      l[mu] = nil;
    end;
  end;
    if not(E) then
      for E, U in next, N, nil do
      pcall(E.AdjustSpeed, E, U);
    end;
    table.clear(N);
  end;
end;
local N = Lu({ name = "Optimizer", gap = 2, info = true });
  N.on = function() local E = x;
  return E >= 2;
end;
  N.fn = function() local E = { };
    for U, U in ipairs(o) do
    E[U] = true;
  end;
    if x >= 3 then
      for o, o in ipairs(Q) do
      E[o] = true;
    end;
  end;
  E.HalloweenDimensionController = true;
  Y(E);
  q(true, x >= 3 and 60 or 120);
end;
  local function E() x = 0;
  Ju("opt", nil);
  Y(nil);
  q(false);
    for q = #j, 1, - 1 do
    local Y = j[q];
      pcall(function() Y[1][Y[2]] = Y[3];
    end);
  end;
  table.clear(j);
  table.clear(K);
  _ = 1;
    for j, q in next, h, nil do
    local Y = K;
        Y[#Y + 1] = function() for Y, o in next, q, nil do
          pcall(function() j[Y] = o;
        end);
      end;
    end;
  end;
  table.clear(h);
  table.clear(l);
  Z();
end;
  local function j() E();
  local l = D[25];
    if not(l.opt) then
    return;
  end;
  l = H == "Max" and 3 or H == "Strong" and 2;
  x = l or 1;
  local h, q, Y = settings().Rendering, z("Lighting"), workspace.Terrain;
  B(h, "QualityLevel", Enum.QualityLevel.Level01);
  B(h, "MeshPartDetailLevel", Enum.MeshPartDetailLevel.Level01);
    pcall(function() B(UserSettings():GetService("UserGameSettings"), "SavedQualityLevel", Enum.SavedQualitySetting.QualityLevel1);
  end);
  h, l = next, { GlobalShadows = false, ShadowSoftness = 0, FogEnd = 9000000000, EnvironmentDiffuseScale = 0, EnvironmentSpecularScale = 0, Brightness = math.min(q.Brightness, 2) };
    for o, Q in h, l, nil do
    B(q, o, Q);
  end;
    if x >= 3 then
    B(q, "Technology", Enum.Technology.Compatibility);
  end;
  h = { Decoration = false, WaterWaveSize = 0, WaterWaveSpeed = 0, WaterReflectance = 0, WaterTransparency = 1 };
    for l, o in next, h, nil do
    B(Y, l, o);
  end;
    for l, l in ipairs(q:GetChildren()) do
      if l:IsA("PostEffect") then
      B(l, "Enabled", false);
      elseif l:IsA("Atmosphere") then
      B(l, "Density", 0);
      B(l, "Haze", 0);
      B(l, "Glare", 0);
      elseif l:IsA("Clouds") then
      B(l, "Enabled", false);
    end;
  end;
  Ju("opt", workspace.DescendantAdded, R);
  Y = K;
  Y[#Y + 1] = workspace;
  Z();
  N.at = 0;
end;
table.insert(D[20].cleanup, E);
local l = D[20];
  l.optLeft = function() local l = #K - _;
  return l + 1;
end;
w = P(L, "Optimizer", "opt", false, j);
  L:Dropdown("Optimizer Mode", { "Balanced", "Strong", "Max" }, "Strong", function(l) H = l;
  l = D[25];
    if l.opt then
    j();
  end;
end, false, nil, w):When(w);
  local function j(l) local K = D[20];
    if K.fpsShow then
    local K = D[20];
    K.fpsShow(l);
  end;
end;
  L:Slider("FPS and Ping Size", 60, 160, 100, function(l) local K = D[20];
    if K.fpsSize then
    local K = D[20];
    K.fpsSize(l);
  end;
end, "%", 1, nil,(P(L, "Show FPS And Ping", "fpsHud", true, j)));
local j, l, K = W("Folder", { }), setmetatable, { __mode = "k" };
local h, N, q = l({ }, K), { ClientRenderedAssets = true, PlacedEggRenders = true }, D[20];
q.hidden = j;
  local function l(q) local Y = D[1];
  return tonumber(q:GetAttribute("OwnerUserId") or q.Name:match("^(%d+)_")) == Y.UserId;
end;
  local function q(Y) local E = l(Y);
  Y = nil;
    if E then
    local l = D[25];
    Y = l.hideMine;
    else
    Y = E;
  end;
  local l;
    if Y then
    l = Y;
    else
    local Y = not E;
      if E then
      l = Y;
      else
      local Y = D[25];
      l = Y.hideOthers;
    end;
  end;
  return l;
end;
  local function l(Y) if Y.Parent ~= j then
    if q(Y) then
    h[Y] = Y.Parent;
    Y.Parent = j;
  end;
end;
end;
    local function Y() for E, o in next, h, nil do
      if not(q(E)) then
      h[E] = nil;
        if o.Parent then
          if E.Parent == j then
          E.Parent = o;
        end;
      end;
    end;
  end;
  local j = D[25];
  local h, q = j.hideMine;
    if h then
    q = h;
    else
    j = D[25];
    q = j.hideOthers;
  end;
    for h in next, N, nil do
    j = workspace:FindFirstChild(h);
      for E, E in ipairs(j and j:GetChildren() or { }) do
      l(E);
    end;
      Ju("hide" .. h, j and q and j.ChildAdded, function(j) task.defer(l, j);
    end);
  end;
    Ju("hideW", q and workspace.ChildAdded, function(j) if N[j.Name] then
    task.defer(Y);
  end;
end);
end;
  table.insert(D[20].cleanup, function() local j, l = D[25], D[25];
  j.hideMine = false;
  l.hideOthers = false;
  Y();
end);
local j = W("ScreenGui", { Name = "", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = - 1000, Enabled = false, Parent = gethui and gethui() or z("CoreGui") });
local l = W("Frame", { Parent = j, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 });
  table.insert(D[20].cleanup, function() j:Destroy();
end);
local h = Lu({ name = "Render", gap = 180, at = 1 / 0 });
local N;
  w = P(L, "Disable 3D Render", "no3d", false, function(q) local Y, Y = D[61], D[61];
  pcall(D[61].Set3dRenderingEnabled, D[61], not q);
  local Y, E, o = pcall, setfpscap;
    if q then
    local Q;
    Q, o = D[25], math.min(D[25].fpsCap, 40);
    else
    o = q;
  end;
  local Q;
    if o then
    Q = o;
    else
    local o = D[25];
    Q = o.fpsCap;
  end;
  Y(E, Q);
    pcall(function() local Y = settings().Rendering;
      if q then
      N = N or Y.QualityLevel;
      Y.QualityLevel = Enum.QualityLevel.Level01;
      elseif N then
      local E = D[25];
        if not(E.opt) then
        Y.QualityLevel = N;
        N = nil;
      end;
    end;
  end);
  j.Enabled = q;
  h.at = q and os.clock() + 180 or 1 / 0;
end);
l.BackgroundColor3 = Color3.new(1, 1, 1);
  F(L, "Background Color", "no3dColor", { "White", "Black" }, "White", function(N) l.BackgroundColor3 = N == "White" and Color3.new(1, 1, 1) or Color3.new(0, 0, 0);
end, false, nil, w):When(w);
  h.on = function() local l = D[25];
  return l.no3d;
end;
  h.fn = function() local l, l = D[61], D[61];
  pcall(D[61].Set3dRenderingEnabled, D[61], true);
  task.wait(2);
  local l = D[25];
    if l.no3d then
    local l, l = D[61], D[61];
    pcall(D[61].Set3dRenderingEnabled, D[61], false);
  end;
end;
local l, h, w = z("StarterGui"), setmetatable, { __mode = "k" };
local N, q, Y = h({ }, w), setmetatable, { __mode = "k" };
local w, E, o = q({ }, Y), { }, { };
  local function q(Q) w[Q] =(w[Q] or 0) + 1;
  Q.Enabled = false;
end;
  local function Q(U) if U:IsA("LayerCollector") then
    if U == j then
    return;
    elseif N[U] ~= nil then
    return;
  end;
  else
  return;
end;
N[U] = U.Enabled;
  E[#E + 1] = U:GetPropertyChangedSignal("Enabled"):Connect(function() local j = D[25];
    if not(j.hideUI) then
    return;
  end;
    if U.Enabled then
    N[U] = true;
    q(U);
    else
    j = w[U];
      if j then
        if j > 0 then
        w[U] = w[U] - 1;
        else
        N[U] = false;
      end;
      else
      N[U] = false;
    end;
  end;
end);
  if U.Enabled then
  q(U);
end;
end;
local j = D[20];
  j.hideUI = function(j) local q = D[25];
    if q.hideUI == j then
    return;
  end;
  q = D[25];
  q.hideUI = j;
  q = D[1];
  local U = q:FindFirstChildOfClass("PlayerGui");
  Ju("hideUI", j and U and U.ChildAdded, Q);
    if j then
      for j, j in ipairs(U and U:GetChildren() or { }) do
      Q(j);
    end;
    local j, Q = ipairs, I[118](Enum.CoreGuiType:GetEnumItems());
      for U, H in j(I:Vy(Q)) do
        if H ~= Enum.CoreGuiType.All then
          if l:GetCoreGuiEnabled(H) then
          U = o;
          U[#U + 1] = H;
          pcall(l.SetCoreGuiEnabled, l, H, false);
        end;
      end;
    end;
    else
      for j, j in ipairs(E) do
      j:Disconnect();
    end;
      for j, Q in next, N, nil do
        if j.Parent then
          if Q then
          j.Enabled = true;
        end;
      end;
    end;
    q = o;
      for j, j in ipairs(q) do
      pcall(l.SetCoreGuiEnabled, l, j, true);
    end;
    table.clear(N);
    table.clear(w);
    table.clear(E);
    o = { };
  end;
end;
Y = D[25];
Y.hideUI = false;
h = D[20];
  if h.hudUI then
  C = D[20];
  C.hudUI(L);
end;
local L = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold);
local j = Color3.fromRGB(58, 255, 55);
local l = Color3.fromRGB(255, 214, 84);
local h = Color3.fromRGB(255, 96, 96);
local w = Color3.fromRGB(150, 150, 158);
local C = M:State("FPS and Ping Position", { });
local N, q, Y, E, o;
local Q, U, H, x, R = 1, 0, 0;
  local function B() if Y then
  local _ = workspace.CurrentCamera;
  local Z = _ and _.ViewportSize or Vector2.new(1280, 720);
  Z = if Z.X < 1 then
  Vector2.new(1280, 720)
  else
  Z;
  _ = Y;
  _.Scale = math.clamp(Z.X * 0.085 / 132, 0.7, 1.4) * Q;
end;
end;
  local function _(Z, F, b, r) local ju = { Parent = q, BackgroundTransparency = 1, Position = UDim2.fromOffset(Z, 9), Size = UDim2.fromOffset(F, 16), Text = r or "", TextColor3 = b, TextScaled = true, TextXAlignment = Enum.TextXAlignment.Left, FontFace = L };
  return W("TextLabel", ju);
end;
  local function L() if N then
  N:Destroy();
end;
N, q, Y, E, o, x, R, U = nil, nil, nil, nil, nil, nil, nil, 0;
end;
  local function Z() L();
  N = W("ScreenGui", { DisplayOrder = 58, IgnoreGuiInset = true, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling });
  local F = C.Value;
  q = W("Frame", { Parent = N, Active = true, BackgroundColor3 = Color3.fromRGB(24, 24, 28), BackgroundTransparency = 0.28, BorderSizePixel = 0, Size = UDim2.fromOffset(132, 34), Position = type(F) == "table" and type(F.XOffset) == "number" and type(F.YOffset) == "number" and UDim2.new(tonumber(F.XScale) or 0, F.XOffset, tonumber(F.YScale) or 0, F.YOffset) or UDim2.fromOffset(16, 16) });
  W("UICorner", { Parent = q, CornerRadius = UDim.new(0, 12) });
  W("UIStroke", { Parent = q, Color = Color3.new(1, 1, 1), Thickness = 1, Transparency = 0.9 });
  Y = W("UIScale", { Parent = q });
  B();
  E = _(12, 34, j);
  _(48, 22, w, "FPS");
  W("Frame", { Parent = q, AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.85, BorderSizePixel = 0, Position = UDim2.new(0, 74, 0.5, 0), Size = UDim2.fromOffset(1, 14) });
  o = _(82, 30, j);
  _(113, 14, w, "ms");
  F = N;
  F.Parent = gethui and gethui() or z("CoreGui");
  local w, N, Y, _;
    q.InputBegan:Connect(function(F) if not(w) then
      if F.UserInputState == Enum.UserInputState.Begin then
      local b = D[20];
        if b.press(F) then
        local b, r, ju = F.UserInputType == Enum.UserInputType.Touch and F or nil, Vector2.new(F.Position.X, F.Position.Y), q.Position;
        w, N, Y, _ = true, b, r, ju;
      end;
    end;
  end;
end);
  Ju("fpsDrag", z("UserInputService").InputChanged, function(F) local b = w and q and(N and F == N or(if N then
  not N
  else
  F.UserInputType == Enum.UserInputType.MouseMovement));
    if b then
    local b, r = Vector2.new(F.Position.X, F.Position.Y) - Y, q;
    r.Position = UDim2.new(_.X.Scale, _.X.Offset + b.X, _.Y.Scale, _.Y.Offset + b.Y);
  end;
end);
  Ju("fpsEnd", z("UserInputService").InputEnded, function(Y) local _ = w and(N and Y == N or(if N then
  not N
  else
  Y.UserInputType == Enum.UserInputType.MouseButton1));
    if _ then
    w = false;
      if q then
      Y = q.Position;
      C:Set({ XScale = Y.X.Scale, XOffset = Y.X.Offset, YScale = Y.Y.Scale, YOffset = Y.Y.Offset });
    end;
  end;
end);
end;
  if workspace.CurrentCamera then
  d(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), B);
end;
table.insert(D[20].cleanup, L);
local w = D[20];
  w.fpsSize = function(w) Q = math.clamp((tonumber(w) or 100) / 100, 0.6, 1.6);
  B();
end;
local w = D[20];
  w.fpsShow = function(w) if w then
  Z();
  else
  L();
end;
end;
i = D[61];
  Ju("fpsC", i.RenderStepped, function(L) if not(E) then
  return;
end;
L = math.clamp(L, 0.001, 1);
local w, i = U <= 0 and 1 / L;
  if w then
  i = w;
  else
  local C = U;
  i = C +(1 / L - U) *(1 - math.exp(- L * 8));
end;
U = i;
  if os.clock() < H then
  return;
end;
H = os.clock() + 0.2;
i = math.floor(U + 0.5);
  if tostring(i) ~= x then
  x = tostring(i);
  local L, C, N, q = E, E, x, i >= 100 and j or i >= 50 and l or h;
  L.Text = N;
  C.TextColor3 = q;
end;
  w, i = pcall(function() return z("Stats").Network.ServerStatsItem["Data Ping"]:GetValue();
end);
local L = math.floor((w and i or 0) + 0.5);
  if tostring(L) ~= R then
  R = tostring(L);
  local w, i, C, N = o, o, R, L <= 90 and j or L <= 180 and l or h;
  w.Text = C;
  i.TextColor3 = N;
end;
end);
K = D[20];
K.fpsShow(D[25].fpsHud ~= false);
end);
  S("50_system#4", function() local L = {["Target Areas"] = 1,["Target Specific Eggs"] = 1,["Place Rarities"] = 1,["Place Specific Eggs"] = 1,["Hatch Specific Eggs"] = 1,["Blacklist Sell Pets"] = 1,["Blacklist Sell Eggs"] = 1,["Specific Species to Fuse"] = 1,["Favorite Mutations"] = 1,["Always Favorite Species"] = 1,["Catch Butterflies"] = 1,["Mutate Target Eggs"] = 1,["ESP Show Info"] = 1,["ESP Player Info"] = 1,["Webhook Eggs"] = 1,["HUD Items"] = 1 };
    for j, j in ipairs(M.Opts) do
      if j.Multi then
        if L[j.Name] then
        j.Empty = "All";
        j:Set(j.Value, true);
      end;
    end;
  end;
end);
M.QuickDefaults = { pins = { "Player > Movement > Speed Boost", "Player > Movement > Boost Speed" }, keys = {["Player > Movement > Speed Boost"] = "Q" }, groups = { }, hud = true };
  S("quickbar", function() M:Quick();
end);
    S("finderhud", function() for L, L in ipairs(M.setTab.Sections) do
      if L.Name == "Interface" then
        P(L, "TRINITY Finder HUD", "finderHud", true, function(L) f.ChilliFinderHidden = if L then
        nil
        else
        not L;
          if not(L) then
            if f.ChilliFinderPanelClose then
            pcall(f.ChilliFinderPanelClose);
          end;
        end;
      end, "Show the TRINITY Finder button on the game HUD").Quick = false;
    end;
  end;
end);
  S("lang", function() local L = D[20];
  L.langUI();
end);
  S("configtab", function() M:ConfigTab();
end);
  S("float", function() M:Float();
end);
    S("50_system#5", function() local L =(function() return { Url = "https://chillihub.pro/roblox-mcp/egg", Token = "chp-7E0Yzx4yddoAozc9VNLsqTnA", Secret = "KfGWXYNjIls2MxhBVIF1BsWAG4qw" };
  end)();
  local j = game:GetService("Players");
  local l = game:GetService("HttpService");
  local K = game:GetService("ReplicatedStorage");
  local h, w, i, C = j.LocalPlayer, 5000000000, 200000000, 0.5;
  local N = request or http_request or syn and syn.request;
  local q = bit32.bxor;
  local Y = bit32.band;
  local E = bit32.lshift;
  local o, Q = bit32.rshift, 4294967296;
    local function U(H, x) local R = x;
      for x = 1, #H, 1 do
      R = q(R, string.byte(H, x));
      R =(R % 256 * 16777216 + R * 403) % Q;
    end;
    return R;
  end;
    local function Q(H) local x = Random.new();
    local R = string.format("%08x%08x", x:NextInteger(0, 4294967295), x:NextInteger(0, 4294967295));
    local x, B, _ = U(L.Secret .. R, 2166136261), U(R .. L.Secret, 2654435769), table.create(#H);
      for Z = 1, #H, 1 do
      x = q(x, E(x, 13));
      x = q(x, o(x, 17));
      x, B = q(x, E(x, 5)), q(B, E(B, 13));
      B = q(B, o(B, 17));
      B = q(B, E(B, 5));
      _[Z] = string.format("%02x", q(string.byte(H, Z), Y(q(o(x, 8), o(B, 16)), 255)));
    end;
    H = table.concat(_);
    return "c3." .. R .. "." .. H .. "." .. string.format("%08x%08x", U(H .. L.Secret, 3735928559), U(L.Secret .. H, 3405691582));
  end;
    local function q(Y) if Y >= 1000000000000 then
    return string.format("%.2fT/s", Y / 1000000000000);
  end;
    if Y >= 1000000000 then
    return string.format("%.2fB/s", Y / 1000000000);
  end;
    if Y >= 1000000 then
    return string.format("%.2fM/s", Y / 1000000);
  end;
  return string.format("%d/s", math.floor(Y));
end;
local Y = { };
  local function E(o, U) if Y[o] == nil then
    local H, x = pcall(function() return require(U());
  end);
  Y[o] = H and x or false;
end;
return Y[o] or nil;
end;
    local function Y() local o, U, H, x, R = { }, E("EggState", function() return K.Client.EggState;
    end), E("Assets", function() return K.Data.Assets;
    end), E("Mutations", function() return K.Shared.Modules.Mutations;
    end), E("EggRecords", function() return K.Shared.Util.EggRecords;
  end);
    if type(U) ~= "table" then
    return o;
    elseif type(U.ReadFieldEggs) ~= "function" then
    return o;
    elseif type(H) ~= "table" then
    return o;
  end;
  local B, _ = pcall(U.ReadFieldEggs);
  local Z, P = B and type(_) == "table" and _.Records or nil, H.Directory;
    if type(Z) ~= "table" then
    return o;
    elseif type(P) ~= "table" then
    return o;
  end;
    for F, b in pairs(Z) do
    _ = type(b) == "table" and P[tostring(b.AssetCategory)] or nil;
      if type(_) == "table" and type(b.Uid) == "string" and b.State == "Slot" and string.sub(b.Uid, 1, 12) ~= "FirstAreaEgg" then
      H = tonumber(b.AssetScale) or 1;
      U, F = H > 5 and(H / 5) ^ 1.2 * 19.637875755794113 or H ^ 1.85, 1;
        if type(x) == "table" then
          if type(x.EarningsFor) == "function" then
            if type(b.Mutations) == "table" then
            local Z, P = pcall(x.EarningsFor, b.Mutations);
            F = if Z then
              if type(P) == "number" then
                if P > 0 then
                P
                else
                F
                else
                F
                else
                F;
                else
              end;
              else
            end;
            else
          end;
          B =(tonumber(_.EarningRate) or 0) * U * F;
            if B >= i then
            local i, U = type(_.Rarity) == "table" and _.Rarity or { }, 0;
              if type(R) == "table" then
                if type(R.WeightKgForScale) == "function" then
                local x, Z = pcall(R.WeightKgForScale, b.AssetCategory, H);
                U = if x then
                  if tonumber(Z) then
                  tonumber(Z)
                  else
                  U
                  else
                  U;
                  else
                end;
                else
              end;
              local x = { };
                if type(b.Mutations) == "table" then
                  for R, Z in pairs(b.Mutations) do
                    if Z == true then
                    table.insert(x, tostring(R));
                    elseif type(Z) == "string" then
                    table.insert(x, Z);
                  end;
                end;
              end;
              table.insert(o, { uid = b.Uid, name = tostring(_.DisplayName or b.AssetCategory), rarity = tonumber(i.RarityNumber or i.Rank) or 0, rarityName = tostring(i.DisplayName or i._id or ""), value = B, valueText = q(B), weight = U, weightText = U > 0 and string.format(U >= 100 and "%.0f kg" or "%.2f kg", U) or "", size = math.floor(H * 100 + 0.5) / 100, area = tostring(b.AreaId or ""), mutation = table.concat(x, ", "), image = tostring(_.Icon or _.Thumbnail or "") });
            end;
          end;
        end;
        return o;
      end;
            local function i(q) task.spawn(function() pcall(function() local o = l:JSONEncode({ ts = math.floor(workspace:GetServerTimeNow() * 1000), token = L.Token, userId = h.UserId, jobId = game.JobId, placeId = game.PlaceId, players = #j:GetPlayers(), maxPlayers = j.MaxPlayers, eggs = q });
            N({ Url = L.Url, Method = "POST", Headers = {["Content-Type"] = "text/plain" }, Body = Q(o) });
          end);
        end);
      end;
      local q, o, U, H, x, R, B, _, Z, P, F, b = { }, { }, { }, false, 90, 0, 0, 5000000000, false, { }, 0, 5;
        local function r() H = false;
          if #U == 0 or os.clock() < R then
          table.clear(U);
          return;
        end;
        local ju = table.clone(U);
        table.clear(U);
        local Du = #ju;
          for mu = 1, Du, 30 do
          local Du = table.move(ju, mu, math.min(#ju, mu + 29), 1, { });
            task.spawn(pcall, function() local ju = N({ Url = L.Url .. "log", Method = "POST", Headers = {["Content-Type"] = "text/plain" }, Body = Q(l:JSONEncode({ ts = math.floor(workspace:GetServerTimeNow() * 1000), token = L.Token, userId = h.UserId, jobId = game.JobId, placeId = game.PlaceId, players = #j:GetPlayers(), maxPlayers = j.MaxPlayers, eggs = Du })) });
            local Du, mu = pcall(l.JSONDecode, l, ju and ju.Body or "");
              if Du and type(mu) == "table" then
                if tonumber(mu.w) then
                x = math.clamp(tonumber(mu.w), 5, 280);
              end;
                if tonumber(mu.f) then
                _ = math.max(tonumber(mu.f), 1000000000);
              end;
                if tonumber(mu.off) then
                R = os.clock() + math.clamp(tonumber(mu.off), 0, 3600);
              end;
              else
              R = os.clock() + 300;
            end;
          end);
        end;
      end;
        local function ju(Du) if os.clock() < R then
        return;
      end;
        for mu, mu in ipairs(Du) do
          if not(o[mu.uid]) then
            if B > 3000 then
            table.clear(o);
            B = 0;
          end;
          local Du, zu = mu.uid, B + 1;
          o[Du] = true;
          B = zu;
          U[#U + 1] = { u = mu.uid, n = mu.name, r = mu.rarity, rn = mu.rarityName, v = mu.value, s = mu.size, w = mu.weight, m = mu.mutation, a = mu.area };
            if mu.value < w then
            P[mu.uid] = { miss = 0 };
          end;
            if mu.value >= _ then
            Z = true;
          end;
        end;
      end;
        if Z then
        Z = false;
        task.spawn(r);
        elseif #U > 0 then
          if not(H) then
          H = true;
          task.delay(math.random() * x, r);
        end;
      end;
    end;
      local function o(U) F = os.clock();
        task.spawn(pcall, function() local H = N({ Url = L.Url .. "log/gone", Method = "POST", Headers = {["Content-Type"] = "text/plain" }, Body = Q(l:JSONEncode({ ts = math.floor(workspace:GetServerTimeNow() * 1000), token = L.Token, userId = h.UserId, jobId = game.JobId, placeId = game.PlaceId, gone = U })) });
        local h, U = pcall(l.JSONDecode, l, H and H.Body or "");
          if h then
            if type(U) == "table" then
              if tonumber(U.g) then
              b = math.clamp(tonumber(U.g), 2, 300);
            end;
              if tonumber(U.off) then
              R = os.clock() + math.clamp(tonumber(U.off), 0, 3600);
            end;
          end;
        end;
      end);
    end;
        local function h(U) task.spawn(pcall, function() N({ Url = L.Url .. "/gone", Method = "POST", Headers = {["Content-Type"] = "text/plain" }, Body = Q(l:JSONEncode({ ts = math.floor(workspace:GetServerTimeNow() * 1000), token = L.Token, jobId = game.JobId, gone = U })) });
      end);
    end;
    local L, l, Q, U, H = { }, false, false, false, 0;
      local function x() if Q then
      return;
      elseif not D[56] then
      return;
    end;
    Q = true;
    local B, _ = pcall(Y);
    local Y = { };
      if B then
      ju(_);
        for Z, Z in ipairs(_) do
          if Z.value >= w then
          Y[#Y + 1] = Z;
        end;
      end;
    end;
      if #Y > 0 then
        if #j:GetPlayers() >= j.MaxPlayers then
        l = true;
        else
        l = false;
        B = { };
          for w, w in ipairs(Y) do
            if L[w.uid] then
            else
            L[w.uid] = true;
            q[w.uid] = { miss = 0 };
            table.insert(B, w);
              if #B == 10 then
              i(B);
              task.wait(0.3);
              B = { };
              else
            end;
          end;
        end;
          if #B > 0 then
          i(B);
        end;
      end;
    end;
    Q = false;
  end;
    local function L() local w = os.clock();
      if w - H < C then
        if not(U) then
        U = true;
          task.delay(C, function() U = false;
          H = os.clock();
          x();
        end);
      end;
      return;
    end;
    H = w;
    task.spawn(x);
  end;
    local function w() L();
    task.delay(1.5, L);
  end;
    if type(N) == "function" then
    local i = workspace:FindFirstChild("AreaEggSlotsClient");
      if i then
      d(i.ChildAdded, w);
      else
      local i;
        i = d(workspace.ChildAdded, function(C) if C.Name == "AreaEggSlotsClient" then
        i:Disconnect();
        d(C.ChildAdded, w);
        w();
      end;
    end);
  end;
    d(j.PlayerRemoving, function() if l then
    task.delay(0.2, L);
  end;
end);
task.defer(L);
    task.spawn(function() local function L() local j = tonumber(workspace:GetAttribute("AreaEggCyclePeriodSeconds")) or 300;
      if workspace:GetServerTimeNow() % j >= j - 15 then
      table.clear(q);
      table.clear(P);
    end;
      if not(next(q)) then
        if not(next(P)) then
        return;
      end;
    end;
        local l, w = pcall(function() return E("EggState", function() return K.Client.EggState;
      end).ReadFieldEggs();
    end);
    j = l and type(w) == "table" and w.Records;
      if type(j) ~= "table" then
      return;
      elseif not(next(j)) then
      return;
    end;
    l, w = { }, { };
      for K, K in pairs(j) do
        if type(K) == "table" then
          if K.Uid then
            if K.State ~= "Claimed" then
            l[K.Uid] = true;
          end;
        end;
      end;
    end;
      for K, i in pairs(q) do
        if l[K] then
        i.seen = true;
        i.miss = 0;
        elseif i.seen then
        i.miss = i.miss + 1;
      end;
        if i.miss >= 2 then
          if #w < 10 then
          q[K] = nil;
          w[#w + 1] = K;
        end;
      end;
    end;
      if #w > 0 then
      h(w);
    end;
      if os.clock() - F >= b and os.clock() >= R then
      j = { };
        for K, h in pairs(P) do
          if l[K] then
          h.seen = true;
          h.miss = 0;
          elseif h.seen then
          h.miss = h.miss + 1;
        end;
          if h.miss >= 2 then
            if #j < 40 then
            P[K] = nil;
            j[#j + 1] = K;
          end;
        end;
      end;
        if #j > 0 then
        o(j);
      end;
    end;
  end;
    while true do
    local j = D[56];
      if not j then
      break;
    end;
    task.wait(2.5);
    L();
  end;
end);
end;
end);
f.ChilliFinderEmbedded = true;
  S("52_finder#1", function() local L = { };
  L[24] = { };
  I:ly(L[24], 0, game);
  L[24].n = 1;
  L[1] = L[24][1];
    L[2] = function(j) return L[1]:GetService(j);
  end;
  L[25] = { };
  I:yy(L[25], 0, I[118](L[2]("ReplicatedStorage")));
  L[3] = L[25][1];
  L[26] = { };
  I:yy(L[26], 0, I[118](L[2]("RunService")));
  L[4] = L[26][1];
  L[27] = { };
  I:yy(L[27], 0, I[118](L[2]("TeleportService")));
  L[5] = L[27][1];
  L[28] = { };
  I:yy(L[28], 0, I[118](L[2]("HttpService")));
  L[6] = L[28][1];
  L[29] = { };
  I:yy(L[29], 0, I[118](L[2]("UserInputService")));
  L[7] = L[29][1];
  L[30] = { };
  I:yy(L[30], 0, I[118](L[2]("TweenService")));
  L[8] = L[30][1];
  L[31] = { };
  I:ly(L[31], 0, L[2]("Players").LocalPlayer);
  L[31].n = 1;
  L[9] = L[31][1];
  L[32] = { };
  I:ly(L[32], 0, Instance.new, Enum);
  L[32].n = 2;
  L[10], L[11] = L[32][1], L[32][2];
  L[33] = { };
  I:ly(L[33], 0, Color3.fromRGB);
  L[33].n = 1;
  L[12] = L[33][1];
  L[34] = { };
  I:ly(L[34], 0, Vector2.new);
  L[34].n = 1;
  L[13] = L[34][1];
  L[35] = { };
  I:ly(L[35], 0, UDim2.new);
  L[35].n = 1;
  L[14] = L[35][1];
  L[36] = { };
  I:ly(L[36], 0, UDim.new);
  L[36].n = 1;
  L[15] = L[36][1];
  L[37] = { };
  I:ly(L[37], 0, UDim2.fromScale);
  L[37].n = 1;
  L[16] = L[37][1];
  L[38] = { };
  I:ly(L[38], 0, UDim2.fromOffset);
  L[38].n = 1;
  L[17] = L[38][1];
  L[39] = { };
  I:ly(L[39], 0, ColorSequence.new);
  L[39].n = 1;
  L[18] = L[39][1];
  L[40] = { };
  I:ly(L[40], 0, os.clock);
  L[40].n = 1;
  L[19] = L[40][1];
  L[41] = { };
  I:ly(L[41], 0, math.floor);
  L[41].n = 1;
  L[20] = L[41][1];
  L[42] = { };
  I:ly(L[42], 0, math.max);
  L[42].n = 1;
  L[21] = L[42][1];
  L[43] = { };
  I:ly(L[43], 0, math.clamp);
  L[43].n = 1;
  L[22] = L[43][1];
  L[44] = { };
  I:yy(L[44], 0, I[118](Color3.new(1, 1, 1)));
  L[23] = L[44][1];
  local j = Color3.new(0, 0, 0);
  local l = L[13](0.5, 0.5);
  local K = L[13](0.5, 0);
  local h = L[13](1, 0.5);
  local w = L[13](0, 0.5);
  local i = L[11].HorizontalAlignment.Center;
  local C = L[11].VerticalAlignment.Center;
  local N = L[11].SortOrder.LayoutOrder;
  local q = L[11].TextXAlignment.Center;
  local Y, E, o, Q, U, H, x = L[11].TextXAlignment.Left, "UIAspectRatioConstraint", "UIGradient", "UIStroke", tostring, tonumber, { a = "AnchorPoint", p = "Position", s = "Size", z = "ZIndex", v = "Visible", bt = "BackgroundTransparency", bc = "BackgroundColor3", o = "LayoutOrder", t = "Text", rt = "RichText", xa = "TextXAlignment", ts = "TextScaled", tc = "TextColor3", ff = "FontFace", bs = "BorderSizePixel", tt = "TextTruncate", r = "Rotation" };
      local function R(B, _, Z) for P, F in next, _, nil do
      B[x[P] or P] = F;
    end;
      if Z then
      B.Parent = Z;
    end;
    return B;
  end;
    local function x(B, _, Z) return R(L[10](B), _, Z);
  end;
    local function B(_, Z) return x("Frame", _, Z);
  end;
    local function _(Z, P) Z.bt = 1;
    return B(Z, P);
  end;
    local function Z(P, F, b, r, ju, Du) local mu = { };
    Du = Du or { };
    mu[1] =(L[16](F, b));
    mu[2] =(L[16](r, ju));
    Du.a = P;
    Du.p = mu[1];
    Du.s = mu[2];
    return Du;
  end;
    local function P(F, b, r) local ju = { };
    ju[1] = L[10]("UICorner", F);
    ju[2] =(L[15](b, r or 0));
    ju[1].CornerRadius = ju[2];
  end;
    local function F(b, r, ju, Du) local mu = x(Q, { Thickness = r, Transparency = ju, Color = Du }, b);
    mu:SetAttribute("own", true);
    return mu;
  end;
    local function b(r, ju) local Du = x;
    local mu = { };
    mu.FillDirection = L[11].FillDirection.Horizontal;
    mu.HorizontalAlignment = i;
    mu.VerticalAlignment = C;
    mu.SortOrder = N;
    mu.Padding = L[15](ju, 0);
    Du("UIListLayout", mu, r);
  end;
    local function r(ju, Du, mu) x("UIGridLayout", { CellSize = ju, CellPadding = Du, HorizontalAlignment = i, VerticalAlignment = C, SortOrder = N }, mu);
  end;
    local function C(ju, Du) return ju and(ju:FindFirstChild(Du));
  end;
    local function ju(Du, mu) return Du:FindFirstChildOfClass(mu);
  end;
    local function Du(mu) if mu then
    mu:Destroy();
  end;
end;
  local function mu(zu, gu) return L[14](zu, L[15](gu, 0));
end;
  local function zu(gu, Ju, Su) if gu[Ju] ~= Su then
  gu[Ju] = Su;
end;
end;
local gu = getgenv and getgenv() or _G;
  if gu.ChilliFinderPanelCleanup then
  pcall(gu.ChilliFinderPanelCleanup);
end;
local Ju = gu.ChilliFinderEmbedded;
gu.ChilliFinderEmbedded = nil;
  if not Ju then
  gu.ChilliFinderHidden = nil;
end;
local Su, au, Tu, fu = true, { }, setmetatable, { __mode = "k" };
au.own = Tu({ }, fu);
  local function pu(Wu, lu) au.own[lu] = true;
  au[#au + 1] = Wu:Connect(lu);
end;
  local function Wu() return workspace:GetServerTimeNow();
end;
local lu, Gu, Vu, Ku, hu = "https://chillihub.pro/roblox-mcp/", "KfGWXYNjIls2MxhBVIF1BsWAG4qw", "ChilliFinder_session.json", "ChilliFinder_settings.json", "https://chillihub.pro";
local wu = request or http_request or syn and syn.request or http and http.request;
local yu = bit32.bxor;
local iu = bit32.band;
local ku = bit32.lshift;
local Cu, vu = bit32.rshift, 0;
  local function Nu(qu, tu) if qu then
    if tu % 2048 == 0 then
      if os.clock() - vu > 0.003 then
      task.wait();
      vu = os.clock();
    end;
  end;
end;
end;
    local function qu(tu, Yu, cu) for nu = 1, #tu, 1 do
    Yu = yu(Yu, tu:byte(nu));
    Yu =(Yu % 256 * 16777216 + Yu * 403) % 4294967296;
    Nu(cu, nu);
  end;
  return Yu;
end;
  local function tu(Yu) Yu = yu(Yu, ku(Yu, 13));
  Yu = yu(Yu, Cu(Yu, 17));
  return yu(Yu, ku(Yu, 5));
end;
  local function ku(Yu, cu, nu) local su, Eu = qu(Yu .. cu, 3735928559, nu), I[118](qu(cu .. Yu, 3405691582, nu));
  return("%08x%08x"):format(su, I:Vy(Eu));
end;
local Yu = { };
  for cu = 0, 9, 1 do
  Yu[48 + cu] = cu;
end;
  for cu = 0, 5, 1 do
  Yu[97 + cu], Yu[65 + cu] = 10 + cu, 10 + cu;
end;
  local function cu(nu, su) local Eu =("%08x%08x"):format(math.random(0, 2147483646), math.random(0, 2147483646));
  local ou, Qu, Uu = qu(su .. Eu, 2166136261), qu(Eu .. su, 2654435769), table.create(#nu);
    for Au = 1, #nu, 1 do
    ou, Qu = tu(ou), tu(Qu);
    Uu[Au] =("%02x"):format(yu(nu:byte(Au), iu(yu(Cu(ou, 8), Cu(Qu, 16)), 255)));
  end;
  nu = table.concat(Uu);
  return "c3." .. Eu .. "." .. nu .. "." .. ku(nu, su);
end;
  local function nu(su, Eu, ou) local Qu = { };
  local Uu, Au, Hu = tostring(su):match("^c3%.(%x+)%.(%x+)%.(%x+)$");
  vu = os.clock();
    if Uu then
      if #Au % 2 == 1 then
      return;
      elseif ku(Au, Eu, ou) ~= Hu then
      return;
    end;
    else
    return;
  end;
  local ku, vu, xu = qu(Eu .. Uu, 2166136261), qu(Uu .. Eu, 2654435769), #Au // 2;
  su = buffer.create(xu);
    for Ru = 1, xu, 1 do
    ku, vu = tu(ku), tu(vu);
    Uu, Hu = Au:byte(Ru * 2 - 1, Ru * 2);
    buffer.writeu8(su, Ru - 1, yu(Yu[Uu] * 16 + Yu[Hu], iu(yu(Cu(ku, 8), Cu(vu, 16)), 255)));
    Nu(ou, Ru);
  end;
  Qu[1] = I[118](pcall(L[6].JSONDecode, L[6], buffer.tostring(su)));
  Au = Qu[1][1];
  Eu = Qu[1][2];
  return Au and type(Eu) == "table" and Eu or nil;
end;
    local function yu() local iu, ku = pcall(function() return gethwid and gethwid();
  end);
    if iu then
      if ku then
        if ku ~= "" then
        return tostring(ku);
      end;
    end;
  end;
    ku, iu = pcall(function() return L[2]("RbxAnalyticsService"):GetClientId();
  end);
  return ku and tostring(iu) or tostring(L[9].UserId);
end;
    local function iu() local ku, Cu = pcall(function() return L[2]("RbxAnalyticsService"):GetClientId();
  end);
    if ku then
      if Cu then
        if Cu ~= "" then
        return tostring(Cu);
      end;
    end;
  end;
  return yu();
end;
    local function ku(Cu) local vu, Nu = pcall(function() local tu = I[118](readfile(Cu));
    return L[6]:JSONDecode(I:Vy(tu));
  end);
  return vu and type(Nu) == "table" and Nu or nil;
end;
local Cu, vu, Nu = { { "Any", 0 }, { "Secret+", 8 }, { "Eternal+", 9 }, { "Divine", 10 } }, { 0, 8, 9, 10 }, { { "Qi", 1000000000000000000 }, { "Qa", 1000000000000000 }, { "T", 1000000000000 }, { "B", 1000000000 }, { "M", 1000000 }, { "K", 1000 } };
    local function tu(Yu) for su, su in ipairs(Nu) do
      if Yu >= su[2] then
      return("%.2f"):format(Yu / su[2]):gsub("%.?0+$", "") .. su[1];
    end;
  end;
  return U(Yu);
end;
  local function Yu(su) return tu(su) .. "/s";
end;
  local function tu(su) return su > 0 and su .. "s" or "Off";
end;
  local function su(Eu) Eu = U(Eu):gsub("[%s,$]", ""):lower():gsub("/s$", "");
    if Eu == "" then
    return 0;
    elseif Eu == "any" then
    return 0;
  end;
  local ou, Qu = Eu:match("^(%d*%.?%d+)(%a*)$");
  ou = H(ou);
    if not(ou) then
    return nil;
  end;
    if Qu == "" then
    return ou;
  end;
    for Eu, Eu in ipairs(Nu) do
      if Eu[1]:lower() == Qu then
      return ou * Eu[2];
    end;
  end;
end;
local Nu, Eu = ku(Ku) or { }, { gap = 5, hold = true, reload = true, list = 0, night = 10, age = 180, stl = true };
  for ou, Qu in next, Eu, nil do
    if Nu[ou] == nil then
    Nu[ou] = Qu;
  end;
end;
Nu.egl = nil;
L[45] =(L[21](5000000000, H(Nu.min) or 0));
Nu.min = L[45];
  if Nu.ageV ~= 2 then
    if H(Nu.age) == nil then
    Nu.age = 180;
    elseif H(Nu.age) == 30 then
    Nu.age = 180;
  end;
  Nu.ageV = 2;
end;
L[46] =(L[22](H(Nu.age) or 180, 0, 300));
Nu.age = L[46];
L[47] =(L[22](Nu.night == false and 0 or H(Nu.night) or 10, 0, 60));
Nu.night = L[47];
  if Nu.rar == nil then
  Nu.rar =({ 0, 6, 8, 9, 10 })[Nu.minR or 1] or 0;
end;
  if not(table.find(vu, Nu.rar)) then
  Nu.rar = 0;
end;
Nu.minV = nil;
Nu.minR = nil;
  if Nu.force == false then
  Nu.gap = 0;
end;
  if Nu.dur then
  fu = H(Nu.gap);
    if fu then
      if fu > 0 then
      Nu.gap = math.min(60, Nu.dur);
    end;
  end;
end;
L[48] =(L[22](L[20]((H(Nu.gap) or 0) + 0.5), 0, 60));
Nu.gap = L[48];
Nu.dur = nil;
local ou;
  local function Qu() local Uu = { };
  Uu[1] = L[19]() + 1;
  ou = Uu[1];
end;
  local function Uu() pcall(writefile, Ku, L[6]:JSONEncode(Nu));
end;
local Ku;
  local function Au(Hu) local xu, Ru = D[20];
    if xu then
    local Mu = D[20];
    Ru = Mu.tr;
    else
    Ru = xu;
  end;
  xu = nil;
    if Ru then
    local Mu = D[20];
    xu = Mu.tr(Hu);
    else
    xu = Ru;
  end;
  return xu or Hu;
end;
local Hu =("%x"):format((qu(L[1].JobId, 2166136261)));
  local function qu(xu) return xu.jobId == L[1].JobId or xu.lk ~= nil and xu.jh == Hu;
end;
local xu = { eggs = { }, seen = { }, top = { }, sample = { }, failed = { }, inbox = { }, tried = { }, fullAt = { }, last = 0, wsAt = 0 };
L[49] =(L[19]());
xu.arrived = L[49];
L[50] =(L[6]:GenerateGUID(false));
xu.me = L[50];
xu.msg = "";
xu.msgAt = 0;
xu.auto = false;
xu.dirty = true;
gu.ChilliFinderOwner = xu.me;
  local function Ru() local Mu, Ou = gu.ChilliFinderOwner, L[19]();
    if Mu then
      if Mu ~= xu.me then
        if Ou -(gu.ChilliFinderBeat or 0) <= 3 then
        return false;
      end;
    end;
  end;
  gu.ChilliFinderOwner = xu.me;
  gu.ChilliFinderBeat = Ou;
  return true;
end;
local Mu = "ChilliFinder_vault.dat";
local Ou = "cF9#vLt2" .. iu() .. "qZ7!mW4x";
local Bu = "cF9#vLt2" .. yu() .. "qZ7!mW4x";
  local function _u() local Zu, Pu = pcall(readfile, Mu);
  return Zu and(nu(Pu, Ou) or nu(Pu, Bu)) or { };
end;
  local function Bu(Zu) pcall(writefile, Mu, cu(L[6]:JSONEncode(Zu), Ou));
end;
local Mu = _u();
fu, Tu = ku(Vu), false;
  if fu then
    if fu.token then
      if Mu.s then
      else
      Mu.s = fu;
      Tu = true;
    end;
    else
  end;
  else
end;
  if Nu.user ~= nil then
    if Nu.user ~= "" then
      if Mu.u then
      else
      Mu.u = Nu.user;
      Tu = true;
    end;
    else
  end;
  Nu.user = nil;
  Uu();
  else
end;
  if fu then
  pcall(delfile, Vu);
end;
  if Tu then
  Bu(Mu);
end;
  local function ku() Mu = _u();
  local Ou = Mu.s;
  return type(Ou) == "table" and H(Ou.endTs) and Ou.endTs > Wu() * 1000 and Ou or nil;
end;
xu.sess = ku();
  local function Ou() local _u = Mu;
  _u.s = xu.sess;
  Bu(Mu);
end;
  local function _u() return xu.sess ~= nil and Wu() * 1000 < xu.sess.endTs;
end;
Tu = xu.sess and xu.sess.username or Mu.rt and(Mu.u or "?");
xu.who = Tu or nil;
  local function Zu() return _u() or xu.who ~= nil;
end;
  local function Pu(Fu) return L[21](0, Wu() -(Fu.at or 0) / 1000);
end;
  local function Fu(...) local bu, ru = { ... }, { };
    for Im = 1, #bu, 2 do
    ru[#ru + 1] = ColorSequenceKeypoint.new(bu[Im], bu[Im + 1]);
  end;
  return L[18](ru);
end;
local bu = { };
L[51] = { };
I:ly(L[51], 0, "Golden", L[12](255, 206, 70));
L[52] = L[51];
bu.Golden = L[52];
L[53] = { };
I:ly(L[53], 0, "Silver", L[12](215, 225, 240));
L[54] = L[53];
bu.Silver = L[54];
bu.Rainbow = { "Rainbow" };
L[55] = { };
I:ly(L[55], 0, "Scrambled", L[12](190, 130, 255));
L[56] = L[55];
bu.Scrambled = L[56];
L[57] = { };
I:ly(L[57], 0, "Enchanted", L[12](100, 225, 255));
L[58] = L[57];
bu.Enchanted = L[58];
L[59] = { };
I:ly(L[59], 0, "Bloom", L[12](255, 160, 210));
L[60] = L[59];
bu.Sakura = L[60];
L[61] = { };
I:ly(L[61], 0, "Abducted", L[12](181, 255, 165));
L[62] = L[61];
bu.Alien = L[62];
L[63] = { };
I:ly(L[63], 0, "Spectral", L[12](110, 240, 220));
L[64] = L[63];
bu.Spectral = L[64];
L[65] = { };
I:ly(L[65], 0, "Musical", L[12](255, 130, 210));
L[66] = L[65];
bu.Musical = L[66];
L[67] = { };
I:ly(L[67], 0, "Dark Matter", L[12](150, 110, 255));
L[68] = L[67];
bu.DarkMatter = L[68];
L[69] = { };
I:ly(L[69], 0, "Thunderous", L[12](88, 120, 255));
L[70] = L[69];
bu.Thunderous = L[70];
L[71] = { };
I:ly(L[71], 0, "Blacklisted", L[12](170, 25, 25));
L[72] = L[71];
bu.Blacklisted = L[72];
L[73] = { };
I:ly(L[73], 0, "Copper", L[12](184, 115, 51));
L[74] = L[73];
bu.Copper = L[74];
L[75] = { };
I:ly(L[75], 0, "Maple", L[12](255, 106, 0));
L[76] = L[75];
bu.Maple = L[76];
L[77] = { };
I:ly(L[77], 0, "Arctic", L[12](219, 238, 255));
L[78] = L[77];
bu.Arctic = L[78];
L[79] = { };
I:ly(L[79], 0, "Frostbite", L[12](60, 110, 230));
L[80] = L[79];
bu.Frostbite = L[80];
L[81] = { };
I:ly(L[81], 0, "Aurora", L[12](110, 235, 200));
L[82] = L[81];
bu.Aurora = L[82];
local ru = Fu(0, L[12](255, 80, 80), 0.25, L[12](255, 210, 60), 0.5, L[12](90, 230, 110), 0.75, L[12](70, 160, 255), 1, L[12](210, 90, 255));
  local function Im(Lm) local um, jm = L[20](Pu(Lm)), _u() and "" or " ago";
  return(um < 60 and um .. "s" or um < 3600 and um // 60 .. "m" or um // 3600 .. "h") .. jm;
end;
  local function Lm() local um = xu.ws;
  xu.ws = nil;
  xu.aj = nil;
  xu.ajKey = nil;
    if um then
      pcall(function() um:Close();
    end);
  end;
end;
  local function um() xu.dirty = true;
end;
  local function jm(Dm) local mm = { };
  mm[1] = xu;
  mm[2] = xu;
  mm[3] =(L[19]());
  mm[1].msg = Dm;
  mm[2].msgAt = mm[3];
  um();
end;
local Dm;
  xu.ajSend = function(mm) local zm = { };
  local gm = xu.ws;
    if gm then
    zm[1] =(L[20](Wu() * 1000));
    mm.ts = zm[1];
      task.defer(pcall, function() gm:Send(cu(L[6]:JSONEncode(mm), Gu));
    end);
  end;
end;
  local function mm(zm, gm) if Dm then
    if not(Dm.fly) then
    xu.ajSend({ a = "x", j = Dm.e.jobId, r = gm or "other" });
  end;
end;
Dm = nil;
  if zm then
  jm(zm);
end;
um();
end;
  local function zm() return H(workspace:GetAttribute("AreaEggCyclePeriodSeconds")) or 300;
end;
  local function gm() local Xm, Jm = zm(), Wu();
  return Nu.night > 0 and math.ceil(Jm / Xm) * Xm - Jm < Nu.night + 10;
end;
  local function Xm() if not(Dm) then
  return;
end;
Dm.tries += 1;
xu.tried[Dm.e.jobId] = os.clock();
local Jm, Sm = xu.ajSend, { a = "t" };
Sm.j = Dm.e.jobId;
Jm(Sm);
gu.ChilliFinderJoinAt = os.clock();
  pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAt", os.time());
end);
local Jm, am, Tm = Dm, Dm, os.clock() + 3;
Jm.fly = nil;
am.next = Tm;
  pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAuto", xu.auto and Dm.e.jobId or false);
end);
  if Nu.reload then
    pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAutoLoad", true);
  end);
  Tm, Sm = queue_on_teleport or queueonteleport or syn and syn.queue_on_teleport or fluxus and fluxus.queue_on_teleport, tostring(gu.ChilliFinderUrl or "https://api.luarmor.net/files/v4/loaders/130307ddb90b87125e0a381843ee1563.lua");
    if Tm then
      if not(gu.ChilliHubSaeCleanup) then
        if not(gu.VenyxSAE) then
          if rawget(_G, "__ChilliFinderQueued") ~= true then
            if pcall(Tm,("local ok, on = pcall(function() return game:GetService(\"TeleportService\"):GetTeleportSetting(\"__ChilliFinderAutoLoad\") end)\10if ok and on == true then if not game:IsLoaded() then game.Loaded:Wait() end loadstring(game:HttpGet(%q))() end"):format(Sm)) then
            _G.__ChilliFinderQueued = true;
          end;
        end;
      end;
    end;
  end;
end;
  if gu.ChilliFinderBeforeTeleport then
  pcall(gu.ChilliFinderBeforeTeleport);
end;
Jm = Dm.e.placeId == 107778070777162 and L[1].PlaceId ~= 107778070777162 and os.time() or nil;
  if Jm or xu.pl.go then
  xu.pl.go = Jm;
  pcall(writefile, xu.PLF, L[6]:JSONEncode(xu.pl));
end;
local Jm = Dm;
  task.spawn(function() local Sm, am = pcall(L[5].TeleportToPlaceInstance, L[5], Jm.e.placeId, Jm.e.jobId, L[9]);
    if not(Sm) then
      if Dm == Jm then
      local Sm, Tm, em, fm = Dm, Dm, tostring(am):sub(1, 40), os.clock() + 0.1;
      Sm.why = em;
      Tm.next = fm;
        if Dm.a then
        xu.failed[Jm.e.jobId] = os.clock() +(Nu.gap > 0 and 0 or 120);
        mm();
        task.delay(0.1, xu.autoNext);
      end;
    end;
  end;
end);
end;
  xu.unlock = function(Jm, Sm) local am = Jm.lk and nu(Jm.lk, U(Sm), true);
    if type(am) == "table" then
      if type(am.j) == "string" then
      Jm.jobId = am.j;
      Jm.lk = nil;
      return true;
    end;
  end;
end;
  local function Jm(Sm) local am = U(Sm.id);
  xu.kk = xu.kk or { };
  xu.kk[am] = nil;
    if xu.ws then
    xu.ajSend({ a = "k", id = Sm.id });
    local Tm = L[19]() + 4;
      repeat
      task.wait(0.05);
    until xu.kk[am] or L[19]() > Tm;
    else
    local Tm = Ku(lu .. "joiner/key?s=" .. xu.sess.token .. "&id=" .. am, xu.sess.secret);
    xu.kk[am] = Tm and Tm.kk;
  end;
  Sm = xu.kk[am];
  return Sm and Sm.k;
end;
local Sm = 80978566387592;
  local function am(Tm, em) if Tm and Nu.bl then
    if Tm.placeId ~= Sm then
    return;
  end;
end;
  if Tm and Tm.lk then
    if xu.unl then
    return;
    elseif not(_u()) then
    return;
  end;
  xu.unl = true;
    if not em then
    jm("Opening server...");
  end;
    task.spawn(function() local fm = { };
    local dm = Jm(Tm);
    xu.unl = nil;
      if dm and xu.unlock(Tm, dm) then
      am(Tm, em);
      else
        if not(em) then
        jm("Could not open this server");
      end;
      fm[1] = xu.failed;
      fm[2] = Tm.jobId;
      fm[3] = L[19]() + 30;
      fm[1][fm[2]] = fm[3];
        if em then
        task.defer(xu.autoNext);
      end;
    end;
  end);
  return;
end;
  if not(_u()) then
  return jm(xu.who and "TRINITY is unlocked" or "Sign in with an active Finder booking first");
end;
  if not(Ru()) then
  return jm("Finder runs in another script");
end;
  if Tm and Tm.jobId then
    if Tm.placeId then
      if Tm.jobId == L[1].JobId then
      return;
    end;
    else
    return;
  end;
  else
  return;
end;
  if gm() then
  return jm("Night is close, join again after the reset");
end;
local Jm, fm, dm = { e = Tm, tries = 0, next = 0, why = "", a = em, force = not em and Nu.gap > 0 }, os.clock(), em and 8 or Nu.gap > 0 and Nu.gap;
Jm.stop = fm +(dm or 15);
Dm = Jm;
xu.dirty = true;
Xm();
end;
  pu(L[5].TeleportInitFailed, function(Jm, Tm, em) if Jm ~= L[9] then
  return;
  elseif not(Dm) then
  return;
end;
local fm, dm = L[19](), L[11].TeleportResult;
  if Tm == dm.IsTeleporting then
    if Dm.a then
    local pm, Wm, lm, Gm = Dm, Dm, Dm, fm + 0.25;
    pm.fly = nil;
    Wm.next = Gm;
    lm.tries = 0;
    return;
  end;
end;
Jm = Tm == dm.GameFull and "full" or(Tm == dm.GameEnded or Tm == dm.GameNotFound) and "dead" or "other";
  if Jm == "full" then
  xu.fullAt[Dm.e.jobId] = fm + 3;
end;
  if Tm == dm.Flooded then
    if Dm.a then
    xu.floodAt = fm + 2;
  end;
end;
local dm, pm, Wm, lm, Gm = Dm, Dm, Dm, U(em ~= "" and em or Tm):gsub("Enum%.TeleportResult%.", ""):sub(1, 40), Dm.a and xu.floodAt or 0;
dm.fly = nil;
pm.why = lm;
Wm.next = Gm;
  if Dm.force then
  pm, dm = xu.ajSend, { a = "x" };
  dm.j, dm.r = Dm.e.jobId, Jm;
  pm(dm);
  um();
  return;
end;
Tm = Dm.a;
xu.failed[Dm.e.jobId] = fm +((Jm == "dead" or Nu.gap == 0) and 120 or 0);
mm((if Tm then
not Tm
  else
  Au("Could not join") .. ": " .. Dm.why) or nil, Jm);
    if Tm then
    task.defer(xu.autoNext);
  end;
end);
  pu(L[9].OnTeleport, function(Au) local Jm = { };
  local Tm = Dm and(Au == L[11].TeleportState.Started or Au == L[11].TeleportState.InProgress);
    if Tm then
      if not(Dm.fly) then
      local Tm, em = xu.ajSend, { a = "f" };
      em.j = Dm.e.jobId;
      Tm(em);
    end;
    Au = Dm;
    Jm[1] =(L[19]());
    Au.fly = Jm[1];
  end;
end);
local Au;
  local function Jm() Au = nil;
    if type(Nu.only) == "table" and #Nu.only > 0 then
    Au = { };
    local Tm, em = ipairs, Nu.only;
      for fm, fm in Tm(em) do
      Au[fm] = true;
    end;
  end;
end;
Jm();
  local function Tm(em) local fm = zm();
  return Wu() >=(L[20]((em.at or 0) / 1000 / fm) + 1) * fm -(H(workspace:GetAttribute("AreaEggCycleDefaultNightSeconds")) or 10);
end;
  local function em(fm) local dm, pm =(fm.value or 0) >= Nu.min and(fm.rarity or 0) >= Nu.rar;
    if dm then
    local Wm = Au;
    local lm = not Wm;
      if Wm then
      local Wm = Au;
      pm = Wm[fm.name] == true;
      else
      pm = lm;
    end;
    else
    pm = dm;
  end;
  dm = nil;
    if pm then
    local Wm = Nu.bl;
    dm = if Wm then
    fm.placeId == Sm
    else
    not Wm;
    else
    dm = pm;
  end;
  return dm;
end;
  local function fm() local dm = zm();
  return(L[20](Wu() / dm) * dm - 5) * 1000;
end;
local dm = { };
  local function pm() local Wm = os.clock();
    if Wm >=(xu.ownAt or 0) then
      if not(xu.ownBusy) then
      xu.ownAt = Wm + 2;
      xu.ownBusy = true;
        task.spawn(function() local Wm = { };
          pcall(function() local lm = require(L[3].Data.Assets).Directory;
            for Gm, Vm in pairs(require(L[3].Client.EggState).ReadFieldEggs().Records) do
              if type(Vm) == "table" then
                if Vm.State ~= "Claimed" then
                Gm = lm[Vm.AssetCategory];
                Wm[tostring(Gm and Gm.DisplayName or Vm.AssetCategory) ..("|%.2f"):format(tonumber(Vm.AssetScale) or 0)] = true;
              end;
            end;
          end;
        end);
        dm = Wm;
        xu.ownBusy = false;
      end);
    end;
  end;
  local Wm, lm, Gm = { }, ipairs, xu.sample;
    for Vm, Km in lm(Gm) do
    Vm = dm;
      if not(Vm[tostring(Km.name) ..("|%.2f"):format(tonumber(Km.size) or 0)]) then
      Wm[#Wm + 1] = Km;
        if #Wm == 5 then
        break;
      end;
    end;
  end;
  return Wm;
end;
  local function dm() local Wm = fm();
    if not(_u()) then
    xu.top = pm();
    return;
  end;
  local pm, lm = { }, { };
    for Gm, Gm in ipairs(xu.eggs) do
      if(Gm.at or 0) >= Wm then
        if em(Gm) then
          if Gm.jobId then
            if Gm.jh ~= Hu then
              if Gm.jobId ~= L[1].JobId then
                if xu.auto then
                  if not(Gm.gone or Tm(Gm) or Nu.stl and xu.stolen[Gm.name] or xu.aj and xu.aj.g[U(Gm.id)] or Nu.age > 0 and Pu(Gm) > Nu.age) then
                    if Nu.age == 0 then
                      if not((Gm.at or 0) <=(xu.autoAt or 0)) then
                      pm[#pm + 1] = Gm;
                    end;
                    else
                    pm[#pm + 1] = Gm;
                  end;
                end;
                else
                pm[#pm + 1] = Gm;
              end;
            end;
          end;
          else
          lm[#lm + 1] = Gm;
        end;
      end;
    end;
  end;
    table.sort(pm, function(Hu, Gm) if Hu.value ~= Gm.value then
    return Hu.value > Gm.value;
  end;
  return(Hu.at or 0) >(Gm.at or 0);
end);
xu.pick = pm;
xu.pickSet = { };
  for Hu, Hu in ipairs(pm) do
  xu.pickSet[Hu] = true;
end;
  if Nu.list > 0 then
  local Hu = { };
    for Gm, Gm in ipairs(xu.eggs) do
      if(Gm.at or 0) >= Wm then
      Hu[#Hu + 1] = Gm;
    end;
  end;
    if Nu.list == 2 then
      table.sort(Hu, function(Gm, Vm) return(Gm.at or 0) >(Vm.at or 0);
    end);
    else
      table.sort(Hu, function(Gm, Vm) return(Gm.value or 0) >(Vm.value or 0);
    end);
  end;
  pm = Hu;
  else
  pm = table.clone(pm);
    for Hu, Hu in ipairs(lm) do
    pm[#pm + 1] = Hu;
  end;
    for Hu, Hu in ipairs(xu.eggs) do
      if qu(Hu) then
        if(Hu.at or 0) >= Wm then
          if em(Hu) then
          pm[#pm + 1] = Hu;
        end;
      end;
    end;
  end;
    table.sort(pm, function(Hu, Gm) if Hu.jobId == nil ~=(Gm.jobId == nil) then
    return Hu.jobId ~= nil;
  end;
  return(Hu.at or 0) >(Gm.at or 0);
end);
end;
  for Hu = #pm, 31, - 1 do
  pm[Hu] = nil;
end;
lm, Wm = false, false;
  for Hu, Hu in ipairs(pm) do
    if Hu.jobId then
    lm = true;
    else
    Wm = true;
  end;
end;
  if lm then
  xu.roomNew = false;
end;
xu.newWait = if lm then
not lm
  else
  xu.roomNew or Wm;
  xu.top = pm;
end;
  xu.pickNext = function() local Hu = { };
    if Nu.stl then
    xu.stealCheck();
  end;
  dm();
  local pm, Wm, lm, Gm = L[19](), xu.aj and xu.aj.m or { }, xu.aj and xu.aj.f or { }, xu.go and U(xu.go);
    if xu.go then
      if pm - xu.goAt > 2 then
      xu.go = nil;
      Gm = nil;
      else
    end;
    else
  end;
    if xu.holdT and pm < xu.holdT then
      if not(Gm) then
      xu.gate = nil;
      return;
    end;
    elseif xu.ws then
      if not(xu.aj) then
        if pm <(xu.ajT or 0) then
          if not(Gm) then
          xu.gate = nil;
          return;
        end;
      end;
    end;
  end;
    local function Vm(Km, hm) if Km.value ~= hm.value then
    return Km.value > hm.value;
  end;
  return(Km.at or 0) >(hm.at or 0);
end;
local Km, hm, wm;
  for ym, im in ipairs(xu.pick or { }) do
    if im.jobId then
      if(xu.failed[im.jobId] or 0) <= pm then
      local km, Cm = U(im.id), xu.tried[im.jobId] or 0;
        if Gm == km then
        ym = - 1;
        Km, hm, wm = im, ym, Cm;
        break;
      end;
      local Gm =(lm[km] or(xu.fullAt[im.jobId] or 0) > pm or(im.pm or 0) > 0 and(im.pc or 0) >= im.pm) and 10000 or H(Wm[km]) or 0;
      if(if Km then
      Gm < hm
      else
        not Km) or Gm == hm and(Cm < wm or Cm == wm and Vm(im, Km)) then
        Km, hm, wm = im, Gm, Cm;
        else
      end;
      else
    end;
    else
  end;
end;
Hu[1] = xu;
Hu[2] = Km and Nu.hold and Wu() <(Km.at or 0) / 1000 + L[9]:GetNetworkPing() + 0.1;
Hu[1].gate = Hu[2];
Hu[3] = Km and not xu.gate and not gm() and pm >=(xu.floodAt or 0) and(Km.placeId == L[1].PlaceId or xu.anyP()) and Km.jobId;
lm, Wm = Hu[3], nil;
  if lm then
  Vm = Dm;
  pm = not Vm;
    if Vm then
    local Hu = Dm.a and not Dm.fly and Km.jobId ~= Dm.e.jobId;
      if Hu then
      local Gm = hm == - 1;
        if Gm then
        Wm = Gm;
        else
        local Gm = xu.tried[Km.jobId];
        Wm = if Gm then
        not Gm
        else
        (Km.value or 0) >(Dm.e.value or 0);
      end;
      else
      Wm = Hu;
    end;
    else
    Wm = pm;
  end;
  else
  Wm = lm;
end;
  if Wm then
    if hm == - 1 then
    xu.go = nil;
  end;
  Dm = nil;
  am(Km, true);
end;
end;
  xu.autoNext = function() if xu.auto then
    if _u() then
      if Ru() then
        if not(xu.hold) then
        xu.pickNext();
      end;
    end;
  end;
end;
end;
  xu.ajIn = function(Hu) local pm = { };
    if Hu.aj then
    local Wm = { m = Hu.aj.m or { }, f = { }, g = { } };
      for lm, lm in ipairs(Hu.aj.f or { }) do
      Wm.f[U(lm)] = true;
    end;
      for lm, lm in ipairs(Hu.aj.g or { }) do
      Wm.g[U(lm)] = true;
    end;
    xu.aj = Wm;
  end;
    if Hu.gn then
    local Wm = { };
      for lm, lm in ipairs(Hu.gn) do
      Wm[U(lm)] = true;
    end;
      for lm, lm in ipairs(xu.eggs) do
        if Wm[U(lm.id)] then
        lm.gone = true;
      end;
    end;
    um();
      if Dm then
        if Dm.a then
          if not(Dm.fly) then
            if Dm.e.gone then
            pm[1] = xu.failed;
            pm[2] = Dm.e.jobId;
            pm[3] = L[19]() + 120;
            pm[1][pm[2]] = pm[3];
            mm();
            task.defer(xu.autoNext);
          end;
        end;
      end;
    end;
  end;
    if Hu.hold then
    pm[4] = xu;
    pm[5] = L[19]() +(H(Hu.hold) or 0);
    pm[4].holdT = pm[5];
  end;
    if Hu.go then
    pm[6] = xu;
    pm[7] = xu;
    pm[8] = Hu.go;
    pm[9] =(L[19]());
    pm[6].go = pm[8];
    pm[7].goAt = pm[9];
  end;
    if Hu.go and Hu.gk then
      for pm, pm in ipairs(xu.eggs) do
        if U(pm.id) == U(Hu.go) then
        xu.unlock(pm, Hu.gk);
        break;
      end;
    end;
  end;
    if type(Hu.kk) == "table" then
    xu.kk = xu.kk or { };
    xu.kk[U(Hu.kk.id)] = Hu.kk;
  end;
end;
xu.STL = "ChilliFinder_stolen.json";
  xu.stlCy0 = function() local Hu = zm();
  return L[20]((Wu() + 5) / Hu);
end;
xu.stolen = { };
xu.stlCy = 0;
  Tu, Eu = pcall(function() local Hu = I[118](readfile(xu.STL));
  return L[6]:JSONDecode(I:Vy(Hu));
end);
  if Tu then
    if type(Eu) == "table" then
      if Eu.cy == xu.stlCy0() then
        if type(Eu.n) == "table" then
        xu.stolen, xu.stlCy = Eu.n, Eu.cy;
      end;
    end;
  end;
end;
  xu.stealCheck = function() local Eu = xu.stlCy0();
    if Eu ~= xu.stlCy then
    xu.stlCy = Eu;
    xu.stolen = { };
    dm();
    um();
  end;
end;
  xu.stlMark = function(Eu) xu.stealCheck();
    if type(Eu) ~= "string" then
    return;
    elseif Eu == "" then
    return;
    elseif xu.stolen[Eu] then
    return;
  end;
  xu.stolen[Eu] = true;
  pcall(writefile, xu.STL, L[6]:JSONEncode({ cy = xu.stlCy, n = xu.stolen }));
  dm();
  um();
end;
L[83] =(xu.STL:gsub("stolen", "place_" .. L[9].UserId));
xu.PLF = L[83];
  Vu, fu = pcall(function() local Eu = I[118](readfile(xu.PLF));
  return L[6]:JSONDecode(I:Vy(Eu));
end);
xu.pl = Vu and type(fu) == "table" and fu or { };
  if L[1].PlaceId == 107778070777162 then
    task.delay(25, function() if game.JobId == L[1].JobId then
    xu.pl.ok, xu.pl.go = true, nil;
    pcall(writefile, xu.PLF, L[6]:JSONEncode(xu.pl));
    xu.anyP();
  end;
end);
  elseif xu.pl.go then
    if os.time() - xu.pl.go < 120 then
    xu.pl.ok, xu.pl.go = false, nil;
    L[85] = pcall;
    L[86] = writefile;
    L[87] = xu.PLF;
    L[84] = xu.pl;
    L[85](L[86], L[87], L[6]:JSONEncode(L[84]));
  end;
end;
  xu.anyP = function() gu.SAEFl = xu.pl.ok == true and 1 or xu.pl.ok == false and 2 or nil;
    if L[1].PlaceId == 107778070777162 then
    return true;
  end;
    if xu.pl.ok == false then
    return false;
    elseif gu.SAEFlSrv == 2 then
    return false;
  end;
  return xu.pl.ok == true or gu.SAEFlSrv == 1;
end;
xu.anyP();
  pcall(function() local fu = L[3].Packages.Networking:FindFirstChild("RE/EggWorld/FieldEggRedeemVerdict");
    if fu then
      pu(fu.OnClientEvent, function(fu) if type(fu) ~= "table" then
      return;
    end;
    local Vu;
      pcall(function() local Eu = require(L[3].Data.Assets).Directory[fu.AssetCategory];
      Vu = Eu and Eu.DisplayName;
    end);
    local Eu, Hu = xu.stlMark, Vu or(type(fu.DisplayName) == "string" and fu.DisplayName:gsub(" Egg$", "") or nil);
    Eu(Hu);
  end);
end;
end);
  xu.hereCheck = function(fu) if fu <(xu.hereAt or 0) then
  return;
  elseif _u() then
    if xu.ws then
      if not(Ru()) then
      return;
    end;
    else
    return;
  end;
  else
  return;
end;
xu.hereAt = fu + 3;
fu = zm();
  if Wu() % fu >= fu - 15 then
  xu.hereIds = nil;
  return;
end;
local Vu, Eu = fm(), false;
  for Hu, Hu in ipairs(xu.eggs) do
    if qu(Hu) and not Hu.gone and(Hu.at or 0) >= Vu then
    Eu = true;
    break;
  end;
end;
  if not(Eu) then
  return;
end;
local Eu, Hu, zm = { }, { }, false;
    pcall(function() for fm, fm in pairs(require(L[3].Client.EggState).ReadFieldEggs().Records) do
      if type(fm) == "table" then
        if fm.Uid then
          if fm.State ~= "Claimed" then
          Eu[fm.Uid] = true;
          Hu[#Hu + 1] = fm.Uid;
        end;
      end;
    end;
  end;
end);
  if #Hu == 0 then
  return;
  elseif #Hu > 220 then
  return;
end;
Vu = nil;
  if xu.hereIds then
    for fm in pairs(xu.hereIds) do
      if not(Eu[fm]) then
      zm = true;
      break;
    end;
  end;
  Vu = zm;
  else
  Vu = zm;
end;
zm = xu.hereIds;
  if zm then
  fu = xu.hereSent;
  Vu = if fu then
  Vu
  else
  not fu;
  else
  Vu = zm;
end;
xu.hereIds = Eu;
  if Vu then
  xu.hereSent = true;
  local fu = xu.ajSend;
  local Vu = { };
  Vu.a = "h";
  Vu.job = L[1].JobId;
  Vu.here = Hu;
  fu(Vu);
end;
end;
  local function fu(Vu, Eu) local Hu = { };
    for zm, fm in ipairs(type(Vu) == "table" and Vu or { }) do
    zm = type(fm) == "table" and(fm.id or fm.uid or U(fm.name) .. U(fm.at));
      if zm then
        if not(xu.seen[zm]) then
        xu.seen[zm] = true;
        Hu[1] = xu;
        Hu[2] =(L[21](xu.last, H(fm.id) or 0));
        Hu[1].last = Hu[2];
        fm.value = H(fm.value) or 0;
          if fm.jk then
            if not(fm.jobId) then
            fm.lk, fm.jobId = fm.jk, "#" .. U(fm.jh);
          end;
        end;
        xu.eggs[#xu.eggs + 1] = fm;
        um();
      end;
    end;
  end;
    if not(Eu) then
    Vu =(Wu() - 300) * 1000;
      for Eu = #xu.eggs, 1, - 1 do
        if(xu.eggs[Eu].at or 0) < Vu then
        xu.seen[xu.eggs[Eu].id or ""] = nil;
        table.remove(xu.eggs, Eu);
      end;
    end;
  end;
    if #xu.eggs > 60 then
      local function Vu(Eu) return em(Eu) and Pu(Eu) <= 300 and 1 or 0;
    end;
      table.sort(xu.eggs, function(Eu, Hu) local Pu, zm = Vu(Eu), Vu(Hu);
        if Pu ~= zm then
        return Pu > zm;
      end;
      return(Eu.value or 0) >(Hu.value or 0);
    end);
      for Vu = 1, #xu.eggs - 60, 1 do
      xu.seen[table.remove(xu.eggs).id or ""] = nil;
    end;
  end;
end;
  local function Vu(Eu) xu.who = xu.who or xu.sess and xu.sess.username;
  Lm();
  xu.sess = nil;
  Ou();
  mm();
  xu.auto = false;
  table.clear(xu.eggs);
  table.clear(xu.seen);
  xu.last = 0;
  xu.dirty = true;
  xu.acct = Eu;
end;
local Eu;
  local function Hu(Pu) if not(Eu) then
  Eu = { };
    pcall(function() local zm = { };
    local em, fm, pm = C(C(C(L[3], "Assets"), "UI"), "RarityGradients"), next, require(L[3].Data.Assets).Directory;
      for Wm, Wm in fm, pm, nil do
        if type(Wm) == "table" then
          if Wm.DisplayName then
          local fm, pm = Wm.Rarity, Wm.Icon;
          local lm, Gm = em and fm and em:FindFirstChild(U(fm._id or fm.DisplayName or "")), Eu;
          zm[1] = Wm.DisplayName;
          zm[2] = { };
          zm[2].icon = H(pm) and "rbxassetid://" .. pm or type(pm) == "string" and pm or "";
          zm[2].color = fm and typeof(fm.Color) == "Color3" and fm.Color or L[23];
          zm[2].grad = lm and(lm:IsA(o) and lm or lm:FindFirstChildWhichIsA(o, true)) or nil;
          zm[3] = zm[2];
          Gm[zm[1]] = zm[3];
        end;
      end;
    end;
  end);
end;
local zm = Eu[Pu];
  if not zm then
  local Eu = { };
  Eu.icon = "";
  Eu.color = L[23];
  zm = Eu;
end;
local Eu = zm;
return Eu;
end;
  local function Eu(Pu, zm, em, fm, pm, Wm, lm, Gm, Vm, Km, hm, wm) local ym = { };
  ym.Color = Fu(0, L[12](Pu, zm, em), 1, L[12](fm, pm, Wm));
  ym.Rotation = - 90;
  ym.Stroke = L[12](lm, Gm, Vm);
  ym.Light = L[12](Km, hm, wm);
  return ym;
end;
local Pu = { };
Pu.Hud = Eu(255, 107, 2, 255, 238, 1, 60, 24, 0, 255, 222, 55);
Pu.Join = Eu(22, 211, 22, 153, 255, 106, 8, 52, 8, 200, 255, 170);
Pu.Stop = Eu(200, 15, 24, 255, 96, 96, 70, 6, 6, 255, 180, 180);
Pu.Off = Eu(70, 76, 90, 128, 136, 152, 20, 22, 28, 190, 196, 210);
Pu.Blue = Eu(41, 109, 211, 80, 217, 255, 10, 30, 70, 170, 225, 255);
Pu.Field = Eu(78, 74, 100, 52, 49, 70, 18, 16, 28, 128, 122, 150);
Pu.Knob = Eu(255, 255, 255, 200, 205, 218, 34, 34, 46, 255, 255, 255);
Pu.HudVip = Eu(106, 31, 208, 230, 120, 255, 40, 8, 70, 225, 170, 255);
L[88] =(Fu(0, L[12](255, 92, 30), 0.53, L[12](255, 184, 60), 1, L[12](236, 96, 24)));
Pu.Head = L[88];
L[89] =(Fu(0, L[12](196, 0, 255), 0.5, L[12](206, 36, 255), 0.72, L[12](232, 130, 255), 0.88, L[12](204, 0, 255), 1, L[12](150, 0, 240)));
Pu.HeadVip = L[89];
local Eu = Pu.Join;
local zm = Pu.Blue;
local em = Pu.Off;
local fm = Pu.Hud;
  local function pm() return L[6]:GenerateGUID(false):gsub("-", ""):sub(1, 14);
end;
  local function Wm(lm) local Gm, Vm = pcall(lm.Clone, lm);
    if Gm then
      if not(Vm) then
      return nil;
    end;
    else
    return nil;
  end;
    for lm, lm in ipairs(Vm:GetDescendants()) do
      if lm:IsA("LuaSourceContainer") then
      lm:Destroy();
    end;
  end;
  return Vm;
end;
  local function lm(Gm) Gm.Name = pm();
    for Vm, Vm in ipairs(Gm:GetDescendants()) do
    Vm.Name = pm();
  end;
end;
  local function Gm(Vm) if not(Vm) then
  return nil;
end;
return { b = Vm, g = ju(Vm, o), k = C(Vm, Q), h = C(Vm, "UIStrokeClr"), l = C(Vm, "Label") or C(Vm, "TextLabel"), Scale = C(Vm, "PressScale") or C(Vm, "BtnScale") };
end;
  local function Vm(Km, hm) if Km then
    if Km.Style == hm then
    return;
  end;
  else
  return;
end;
Km.Style = hm;
  if Km.g then
  Km.g.Color, Km.g.Rotation = hm.Color, hm.Rotation;
end;
  if Km.k then
  Km.k.Color = hm.Stroke;
end;
  if Km.h then
  Km.h.Color = hm.Light;
end;
end;
xu.mk = { };
  xu.mask = function(Km) local hm = xu.mk[Km];
    if hm then
    return hm;
  end;
  local wm = { };
    for ym, im in(Km .. "<>"):gmatch("([^<]*)(<[^>]*>)") do
    wm[#wm + 1] = ym:gsub("%a", "%0\226\128\139");
      if im ~= "<>" then
      wm[#wm + 1] = im;
    end;
  end;
  hm = table.concat(wm);
  xu.mk[Km] = hm;
  return hm;
end;
  xu.setF = function(Km, hm) local wm = xu.tx and xu.tx[Km];
    if wm then
    wm[1] = hm;
  end;
  Km, hm = xu.sw and xu.sw[Km] or Km, xu.mask(hm);
  Km.RichText = true;
    if Km.Text ~= hm then
    Km.Text = hm;
  end;
end;
  local function Km(hm, wm) if type(wm) == "string" then
  local ym = D[20];
    if ym then
    local ym = D[20];
      if ym.tr then
      local ym = D[20];
      wm = ym.tr(wm);
      else
    end;
    else
  end;
  else
end;
  if xu.fakeV then
    if hm then
    return xu.setF(hm, wm);
  end;
end;
  if hm then
    if hm.Text ~= wm then
    hm.Text = wm;
  end;
end;
end;
  local function hm(wm, ym, im) Km(wm.l, ym);
  Vm(wm, im);
end;
local wm = TweenInfo.new(0.16, L[11].EasingStyle.Quad, L[11].EasingDirection.Out);
  local function ym(im) local km = im.Scale or L[10]("UIScale");
  km.Scale, km.Parent = 1, im.b;
  im.Scale = km;
  local Cm = { MouseEnter = 1.06, MouseLeave = 1, MouseButton1Down = 0.94, MouseButton1Up = 1.06 };
    for vm, Nm in next, Cm, nil do
      pu(im.b[vm], function() L[8]:Create(km, wm, { Scale = Nm }):Play();
    end);
  end;
end;
    local function wm() pcall(function() local im = { };
    local km, Cm = L[10]("Sound"), L[2]("SoundService");
    km.SoundId, km.Volume, km.PlaybackSpeed = "rbxassetid://100671636189844", 3.4, 0.93 + math.random() * 0.13;
    local vm = C(Cm, "Gameplay");
      if vm then
        if vm:IsA("SoundGroup") then
        km.SoundGroup = vm;
      end;
    end;
    im[1] = gethui and gethui() or L[2]("CoreGui");
    km.Parent = im[1];
    km:Play();
    L[2]("Debris"):AddItem(km, 3);
  end);
end;
  local function im(km) pcall(km);
end;
    local function km(Cm, vm) pu(Cm.Activated, function() wm();
    im(vm);
    um();
  end);
end;
local Cm = L[11].UserInputType;
  local function vm(Nm) return Nm.UserInputType == Cm.MouseButton1 or Nm.UserInputType == Cm.Touch;
end;
local Nm, qm, tm, Ym = 2.3120369911193848, 556, setmetatable, { __mode = "k" };
local cm, nm = tm({ }, Ym), { };
  local function tm() local sm = nm.panel and nm.panel.AbsoluteSize.X or 0;
  local Em = Nm * sm / qm;
    if sm > 0 then
      for qm, sm in pairs(cm) do
        if qm.Parent then
        qm.Thickness = sm * Em;
      end;
    end;
  end;
end;
local qm, sm = gethui and gethui() or L[2]("CoreGui");
  local function Em() local om = ju(L[9], "PlayerGui");
  local Qm, Um = C(om, "HUD"), C(om, "ActivePets");
  local Am = C(Qm, "GameHUD");
  local Hm, xm = C(Am, "RightButtons"), C(Am, "LeftControls");
  local Rm = { Hud = Qm, GameHud = Am, Column = Hm, Left = xm, Shop = C(xm, "ShopBTN"), Index = C(xm, "IndexBTN"), Slow = C(xm, "Slowmode"), Eggs = C(Hm, "EggsButton"), Pets = C(Hm, "PetsButton"), ActivePets = Um, Growing = C(om, "GrowingEggs") };
    if Qm then
      if Am then
        if Hm then
          if Rm.Eggs then
            if Rm.Pets then
              if Rm.Shop then
                if Rm.Index then
                  if Rm.Slow then
                    if Um then
                      if C(Um, "Frame") then
                      return Rm;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
end;
local om = TweenInfo.new(0.3, L[11].EasingStyle.Back, L[11].EasingDirection.Out);
local Qm, Um, Am, Hm = TweenInfo.new(0.24, L[11].EasingStyle.Quad, L[11].EasingDirection.In), false;
  local function xm(Rm) local Mm = { };
  local Om = sm.Column;
    if Om then
      if not(Om.Parent) then
      return;
    end;
    else
    return;
  end;
    if Hm then
    Hm:Cancel();
  end;
  local Bm = Om.Position;
  Mm[2] = L[8];
  Mm[3] = Om;
  Mm[4] = Rm and Qm or om;
  Mm[1] = { };
  Mm[1].Position = L[14](Bm.X.Scale, Rm and math.ceil(Om.AbsoluteSize.X * 1.03) or 0, Bm.Y.Scale, Bm.Y.Offset);
  Mm[5] =(Mm[2]:Create(Mm[3], Mm[4], Mm[1]));
  Hm = Mm[5];
  Hm:Play();
end;
  local function Hm() local Rm, Mm, Om = ipairs, { }, sm.ActivePets;
  I:ly(Mm, 0, Om, sm.Growing);
    for Bm, _m in Rm(Mm) do
      if _m and _m.Enabled then
      Om, Bm = C(_m, "Frame") and C(_m.Frame, "Close"), false;
        if Om then
          if getconnections then
          local Rm = Bm;
            for Mm, Mm in ipairs(getconnections(Om.Activated)) do
              Rm = if pcall(function() Mm:Fire();
            end) then
            true
            else
            Rm;
          end;
            if not(Rm) then
            _m.Enabled = false;
          end;
          else
          _m.Enabled = false;
        end;
        else
        _m.Enabled = false;
      end;
    end;
  end;
end;
  local function Rm() local Mm = nm.home;
  local Om, Bm = Mm.X.Scale, math.ceil(nm.panel.AbsoluteSize.X * 1.392);
  return L[14](Om, Bm, Mm.Y.Scale, Mm.Y.Offset);
end;
  local function Mm(Om) local Bm = { };
    if Um then
    return;
    elseif not(nm.panel) then
    return;
  end;
  Um = true;
  um();
    if gu.ChilliStealPanelClose then
    pcall(gu.ChilliStealPanelClose, Om);
  end;
  Hm();
  xm(true);
  nm.gui.Enabled = true;
    if Am then
    Am:Cancel();
  end;
  tm();
    if Om then
    nm.panel.Position = nm.home;
    return;
  end;
  nm.panel.Position = Rm();
  Bm[1] =(L[8]:Create(nm.panel, om, { Position = nm.home }));
  Am = Bm[1];
  Am:Play();
end;
  local function om(Hm, Om) if Um then
    if not(nm.panel) then
    return;
  end;
  else
  return;
end;
Um = false;
  if not(Hm) then
  xm(false);
end;
  if Am then
  Am:Cancel();
end;
  if Om then
  nm.gui.Enabled = false;
  return;
end;
local Hm = L[8]:Create(nm.panel, Qm, { Position = Rm() });
Am = Hm;
  Hm.Completed:Connect(function(Qm) if Qm == L[11].PlaybackState.Completed then
    if Am == Hm then
      if not(Um) then
      nm.gui.Enabled = false;
    end;
  end;
end;
end);
Hm:Play();
end;
gu.ChilliFinderPanelClose = om;
gu.ChilliFinderPanelOpen = Mm;
  local function Qm() local Am = { "btn", "gui" };
    for Hm, xm in ipairs(Am) do
    Hm = nm[xm];
      if Hm then
      pcall(Hm.Destroy, Hm);
    end;
  end;
end;
  local function Am() local Hm = Wm(sm.Shop);
    if not Hm then
    return false;
  end;
  Du(C(Hm, "GamepadGlyph"));
    for xm in pairs(Hm:GetAttributes()) do
    Hm:SetAttribute(xm, nil);
  end;
  local xm = Gm(Hm);
  Hm.AutoLocalize = false;
    for Rm, Rm in ipairs(Hm:GetDescendants()) do
      if Rm:IsA("GuiObject") then
      Rm.AutoLocalize = false;
    end;
  end;
  local Rm, Om = C(Hm, "txt"), D[20];
    if Om then
    local Bm = D[20];
    Bm.fbL = Rm;
  end;
  Km(Rm, "Finder");
  Vm(xm, Pu.Hud);
  Om = nm;
  Om.badge = C(Hm, "AlertBadge");
  Om = nm;
  Om.badgeT = Om.badge and nm.badge:FindFirstChildWhichIsA("TextLabel", true);
  Om = nm;
  Om.bIcon = C(Hm, "ImageLabel");
    if nm.bIcon then
    nm.bIcon.Image = C(sm.Eggs, "ImageLabel") and sm.Eggs.ImageLabel.Image or nm.bIcon.Image;
  end;
  Om = nm;
  Om.bIcon0 = Om.bIcon and nm.bIcon.Image;
  Hm.Position = sm.Shop.Position;
  Hm.Visible = false;
  lm(Hm);
  Hm.Parent = sm.Left;
    local function Rm() if Um then
    om();
    else
    Mm();
  end;
  um();
end;
local Mm, Bm, _m, Zm, Pm, Fm = ju(Hm, "UIScale") or L[10]("UIScale", Hm), 0, 1, 22, "Rest";
  local function bm(rm) local It, Lt, ut = Mm.Scale - _m, math.exp(- Zm * rm), Bm;
  local jt =(ut + Zm * It) * rm;
  rm, ut =(It + jt) * Lt, Bm;
  Bm =(ut - Zm * jt) * Lt;
    if math.abs(rm) < 5.0E-4 then
      if math.abs(Bm) < 5.0E-4 then
      Mm.Scale = _m;
        if Fm then
        Fm:Disconnect();
        Fm = nil;
      end;
      else
      Mm.Scale = _m + rm;
    end;
    else
    Mm.Scale = _m + rm;
  end;
end;
  pu(Hm:GetPropertyChangedSignal("GuiState"), function() local Mm = { };
  local Bm = Hm.GuiState;
  local rm = Bm == L[11].GuiState.Press and "Sunk" or Bm == L[11].GuiState.Hover and L[7].MouseEnabled and "Raised" or "Rest";
    if rm == Pm then
    return;
  end;
  Bm = rm == "Sunk" and 42 or Pm == "Sunk" and 26;
  Zm = Bm or 22;
  Bm = nil;
  Bm, Pm = rm == "Sunk" and 0.94 or rm == "Raised" and 1.07 or 1, rm;
  _m = Bm;
    if rm == "Sunk" then
    wm();
  end;
    if not(Fm) then
    Mm[1] =(L[4].PreRender:Connect(bm));
    Fm = Mm[1];
    au[#au + 1] = Fm;
  end;
end);
  pu(Hm.Activated, function() im(Rm);
end);
Om = nm;
Om.btn, Om.hp = Hm, xm;
return true;
end;
  local function Hm() local xm = nm.btn;
    if not(xm) then
    return;
  end;
  local Rm = C(sm.Hud, "TradmilHud");
  local Mm = C(Rm, "LeftControls");
  local Om, Bm, _m, Zm, Pm, Fm = C(Mm, "ShopBTN"), C(Mm, "SpeedMulti"), Ru() and not gu.ChilliFinderHidden, sm.Shop, sm.Index, sm.Left;
    if Om then
      if Bm then
        if Rm.Visible then
          if sm.GameHud.Visible then
          else
          Zm, Pm, Fm = Om, Bm, Mm;
        end;
        else
      end;
      else
    end;
    else
  end;
  zu(xm, "Parent", Fm);
  Mm = Pm.Position - Zm.Position;
  zu(xm, "Position", Zm.Position - L[14](0, 0, Mm.Y.Scale, Mm.Y.Offset));
  zu(xm, "AnchorPoint", Zm.AnchorPoint);
  zu(xm, "Size", Zm.Size);
  zu(xm, "Visible", _m);
  Rm = D[20];
    if Rm then
    Bm = D[20];
      if Bm.fake then
      xu.fbFix(xm, Fm);
    end;
  end;
end;
  local function xm() local Rm = nm.cS and gu.ChilliStealPanelFrame and gu.ChilliStealPanelFrame();
    if Rm then
    local Mm, Om = ipairs, I[118](Rm:GetChildren());
      for Bm, _m in Mm(I:Vy(Om)) do
        if _m:IsA("GuiButton") and _m.AbsoluteSize.X > 0 and _m.AbsoluteSize.X < Rm.AbsoluteSize.X * 0.3 then
        local Rm, Mm = 0, ipairs;
        Bm = I[118](_m:GetDescendants());
          for Om, Om in Mm(I:Vy(Bm)) do
            if Om:IsA(Q) then
            Rm += 1;
              if nm.cS[Rm] then
                pcall(function() nm.cS[Rm].StrokeSizingMode = Om.StrokeSizingMode;
              end);
              nm.cS[Rm].Thickness = Om.Thickness;
            end;
            else
          end;
        end;
        break;
      end;
    end;
  end;
end;
    local function Rm(Mm) pcall(function() Mm.Active = true;
    Mm.Interactable = true;
  end);
    for Om, Om in ipairs(Mm:GetDescendants()) do
      if Om:IsA("GuiObject") then
      Om.Active = false;
    end;
  end;
end;
  local function Mm() local Om = { };
  local Bm = sm.ActivePets.Frame;
  local _m = ju(Bm, Q);
  local Zm, Pm = _m and _m.Thickness or Nm, Wm(Bm);
    if not Pm then
    return false;
  end;
  local Wm, Nm, Fm = C(Pm, "Header"), C(Pm, "ScrollingFrame"), C(Pm, "Close");
  _m = C(Nm, "Template");
  local bm = C(_m, "Spacer");
  local rm = bm and(bm:FindFirstChild("Unequip", true));
    if rm and rm.Parent ~= bm then
    local It = rm.Parent;
    rm.Parent = bm;
    rm.AnchorPoint = h;
    It:Destroy();
  end;
  local It = C(bm, "TextLabel");
    if Wm and Nm and Fm and bm then
      if rm then
        if not(It) then
        Pm:Destroy();
        return false;
      end;
      else
      Pm:Destroy();
      return false;
    end;
    else
    Pm:Destroy();
    return false;
  end;
    for Lt, Lt in ipairs(Nm:GetChildren()) do
      if Lt ~= _m then
        if Lt:IsA("GuiObject") then
        Lt:Destroy();
      end;
    end;
  end;
  Du(C(Pm, "EquipBest"));
  local Lt = ju(Pm, E);
  local ut, jt = Lt and Lt.AspectRatio or 1.25, L[7].MouseEnabled;
  local Dt = not jt;
  local mt, zt, gt =(if jt then
  Dt
  else
  1.2) or 1,(if jt then
  Dt
  else
  1.15) or 1, Ju and gu.ChilliStealPanelFrame and gu.ChilliStealPanelFrame();
  Dt = gt and(ju(gt, E));
  jt = Dt and Dt.AspectRatio or 0.86 / zt;
  local Xt = jt / ut;
  Om[1] = Dt and gt.Size or L[16](0.3 * mt, 0.62 * mt * zt);
  Pm.Size = Om[1];
  Lt = Lt or(L[10](E, Pm));
  Om[2] = L[11].AspectType.FitWithinMaxSize;
  Lt.AspectRatio = jt;
  Lt.AspectType = Om[2];
    local function Lt(Jt, St) return L[14](Jt.X, L[15](Jt.Y.Scale * St, Jt.Y.Offset));
  end;
  Wm.Size, Wm.Position, Fm.Size = Lt(Wm.Size, Xt), Lt(Wm.Position, Xt), Lt(Fm.Size, Xt);
  ut, Dt, gt = Nm.Size.Y.Scale, Nm.Position.Y.Scale, Nm.AnchorPoint.Y;
  local Jt, St, at, Tt, et =(Dt - ut * gt) * Xt, 1 -(1 -(Dt + ut *(1 - gt))) * Xt, 0.115 * Xt, 0.02 * Xt, 0.06 * Xt;
  zt = _(Z(K, 0.5, Jt + Tt, 0.92, at), Pm);
  b(zt, 0.02);
    local function ft(dt, pt, Wt) local lt = Gm(R(rm:Clone(), dt, pt));
    Vm(lt, Wt);
    lt.l.Visible = false;
    return lt;
  end;
    local function dt(pt, Wt, lt, Gt, Vt, Kt, ht) local wt = { };
    local yt = Gm(R(rm:Clone(), pt, Wt));
      if Gt then
      wt[1] = yt.l;
      wt[2] =(L[16](Gt, Vt));
      wt[1].Size = wt[2];
    end;
      if Kt then
      Km(yt.l, Kt);
    end;
    Vm(yt, lt);
    ym(yt);
      if ht then
      km(yt.b, ht);
    end;
    return yt;
  end;
  Dt, mt = { }, { "force", "min", "rar", "acct" };
    for pt, Wt in ipairs(mt) do
    Om[6] = Gm;
    Om[4] = R;
    Om[5] = rm:Clone();
    Om[3] = { };
    Om[3].a = l;
    Om[3].s = L[16](0.235, 1);
    Om[3].o = pt;
    jt =(Om[6](Om[4](Om[5], Om[3], zt)));
    R(jt.l, Z(l, 0.5, 0.68, 0.88, 0.52));
    Om[8] = R;
    Om[9] = jt.l:Clone();
    Om[7] = { };
    Om[7].p = L[16](0.5, 0.25);
    Om[7].s = L[16](0.88, 0.33);
    Om[10] =(Om[8](Om[9], Om[7], jt.b));
    jt.Cap = Om[10];
    Dt[Wt] = jt;
  end;
    local function pt(Wt, lt) local Gt = It:Clone();
    Du(ju(Gt, o));
    return R(Gt, Wt, lt);
  end;
  local Wt = Jt + Tt * 1.6 + at;
  local lt = pt(Z(K, 0.5, Wt, 0.9, et, { xa = q }), Pm);
  jt = Jt + Tt * 2.2 + at + et;
  Jt = { top = jt, st = Wt, bottom = St, aY = gt, gap = Tt, sx = Nm.Size.X, px = Nm.Position.X };
  nm.geo = Jt;
    local function Gt() local Vt = bm:Clone();
      for Kt, Kt in ipairs(Vt:GetChildren()) do
        if not(Kt:IsA(Q)) then
          if not(Kt:IsA("UICorner")) then
            if not(Kt:IsA(o)) then
            Kt:Destroy();
          end;
        end;
      end;
    end;
    return Vt;
  end;
    local function Vt(Kt) return R(Gt(), Z(K, 0.5, Wt, 0.92, Kt * Xt, { v = false }), Pm);
  end;
  local Wt = Vt(L[7].TouchEnabled and not L[7].KeyboardEnabled and 0.46 or 0.32);
  zt = Vt(0.13);
  r(L[16](0.21875, 0.64), L[16](0.025, 0), zt);
  nm.opts = { };
    for Kt, ht in ipairs(Cu) do
      at = dt({ o = Kt, v = true }, zt, nil, 0.88, 0.64, ht[1], function() Nu.rar = ht[2];
      Qu();
      xu.drawer = nil;
    end);
    Om[11] =(L[10]("UITextSizeConstraint", at.l));
    Om[12] = ht[2];
    at.tc = Om[11];
    at.v = Om[12];
    nm.opts[Kt] = at;
  end;
    local function Kt(ht, wt, yt, it, kt, Ct, vt, Nt) local qt = { };
    local tt = Vt(0.13);
    local Yt = ft(Z(h, 0.96, 0.5, 0.24, 0.66), tt, ht);
    local ct = x;
    local nt = Z;
    local st = l;
    local Et = { };
    Et.bt = 1;
    Et.ff = Yt.l.FontFace;
    Et.ts = true;
    Et.tc = L[23];
    Et.z = Yt.l.ZIndex + 1;
    local ot = ct("TextBox", nt(st, 0.5, 0.5, 0.86, 0.7, Et), Yt.b);
    F(ot, 1, 0.3);
    local ct = B;
    local nt = Z;
    local st = w;
    local Et = { };
    Et.bc = L[12](30, 28, 42);
    local Qt = ct(nt(st, 0.06, 0.5, 0.6, 0.3, Et), tt);
    P(Qt, 0.3);
    F(Qt, 2, 0.15, j);
    local ct = B;
    local nt = { };
    nt.bc = L[23];
    nt.s = L[16](0, 1);
    local st = ct(nt, Qt);
    P(st, 0.3);
    x(o, { Color = ht.Color, r = ht.Rotation }, st);
    local ct = ft;
    local nt = { };
    nt.a = l;
    nt.s = L[16](1.7, 1.7);
    nt.z = 5;
    nt.Active = false;
    local Et = ct(nt, Qt, Pu.Knob).b;
    local ct = x;
    local nt = E;
    local Ut = { };
    Ut.AspectRatio = 0.55;
    Ut.AspectType = L[11].AspectType.FitWithinMaxSize;
    Ut.DominantAxis = L[11].DominantAxis.Height;
    ct(nt, Ut, Et);
    qt[2] = x;
    qt[1] = { };
    qt[1].t = "";
    qt[1].bt = 1;
    qt[1].p = L[16](0.02, 0);
    qt[1].s = L[16](0.68, 1);
    qt[1].z = 6;
    ht =(qt[2]("TextButton", qt[1], tt));
    local qt;
      local function ct(nt) local Ut = { };
      Ut[1] = st;
      Ut[2] = Et;
      Ut[3] =(L[16](nt, 1));
      Ut[4] =(L[16](nt, 0.5));
      Ut[1].Size = Ut[3];
      Ut[2].Position = Ut[4];
    end;
      local function nt(st) local Et = L[22]((st - Qt.AbsolutePosition.X) / L[21](1, Qt.AbsoluteSize.X), 0, 1);
      ct(Et);
      st = kt(Et);
        if st ~= Nu[wt] then
        Nu[wt] = st;
        Km(ot, Ct(st));
        Km(yt.l, Ct(st));
      end;
    end;
      pu(ht.InputBegan, function(ht) if vm(ht) then
      qt = ht;
      nt(ht.Position.X);
    end;
  end);
    pu(L[7].InputChanged, function(ht) local yt = qt and(ht == qt or qt.UserInputType == Cm.MouseButton1 and ht.UserInputType == Cm.MouseMovement);
      if yt then
      nt(ht.Position.X);
    end;
  end);
    pu(L[7].InputEnded, function(ht) local yt = qt and(ht == qt or ht.UserInputType == Cm.MouseButton1);
      if yt then
      qt = nil;
      ct(it(Nu[wt]));
      Qu();
      um();
    end;
  end);
    pu(ot.FocusLost, function() local Cm = vt(ot.Text);
      if Cm then
      Nu[wt] = Cm;
      Qu();
      else
      jm(Nt);
    end;
    ot.Text = Ct(Nu[wt]);
    um();
  end);
    Yt = { f = tt, sync = function() if not(qt) then
    ct(it(Nu[wt]));
  end;
    if not(ot:IsFocused()) then
    Km(ot, Ct(Nu[wt]));
  end;
end
};
return Yt;
end;
ut = nm;
  ut.sl = { force = Kt(Eu, "gap", Dt.force, function(Cm) return Cm / 60;
  end, function(Cm) return L[20](Cm * 60 + 0.5);
  end, tu, function(Cm) Cm = Cm:lower():gsub("[%ss]", "");
  local ht = Cm == "off" and 0 or H(Cm);
  return ht and L[22](L[20](ht + 0.5), 0, 60);
  end, "Type seconds from 0 to 60, like 5"), min = Kt(zm, "min", Dt.min, function(Cm) return L[22](math.log(Cm / 5000000000) / 5.298317366548036, 0, 1);
  end, function(Cm) local ht = 5000000000 * 200 ^ Cm;
  Cm = 10 ^ L[20](math.log10(ht) - 1);
  return L[22](L[20](ht / Cm + 0.5) * Cm, 5000000000, 1000000000000);
  end, Yu, function(Cm) local ht = su(Cm);
  return ht and(L[21](5000000000, ht));
end, "Type a value like 50B or 1.5T (5B/s or more)") };
Kt = ju(Wm, o);
  if Kt then
  Kt.Color = Pu.Head;
  Kt.Rotation = 0;
end;
nm.hg = Kt;
ut = C(Wm, "Title");
Km(ut, "TRINITY Finder");
  if ut then
  Om[13] = { };
  Om[13].edge = F(Wm, 2, nil, L[23]);
  at = Om[13];
  at.edge.Enabled = false;
  Om[15] = x;
  Om[16] = o;
  Om[14] = { };
  Om[14].r = - 11;
  Om[14].Color = Fu(0, L[12](225, 170, 255), 0.5, L[12](250, 225, 255), 1, L[12](190, 120, 255));
  Om[17] =(Om[15](Om[16], Om[14], at.edge));
  at.eg = Om[17];
  Om[19] = x;
  Om[18] = { };
  Om[18].bt = 1;
  Om[18].Image = "rbxassetid://100155632293857";
  Om[18].ImageColor3 = j;
  Om[18].ScaleType = L[11].ScaleType.Stretch;
  Om[18].a = l;
  Om[18].z = L[21](1, ut.ZIndex - 1);
  Om[18].v = false;
  Om[20] =(Om[19]("ImageLabel", Om[18], ut.Parent));
  at.ink = Om[20];
  nm.glx = at;
end;
  local function su(Fu) if _u() then
  return false;
end;
  if xu.who then
  jm("TRINITY is unlocked");
  else
  xu.drawer = "sign";
  jm(Fu);
end;
return true;
end;
at = Gm(C(Wm, "PlusEquip"));
  if at then
  mt = at.b;
  R(mt, Z(l, 0.85, 0.5, 0.24, 0.5));
  Om[21] = at.l;
  Om[22] =(L[16](0.84, 0.62));
  Om[21].Size = Om[22];
  ym(at);
  local Fu, Cm, ht = Wm.AnchorPoint, Wm.Size, Wm.Position;
  Om[26] = Gm;
  Om[24] = R;
  Om[25] = mt:Clone();
  Om[23] = { };
  Om[23].a = L[13](1, 1);
  Om[23].v = false;
  Om[23].z = Wm.ZIndex - 1;
  Om[23].p = L[16](ht.X.Scale + Cm.X.Scale *(1 - Fu.X) - Cm.X.Scale * 0.03, ht.Y.Scale - Cm.Y.Scale * Fu.Y + Cm.Y.Scale * 0.24);
  Om[23].s = L[16](Cm.X.Scale * 0.29, Cm.Y.Scale * 0.8);
  Kt =(Om[26](Om[24](Om[25], Om[23], Pm)));
  R(Kt.l, Z(l, 0.5, 0.35, 0.88, 0.4, { rt = true }));
  Vm(Kt, fm);
  ym(Kt);
    km(Kt.b, function() if _u() then
    Nu.list =(Nu.list + 1) % 3;
    Qu();
    dm();
  end;
end);
Rm(Kt.b);
nm.lb = Kt;
Rm(mt);
local Fu = 0;
Om[30] = Gm;
Om[28] = R;
Om[29] = Kt.b:Clone();
Om[27] = { };
Om[27].p = L[16](Kt.b.Position.X.Scale - Kt.b.Size.X.Scale * 1.12, Kt.b.Position.Y.Scale);
Om[27].s = L[16](Kt.b.Size.X.Scale * 0.68, Kt.b.Size.Y.Scale);
local Cm = Om[30](Om[28](Om[29], Om[27], Pm));
Km(Cm.l, "Blacklist Only");
Vm(Cm, Nu.bl and fm or em);
ym(Cm);
  km(Cm.b, function() if _u() then
  local ht = Nu.bl;
  Nu.bl = if ht then
  nil
  else
  not ht;
  Vm(Cm, Nu.bl and fm or em);
  Qu();
  dm();
end;
end);
Rm(Cm.b);
nm.bl = Cm;
  local function Cm() local Rm = { };
    if L[19]() - Fu < 0.25 then
    return;
  end;
  Rm[1] =(L[19]());
  Fu = Rm[1];
  wm();
    if su("Sign in to TRINITY to use Auto Join") then
      if not(xu.who) then
      xu.view = nil;
    end;
    return;
  end;
  xu.auto = not xu.auto;
  xu.autoAt = Wu() * 1000;
  dm();
    if not(xu.auto) then
      pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAuto", false);
    end);
  end;
  um();
end;
pu(mt.Activated, Cm);
  pu(mt.InputBegan, function(Fu) if vm(Fu) then
  Cm();
end;
end);
end;
  for Fu, Fu in ipairs(Fm:GetDescendants()) do
    if Fu:IsA("ImageLabel") then
    Fu:Destroy();
    elseif Fu:IsA("ImageButton") then
    Fu:Destroy();
  end;
end;
et = Gm(Fm);
  if et.l then
    if et.l:IsA("TextLabel") then
    R(et.l, { v = true, rt = false, t = ">" });
  end;
end;
ym(et);
km(Fm, om);
et = C(bm, "Icon");
  if et then
  R(et, Z(l, 0.09, 0.5, 0.15, 1.3));
end;
Om[32] = R;
Om[33] = It;
Om[31] = { };
Om[31].a = w;
Om[31].xa = Y;
Om[31].s = L[16](0.5, 0.4);
Om[31].p = L[16](0.18, 0.3);
Om[32](Om[33], Om[31]);
  if not(ju(It, o)) then
  L[10](o, It);
end;
Om[35] = R;
Om[36] = It:Clone();
Om[34] = { };
Om[34].Name = "Value";
Om[34].s = L[16](0.5, 0.36);
Om[34].p = L[16](0.18, 0.72);
mt =(Om[35](Om[36], Om[34], bm));
ju(mt, o):Destroy();
mt.RichText = true;
R(rm, Z(h, 0.975, 0.5, 0.2, 0.7));
Om[37] = Gm(rm).l;
Om[38] =(L[16](0.8, 0.56));
Om[37].Size = Om[38];
Du(C(bm, "Btns"));
_m.Size = Lt(_m.Size, 0.48);
_m.Visible = false;
_m.Parent = nil;
nm.cards = { };
  for Du = 1, 30, 1 do
  Wm = R(_m:Clone(), { v = false, o = Du }, Nm);
  local Fu, wm = C(Wm, "Spacer"), { f = Wm };
  wm.icon = C(Fu, "Icon");
  wm.name = C(Fu, "TextLabel");
  wm.val = C(Fu, "Value");
  wm.b = Gm(C(Fu, "Unequip"));
    if wm.icon then
    Om[42] = x;
    Om[40] = Z;
    Om[41] = l;
    Om[39] = { };
    Om[39].bt = 1;
    Om[39].t = "GONE";
    Om[39].tc = L[12](255, 62, 62);
    Om[39].ts = true;
    Om[39].z = wm.icon.ZIndex + 1;
    Om[39].v = false;
    Om[39].ff = wm.name.FontFace;
    Lt =(Om[42]("TextLabel", Om[40](Om[41], 0.5, 0.5, 0.92, 0.22, Om[39]), wm.icon));
    mt =(ju(wm.name, Q));
    mt = mt and mt:Clone() or L[10](Q);
    Om[43] =(L[12](45, 8, 12));
    mt.Color = Om[43];
    mt.Parent = Lt;
    wm.gone = Lt;
  end;
  wm.ng = ju(wm.name, o);
  Om[45] = R;
  Om[46] = wm.name;
  Om[44] = { };
  Om[44].ts = false;
  Om[44].tt = L[11].TextTruncate.AtEnd;
  Om[44].s = L[16](0.585, 0.4);
  Om[45](Om[46], Om[44]);
  Om[48] = R;
  Om[49] = wm.val:Clone();
  Om[47] = { };
  Om[47].rt = false;
  Om[47].ts = false;
  Om[47].a = L[13](0.5, 1);
  Om[47].p = L[16](0.09, 0.97);
  Om[47].s = L[16](0, 0.3);
  Om[47].AutomaticSize = L[11].AutomaticSize.X;
  Om[47].xa = q;
  Om[47].z = wm.icon and wm.icon.ZIndex + 1 or wm.val.ZIndex;
  Om[47].v = false;
  Om[50] =(Om[48](Om[49], Om[47], Fu));
  wm.mh = Om[50];
  Om[51] =(L[10](o, wm.mh));
  wm.mg = Om[51];
  ym(wm.b);
    km(wm.b.b, function() local C = wm.e;
      if not(C) then
      return;
    end;
      if su("Sign in to TRINITY to join") then
      return;
    end;
      if Dm and Dm.e == C then
      mm("Stopped");
      elseif C.gone == true then
      jm("This egg is gone");
      elseif Tm(C) then
      jm("This egg is gone");
      else
      am(C);
    end;
  end);
  nm.cards[Du] = wm;
end;
mt, Kt = nm.cards[1], Jt.bottom - Jt.top;
et = _m.Size.Y.Scale * Kt * 0.72;
Om[53] = R;
Om[54] = Vt(et / Xt);
Om[52] = { };
Om[52].a = L[13](0.5, 1);
Om[52].p = L[16](0.5, Jt.bottom);
Om[52].v = true;
Lt =(Om[53](Om[54], Om[52]));
Jt.bottom = Jt.bottom - et - Tt;
Wm = Jt.bottom - Jt.top;
Nm.Size, Nm.Position = mu(Jt.sx, Wm), mu(Jt.px, Jt.top + Wm * gt);
_m.Size = mu(_m.Size.X, 0.2);
gt = nm;
  for C, C in ipairs(gt.cards) do
  C.f.Size = _m.Size;
end;
gt = nm;
gt.foot, Jt.bFull, Jt.bFoot, Jt.cFull = Lt, Jt.bottom + et + Tt, Jt.bottom, 0.2 * Wm / Kt;
Om[60] = R;
Om[58] = R;
Om[59] = mt.name:Clone();
Om[56] = Z;
Om[57] = w;
Om[55] = { };
Om[55].t = hu;
Om[55].ts = true;
Om[55].tt = L[11].TextTruncate.None;
Om[62] = Om[58](Om[59], Om[56](Om[57], 0.05, 0.32, 0.62, 0.4, Om[55]), Lt):FindFirstChildOfClass(o);
Om[61] = { };
Om[61].Color = L[18](L[23], L[12](225, 225, 235));
Om[61].r = 90;
Om[60](Om[62], Om[61]);
R(mt.val:Clone(), Z(w, 0.05, 0.72, 0.62, 0.32, { rt = true, ts = true, t = "<font color=\"#C8C2DC\">Create your account and get TRINITY Finder</font>" }), Lt);
    local function C(Du, su, Fu, am) km(Du.b, function() local wm = pcall(setclipboard, hu);
    Km(Du.l, wm and "Copied!" or "TRINITY");
    jm(wm and Fu or am);
      task.delay(2, function() Km(Du.l, su);
    end);
  end);
end;
C(dt(Z(h, 0.97, 0.5, 0.27, 0.62), Lt, fm, 0.82, 0.56, "Copy Link"), "Copy Link", "TRINITY link copied, paste it in your browser", "Open TRINITY in your browser");
local Du = _(Z(K, 0.5, jt, 0.9, St - jt - 0.02, { v = false, z = 5 }), Pm);
Om[64] = x;
Om[63] = { };
Om[63].Padding = L[15](Ju and 0.022 or 0.018, 0);
Om[63].SortOrder = N;
Om[63].HorizontalAlignment = i;
Om[64]("UIListLayout", Om[63], Du);
local hu = It.FontFace;
  local function su(Fu, am) local wm = _;
  local Cm = { };
  Cm.s = L[16](1, am);
  Cm.o = Fu;
  Cm.z = 6;
  local Fu = wm(Cm, Du);
  Fu:SetAttribute("ac", true);
  return Fu;
end;
  local function Fu(am, wm, Cm, vm, Rm, bm) return dt(Z(h, 1, 0.5, wm, 1, { o = am, z = 7 }), bm, vm, 0.84, 0.6, Cm, Rm);
end;
  local function am(wm, Cm, vm) local Rm = su(wm, Ju and 0.085 or 0.07);
  pt(Z(w, 0.02, 0.5, 0.64, 0.62, { o = 0, xa = Y, t = Cm, z = 6 }), Rm);
  return Fu(0, 0.3, "", zm, vm, Rm);
end;
Jt = su(9, 0);
Om[65] = L[10]("UIFlexItem", Jt);
Om[66] = L[11].UIFlexMode.Fill;
Om[65].FlexMode = Om[66];
Om[68] = _;
Om[67] = { };
Om[67].a = l;
Om[67].p = L[16](0.5, 0.5);
Om[67].z = 6;
local su = Om[68](Om[67], Jt);
  local function wm() local Cm = { };
  Cm[1] = su;
  Cm[2] =(L[14](1, 0, 0, Du.AbsoluteSize.Y * 0.095));
  Cm[1].Size = Cm[2];
end;
wm();
pu(Du:GetPropertyChangedSignal("AbsoluteSize"), wm);
b(su, 0.025);
  local function Cm(vm, Rm, bm, It, ht, wt) local yt = { };
  vm.Active = false;
  local it = ft(vm, Rm, Pu.Field);
  yt[6] = x;
  yt[2] = Z;
  yt[3] = w;
  yt[4] = bm;
  yt[5] = It;
  yt[1] = { };
  yt[1].bt = 1;
  yt[1].ff = hu;
  yt[1].ts = true;
  yt[1].tc = L[23];
  yt[1].PlaceholderText = ht;
  yt[1].PlaceholderColor3 = L[12](196, 190, 214);
  yt[1].t = "";
  yt[1].ClearTextOnFocus = false;
  yt[1].xa = Y;
  yt[1].z = it.l.ZIndex + 1;
  Rm =(yt[6]("TextBox", yt[2](yt[3], yt[4], 0.5, yt[5], 1, yt[1]), it.b));
  yt[8] = x;
  yt[7] = { };
  yt[7].PaddingTop = L[15](wt, 0);
  yt[7].PaddingBottom = L[15](wt, 0);
  yt[8]("UIPadding", yt[7], Rm);
  F(Rm, 1.2, 0.35);
  return Rm;
end;
  local function w(Y, F) local vm, Rm = Z(K, 0.5, Y, 0.92, 0.22), Wt;
  return Cm(vm, Rm, 0.05, 0.9, F, 0.21);
end;
  local function Y(F, vm, Rm, bm) local It, ft = Z(K, F, 0.73, 0.44, 0.22), Wt;
  return dt(It, ft, Rm, 0.86, 0.82, vm, bm);
end;
St = nm;
St.hint = R(mt.val:Clone(), Z(K, 0.5, 0.04, 0.9, 0.15, { rt = true, ts = true, xa = q }), Wt);
nm.hint0 = "<font color=\"#C8C2DC\">Sign in with your </font><font color=\"#FFFFFF\">TRINITY</font><font color=\"#C8C2DC\"> account</font>";
nm.hint.Text = nm.hint0;
local F = w(0.23, "Username or email");
local vm = w(0.48, "Password");
F.Text = U(Mu.u or "");
local Rm, bm, It = xu.sess and "" or U(Mu.p or ""), false, false;
  if Mu.p then
  Mu.p = nil;
  Bu(Mu);
end;
  local function ft() bm = true;
  local ht = vm;
  ht.Text = It and Rm or string.rep("*", #Rm);
  ht = vm;
  ht.CursorPosition = #Rm + 1;
  bm = false;
end;
ft();
  local function ht() local wt = { };
    pu(vm:GetPropertyChangedSignal("Text"), function() if bm then
    return;
  end;
  local bm = vm.Text;
    if It then
    Rm = bm;
    elseif #bm > #Rm then
    Rm ..= bm:sub(#Rm + 1);
    elseif #bm < #Rm then
    local yt = Rm;
    Rm = yt:sub(1, #bm);
  end;
    if not(It) then
    ft();
  end;
end);
local bm = vm;
wt[1] =(L[16](0.74, 1));
bm.Size = wt[1];
local bm;
  bm = dt(Z(h, 0.985, 0.5, 0.19, 0.78, { z = vm.ZIndex }), vm.Parent, em, 0.84, 0.6, "Show", function() It = not It;
  hm(bm, It and "Hide" or "Show", It and zm or em);
  ft();
end);
end;
ht();
  local function h(bm) local It = { };
    if not(wu) then
    return jm("This executor cannot send requests");
  end;
  local wt, yt;
    if bm then
    wt = { };
    wt.rt = Mu.rt;
    yt = wt;
    else
    local it = F.Text:match("^%s*(.-)%s*$");
      if it == "" then
      return jm("Enter your username or email");
    end;
      if Rm == "" then
      return jm("Enter your password");
    end;
    wt, Mu.u = { u = it, p = Rm }, it;
    yt = wt;
  end;
  It[1] =(iu());
  It[2] =(yu());
  It[3] =(math.floor(Wu() * 1000));
  It[4] = L[9].UserId;
  yt.hwid = It[1];
  yt.hw2 = It[2];
  yt.ts = It[3];
  yt.rid = It[4];
  local yu, iu = L[9].Name, gu.ChilliFinderEmbedded;
  local It =(if iu then
  not iu
  else
  "finder") or gu.ChilliHubSaeCleanup and "chilli" or gu.VenyxSAE and("Venyx"):lower() or "other";
  yt.rn = yu;
  yt.hb = It;
    if not bm then
    xu.acct = "Signing in...";
  end;
    task.spawn(function() local yu = pcall;
    local iu = wu;
    local wu = { };
    wu.Url = lu .. "joiner/login";
    wu.Method = "POST";
    wu.Headers = {["Content-Type"] = "text/plain" };
    wu.Body = cu(L[6]:JSONEncode(yt), Gu);
    local It, wt = yu(iu, wu);
    local wu = It and type(wt) == "table" and nu(wt.Body, Gu);
    xu.dirty = true;
      if not(wu) then
        if not(bm) then
        xu.acct = "Could not reach TRINITY, try again";
      end;
      return;
    end;
      if wu.rt == false then
      Mu.rt = nil;
      xu.who = nil;
      Bu(Mu);
    end;
      if wu.rt then
      wt = Mu;
      wt.rt = wu.rt;
      Bu(Mu);
    end;
      if not(bm) then
      Rm = "";
      ft();
    end;
      if not(wu.ok) then
      xu.acct = wu.error or "Sign in failed";
        if not(bm) then
        xu.who = nil;
      end;
      return;
    end;
    xu.who = wu.username;
      if not(wu.active) then
      It = wu.booking or { };
      xu.whoAt = os.clock() + math.clamp((It.startsInMs or 120000) / 1000 + 2, 5, 120);
        if xu.drawer == "sign" then
        xu.drawer = nil;
      end;
      xu.acct = It.state == "upcoming" and("Hi %s, your %s booking starts in %d min"):format(wu.username, It.plan or "",(It.startsInMs or 0) // 60000) or("Hi %s, TRINITY is unlocked"):format(wu.username);
      return;
    end;
    Lm();
    gu.ChilliFinderOwner = xu.me;
    xu.sess = { token = wu.token, secret = wu.secret, plan = wu.plan, delayMs = wu.delayMs, endTs = wu.endTs, username = wu.username };
    table.clear(xu.eggs);
    table.clear(xu.seen);
    xu.last = 0;
    xu.wsAt = 0;
    xu.acct = nil;
    xu.view = nil;
    xu.drawer = nil;
    Ou();
      if not(bm) then
      xu.auto = false;
        pcall(function() L[5]:SetTeleportSetting("__ChilliFinderAuto", false);
      end);
    end;
  end);
end;
  pu(F.FocusLost, function(wu) if wu then
  vm:CaptureFocus();
end;
end);
  pu(vm.FocusLost, function(wu) if wu then
  h();
end;
end);
Y(0.26, "Sign In", Eu, h);
C(Y(0.74, "Sign Up", fm), "Sign Up", "Link copied, open TRINITY in your browser", "Open TRINITY in your browser");
  function nm.signFix() local wu = Wt;
  local yu = Vt(L[7].TouchEnabled and not L[7].KeyboardEnabled and 0.46 or 0.32);
  local iu, Ou, Bu, bm = F.Text, F, vm, "move";
      local It, wt = pcall(function() for yt, yt in ipairs(wu:GetChildren()) do
        if yt:IsA("TextLabel") then
        yt.Parent = yu;
      end;
    end;
    Wt = yu;
    nm.sib = yu;
    bm = "boxes";
    local yt, it, kt = w(0.23, xu.mask("Username or email")), xu.mask;
    kt, F = w(0.48, it("Password")), yt;
    vm = kt;
    it, yt = nm, F;
    yt.Text, it.user = iu, yt;
    bm = "wire";
    ht();
    ft();
      pu(F.FocusLost, function(w) if w then
      vm:CaptureFocus();
    end;
  end);
    pu(vm.FocusLost, function(w) if w then
    h();
  end;
end);
bm = "buttons";
Y(0.26, "Sign In", Eu, h);
C(Y(0.74, "Sign Up", fm), "Sign Up", "Link copied, open TRINITY in your browser", "Open TRINITY in your browser");
end);
  if not(It) then
    for w, w in ipairs(yu:GetChildren()) do
      if w:IsA("TextLabel") then
      w.Parent = wu;
    end;
  end;
  local w = nm;
  Wt = wu;
  nm.sib = wu;
  F, vm = Ou, Bu;
  w.user = Ou;
  pcall(yu.Destroy, yu);
  error("signFix " .. bm .. ": " .. tostring(wt), 0);
end;
xu.sgN, xu.sgOk, yu.Position = 0, true, wu.Position;
pcall(wu.Destroy, wu);
end;
  function xu.relogin() h(true);
end;
  if not(xu.sess) then
    if Mu.rt then
    task.defer(h, true);
    elseif Rm ~= "" then
    task.defer(h);
  end;
end;
Om[69] = { };
Om[69].info = { };
Om[71] = pt;
Om[70] = { };
Om[70].a = Vector2.zero;
Om[70].p = L[14]();
Om[70].s = L[16](1, 0.07);
Om[70].o = - 1;
Om[70].xa = q;
Om[70].t = "";
Om[70].z = 6;
Om[69].head = Om[71](Om[70], Du);
Lt = Om[69];
Lt.head:SetAttribute("ac", true);
Om[73] = R;
Om[74] = Gt();
Om[72] = { };
Om[72].a = Vector2.zero;
Om[72].p = L[14]();
Om[72].s = L[16](1, 0.2);
Om[72].o = 0;
Om[72].z = 6;
Om[72].v = true;
wm =(Om[73](Om[74], Om[72], Du));
wm:SetAttribute("ac", true);
r(L[16](0.31, 0.42), L[16](0.02, 0.06), wm);
jt = { "PLAN", "TIME LEFT", "ENDS AT", "FEED", "DELAY", "FINDER" };
  for h, w in ipairs(jt) do
  et, Wm, Jt = _({ o = h, z = 7 }, wm), mt.val:Clone(), { rt = true, ts = true, xa = q, z = 8 };
  Jt.t = "<font color=\"#C8C2DC\">" .. w .. "</font>";
  R(Wm, Z(K, 0.5, 0, 1, 0.38, Jt), et);
  Om[76] = R;
  Om[77] = mt.name:Clone();
  Om[75] = { };
  Om[75].ts = true;
  Om[75].tt = L[11].TextTruncate.None;
  Om[75].a = L[13](0.5, 1);
  Om[75].p = L[16](0.5, 1);
  Om[75].s = L[16](1, 0.58);
  Om[75].xa = q;
  Om[75].z = 8;
  Om[75].t = "";
  Kt =(Om[76](Om[77], Om[75], et));
  Lt.info[w] = { l = Kt, g = ju(Kt, o) };
end;
    local function h(w, C, q, Y, F) local r = am(w, C, function()
  end);
  local w = r.l;
  local C = x;
  local wu = { };
  wu.bt = 1;
  wu.a = w.AnchorPoint;
  wu.p = w.Position;
  wu.s = w.Size;
  wu.ff = hu;
  wu.ts = true;
  wu.tc = L[23];
  wu.TextTransparency = 1;
  wu.t = "";
  wu.PlaceholderText = "0-" .. q .. "s";
  wu.z = w.ZIndex + 1;
  local yu = C("TextBox", wu, w.Parent);
    pu(yu.Focused, function() yu.TextTransparency = 0;
    w.Visible = false;
  end);
    pu(yu.FocusLost, function() local C = { };
    local wu = yu.Text:lower():gsub("%s", "");
    local iu, Ou = wu:match("^(%d*%.?%d+)([sm]?)$");
    local Bu = wu == "off" and 0 or iu and H(iu) *(Ou == "m" and 60 or 1);
      if Bu then
      C[1] = Nu;
      C[2] = Y;
      C[3] =(L[22](L[20](Bu + 0.5), 0, q));
      C[1][C[2]] = C[3];
      Qu();
      dm();
      else
      jm(F);
    end;
    yu.Text = "";
    yu.TextTransparency = 1;
    w.Visible = true;
    xu.dirty = true;
  end);
  return r;
end;
Lt.age = h(3, "Max egg age for Auto Join", 300, "age", "Type seconds from 0 to 300, like 45 or 3m (0 = Off)");
Lt.night = h(4, "Skip joins before night", 60, "night", "Type seconds from 0 to 60, like 15 (0 = Off)");
  Lt.hold = am(5, "Wait if egg here matches filter", function() Nu.hold = not Nu.hold;
  Qu();
end);
Lt.rel =(if Ju then
not Ju
  else
    am(6, "Auto load after join", function() Nu.reload = not Nu.reload;
    Qu();
  end)) or nil;
    Lt.stl = am(7, "Skip stolen pets this cycle", function() Nu.stl = not Nu.stl;
    Qu();
    dm();
  end);
    Fu(2, 0.31, "Sign Out", Pu.Stop, function() Mu.rt = nil;
    Rm = "";
    ft();
    Vu("Signed out");
    xu.who = nil;
    xu.view = nil;
  end, su);
    Fu(3, 0.31, "Back", em, function() xu.view = nil;
  end, su);
  Om[79] = _;
  Om[78] = { };
  Om[78].s = L[16](1, 0.99);
  Om[78].o = 20;
  Om[78].z = 6;
  Om[78].v = false;
  local h = Om[79](Om[78], Du);
  h:SetAttribute("eg", true);
  local w = "";
  local C = Cm(Z(Vector2.zero, 0.005, 0, 0.6, 0.07), h, 0.06, 0.88, "Search eggs", 0.24);
  Om[81] = R;
  Om[82] = mt.val:Clone();
  Om[80] = { };
  Om[80].rt = true;
  Om[80].ts = true;
  Om[80].a = L[13](1, 0);
  Om[80].p = L[16](0.99, 0.012);
  Om[80].s = L[16](0.38, 0.048);
  Om[80].xa = L[11].TextXAlignment.Right;
  Om[80].z = 8;
  local q = Om[81](Om[82], Om[80], h);
    local function Y(F, r) local wu = _;
    local _ = { };
    _.p = L[16](0, F);
    _.s = L[16](1, r);
    _.z = 6;
    local F = wu(_, h);
    b(F, 0.014);
    return F;
  end;
  Om[85] = Y(0.085, 0.068);
  Om[86] = Y(0.9, 0.095);
  Om[84] = x;
  Om[83] = { };
  Om[83].bt = 1;
  Om[83].bs = 0;
  Om[83].p = L[16](0, 0.168);
  Om[83].s = L[16](1, 0.72);
  Om[83].ScrollBarThickness = 4;
  Om[83].ScrollBarImageColor3 = L[12](200, 190, 230);
  Om[83].CanvasSize = L[14]();
  Om[83].AutomaticCanvasSize = L[11].AutomaticSize.Y;
  Om[83].ScrollingDirection = L[11].ScrollingDirection.Y;
  Om[83].z = 7;
  local _, F, r = Om[85], Om[86], Om[84]("ScrollingFrame", Om[83], h);
  Om[88] = x;
  Om[87] = { };
  Om[87].SortOrder = N;
  Om[87].HorizontalAlignment = i;
  Om[87].CellPadding = L[17](6, 6);
  local h = Om[88]("UIGridLayout", Om[87], r);
  Om[90] = x;
  Om[89] = { };
  Om[89].PaddingTop = L[15](0, 4);
  Om[89].PaddingBottom = L[15](0, 6);
  Om[89].PaddingLeft = L[15](0, 4);
  Om[89].PaddingRight = L[15](0, 9);
  Om[90]("UIPadding", Om[89], r);
    local function i() local N = { };
    local wu = r.AbsoluteSize.X - 13;
      if wu > 40 then
      local yu = L[20]((wu - 18) / 4);
      N[1] = h;
      N[2] =(L[17](yu, L[20](yu * 1.02)));
      N[1].CellSize = N[2];
    end;
  end;
  pu(r:GetPropertyChangedSignal("AbsoluteSize"), i);
  local h, N, wu, yu, iu = { }, 0, false, { }, { { "All", 0 }, { "Divine", 10 }, { "Eternal", 9 }, { "Secret", 8 }, { "Picked", - 1 } };
    local function su() local Ou = { };
    local Bu = #(Nu.only or { });
    q.Text = Bu > 0 and "<font color=\"#7CF25A\">" .. Bu .. " picked</font>" or "<font color=\"#C8C2DC\">All eggs</font>";
      for q, Cm in ipairs(iu) do
      local vm, Rm = yu[q], N;
      Vm(vm, Rm == Cm[2] and fm or em);
    end;
      for q, Cm in ipairs(h) do
      Bu, q = Au;
        if Bu then
        local vm = Au;
        q = vm[Cm.n] == true;
        else
        q = Bu;
      end;
      local Bu, vm = Cm.b, N == 0 or N == - 1 and q;
      local Rm =(vm or Cm.r == N) and(w == "" or Cm.l:find(w, 1, true) ~= nil);
      Bu.Visible = Rm;
      Ou[1] = Cm.st;
      Ou[2] = Cm.st;
      Ou[3] = Cm.st;
      Ou[4] = q and L[12](255, 204, 64) or Cm.c;
      Ou[5] = q and 2.5 or 1.5;
      Ou[6] = q and 0 or 0.6;
      Ou[1].Color = Ou[4];
      Ou[2].Thickness = Ou[5];
      Ou[3].Transparency = Ou[6];
      Ou[7] = Cm.b;
      Ou[8] = Cm.dot;
      Ou[9] = q and L[12](48, 38, 22) or L[12](24, 21, 34);
      Ou[10] = q == true;
      Ou[7].BackgroundColor3 = Ou[9];
      Ou[8].Visible = Ou[10];
    end;
  end;
    for q, Ou in ipairs(iu) do
      yu[q] = Fu(q, 0.18, Ou[1], em, function() N = Ou[2];
      su();
      r.CanvasPosition = Vector2.zero;
    end, _);
    Om[91] = yu[q].l;
    Om[92] =(L[16](0.86, 0.58));
    Om[91].Size = Om[92];
  end;
    pu(C:GetPropertyChangedSignal("Text"), function() w = C.Text:lower():gsub("^%s+", ""):gsub("%s+$", "");
    su();
    r.CanvasPosition = Vector2.zero;
  end);
    local function w() return type(Nu.only) == "table" and Nu.only or { };
  end;
    local function C(q) Nu.only = q;
    Jm();
    Qu();
    dm();
    su();
  end;
    local function q() local yu = { };
      if wu then
      return;
    end;
    wu = true;
    local wu = { };
      pcall(function() local iu = { };
        for Qu, Ou in next, require(L[3].Data.Assets).Directory, nil do
        Qu = type(Ou) == "table" and Ou.Rarity;
        local Bu = Qu and H(Qu.Order or Qu.Index or Qu.Rank);
          if Ou.DisplayName then
            if Bu then
              if Bu >= 8 then
                if not(iu[Ou.DisplayName]) then
                iu[Ou.DisplayName] = true;
                wu[#wu + 1] = { n = Ou.DisplayName, r = Bu, rn = U(Qu.DisplayName or Qu._id or ""), v = H(Ou.EarningRate) or 0 };
              end;
            end;
          end;
        end;
      end;
    end);
      table.sort(wu, function(iu, Qu) if iu.r ~= Qu.r then
      return iu.r > Qu.r;
    end;
    return iu.v > Qu.v;
  end);
    for iu, Qu in ipairs(wu) do
    local wu = Hu(Qu.n);
    local Ou = x;
    local Bu = { };
    Bu.t = "";
    Bu.AutoButtonColor = false;
    Bu.bc = L[12](24, 21, 34);
    Bu.bt = 0.05;
    Bu.o = iu;
    Bu.z = 8;
    local Jm, Cm = wu, Ou("TextButton", Bu, r);
    P(Cm, 0.12);
    yu[2] = x;
    yu[3] = Q;
    yu[1] = { };
    yu[1].ApplyStrokeMode = L[11].ApplyStrokeMode.Border;
    iu =(yu[2](yu[3], yu[1], Cm));
    yu[7] = x;
    yu[5] = Z;
    yu[6] = K;
    yu[4] = { };
    yu[4].bt = 1;
    yu[4].Image = Jm.icon;
    yu[4].ScaleType = L[11].ScaleType.Fit;
    yu[4].z = 9;
    yu[7]("ImageLabel", yu[5](yu[6], 0.5, 0.05, 0.72, 0.54, yu[4]), Cm);
    yu[11] = x;
    yu[9] = Z;
    yu[10] = K;
    yu[8] = { };
    yu[8].bt = 1;
    yu[8].ff = hu;
    yu[8].t = Qu.n;
    yu[8].ts = true;
    yu[8].tc = L[23];
    yu[8].TextStrokeTransparency = 0.35;
    yu[8].z = 9;
    local r = yu[11]("TextLabel", yu[9](yu[10], 0.5, 0.61, 0.92, 0.19, yu[8]), Cm);
    yu[13] = x;
    yu[14] = o;
    yu[12] = { };
    yu[12].r = 90;
    yu[12].Color = Jm.grad and Qu.r ~= 8 and Jm.grad.Color or L[18](Qu.r == 8 and L[12](225, 230, 240) or Jm.color);
    yu[13](yu[14], yu[12], r);
    yu[16] = R;
    yu[17] = r:Clone();
    yu[15] = { };
    yu[15].t = Qu.rn:upper();
    yu[15].p = L[16](0.5, 0.82);
    yu[15].s = L[16](0.66, 0.12);
    yu[15].TextStrokeTransparency = 0.6;
    yu[16](yu[17], yu[15], Cm);
    yu[19] = B;
    yu[18] = { };
    yu[18].bc = L[23];
    yu[18].a = L[13](1, 0);
    yu[18].p = L[16](0.95, 0.05);
    yu[18].s = L[16](0.2, 0.2);
    yu[18].z = 10;
    yu[18].v = false;
    r =(yu[19](yu[18], Cm));
    P(r, 1);
    L[10](E, r);
    yu[21] = x;
    yu[22] = o;
    yu[20] = { };
    yu[20].r = 90;
    yu[20].Color = L[18](L[12](255, 222, 90), L[12](255, 150, 20));
    yu[21](yu[22], yu[20], r);
    yu[24] = x;
    yu[25] = Q;
    yu[23] = { };
    yu[23].Thickness = 1.5;
    yu[23].Color = L[12](70, 40, 0);
    yu[24](yu[25], yu[23], r);
    local hu = { { 0.36, 0.58, 0.3, 45 }, { 0.58, 0.48, 0.56, - 50 } };
      for wu, wu in ipairs(hu) do
      yu[33] = P;
      yu[32] = B;
      yu[27] = Z;
      yu[28] = l;
      yu[29] = wu[1];
      yu[30] = wu[2];
      yu[31] = wu[3];
      yu[26] = { };
      yu[26].bs = 0;
      yu[26].bc = L[23];
      yu[26].r = wu[4];
      yu[26].z = 11;
      yu[33](yu[32](yu[27](yu[28], yu[29], yu[30], yu[31], 0.14, yu[26]), r), 1);
    end;
    h[#h + 1] = { b = Cm, st = iu, dot = r, n = Qu.n, l = Qu.n:lower(), r = Qu.r, c = Jm.color };
      km(Cm, function() local r, hu = w(), Qu.n;
      local wu = table.find(r, hu);
        if wu then
        table.remove(r, wu);
        else
        r[#r + 1] = hu;
      end;
      C(r);
    end);
  end;
  i();
end;
  Fu(1, 0.3, "Select all", zm, function() local i = w();
    for w, w in ipairs(h) do
      if w.b.Visible then
        if not(table.find(i, w.n)) then
        i[#i + 1] = w.n;
      end;
    end;
  end;
  C(i);
end, F);
  Fu(2, 0.3, "Clear", em, function() C({ });
end, F);
  Fu(3, 0.3, "Done", Eu, function() xu.view = "ac";
end, F);
  Lt.only = am(2, "Only these eggs", function() q();
  N = 0;
  su();
  xu.view = "eg";
end);
  local function h(w) xu.drawer = xu.drawer ~= w and w or nil;
  xu.view = nil;
end;
  local function w() if Zu() then
  xu.drawer, xu.view = nil, xu.view ~= "ac" and "ac" or nil;
  else
  h("sign");
end;
end;
nm.acctF = w;
  for i, C in next, Dt, nil do
  ym(C);
    km(C.b, i == "acct" and w or function() h(i);
  end);
end;
  if at then
  Y = Gm(at.b:Clone());
  Wm = Y.b;
  Om[93] =(L[16](0.1, 0.5));
  Om[94] =(L[16](0.665, 0.5));
  Wm.Size = Om[93];
  Wm.Position = Om[94];
  Om[95] =(ju(Wm, E) or L[10](E, Wm));
  Om[95].AspectRatio = 1;
  Y.l.Visible = false;
  Jt = x("ImageLabel", Z(l, 0.5, 0.5, 0.74, 0.74, { bt = 1, Image = "rbxasset://textures/ui/Settings/MenuBarIcons/GameSettingsTab.png", z = Y.l.ZIndex + 1 }), Wm);
  L[10](E, Jt);
  _ = { { - 2, 0 }, { 2, 0 }, { 0, - 2 }, { 0, 2 }, { - 1.5, - 1.5 }, { 1.5, 1.5 }, { - 1.5, 1.5 }, { 1.5, - 1.5 } };
    for h, h in ipairs(_) do
    et, jt = Jt:Clone(), { ImageColor3 = j, z = Jt.ZIndex - 1 };
    Om[96] =(L[14](0.5, h[1], 0.5, h[2]));
    jt.p = Om[96];
    R(et, jt, Wm);
  end;
  Vm(Y, zm);
  ym(Y);
  km(Wm, w);
  Wm.Parent = at.b.Parent;
  nm.gear = Y;
end;
et = Vt(0.1);
b(et, 0.02);
nm.rb = { };
  for h = 1, 5, 1 do
    nm.rb[h] = dt({ a = l, o = h, v = false }, et, nil, 0.9, 0.6, nil, function() xu.askRoom(h);
  end);
end;
Kt, F, Y = nm, nm, et.Size.Y.Scale + Tt;
Kt.rs = et;
F.rsH = Y;
Om[98] = B;
Om[97] = { };
Om[97].bc = j;
Om[97].bt = 0.45;
Om[97].bs = 0;
Om[97].a = L[13](0.5, 1);
Om[97].p = L[16](0.5, 1);
Om[97].s = L[16](1, 1.14);
Om[97].Active = true;
Om[97].v = false;
Om[97].z = 50;
Tt =(Om[98](Om[97], Pm));
Om[103] = R;
Om[104] = Vt(0.3);
Om[100] = Z;
Om[101] = l;
Om[102] = 0.3 * Xt;
Om[99] = { };
Om[99].v = true;
Om[99].bc = L[12](30, 28, 42);
Om[99].bt = 0;
local h = Om[103](Om[104], Om[100](Om[101], 0.5, 0.54, 0.84, Om[102], Om[99]), Tt);
  local function i(C, N) return R(lt:Clone(), Z(K, 0.5, C, 0.9, N, { TextWrapped = true, t = "" }), h);
end;
jt, wm, mt, et = nm, nm, i(0.1, 0.24), i(0.36, 0.28);
jt.askT = mt;
wm.askB = et;
  local function K(C, N, q, Y) return dt(Z(l, C, 0.8, 0.42, 0.26), h, q, 0.88, 0.6, N, Y);
end;
gt = nm;
  gt.askC = K(0.27, "Cancel", em, function() xu.ask = nil;
end);
St = nm;
  St.askS = K(0.73, "Switch", Eu, function() local h = xu.ask;
  xu.ask = nil;
    if h then
    xu.setRoom(h);
  end;
end);
gt, Wm, jt, Kt, _, et, i, K, Jt = nm, nm, nm, nm, nm, nm, nm, nm, nm;
nm.ask = Tt;
gt.B = Dt;
Wm.V = Lt;
jt.ov = Du;
Kt.stat = lt;
_.scroll = Nm;
et.title = ut;
i.autoB = at;
K.pk = zt;
Jt.sib = Wt;
Nm, i, zt = nm, nm, Bm.Position;
Nm.panel = Pm;
i.home = zt;
xu.tx = { };
xu.txOn = nil;
xu.sgOk = nil;
  for K, K in ipairs(Pm:GetDescendants()) do
    if K:IsA("TextLabel") or K:IsA("TextButton") then
      if K.Text ~= "" then
      xu.tx[K] = { K.Text, K.Visible, K.TextTransparency };
    end;
  end;
end;
Pm.Position = nm.home;
  for K, K in ipairs(Pm:GetDescendants()) do
    if K:IsA(Q) then
      if not(K:GetAttribute("own")) then
        zt, Bm = pcall(function() return K.StrokeSizingMode;
      end);
        if zt then
          if Bm ~= L[11].StrokeSizingMode.ScaledSize then
          cm[K] = K.Thickness / Zm;
        end;
        else
        cm[K] = K.Thickness / Zm;
      end;
    end;
  end;
end;
  if Ju then
  nm.cS = { };
  Tt, Jt = ipairs, I[118](Fm:GetDescendants());
    for K, K in Tt(I:Vy(Jt)) do
      if K:IsA(Q) then
      cm[K] = nil;
      nm.cS[#nm.cS + 1] = K;
    end;
  end;
end;
lm(Pm);
rm = rm:Clone();
_m:Destroy();
local K = sm.ActivePets;
local h = L[10]("ScreenGui");
h.Name, h.Archivable, h.ResetOnSpawn, h.IgnoreGuiInset, h.ZIndexBehavior, h.DisplayOrder = pm(), false, false, K.IgnoreGuiInset, K.ZIndexBehavior, K.DisplayOrder;
h.Enabled = false;
  pcall(function() h.ScreenInsets = K.ScreenInsets;
end);
nm.gui = h;
gu.ChilliFinderGui = h;
Pm.Parent = h;
h.Parent = qm;
Lt = D[20];
  if Lt then
  ut = D[20];
    if ut.langRoot then
    w = D[20];
    w.langRoot(h);
  end;
end;
pu(Pm:GetPropertyChangedSignal("AbsoluteSize"), tm);
Kt, ut, mt = ipairs, { }, sm.ActivePets;
I:ly(ut, 0, mt, sm.Growing);
  for K, K in Kt(ut) do
    if K then
      pu(K:GetPropertyChangedSignal("Enabled"), function() if K.Enabled then
        if Um then
        om(true);
      end;
    end;
  end);
end;
end;
return true;
end;
  local function K(h) local w = { };
    if type(h) == "table" then
      if h.rooms ~= nil then
      w[1] = xu;
      w[2] = xu;
      w[3] = xu;
      w[4] = h.rooms or nil;
      w[5] = h.room;
      w[6] = L[19]() +(H(h.roomNext) or 0) / 1000;
      w[1].rooms = w[4];
      w[2].room = w[5];
      w[3].roomAt = w[6];
      xu.dirty = true;
    end;
  end;
end;
  xu.setRoom = function(h) if h == xu.room then
  return;
  elseif not(xu.sess) then
  return;
end;
local w = xu.sess;
  task.spawn(function() local i, C = pcall(L[1].HttpGet, L[1], lu .. "joiner/room?s=" .. w.token .. "&r=" .. h);
  local N = i and nu(C, w.secret, true);
    if not(N) then
    return jm("Could not change room, try again");
  end;
  K(N);
    if not(N.ok) then
    xu.ask = h;
    return;
  end;
  table.clear(xu.eggs);
  table.clear(xu.seen);
  xu.roomNew = true;
  fu(N.eggs);
  dm();
  um();
end);
end;
  xu.askRoom = function(h) if h ~= xu.room then
  xu.ask = h;
end;
end;
  local function h(w) local i = nm;
    for C, C in ipairs(i.cards) do
    C.f.Size = mu(C.f.Size.X, w);
  end;
end;
  local function w(i, C) hm(i, C and "ON" or "OFF", C and Eu or em);
end;
  xu.fakeG = function() local i = L[19]();
    if i <(xu.fgAt or 0) then
    return xu.fgV;
  end;
  xu.fgAt = i + 5;
    for i in next, gu, nil do
      if type(i) == "string" then
        if i:find("^__ChilliV%d") then
        xu.fgV = true;
        return true;
        elseif i == "__ChilliOrigQueue" then
        xu.fgV = true;
        return true;
        elseif i == "__ChilliOnTpHooked" then
        xu.fgV = true;
        return true;
        elseif i == "__ChilliBootQueuedSession" then
        xu.fgV = true;
        return true;
      end;
    end;
  end;
  return xu.fgV;
end;
  xu.guard = function() local i, C = L[19](), nm.gui;
    if C then
      if getconnections then
        if i <(xu.gdAt or 0) then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  xu.gdAt = i + 0.2;
  local N, q = au.own, false;
    local function Y(E) local _, Z = pcall(getconnections, E);
      if _ then
        for _, _ in ipairs(Z) do
        E = _.Function;
          if E then
            if not(N[E]) then
            q = true;
            pcall(_.Disable, _);
          end;
        end;
      end;
    end;
  end;
    local function E(_) q = false;
    Y(_.Changed);
    Y(_.AncestryChanged);
    Y(_.ChildAdded);
      for Z, Z in ipairs(xu.gdP) do
      local F, b = pcall(_.GetPropertyChangedSignal, _, Z);
        if F then
        Y(b);
      end;
    end;
    _ = q;
    return _;
  end;
  local q, _, Z = xu.gdL or { }, xu.gdH;
    if _ then
    Z = _;
    else
    local F, b = setmetatable, { __mode = "k" };
    Z = F({ }, b);
  end;
  xu.gdL = q;
  xu.gdH = Z;
    if xu.gdOn ~= C then
    xu.gdOn = C;
      pu(C.DescendantAdded, function(Z) xu.gdL[#xu.gdL + 1] = Z;
        if xu.junk(Z) then
        task.defer(pcall, Z.Destroy, Z);
      end;
    end);
      for Z, Z in ipairs(C:GetDescendants()) do
        if xu.junk(Z) then
        pcall(Z.Destroy, Z);
      end;
    end;
    q = nm.title;
      while q and q ~= C do
      xu.gdH[q] = true;
      q = q.Parent;
    end;
    local Z, F, b, r = ipairs, { }, nm.sib, nm.hint;
    I:ly(F, 0, b, r, nm.user);
      for b, b in Z(F) do
      xu.gdH[b] = true;
    end;
  end;
  Y(C.DescendantAdded);
  Y(C.ChildAdded);
  Y(C.DescendantRemoving);
  Y(C.AncestryChanged);
  Y(C:GetPropertyChangedSignal("Enabled"));
    if #xu.gdL == 0 and i >=(xu.gdW or 0) then
    xu.gdW = i + 30;
      for i, i in ipairs(C:GetDescendants()) do
        if i:IsA("GuiObject") then
        xu.gdL[#xu.gdL + 1] = i;
      end;
    end;
  end;
    for i in next, xu.gdH, nil do
      if i.Parent then
      E(i);
      else
      xu.gdH[i] = nil;
    end;
  end;
    for i = 1, 10, 1 do
    _ = table.remove(xu.gdL);
      if not _ then
      break;
    end;
      if xu.junk(_) then
      pcall(_.Destroy, _);
      elseif _.Parent then
        if E(_) then
        xu.gdH[_] = true;
      end;
    end;
  end;
    if nm.title then
    E, q = ipairs, nm.title;
      for i, i in E(q:GetChildren()) do
        if i:IsA("GuiObject") then
        pcall(i.Destroy, i);
      end;
    end;
  end;
  C = gu.__ChilliV5State;
    if type(C) == "table" then
      for i, q in next, C, nil do
        if type(q) == "function" then
          if not(N[q]) then
          C[i] = xu.nop;
        end;
      end;
    end;
  end;
end;
Tu = D[20];
  if Tu then
  Ym = D[20];
  Ym.fakeG = xu.fakeG;
end;
  xu.fbFix = function(i, C) local N, q = ipairs, { i:GetPropertyChangedSignal("Visible"), i:GetPropertyChangedSignal("Parent"), i.Changed, i.AncestryChanged };
    for Y, Y in N(q) do
    local N, q = pcall(getconnections, Y);
      if N then
        for N, N in ipairs(q) do
          if N.Enabled then
            if N.Function then
              if not(au.own[N.Function]) then
              pcall(N.Disable, N);
            end;
          end;
        end;
      end;
    end;
  end;
    for N, N in ipairs(C:GetChildren()) do
      if N ~= i then
        if N.Name:find("^ChilliFinder") then
        N:Destroy();
      end;
    end;
  end;
  C = gethui and gethui();
    if C then
      for i, i in ipairs(C:GetChildren()) do
        if i.Name:find("^ChilliGV") then
        i:Destroy();
      end;
    end;
  end;
end;
  xu.junk = function(i) return i.Name:sub(1, 6) == "Chilli";
end;
xu.gdP = { "Text", "ContentText", "TextTransparency", "Visible", "TextColor3", "Size", "Position", "ImageTransparency", "BackgroundTransparency" };
  xu.nop = function()
end;
  xu.reclaim = function() if not(xu.gdT) then
  xu.gdT = true;
      task.spawn(function() while true do
      local i = Su and xu.fakeV;
        if not i then
        break;
      end;
      pcall(xu.guard);
      pcall(xu.reclaim);
      task.wait(0.2);
    end;
    xu.gdT = nil;
  end);
end;
xu.sw = xu.sw or { };
  if nm.panel then
    if not(nm.panel.Visible) then
    nm.panel.Visible = true;
  end;
end;
local i, C = pairs, xu.tx or { };
  for N, q in i(C) do
  local Y = N.Parent;
    if Y then
    local E, _ = xu.mask(q[1]), xu.sw[N];
      if _ then
        if _.Parent ~= Y then
        pcall(_.Destroy, _);
        xu.sw[N] = nil;
        N.Text = "";
        _ = nil;
        else
      end;
      else
    end;
      if _ then
      else
      N.RichText = true;
        if xu.txOn then
          if N.Text ~= E then
          local Z = N:Clone();
          Z.Name = "t" .. math.random(1000000000);
          Z.RichText = true;
          Z.Text = E;
          Z.Visible = true;
          Z.TextTransparency = 0;
            for F, F in ipairs(Z:GetChildren()) do
              if F:IsA("UIStroke") then
              F.Enabled = true;
            end;
          end;
            for F, F in ipairs(N:GetChildren()) do
              if F:IsA("UIStroke") then
              F.Enabled = false;
            end;
          end;
          Z.Parent, xu.sw[N] = Y, Z;
          _ = Z;
          else
            if N.Text ~= E then
            N.Text = E;
          end;
        end;
        else
          if N.Text ~= E then
          N.Text = E;
        end;
      end;
        if not(xu.txOn) then
        N.Visible = q[2];
      end;
        if N.TextTransparency ~= q[3] then
        N.TextTransparency = q[3];
      end;
    end;
      if _ then
        if _.Text ~= E then
        _.Text = E;
      end;
      local q = N ~= nm.stat or N.Visible;
        if _.Visible ~= q then
        _.Visible = q;
      end;
        if _.TextTransparency ~= 0 then
        _.TextTransparency = 0;
      end;
        if N.TextTransparency ~= 1 then
        N.TextTransparency = 1;
      end;
    end;
  end;
end;
C, i = nm.B.acct, os.clock();
C.par = C.par or C.b.Parent;
local N, q = xu.txOn;
  if N then
  local Y = C.b.Visible;
  q = if Y then
  C.b.Parent ~= C.par
  else
  not Y;
  else
  q = N;
end;
  if q and i >=(C.at or 0) then
  local Y, E = C.b, C.b:Clone();
    for _, Z in pairs(C) do
      if typeof(Z) == "Instance" then
        if Z ~= Y then
          if Z ~= C.par then
          N = E:FindFirstChild(Z.Name, true);
          C[_], xu.tx[Z] = N, nil;
            if N then
              if N:IsA("TextLabel") then
              N.RichText = true;
            end;
          end;
        end;
      end;
    end;
  end;
  E.Name, E.Visible, C.b, C.at = "b" .. math.random(1000000000), true, E, i + 1;
  E.Parent = C.par;
  km(E, nm.acctF);
  pcall(Y.Destroy, Y);
end;
  if not(C.b.Visible) then
  C.b.Visible = true;
end;
  if xu.drawer == "sign" then
  q, N = ipairs, nm;
  C = I[118](N.sib:GetDescendants());
    for Y, E in q(I:Vy(C)) do
      if E:IsA("TextBox") then
      Y = E;
        while true do
        local q = Y and Y ~= nm.sib;
          if not q then
          break;
        end;
          if Y:IsA("GuiObject") then
            if not(Y.Visible) then
            Y.Visible = true;
          end;
        end;
          if Y:IsA("TextBox") then
            if Y.TextTransparency > 0 then
            Y.TextTransparency = 0;
          end;
        end;
        Y = Y.Parent;
      end;
    end;
  end;
end;
N = xu.sgOk;
C = if N then
xu.drawer == "sign" and not nm.sib.Visible
  else
  not N;
    if C then
      if i >=(xu.sgAt or 0) then
        if(xu.sgN or 0) < 3 then
        xu.sgAt, xu.sgN = i + 2,(xu.sgN or 0) + 1;
        nm.signFix();
      end;
    end;
  end;
  xu.txOn = true;
end;
  local function i() local C = { };
    if not(nm.panel) then
    return;
  end;
  local N = nm.title and nm.title.ContentText;
    if not(xu.fakeV) then
    local q = nm.vip;
    local Y, E =(if q then
    not q
    else
    N) and N ~= "" and N ~= "TRINITY Finder";
      if Y then
      E = Y;
      else
      q = D[20];
        if q then
        local Y = D[20];
        E = Y.fake;
        else
        E = q;
      end;
    end;
      if E then
      xu.fakeV = true;
      elseif xu.fakeG() then
      xu.fakeV = true;
    end;
  end;
    if xu.fakeV then
    local q, Y = pcall(xu.reclaim);
      if not(q) then
      xu.rcE = Y;
    end;
  end;
  N = _u();
  local q, Y = N and(Ru()), Zu();
  local E = Y and xu.view or nil;
  local _ = not E;
  local Z =(if E then
  _
  else
  xu.drawer ~=(Y and "sign")) and xu.drawer or nil;
  local F, b, r, Du = Z == "rar", nm.geo, nm.B, nm.V;
  local Ju = L[19]();
  nm.ov.Visible, nm.scroll.Visible, nm.sib.Visible, nm.pk.Visible, nm.stat.Visible = E ~= nil, E == nil, Z == "sign", F, Z == nil and _;
    if Z == "sign" then
    local Tu = Ju - xu.msgAt < 6 and xu.msg ~= "" and xu.msg or xu.acct;
    Km(nm.hint, Tu and "<font color=\"#FFD24A\">" .. Tu:gsub("[<>&]", ""):gsub("chillihub%.pro", "<font color=\"#FFFFFF\">TRINITY</font>") .. "</font>" or nm.hint0);
  end;
  local Tu = nm;
    for hu, wu in pairs(Tu.sl) do
    wu.f.Visible = Z == hu;
      if Z == hu then
      wu.sync();
    end;
  end;
    if F then
    local hu, wu = L[21](8, L[20](nm.pk.AbsoluteSize.Y * 0.4)), nm;
      for yu, yu in ipairs(wu.opts) do
      yu.tc.MaxTextSize = hu;
      Vm(yu, yu.v == Nu.rar and Eu or zm);
    end;
  end;
  Tu = N and U(xu.sess.plan or "") or false;
    if nm.vip ~= Tu then
    nm.vip = Tu;
      if nm.hg then
      nm.hg.Color = Tu and Pu.HeadVip or Pu.Head;
    end;
    Vm(nm.hp, Tu and Pu.HudVip or Pu.Hud);
    local hu = nm.title;
      if hu then
      local wu, yu, iu = ju(hu, o), ju(hu, Q), nm;
      iu.t0 = iu.t0 or { f = hu.FontFace, c = hu.TextColor3, p = hu.Position, s = yu and yu.Color };
      Km(hu, "TRINITY Finder");
      C[1] = nm.t0.p;
      C[2] = Tu and Font.new("rbxasset://fonts/families/GothamSSm.json", L[11].FontWeight.Heavy) or nm.t0.f;
      C[3] = Tu and L[23] or nm.t0.c;
      hu.Position = C[1];
      hu.FontFace = C[2];
      hu.TextColor3 = C[3];
        if wu then
        wu.Enabled = not Tu;
      end;
        if yu then
        yu.Color = Tu and j or nm.t0.s;
      end;
    end;
  end;
    if nm.foot.Visible == Y then
    nm.foot.Visible, b.bottom = not Y, Y and b.bFull or b.bFoot;
    h(Y and b.cFull or 0.2);
  end;
  Tu = N and xu.rooms ~= nil;
  local j = Tu and nm.rsH or 0;
    if nm.hr ~= Tu then
    nm.hr = Tu;
    local hu = L[16](0.5, b.st + j);
    nm.stat.Position, nm.sib.Position, nm.pk.Position = hu, hu, hu;
    local wu = nm;
      for yu, yu in pairs(wu.sl) do
      yu.f.Position = hu;
    end;
      if Y then
      h(b.cFull *(b.bottom - b.top) /(b.bottom - b.top - j));
    end;
  end;
  nm.rs.Visible = Tu and _;
    if Tu then
    local h, hu = #xu.rooms, nm;
      for wu, yu in ipairs(hu.rb) do
      _ = xu.rooms[wu];
      yu.b.Visible = _ ~= nil;
        if _ then
        C[4] = yu.b;
        C[5] =(L[16]((0.94 - 0.02 *(h - 1)) / h, 0.72));
        C[4].Size = C[5];
        hm(yu,("Room %d: %d %s"):format(wu, _, _ == 1 and "user" or "users"), wu == xu.room and Eu or zm);
      end;
    end;
    else
    xu.ask = nil;
  end;
  nm.ask.Visible = xu.ask ~= nil;
    if xu.ask then
    Tu = math.ceil((xu.roomAt or 0) - Ju);
    Km(nm.askT, Tu > 0 and "Switch cooldown" or("Switch to Room %d?"):format(xu.ask));
    Km(nm.askB, Tu > 0 and("You can switch again in %d:%02d."):format(Tu // 60, Tu % 60) or "You can only join new eggs after switching.\10Switch cooldown: 2 min.");
    Km(nm.askC.l, Tu > 0 and "OK" or "Cancel");
    C[6] = nm.askC.b;
    C[7] = nm.askS.b;
    C[8] =(L[16](Tu > 0 and 0.5 or 0.27, 0.8));
    C[9] = Tu <= 0;
    C[6].Position = C[8];
    C[7].Visible = C[9];
  end;
  Tu = Z and(Z == "sign" and nm.sib or nm.pk).Size.Y.Scale or 0;
  _ = Tu > 0 and b.st + j + Tu + b.gap or b.top + j;
  j = mu(b.sx, b.bottom - _);
    if nm.scroll.Size ~= j then
    nm.scroll.Size, nm.scroll.Position = j, mu(b.px, _ +(b.bottom - _) * b.aY);
  end;
  _, b = ipairs, nm.ov;
    for h, h in _(b:GetChildren()) do
      if h:IsA("GuiObject") then
      h.Visible = E ~= nil and h:GetAttribute(E) == true;
    end;
  end;
  Km(r.force.Cap, "FORCE JOIN");
  _, Tu, j = r.force, tu(Nu.gap), Z == "force" and fm or Nu.gap > 0 and Eu;
  hm(_, Tu, j or em);
  Km(r.min.Cap, "MIN VALUE");
  hm(r.min, Yu(Nu.min), Z == "min" and fm or zm);
  Km(r.rar.Cap, "RARITY");
  hm(r.rar, Cu[table.find(vu, Nu.rar) or 1][1], F and fm or zm);
  _ = N and xu.sess.endTs / 1000 - Wu() or 0;
  Km(r.acct.Cap, N and U(xu.sess.plan):upper() or "ACCOUNT");
  F, Tu = r.acct, N and("%dh%02dm"):format(_ // 3600, _ % 3600 // 60) or Y and "No plan";
  hm(F, Tu or Z == "sign" and "Hide" or "Sign In",(Z == "sign" or E) and em or fm);
    if nm.autoB then
    hm(nm.autoB, xu.auto and "AUTO ON" or "AUTO OFF", xu.auto and Eu or em);
  end;
  Vm(nm.gear,(E == "ac" or Z == "sign") and Eu or zm);
  Y = nm.stat;
  Z = Dm and("%s %s  |  try %d  |  %ds%s"):format(Dm.force and "Force joining" or "Joining", Dm.e.name, Dm.tries, L[21](0, Dm.stop - Ju), Dm.why ~= "" and "  |  " .. Dm.why or "") or Ju - xu.msgAt < 6 and xu.msg ~= "" and xu.msg;
  b, Ju = Z or(if N then
  not N
  else
  xu.acct or(#xu.top > 0 and "Top 5 recent eggs" or "No big eggs right now") .. "  |  Book at TRINITY") or(if q then
  not q
  else
  "Paused: Finder runs in another script") or xu.auto and gm() and "Auto waits: night is close" or xu.auto and Nu.hold and xu.hold and "Auto waits: an egg here matches your filter" or xu.newWait and "Waiting for new eggs to join";
    if b then
    Ju = b;
    else
    F, Tu, j = xu.ws and "Live" or "Connecting", #xu.top, xu.auto and(#(xu.pick or { }) > 0 and "  |  Auto joining" or "  |  Auto waits");
    Ju =("%s  |  %d eggs%s"):format(F, Tu, j or "");
  end;
  Km(Y, Ju);
    if nm.lb then
    nm.lb.b.Visible = N == true;
    Km(nm.lb.l,({[0] = "Matching Eggs", "Top Value", "Newest" })[Nu.list]);
  end;
    if nm.bl then
    nm.bl.b.Visible = N == true;
  end;
  C[10] = nm.stat;
  C[11] = Dm and L[12](255, 196, 77) or L[23];
  C[10].TextColor3 = C[11];
    if E == "ac" then
    F = N and xu.sess or { username = xu.who, endTs = Wu() * 1000 };
    Km(Du.head, "Signed in as " .. U(F.username or "?"));
    j =(L[21](0, L[20](F.endTs / 1000 - Wu())));
    _ =(L[12](255, 120, 110));
    Z =(L[12](255, 200, 80));
    Y =(L[12](124, 242, 90));
      local function h(mu, hu, wu) local yu = { };
      local iu = Du.info[mu];
      Km(iu.l, hu);
      yu[1] = iu.g;
      yu[2] =(L[18](wu));
      yu[1].Color = yu[2];
      iu.g.Rotation = 90;
    end;
    h("PLAN", N and U(F.plan or "?"):upper() or "NONE", N and L[12](255, 214, 90) or _);
    Tu = not N;
    h("TIME LEFT",(if N then
    Tu
    else
    "-") or j >= 3600 and("%dh %02dm"):format(j // 3600, j % 3600 // 60) or("%dm %02ds"):format(j // 60, j % 60), j < 600 and _ or L[23]);
    h("ENDS AT", N and os.date("%H:%M", L[20](F.endTs / 1000)) or "-", L[23]);
    h("FEED",(if N then
    Tu
    else
    "Off") or xu.ws and "Live" or "Polling", xu.ws and Y or Z);
    h("DELAY",(if N then
    Tu
    else
    "-") or(F.delayMs or 0) > 0 and "+" .. F.delayMs / 1000 .. "s" or "Instant",(F.delayMs or 0) > 0 and Z or Y);
    h("FINDER",(if N then
    Tu
    else
    "-") or q and "Here" or "Other", q and Y or _);
    h = #(Nu.only or { });
    hm(Du.only, h > 0 and h ..(h == 1 and " egg" or " eggs") or "All", h > 0 and fm or zm);
    w(Du.hold, Nu.hold);
    Ju, h = Du.age, Nu.age > 0 and(Nu.age < 60 and Nu.age .. "s" or Nu.age // 60 .. "m" ..(Nu.age % 60 > 0 and " " .. Nu.age % 60 .. "s" or ""));
    hm(Ju, h or "Off", Nu.age > 0 and zm or em);
    hm(Du.night, Nu.night > 0 and Nu.night .. "s" or "Off", Nu.night > 0 and zm or em);
      if Du.rel then
      w(Du.rel, Nu.reload);
    end;
    w(Du.stl, Nu.stl);
  end;
  Z, r = ipairs, nm.cards;
    for h, w in Z(r) do
    Ju = Um and E == nil and xu.top[h] or nil;
    w.e = Ju;
    zu(w.f, "Visible", Ju ~= nil);
      if Ju then
      _ = w.f.AbsoluteSize.Y;
        if w.ek ~= Ju or w.eh ~= _ then
        w.ek = Ju;
        w.eh = _;
        Tu, j = Hu(Ju.name), U(Ju.mutation or "");
          if w.icon then
          zu(w.icon, "Image", Tu.icon);
        end;
        F = j:match("^%s*([^,]-)%s*,") or j:match("^%s*(.-)%s*$");
        C[14] = F ~= "";
          if C[14] then
          C[13] = bu[F];
            if not C[13] then
            C[12] = { };
            I:ly(C[12], 0, F, L[12](225, 225, 235));
            C[13] = C[12];
          end;
          C[14] = C[13];
        end;
        h = C[14] or nil;
        zu(w.name, "TextSize", L[21](8, L[20](_ * 0.33)));
        w.mh.Visible = h ~= nil;
          if h then
            if w.mk ~= F then
            w.mk = F;
            Km(w.mh, h[1]);
            C[15] = w.mg;
            C[16] = h[2] and L[18](h[2]) or ru;
            C[15].Color = C[16];
          end;
        end;
        Km(w.name, U(Ju.name));
        zu(w.mh, "TextSize", L[21](7, L[20](_ * 0.2)));
          if w.nk ~= Ju.name then
          w.nk = Ju.name;
          b = Ju.rarity == 8;
          C[17] = w.ng;
          C[18] = Tu.grad and not b and Tu.grad.Color or L[18](b and L[12](220, 226, 236) or Tu.color);
          C[17].Color = C[18];
          w.ng.Rotation = Tu.grad and Tu.grad.Rotation or 90;
        end;
      end;
      Y = N and(Ju.gone == true or Tm(Ju)) or false;
        if w.gone then
          if w.gone.Visible ~= Y then
          w.gone.Visible = Y;
          w.icon.ImageTransparency = Y and 0.5 or 0;
        end;
      end;
      local j = U(Ju.valueText or "");
      Km(w.val, "<font color=\"#7CF25A\">$" ..(j ~= "" and j or U(Ju.value)) .. "</font>" ..((H(Ju.size) or 0) > 0 and("  <font color=\"#FFD24A\">x%.2f</font>"):format(Ju.size) or "") ..(N and(Ju.pm or 0) > 0 and("  <font color=\"#9FD1FF\">%d/%d</font>"):format(Ju.pc or 0, Ju.pm) or "") .. "  <font color=\"#B8B4C8\">" .. Im(Ju) .. "</font>");
      local h, C, E = Dm and Dm.e == Ju, qu(Ju), q and Ju.jobId and not(Nu.bl and Ju.placeId ~= Sm);
      local q, _ = w.b, h and "Stop" or C and "Here";
      j = _ or Y and "Gone" or(if N then
      E
      else
      not N) and "Join" or Nu.bl and Ju.placeId ~= Sm and "Normal";
      local w, _ = j or "Locked", h and Pu.Stop or(C or Y) and em;
      hm(q, w, _ or(if N then
      not N
      else
      fm) or E and(Nu.list > 0 and not(xu.pickSet or { })[Ju] and zm or Eu) or em);
    end;
  end;
    if nm.badge then
    Y = N and #(xu.pick or { }) or 0;
    nm.badge.Visible = Y > 0;
      if nm.bIcon then
      zu(nm.bIcon, "Image", xu.top[1] and Hu(xu.top[1].name).icon or nm.bIcon0);
    end;
    Km(nm.badgeT, Y > 99 and "99+" or U(Y));
  end;
end;
  local function j() if xu.ws then
  return;
  elseif xu.wsP then
  return;
  elseif xu.wsC then
  return;
  elseif os.clock() < xu.wsAt then
  return;
  elseif _u() then
    if not(Ru()) then
    return;
  end;
  else
  return;
end;
xu.wsAt = os.clock() + 3;
local h = WebSocket and(WebSocket.connect or WebSocket.new) or syn and syn.websocket and syn.websocket.connect;
  if not h then
  return;
end;
xu.wsC = true;
  task.spawn(function() local w, C = pcall(h, "wss://chillihub.pro/roblox-mcp/eggws");
  xu.wsC = nil;
    if w then
      if not C then
      return;
    end;
    else
    return;
  end;
  local h = xu.sess;
  local w, N = C.OnMessage or C.MessageReceived, C.OnClose or C.Closed;
    if not(Su and h and w) then
      pcall(function() C:Close();
    end);
    return;
  end;
    w:Connect(function(w) xu.wsMsg = os.clock();
      if xu.wsP == C then
      xu.wsP = nil;
      xu.ws = C;
      xu.dirty = true;
    end;
      if #xu.inbox < 200 then
      xu.inbox[#xu.inbox + 1] = { w, h.secret };
    end;
  end);
    if N then
      N:Connect(function() if xu.wsP == C then
      xu.wsP = nil;
    end;
      if xu.ws == C then
      xu.ws = nil;
      xu.aj = nil;
      xu.ajKey = nil;
      xu.dirty = true;
    end;
  end);
end;
  pcall(function() local w = C;
  local N = cu;
  local q = L[6];
  local Y = { };
  Y.session = h.token;
  Y.ts = math.floor(Wu() * 1000);
  Y.lk = 1;
  Y.rid = L[9].UserId;
  w:Send(N(q:JSONEncode(Y), Gu));
end);
xu.wsP = C;
  task.delay(6, function() if xu.wsP == C then
  xu.wsP = nil;
    pcall(function() C:Close();
  end);
end;
end);
end);
end;
  Ku = function(h, w) local C, N = pcall(L[1].HttpGet, L[1], h);
    if not(C) then
    return nil, U(N):find("401") and "expired" or "";
  end;
  return nu(N, w, true), U(N);
end;
  local function h() local w, C = false, 0;
  local N = L[19]();
    pcall(function() local q, Y, E, _ = require(L[3].Data.Assets).Directory, require(L[3].Shared.Modules.Mutations), pairs, require(L[3].Client.EggState).ReadFieldEggs().Records;
      for Z, F in E(_) do
      C += 1;
      Z = type(F) == "table" and F.State ~= "Claimed" and F.Uid and not U(F.Uid):find("^FirstAreaEgg") and q[F.AssetCategory];
      local q, E = Z and Z.Rarity;
        if Z then
        local _ = Au;
        local b = not _;
          if _ then
          local _ = Au;
          E = _[Z.DisplayName] == true;
          else
          E = b;
        end;
        else
        E = Z;
      end;
        if E and(q and H(q.RarityNumber or q.Rank) or 0) >= Nu.rar then
        local q, E = { }, { };
          local function _(b) if type(b) == "string" then
            if b ~= "" then
              if b ~= "Normal" then
                if b ~= "None" then
                  if not(E[b]) then
                  E[b] = true;
                  q[#q + 1] = b;
                end;
              end;
            end;
          end;
        end;
      end;
      _(F.BaseMutation);
        if type(F.Mutations) == "table" then
          for E, b in next, F.Mutations, nil do
          _(type(E) == "string" and b == true and E or b);
        end;
      end;
      local E, b = pcall(Y.EarningsFor, q);
      _ = H(F.AssetScale) or 1;
        if(H(Z.EarningRate) or 0) *(_ > 5 and(_ / 5) ^ 1.2 * 19.637875755794113 or _ ^ 1.85) *(E and H(b) or 1) >= L[21](Nu.min, 1) then
        w = true;
        break;
      end;
    end;
  end;
end);
  if C > 0 then
    if not(xu.loadAt) then
    xu.loadAt = N;
  end;
end;
  if not w and N - xu.arrived < 8 then
    if xu.loadAt then
      if not(N - xu.loadAt >= 1.5) then
      return true;
    end;
    else
    return true;
  end;
end;
return w;
end;
local w = false;
  pcall(function() local C = { };
  C[1] = L[5]:GetTeleportSetting("__ChilliFinderAuto") == L[1].JobId;
  w = C[1];
  L[5]:SetTeleportSetting("__ChilliFinderAuto", false);
end);
  if w then
  xu.auto, xu.autoAt = true, Wu() * 1000;
end;
local w, C, N, q, Y = false, 0, 0, 0, 0;
  local function E() sm = Em();
    if not(sm) then
    return;
  end;
    local _, Z = pcall(function() return Am() and Mm();
  end);
    if _ and Z then
    w = true;
    else
    Qm();
      if not(_) then
      gu.ChilliFinderErr = U(Z);
    end;
  end;
end;
local _ = { "\226\151\162", "\226\151\163", "\226\151\164", "\226\151\165", "\226\150\178", "\226\150\188", "\226\151\134", "\226\150\147", "\226\150\146", "\226\150\145", "/", "\\", "X", "#", "%" };
local Z = L[12](255, 242, 255);
local F = L[12](217, 166, 255);
local b = L[12](168, 85, 247);
local r, Du = { F, b, Z }, { n = 0 };
local mu = Random.new();
  local function zu(Ju, Tu) return mu:NextInteger(Ju, Tu);
end;
  local function Ju(Tu, hu) return mu:NextNumber(Tu or 0, hu or 1);
end;
  local function mu(Tu) local hu, wu, yu = Du.p, Du.l, Tu.o;
    if wu then
      if wu.Parent then
      wu.Text, wu.Position, wu.Rotation, wu.TextTransparency = yu.t, yu.p, yu.r, yu.a;
      local Tu, iu = ju(wu, Q), ju(wu, o);
        if Tu then
          if yu.s then
          Tu.Color = yu.s;
        end;
      end;
        if iu then
          if yu.f then
          iu.Offset = yu.f;
        end;
      end;
    end;
  end;
    if hu then
      for Tu, Tu in ipairs(hu.gh) do
      Tu.TextTransparency = 1;
    end;
    hu.top.Visible, hu.bot.Visible, hu.sg.Visible, hu.sc.Visible = false, false, false, false;
      for Tu, Tu in ipairs(hu.sh) do
      Tu.BackgroundTransparency = 1;
    end;
  end;
end;
  local function Tu() if Du.b then
  pcall(mu, Du.b);
end;
  if Du.p then
    for hu, hu in ipairs(Du.p.all) do
    pcall(hu.Destroy, hu);
  end;
end;
Du.p = nil;
Du.b = nil;
end;
  local function hu(wu) local yu = { };
  local iu = wu.Parent;
  local Cu, vu = ju(wu, Q), { all = { }, gh = { }, sh = { } };
    local function qu(tu) table.insert(vu.all, tu);
    return tu;
  end;
    local function tu() local Yu = wu:Clone();
    Yu:ClearAllChildren();
    Yu.Name = pm();
    Yu.BackgroundTransparency = 1;
      if Cu then
      Cu:Clone().Parent = Yu;
    end;
    return Yu;
  end;
    local function Cu() return qu(B({ Name = pm(), bt = 1, bs = 0, ClipsDescendants = true, a = wu.AnchorPoint, z = wu.ZIndex, v = false }, iu));
  end;
    local function Yu(cu, su, Eu) local Qu = B({ Name = pm(), bs = 0, bc = cu, bt = su, a = l, z = wu.ZIndex + Eu, v = false }, iu);
    x(o, { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }) }, Qu);
    return qu(Qu);
  end;
  vu.top, vu.bot = Cu(), Cu();
  yu[4] = qu;
  yu[2] = R;
  yu[3] = tu();
  yu[1] = { };
  yu[1].a = Vector2.zero;
  yu[1].p = L[16](0, 0);
  yu[5] =(yu[4](yu[2](yu[3], yu[1], vu.top)));
  vu.tt = yu[5];
  vu.bt = qu(R(tu(), { a = Vector2.zero }, vu.bot));
  vu.sg, vu.sc = Yu(b, 0.72, 1), Yu(Z, 0.05, 2);
  Yu = ipairs;
  yu[6] = { };
  yu[7] =(L[12](240, 183, 255));
  I:ly(yu[6], 0, yu[7], L[12](191, 200, 255));
  Cu = yu[6];
    for x, x in Yu(Cu) do
    local Yu, cu, su, Eu = table.insert, vu.gh, tu(), { tc = x, TextTransparency = 1 };
    yu[8] =(L[21](wu.ZIndex - 1, 1));
    Eu.z = yu[8];
    Yu(cu,(qu(R(su, Eu, iu))));
  end;
    for x = 1, 7, 1 do
    Cu = B({ Name = pm(), bs = 0, bc = x % 2 == 0 and F or Z, bt = 1, a = l, z = wu.ZIndex + 2 }, iu);
    P(Cu, 0, 1);
    table.insert(vu.sh,(qu(Cu)));
  end;
  yu[9] = Du;
  yu[10] = Du;
  yu[11] = L[19]() + Ju(0.6, 1.6);
  yu[9].p = vu;
  yu[10].n = yu[11];
end;
  local function l(x) local R = { };
    for B = 1, #x, 1 do
    R[B] = x:sub(B, B);
  end;
    for B = 1, zu(1, 2), 1 do
    x = zu(1, #R);
      if R[x] ~= " " then
      R[x] = _[zu(1, #_)];
    end;
  end;
  return table.concat(R);
end;
  local function x(R) local B = { };
  local _, Z, P = Du.p, Du.l, Du.b;
    if _ then
      if Z then
        if not(Z.Parent) then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
    if not(P) then
      if R < Du.n then
      return;
    end;
      if Z.AbsoluteSize.X <= 0 then
      Du.n = R + 1;
      return;
    end;
    local wu, yu = ju(Z, Q), ju(Z, o);
    Du.b = { c = R, nx = 0, e = 0, d = Ju(0.14, 0.4), s = Ju(0.38, 0.62), o = { t = Z.Text, p = Z.Position, r = Z.Rotation, a = Z.TextTransparency, s = wu and wu.Color or nil, f = yu and yu.Offset or nil } };
    return;
  end;
    if R < P.nx then
    return;
  end;
  P.nx, P.e = R + 0.03, R - P.c;
    if P.e >= P.d then
    mu(P);
    Du.b, Du.n = nil, R + Ju(1.4, 4);
    return;
  end;
  local wu, yu, iu, Cu = P.o, L[22](P.e / P.d, 0, 1), zu(- 4, 4), zu(- 3, 3);
  local vu, qu = wu.r + Ju(- 2, 2), Ju() < 0.6 and l(wu.t) or wu.t;
  B[1] = wu.p + L[17](iu, Cu);
  Z.Position = B[1];
  Z.Rotation = vu;
  Z.Text = qu;
  local l, tu, Yu, cu = Z.Size, P.s, zu(3, 12), zu(0, 5);
  local su, Eu, Qu, Au, Hu = l.X.Scale, l.X.Offset, l.Y.Scale, l.Y.Offset, 1 - tu;
  l =(L[14](0, 0, Qu * tu, Au * tu));
  Z.TextTransparency = 1;
  B[2] = _.top;
  B[3] = _.top;
  B[4] = _.top;
  B[5] =(L[14](su, Eu, Qu * tu, Au * tu));
  B[6] = wu.p + L[17](Yu, - cu);
  B[2].Size = B[5];
  B[3].Position = B[6];
  B[4].Rotation = vu;
  B[7] = _.tt;
  B[8] = _.tt;
  B[9] =(L[16](1, 1 / tu));
  B[7].Size = B[9];
  B[8].Text = qu;
  B[10] = _.bot;
  B[11] = _.bot;
  B[12] = _.bot;
  B[13] =(L[14](su, Eu, Qu * Hu, Au * Hu));
  B[14] = wu.p + L[17](- Yu, cu) + l;
  B[10].Size = B[13];
  B[11].Position = B[14];
  B[12].Rotation = vu;
  B[15] = _.bt;
  B[16] = _.bt;
  B[17] = _.bt;
  B[18] =(L[16](1, 1 / Hu));
  B[19] =(L[16](0, - tu / Hu));
  B[15].Size = B[18];
  B[16].Position = B[19];
  B[17].Text = qu;
  _.top.Visible, _.bot.Visible = true, true;
  R =(Ju());
  l = wu.p + L[14](su * 0.5, Eu * 0.5, Qu * tu, Au * tu);
  B[20] = _.sg;
  B[21] = _.sg;
  B[22] = _.sg;
  B[23] = _.sg;
  B[24] = _.sg;
  B[25] =(L[14](su * 1.1, Eu * 1.1, 0, 10));
  B[26] =(1 - R) * 0.25 + 0.6;
  B[27] = R > 0.5 and F or b;
  B[20].Position = l;
  B[21].Size = B[25];
  B[22].BackgroundTransparency = B[26];
  B[23].BackgroundColor3 = B[27];
  B[24].Visible = true;
  B[28] = _.sc;
  B[29] = _.sc;
  B[30] = _.sc;
  B[31] =(L[14](su *(R * 0.3 + 0.75), Eu, 0, 2));
  B[28].Position = l;
  B[29].Size = B[31];
  B[30].Visible = true;
  Au, Eu = ju(Z, Q), ju(Z, o);
    if Au then
      if wu.s then
      Au.Color = Ju() < 0.5 and r[zu(1, #r)] or wu.s;
    end;
  end;
    if Eu then
    B[32] =(L[13](Ju(- 0.5, 0.5), 0));
    Eu.Offset = B[32];
  end;
    for o, Q in ipairs(_.gh) do
    Au = o ~= 1 and - 1 or 1;
    B[33] = wu.p + L[17](iu + Au * 3, Cu + Au * 2);
    Q.Text = qu;
    Q.Rotation = vu;
    Q.TextTransparency = 0.3;
    Q.Position = B[33];
  end;
    for o, Q in ipairs(_.sh) do
    R, Z, P = o * 7919 % 97 / 97, o % 2 ~= 0 and - 1 or 1, zu(3, 9);
    B[34] =(L[17](P, P));
    B[35] = R * 360 + yu * 180 * Z;
    B[36] = l + L[17]((R - 0.5) * 68 * yu, Z * 22 * yu *(0.4 + R * 0.6));
    Q.Size = B[34];
    Q.Rotation = B[35];
    Q.Position = B[36];
    Q.BackgroundTransparency = yu;
  end;
end;
  pu(L[4].RenderStepped, function() local l = { };
  local o, Q, R = L[19](), nm.glx, nm.title;
    if Q then
      if R then
      local B = nm.vip and Um and true or false;
        if Q.ink.Visible ~= B then
        Q.ink.Visible = B;
        Q.edge.Enabled = B;
      end;
        if B then
        l[1] = Q.eg;
        l[2] =(L[13](- 1 + 2 *(o % 3.2 / 3.2), 0));
        l[1].Offset = l[2];
        local B, _ = Q.ink.Parent, L[21](R.TextBounds.X, 1);
          if B.AbsoluteSize.X > 0 then
          l[3] = Q.ink;
          l[4] = Q.ink;
          l[5] =(L[16]((R.AbsolutePosition.X - B.AbsolutePosition.X + _ / 2) / B.AbsoluteSize.X, 0.56));
          l[6] =(L[16](L[22](_ * 1.3 / B.AbsoluteSize.X, 0.1, 0.9), 0.95));
          l[3].Position = l[5];
          l[4].Size = l[6];
        end;
          if Du.l ~= R then
          Tu();
          Du.l = R;
          hu(R);
        end;
        x(o);
        elseif Du.b then
        mu(Du.b);
        Du.b = nil;
      end;
    end;
  end;
    if not(w) then
      if o >= Y then
      Y = o + 2;
      Q = pcall(E);
        if w then
        Y = 0;
        elseif Q then
        else
        pcall(restoreLeft);
        R = { "hudGui", "gui" };
          for l, E in ipairs(R) do
          l = nm[E];
            if l then
            l:Destroy();
          end;
        end;
        nm, Um = { }, false;
      end;
    end;
    return;
  end;
    if not(sm.Eggs:IsDescendantOf(L[1]) and sm.ActivePets:IsDescendantOf(L[1]) and nm.btn and nm.btn:IsDescendantOf(L[1])) then
    w = false;
    Qm();
    nm, Um = { }, false;
    return;
  end;
    if o >= Y then
    Y = o + 0.25;
    Hm();
    pcall(xm);
      if Um then
        if gu.ChilliFinderHidden then
        om();
        elseif not(Ru()) then
        om();
      end;
    end;
  end;
    if Dm then
      if o > Dm.stop or not _u() then
      xu.failed[Dm.e.jobId] = o +(Dm.a and Nu.gap > 0 and 1 or 300);
      Q = Dm.a;
      R = if Q then
      not Q
      else
      Dm.tries > 1 and("Gave up after %d tries"):format(Dm.tries) or "Could not join";
      mm(R or nil);
    end;
      if Dm then
        if not(Dm.fly) then
          if gm() then
          mm("Night is close, join stopped");
        end;
      end;
    end;
      if Dm then
        if o >= Dm.next then
          if not(Dm.fly and o - Dm.fly < 10) then
            if Dm.force then
            Xm();
            elseif Dm.tries == 0 then
            Xm();
          end;
        end;
      end;
    end;
  end;
  R = o >= q and(xu.dirty or Dm or o -(xu.drawn or 0) >= 1);
    if R then
    q = o + 0.25;
    xu.drawn = o;
    xu.dirty = false;
    dm();
    im(i);
  end;
    if ou then
      if o >= ou then
      ou = nil;
      Uu();
    end;
  end;
end);
    task.spawn(function() local function l() local w = { };
    local i = L[19]();
      for q = 1, 20, 1 do
      q = table.remove(xu.inbox, 1);
        if not q then
        break;
      end;
      local Y = nu(q[1], q[2], true);
      K(Y);
        if Y then
          if Y.eggs then
          fu(Y.eggs);
        end;
      end;
        if Y then
        xu.ajIn(Y);
      end;
    end;
      if i >= C then
      local q = _u() and(xu.ws and 15 or 2);
      C = i +(q or 3);
        if _u() then
          if Ru() then
            if xu.ws then
              if L[19]() -(xu.wsMsg or 0) > 50 then
              Lm();
            end;
          end;
          j();
            if not(xu.ws) then
            local j, Y = Ku(lu .. "joiner/feed?s=" .. xu.sess.token .. "&since=" .. xu.last .. "&lk=1&rid=" .. L[9].UserId, xu.sess.secret);
              if j then
              K(j);
              fu(j.eggs);
              elseif Y:find("expired") then
              q = ku();
                if q and q.token ~= xu.sess.token then
                xu.sess = q;
                xu.wsAt = 0;
                elseif Mu.rt and xu.relogin and L[19]() -(xu.rl or - 10000) > 20 then
                w[1] = xu;
                w[2] =(L[19]());
                w[1].rl = w[2];
                xu.sess = nil;
                xu.relogin();
                else
                Vu("Signed in somewhere else. Sign in again to use it here");
                xu.who = nil;
              end;
            end;
          end;
          else
          Lm();
        end;
        elseif xu.sess then
        Vu("Your TRINITY session ended");
        xu.whoAt = i + 120;
        elseif xu.who and Mu.rt and xu.relogin and Ru() and i >=(xu.whoAt or 0) then
        xu.whoAt = i + 120;
        xu.relogin();
        elseif Um then
        C = i + 2.5 + math.random();
        local j = Ku(lu .. "eggtop.js", Gu);
          if j and type(j.eggs) == "table" then
            for K, K in ipairs(j.eggs) do
            K.value = H(K.value) or 0;
          end;
          xu.sample = j.eggs;
          xu.dirty = true;
        end;
        else
        C = i + 0.5;
      end;
    end;
      if i >= N then
      N = i + 1;
        if Um then
          if xu.drawer == "sign" then
          um();
          elseif xu.view == "ac" then
          um();
          elseif xu.ask then
          um();
        end;
      end;
    end;
    local j = xu.auto and Nu.hold and h() or false;
      if j ~= xu.hold then
        if xu.hold then
          if not(j) then
          xu.autoAt = Wu() * 1000;
          dm();
        end;
      end;
      xu.hold = j;
      xu.dirty = true;
    end;
    j = xu.ws and(xu.auto or xu.ajKey);
      if j then
      local j =(xu.hold or gm()) and 3 or Dm and(Dm.fly and 2 or 1);
      local K = j or 0;
      j = table.concat({ U(xu.auto), Nu.min, Nu.rar, Nu.age, K, xu.autoAt or 0, U(xu.anyP()), U(Nu.bl), type(Nu.only) == "table" and table.concat(Nu.only, ",") or "" }, "|");
        if j ~= xu.ajKey then
        xu.ajKey = j;
          if xu.auto then
            if not(xu.aj) then
            xu.ajT = i + 0.5;
          end;
        end;
        w[4] = xu.ajSend;
        w[3] = { };
        w[3].a = "s";
        w[3].on = xu.auto == true;
        w[3].min = Nu.min;
        w[3].rar = Nu.rar;
        w[3].only = Nu.only;
        w[3].age = Nu.age;
        w[3].since = xu.autoAt or 0;
        w[3].job = L[1].JobId;
        local j, h, C, N = w[4], w[3], Nu.bl and Sm;
          if C then
          N = C;
          else
          local w = xu.anyP();
          N = if w then
          not w
          else
          L[1].PlaceId;
        end;
        h.place = N or 0;
        h.st = K;
        j(h);
      end;
    end;
    xu.hereCheck(i);
    xu.stealCheck(i);
      if xu.auto then
        if _u() then
          if Ru() then
            if xu.hold then
            xu.gate = nil;
            else
            xu.pickNext();
          end;
          else
          xu.gate = nil;
        end;
        else
        xu.gate = nil;
      end;
      else
      xu.gate = nil;
    end;
  end;
    while true do
    local L = Su;
      if not L then
      break;
    end;
    local L, j = pcall(l);
      if not(L) then
      gu.ChilliFinderErr = U(j);
    end;
    task.wait((#xu.inbox > 0 or xu.gate) and 0 or 0.2);
  end;
end);
  gu.ChilliFinderPanelCleanup = function() gu.ChilliFinderHidden = nil;
  pcall(Tu);
  Su = false;
  Lm();
    if gu.ChilliFinderOwner == xu.me then
    gu.ChilliFinderOwner = nil;
  end;
    if gu.ChilliFinderPanelClose == om then
    gu.ChilliFinderPanelClose = nil;
  end;
    for L, L in ipairs(au) do
    pcall(L.Disconnect, L);
  end;
  Qm();
    if ou then
    Uu();
  end;
  gu.ChilliFinderPanelCleanup = nil;
end;
end);
  f.ChilliFinderBeforeTeleport = function() local L = D[20];
    if L.beforeTeleport then
    pcall(D[20].beforeTeleport);
  end;
end;
  table.insert(D[20].cleanup, function() if f.ChilliFinderPanelCleanup then
  f.ChilliFinderPanelCleanup();
end;
end);
  S("53_promo#1", function() local L, j, l = Color3.fromRGB, "https://discord.gg/CJK4bs2mgT", { { "#FF6A55", "New Scripts &amp; Updates", "Patch notes and new game scripts are posted there first." }, { "#FFB054", "Giveaways", "Member giveaways and events are announced in the server." }, { "#9AA3FF", "Support", "Ask for help, report bugs and get answers from the team." }, { "#6EE49C", "Suggestions", "Request features and vote on what gets added next." } };
  local K, h, w = 11.4 + #l * 3.35 + 2.4 + 0.4, { Perks = { } }, 0;
    local function i() local C = pcall(setclipboard or toclipboard, j);
    c(C and "Discord Link Copied" or "Discord Link", j);
      if not(h.Copy) then
      return;
    end;
    w += 1;
    local N = w;
    h.Copy.Set({ Text = C and "<b>Copied!</b>" or "<b>See Notice</b>", Background = C and "#2EB070" or "#5865F2" });
      task.delay(1.8, function() if N == w then
      h.Copy.Set({ Text = "<b>Copy Link</b>", Background = "#5865F2" });
    end;
  end);
end;
  local function w(C, ...) local N = { ... };
    for q, q in ipairs(N) do
    q.Set({ Width = C });
  end;
end;
  local function C(N, q, Y) q = math.max(q / math.max(Y, 1), 14) - 0.4;
  w(q, h.Hero, h.Invite, h.Header, h.Tip);
  w(math.max(1, q - 5.2 - 0.5), h.Title, h.Subtitle, h.Members);
  w(math.max(1, q - 6.4 - 1.5), h.Label, h.Link);
  N, Y = h.Copy.Set, { };
  Y.X = q - 6.4 - 0.5;
  N(Y);
    for N, N in ipairs(h.Perks) do
    w(q, N[1]);
    w(math.max(1, q - 1.2), N[2], N[3]);
  end;
end;
  local function w(N) local q = ColorSequenceKeypoint.new;
    local function Y(E, o, Q, U, H, x, R, B) B = B or { };
    B.Parent, B.X, B.Y, B.Height, B.Scale, B.Text, B.Color, B.Wrap = E, o, Q, U, H, x, R, B.Wrap or false;
    return N:Text(B);
  end;
  h.Hero = N:Frame({ Name = "Hero", X = 0.2, Y = 0.2, Height = 5.4, Background = "#FFFFFF", Gradient = ColorSequence.new(L(74, 24, 18), L(14, 11, 15)), GradientRotation = 0, Corner = 0.35, StrokeColor = "#FF6A40", StrokeThickness = 0.0909, StrokeTransparency = 0.55 });
  N:Image({ Parent = h.Hero, X = 0.5, Y = 0.6000000000000001, Width = 4.2, Height = 4.2, Image = u[2]("logo") });
  h.Title = Y(h.Hero, 5.2, 0.45, 1.6, 1.45, "<b>TRINITY</b>", nil, { Gradient = ColorSequence.new({ q(0, L(255, 218, 96)), q(0.5, L(255, 152, 60)), q(1, L(255, 82, 64)) }), GradientRotation = 0, TextStrokeTransparency = 1 });
  h.Subtitle = Y(h.Hero, 5.2, 2.1, 1, nil, "Official Discord Community", "#DCDCE8");
  h.Members = Y(h.Hero, 5.2, 3.3, 1.2, nil,("<font color=\"#6EE49C\">%s</font>  <b>%s</b>  <font color=\"#B8B8CC\">Members</font>"):format(utf8.char(9679), "180K+"));
  h.Invite = N:Frame({ Name = "Invite", X = 0.2, Y = 6.2, Height = 3.6, BackgroundTransparency = 0.5, Corner = 0.35, StrokeColor = "#5865F2", StrokeThickness = 0.0909, StrokeTransparency = 0.35 });
  h.Label = Y(h.Invite, 0.6, 0.35, 0.9, 0.78, "<b>INVITE LINK</b>", "#9C9CB4");
  h.Link = Y(h.Invite, 0.6, 1.35, 1.6, 1.05, j:sub(9), nil, { Font = "code" });
  h.Copy = N:Button({ Parent = h.Invite, Y = 0.8, Width = 6.4, Height = 2, Text = "<b>Copy Link</b>", Background = "#5865F2", BackgroundTransparency = 0, HoverTransparency = 0.15, PressTransparency = 0.3, StrokeColor = "#9AA3FF", StrokeThickness = 0.0909, Callback = i });
  h.Header = Y(nil, 0.30000000000000004, 10.45, 1, 0.8, "<b>WHAT YOU GET</b>", "#9C9CB4");
    for j, E in ipairs(l) do
    q = N:Frame({ Name = "Perk", X = 0.2, Y = 11.4 +(j - 1) * 3.35 + 0.2, Height = 3, BackgroundTransparency = 0.68, Corner = 0.35 });
    N:Frame({ Parent = q, X = 0.3, Y = 0.45, Width = 0.22, Height = 2.1, Background = E[1], Corner = 0.11 });
    h.Perks[j] = { q, Y(q, 0.85, 0.3, 1.1, nil, "<b>" .. E[2] .. "</b>", E[1]), Y(q, 0.85, 1.35, 1.5, 0.86, E[3], "#C8C8D8", { Wrap = true }) };
  end;
  h.Tip = Y(nil, 0.30000000000000004, K - 2.2 - 0.2, 2, 0.8, "Paste the copied link into your browser or the Discord app to join.", "#8A8AA2", { Wrap = true });
  N:SetContentLines(K);
  N:OnResize(C);
end;
local j, l = Xu.Community, { Name = "Discord", ShowTitle = false, Layout = "free" };
l.Style, l.Build = { TextScale = 0.84, LineHeight = 1.1, MinLines = math.ceil(K), MaxLines = math.ceil(K), BackgroundTransparency = 0.5, ScrollBarColor = L(170, 174, 184), TextColor = L(255, 255, 255), TextStrokeTransparency = 0.7 }, w;
j:Surface(l);
Xu.Community:Button("Copy Discord Link", nil, i);
end);
  S("53_promo#2", function() local L, j, l, K, h, w, i, C, N, q, Y, E, o, Q = "https://raw.githubusercontent.com/tienkhanh1/Venyx/main/VenyxHub", "loadstring(game:HttpGet(\"https://raw.githubusercontent.com/tienkhanh1/Venyx/main/VenyxHub\"))()", "#E4E6EC", 3.05, 1.2999999999999998, 6.949999999999999, 5.8999999999999995, 13.999999999999998, 17.65, { { "Smoother & faster", "Less lag, quick to load." }, { "More steal methods", "Teleport, Fast tween and more." }, { "Steal from players", "Hits whoever takes your egg." }, { "Easy setup", "Bring your TRINITY config over." } }, { }, { }, false, 0;
    local function U() local H = pcall(setclipboard or toclipboard, j);
    c(H and "Venyx Loader Copied" or "Venyx Loader", H and "Paste it into your executor to run Venyx." or j);
    Q += 1;
    local x = Q;
    local R, B = Y.Copy.Set, { };
    B.Text = H and "Copied" or "See notice";
    R(B);
      task.delay(1.8, function() if x == Q then
      Y.Copy.Set({ Text = "Copy" });
    end;
  end);
end;
local Q, H = { A = "Steal / Auto Steal/Auto steal/", F = "Steal / Auto Steal/Filter/", H = "Steal / Auto Steal/Auto hop server/", B = "Event / Butterfly/Butterfly bloom/", M = "Event / Butterfly/Butterfly machine/", C = "Event / Butterfly/Wisp companion/", U = "Farm / Mutate/Auto mutate/", V = "Farm / Mutate/Mutate filter/", G = "Farm / Pen/Auto place/", T = "Farm / Pen/Auto hatch/", D = "Farm / Treadmill/Treadmill/", O = "Farm / Treadmill/Progress/", S = "Farm / Sell/Pets/", E = "Farm / Sell/Eggs/", J = "Farm / Sell/Favorite/", X = "Farm / Fuse/Fuse machine/", Y = "Farm / Fuse/Fuse filter/", Z = "Event / AA/", N = "Player / ESP/", I = "Player / Move/", Cb = "Player / Combat/", Wb = "System / Webhook/", Sv = "System / Server/", Op = "System / Optimizer/", St = "Steal / Egg Predictor/Egg showcase/", Ss = "Event / Star/Shooting Star/" }, "@Farm|Auto Steal\10Target Areas=F:Zones:z|Min Rarity=F:Rarities:r|Min Steal Value=F:Min value /s:m|Target Specific Eggs=F:Only these eggs:e|Steal Missing Index Eggs=A:|Drop Eggs At Safe Zone=A:|Steal Priority=F:Steal first:Best Rarity>Best rarity,Biggest Weight>Biggest,Best Mutation>Best mutation,Highest Value>Best value,Lowest Value>Lowest value\10@Farm|Shooting Star\10Auto Catch Shooting Star=Ss:\10@Farm|Butterfly Bloom\10Auto Butterfly Bloom=B:|Catch Mode=B:|Catch Priority=B:|Catch Butterflies=B:Catch:b|Tween Speed  =B:Catch speed|Auto Trade Up=M:|Trade Up Tiers=M:Trade:t|Smart Trade For Essence=M:|Auto Craft Essence=M:\10@Farm|Butterfly Bloom\10Auto Wisp=C:Auto wisp quest|Auto Banjo Cricket=C:\10@Farm|Auto Mutation\10Auto Mutate=U:|Mutations To Use=U:Use items|Mutate Min Rarity=V:Rarities:r|Mutate Min Value=V:Min value /s:m|Mutate Target Eggs=V:Only these eggs:e|Mutate Priority=U:Mutate first:Highest Value>Best value,Best Rarity>Best rarity,Biggest Size>Biggest\10@Farm|Auto Place Egg\10Auto Place Egg=G:Auto place|Place Egg Rule=G:Place when:Always>Always,Steal Idle>Steal is idle,After Steal>Right after a steal,Night Only>Only at night|Place Egg Order=G:Place first:Biggest Size>Biggest,Highest Value>Best value,Smallest Size>Smallest|Place Rarities=G:Rarities:l|Place Specific Eggs=G:Only these eggs:e|Min Place Value=G:Min value /s:m\10@Farm|Auto Treadmill\10Auto Treadmill=D:\10@Farm|Auto Hatch & Equip\10Auto Hatch=T:|Hatch Min Rarity=T:Rarities:r|Min Hatch Value=T:Min value /s:m|Hatch Specific Eggs=T:Only these eggs:e|Auto Equip Best=T:Equip best pets\10@Farm|Auto Sell\10Auto Sell Pet=S:Auto sell pets|Pet Max Rarity=S:Sell rarities:x|Pet Sell Value=S:Only below /s:m|Keep Mutated Pets=S:Keep mutated|Blacklist Sell Pets=S:Never sell:e|Auto Sell Egg=E:Auto sell eggs|Egg Max Rarity=E:Sell rarities:x|Egg Sell Value=E:Only below /s:m|Keep Mutated Eggs=E:Keep mutated|Blacklist Sell Eggs=E:Never sell:e\10@Farm|Auto Fuse Machine\10Auto Fuse Machine=X:Auto fuse|Fuse Priority Mode=X:Fuse first:Lowest Rarity First>Lowest rarity,Highest Rarity First>Highest rarity,Most Copies First>Most copies,Lowest Value First>Lowest value|Pets To Use=X:Use pets:Lowest To Highest>Lowest value first,Highest To Lowest>Highest value first|Max Rarity to Fuse=Y:Rarities:x|Specific Species to Fuse=Y:Only these pets:e|Skip Mutated Pets=X:Skip mutated|Eject Incomplete Slots=X:Eject odd pets\10@Farm|Auto Favorite\10Auto Favorite Pet=J:Auto favorite|Favorite Rule=J:Match:Match Any>Any picked rule,Match All>All picked rules|Favorite Min Rarity=J:Rarities:r|Min Favorite Value=J:Min value /s:m|Always Favorite Species=J:Always favorite:e|Auto Favorite Equipped=J:Favorite equipped\10@Admin Abuse|Capture The Egg\10Auto Capture Event Egg=Z:Capture the egg/|Take It From The Holder=Z:Capture the egg/|Hold Height=Z:Capture the egg/|Keep Away Distance=Z:Capture the egg/Keep away\10@Admin Abuse|Admin Treadmill\10Use Admin Treadmill=Z:Admin abuse/Admin treadmill\10@Admin Abuse|Minigame Eggs\10Auto Steal Minigame Egg=Z:Minigame eggs/\10@Player|ESP\10ESP Eggs=N:Field eggs/Egg ESP|ESP Fixed Size=N:Field eggs/Fixed size|ESP Own Base Eggs=N:Others/Pen egg ESP|ESP Other Base Eggs=N:Others/Other pens ESP|ESP Min Rarity=N:Field eggs/Rarities:r|ESP Show Info=N:Field eggs/Show:i|Min ESP Value=N:Field eggs/Min value /s:m|ESP Guards=N:Others/Guard ESP|ESP Players=N:Others/Player ESP\10@Player|Movement\10Speed Boost=I:Movement/|Boost Speed=I:Movement/|Infinite Jump=I:Movement/\10@Player|Character\10Invisibility=I:Protection/Invisible|Anti Ragdoll=I:Protection/|Anti Trap=I:Protection/Ignore traps|Instant Prompts=I:Protection/\10@Player|Combat\10Auto Hit Nearest Player=Cb:Auto hit/Hit who:h|Auto Hit Egg Holders=Cb:Auto hit/Hit who:h|Hit Aura=Cb:Hit aura/|Hit Tween Speed=Cb:Auto hit/Chase speed\10@Predictor|Discord Webhook\10Webhook URL=Wb:Discord webhook/Webhook URL|Ping @everyone=Wb:Discord webhook/Ping everyone|Notify On=Wb:What to post/:w|Webhook Min Rarity=Wb:What to post/Rarities:r|Webhook Min Value=Wb:What to post/Min value /s:m\10@Predictor|Egg Predictor\10Sort By=St:Sort eggs:Value>Value,Rarity>Rarity,Time Left>Time left|Preview Card=St:\10@Progress|Auto Progression\10Auto Buy Trail=O:Auto buy trails|Auto Upgrade Base=O:|Auto Upgrade Treadmill=D:|Auto Claim=O:Auto claim offline cash|Auto Claim Index=O:Auto claim index rewards\10@Server|Server\10Auto Load Script=Sv:Join and stay/|Server Hop Mode=Sv:Server/Hop to:Least Players>Least players,Most Players>Most players,Random>Random|Auto Rejoin When Disconnect=Sv:Join and stay/Rejoin on kick\10@Misc|Performance\10FPS Cap=Op:Frame rate/FPS cap|Optimizer=Op:Graphics/Low graphics|FPS and Ping=Op:Frame rate/Show FPS and ping|Disable 3D Render=Op:Graphics/Disable 3D Render|Background Color=Op:Graphics/\10@Misc|Utility\10Anti AFK=I:Protection/Anti AFK\10@Auto Hop|Egg Finder\10Auto Hop=H:|Hop Mode=H:Hop when:Until An Egg Matches>No egg matches here,Steal Then Hop>After stealing a match,After A Rare Spawns>A rare egg spawned|Rarity To Wait For=H:Rare from|First Hop Delay=H:First hop after\10";
  local function x(R) return type(R) == "table" and R or { };
end;
  local function R(B) return table.find(y,(tostring(B or ""):gsub("^%d+ %- ", "")));
end;
  local function B(_, Z) local P = { };
    for F, b in ipairs(x(_)) do
    F = Z(tostring(b));
      if F then
      P[#P + 1] = F;
    end;
  end;
  return P;
end;
    local function _(Z, P, F) return B(Z, function(Z) return(Z:gsub(P, F));
  end);
end;
local Z = A({ "Icon", "Name", "Rarity", "Value", "Mutation", "Size", "Weight", "Area" });
  local P = { r = function(F) if F == "Any" then
  return table.clone(y);
end;
  if F == "Off" then
  return { };
end;
local b = R(F);
return b and { table.unpack(y, 1, b) };
  end, x = function(F) if F == "Off" then
  return { };
end;
local b = R(F);
return b and { table.unpack(y, b) };
  end, m = function(y) y = tonumber(y) or 0;
  return y > 0 and math.floor(10 ^(3 + y * 0.009) + 0.5) or 0;
  end, e = function(y) return _(_(y, " %(%d+%)$", ""), " %[[^%]]*%]$", "");
  end, z = function(y) return #x(y) < 13 and x(y) or { };
  end, l = function(y) return #x(y) > 0 and y or nil;
  end, b = function(y) return _(y, " Butterfly$", "");
  end, t = function(y) return _(y, " To ", " to ");
    end, i = function(y) return B(y, function(y) return Z[y] and y;
  end);
end
};
  local function y(R) local _, Z, F = { }, x(R.Values);
    for b in H:gmatch("[^\10]+") do
    local H, r = b:match("^@(.-)|(.+)$");
      if H then
      F = type(Z[H]) == "table" and Z[H][r] or nil;
        if F then
        else
          for H, H in next, Z, nil do
            if type(H) == "table" and type(H[r]) == "table" then
            F = H[r];
            break;
          end;
        end;
      end;
      else
        if F then
          for H in b:gmatch("[^|]+") do
          local b, r, ju, Du = H:match("^(.-)=(.-):([^:]*):?(.*)$");
          ju = if Du ~= "w" and(ju == "" or ju:sub(- 1) == "/") then
          ju .. b:sub(1, 1) .. b:sub(2):lower()
          else
          ju;
          local mu, zu = F[b],(Q[r] or r) .. ju;
          r = type(mu) == "table" and mu.Value;
            if type(mu) == "table" and r ~= nil then
              if Du == "h" then
                if r == true then
                _[Q.Cb .. "Auto hit/Auto hit"], _[zu] = true, b:find("Holders") and "Egg holders" or "Nearest player";
              end;
              elseif Du == "w" then
              H = A(x(r)) or { };
              _[zu .. "Post stolen eggs"], _[zu .. "Post fused eggs"], _[zu .. "Post when bag is full"] = H["Egg Stolen"] == true, H["Egg Fused"] == true, H["Inventory Full"] == true;
              else
                if P[Du] then
                r = P[Du](r);
                else
                  if Du ~= "" then
                  local A = { };
                    for H, x in Du:gmatch("([^,>]+)>([^,]+)") do
                    A[H] = x;
                  end;
                    r = type(r) == "table" and B(r, function(H) return A[H] or H;
                  end) or A[r];
                  else
                end;
              end;
                if r ~= nil then
                _[zu] = r;
              end;
            end;
          end;
        end;
      end;
    end;
  end;
  Z = type(R.States) == "table" and R.States["Anti Guard Enabled"];
    if type(Z) == "table" then
      if type(Z.Value) == "boolean" then
      _[Q.A .. "Anti guard"] = Z.Value;
    end;
  end;
  return _;
end;
local Q;
  Q = d(e, function() if not(o) then
  return;
end;
o = false;
Q:Disconnect();
  pcall(function() local Q, A = "ChilliLibrary/Games/" .. tostring(m.GameId ~= 0 and m.GameId or m.PlaceId), "Default";
    pcall(function() local H = T:JSONDecode(readfile(Q .. "/config_state.json"));
    local x = type(H) == "table" and type(H.StartupConfig or H.SelectedConfig) == "string" and(H.StartupConfig or H.SelectedConfig);
    A = x or A;
  end);
  local H = Q .. "/configs/" .. A .. ".json";
  local Q = isfile(H) and readfile(H) or isfile(H .. ".bak") and readfile(H .. ".bak");
  H = type(Q) == "string" and T:JSONDecode(Q);
  Q = type(H) == "table" and y(H);
    if Q then
      if next(Q) then
        if not(isfolder("Venyx")) then
        makefolder("Venyx");
      end;
      writefile("Venyx/FromChilli.json", T:JSONEncode(Q));
    end;
  end;
end);
pcall(a.SetTeleportSetting, a, "__ChilliAutoLoadScriptEnabled", false);
_G.__ChilliAutoLoadQueued = nil;
  if f.ChilliHubSaeCleanup then
  pcall(f.ChilliHubSaeCleanup);
end;
local y, Q = pcall(m.HttpGet, m, L);
local L = y and type(Q) == "string" and loadstring(Q);
  if L then
  pcall(L);
end;
end);
  local function L(y, Q, A) Q = math.max(Q / math.max(A, 1), 8);
  A, y =(Q - 0.5) / 2, math.max(1, Q - i - 5 - 1.6);
  Y.Hero.Set({ Width = Q });
  Y.Name.Set({ Width = y });
  Y.About.Set({ Width = y });
  local y, H = Y.Switch.Set, { };
  H.X = Q - 5 - h;
  y(H);
  Y.Card.Set({ Width = Q });
    for y, x in ipairs(E) do
    H = 0.3 +(y - 1) % 2 *(A + 0.5);
    x[1].Set({ X = H + 0.25, Width = 0.8 });
    x[2].Set({ X = H + 1.05, Width = A - 1.4 });
    x[3].Set({ X = H + 1.05, Width = A - 1.4 });
  end;
  Y.Loader.Set({ Width = Q });
  Y.Code.Set({ Width = Q - 5 });
  Y.Copy.Set({ X = Q - 3.9 });
end;
  local function y(Q) local A = "rbxasset://fonts/families/Montserrat.json";
  local H, x, R, B = Font.new(A, Enum.FontWeight.ExtraBold), Font.new(A, Enum.FontWeight.Bold), Font.new(A, Enum.FontWeight.SemiBold), Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium);
    local function _(Z, P, F) return Q:Frame({ Name = Z, Y = P, Height = F, Background = "#14151A", Corner = 0.4, StrokeColor = "#FFFFFF", StrokeThickness = 0.0909, StrokeTransparency = 0.82 });
  end;
    local function Z(P, F, b, r, ju, Du, mu, zu, gu) return Q:Text({ Parent = P, X = F, Y = b, Height = r, Scale = ju, Wrap = gu == true, Font = Du, Text = mu, Color = zu });
  end;
  Y.Hero = _("Hero", 0, 6.6);
  local P = Q:Image({ Parent = Q:Frame({ Parent = Y.Hero, X = h, Y = h, Width = 4, Height = 4, Background = "#0D0E12", Corner = 0.8, StrokeColor = "#FFFFFF", StrokeThickness = 0.0909, StrokeTransparency = 0.7 }), X = 0.65, Y = 0.65, Width = 2.7, Height = 2.7 });
    task.spawn(function() local h = "Venyx/mark1.png";
    local F, b = pcall(isfile, h);
      if F and b then
      else
      h = "Chilli Hub/VenyxMark1.png";
      local r, ju = pcall(isfile, h);
        if not(r and ju) then
        local r, ju = pcall, crypt and(crypt.base64decode or crypt.base64 and crypt.base64.decode);
        local Du, mu = r(ju or base64_decode, "iVBORw0KGgoAAAANSUhEUgAAAIYAAACACAYAAADOIBGMAAAPWklEQVR4nOydedRd0xnGn8/qH6VKQtIEFVESJTGFGKrRIk1Lo9RUZZWlWLS0S9qaaQ1VStAGCdpGzFMQjURVUkPNpVTFGErNbRUd1Oo/PI+7b9Z1c+6Z9rvvOefe81trr/199557hr3f8+7pfd+9DGpqIlgGNTUR1IJRE8kSwXjvvfdWYLqOaRxq+grW+eZMVzMt2/xsiWAMDAz8i9kzTA/xgCNQ0xewrk9idh/TE5SB/zU/H2g76BPMXmb6CNPNTHvw4P+gpudgXQ9hNpvpc0z/ZxrGun6r+f2H+hj84m/MrnD/bs+0iCfYCjU9BetUdfsYGkIhLmoVChHV+Ty/5e8RTHfxRMegpidgXZ7FbD7TsJaPz28/binBoOTcy+yqto9P4QmvZFoONZWEdbcS0wL+OaXtK2mLR9qP7zRcPS/isz2ZHuXJx6OmUrDOvshsEdN2EV9Pj/pNpGBQgu5idm/EV2sxPcAL7Y2aSsC6+g6z3zANj/j6Ntb1g1G/i5vgOj3mu8t4we+jptSwjo5lNi3mkFM7fTGA+BO/xGy1mENOo8QdjZrSwbqbyizu5X2BdTey05dJU+KnJ3x/FG/gUtSUBg0QmG5EvFCI2LpN0hgrMnuVaVnEs5Bpx9aZs5ruw/r6OBr9ic8kHKpZ7lVYX+90OiBWY/CHb6NDr7UN9Xbn88Y+hppCYNkPQuMFTRIKcW6cUIhYjeEuqGny15GOu5m250X/jZquwTpamdltTOunOPxdptVZR/+IOyhx2d1Nk09DOjR9fqtTaTVdwL24v0c6oRBnJgmFSNQY7uJj0JhbT4tW6ybyBv6LmmCwXoYyu4Np3Qw/G816eSbpoFSGOjyRZs1uQXq2YJqDmmC4gYGmuLMIxdw0QiGyWHCdjWxM5M3/GjXmsFyXR2P0sQGycVbaA1M1JS03pOnTTZCN6ymlu6LGBGdl9VumzyIb97AeUptQZLX5nIXs7MKHqZsVO65BdqEQs7IcnFVjaNld0+SDkZ3zKLGHoiY3LP8LmR2I7GhkOTLLBGQmjeEmRc5EPg7hg30XNblg2R2OfEIhzsg6K51JYwg3uym70BWRj0m8yVtRkxqW+WRmc5EPzVloQuvdLD/K7Ffi5iauQH5m80HXQU0qWFZjmV2J/MzMKhQir8PR+cjPCmgIx6dQEwvLaCQanc3lkZ9fIAe5BIMS+Ciz3yE/eguuQk1H3FzFPGSbwGpnHutqMXLg46LoozXEeD58kr1HP3MJ03rwI+0a11Jk7ny2worV+skY+LEXpdqnDe05WK4nMvsh/Lif5boFcuLr1OzTCV1yDhbEhqj5AJbFV+AvFGI2PPDVGJro0tA1ycIrib8wbeT8Z/sW1yFX/83X4EleZav7uJd6aQxe+E1mF8GfNZkuRs1l8BcKcZGvz7FFfIxzYMPOzgeiL+GzH8lsS9hwLjzxakqauEWynWDD+pT2LEZBlYfltxGzh2HDNSy/r8ETq4g6vkPXVmaij3DzFVfDjhkwwEQwKKEyGklrMJyE5jdORv+gfsVo2PAc6+J2GGAZg+tU2HEchSOrQVDl4DN+AXZNsDCbMDTpYwg3dP0n7FA/Y3yeBaAq4JqQB+A35d3O8lYG2GYaww1dLSa8mmg95UfoXU6DrVBcbmmVb6YxBN+CbeC3uBbFBBeWoWdgOclzbwFs2dAtbppgKhiCD30/s81gxxNM43qlSXHGvHLHWBN2PMTy2RSGhAgAewlskbr9MXoHNSGWQiFy2VzEEUJjaEr3r0wrwZa1+VY8iwrDstEy+iLY8nemEdYa1VxjuA6QySRLGz9B9Unt8JOBs0M0s+YaQ/DNWB0NrWGN/GEXooKwTOR05bUU3oGhaZyUsxIkyDxv9EU0vKWs+Rmqy1TYMzeEUIiQuw+EUJtj+ebthorhohyOhD0hyvgDgjQlTVggMsAZCVue4lvyaVQIlsNzsB+JLGY5jEIgQu9XYrnq2mQdFnRlXB3dTg7WQiGs7GAiCa0xPsnsRdgjX8xRZTcFdIFNNMQOEWFoaKj+hQiqMXjjcoD+FexReKEjUX5OQBihODekUIigGkPwrVF/4AmEYZiLEVY6nGFvqAm5UXkdidISfE80PsCTzEI5MZdZa5yEMMwLLRQiuMYQfHt2R8MHMwRDWFBvoETweWWR9RTCsBOfN3gIq67sosgHuRZhZkLFQSgfUxCGxd0QCtHN7TVDaYzDnDVUKeC9rMLsYIQhVBkuRTcFI8ToRGhIaOHSZ8VRCIeFc1cqutLHaMK36ZfM9oc98rpareh5DW0vhUaMMl+XzShm8Pm+jS7RTY0hzkMY1JTsgeLRmkgIoRChyi6SrmoMwbdKIY63hj2P843yDcngBZ9NUXfXhj3z+WxfRhfptsYQeaP+JbGe89MoBF57R4QRCtH1ADNd1xiChagxvpX3VSsL+GYVIhx8pjuZTYA9hWjCIjSGCGWmN9Et3HUVXlO7S4YQClGIu2ZRgiEn3lCzld9C9wk1WniF2qKQIHaFCIYzXs0dOCyBvNFzc+H8RL6JMPwUBVGUxhASjBBbZA1lZXnHh8iAhsmDYI9cPs39RdJSmGBQayhOVCibxa5NBCHcWs3UInelLGRU0sTt/KeZwhC7L45w1urBCGhzISeiNQcK3DqsyKakqTV+jjB0Y9U11GLZmQMF7ydXqMYQzi4yhBXWoyzcoPFDA83H6GUZUfQWpYVqDMECkNoMsQ6wQcg5DZ5bztYhJummFS0UonDBcGTdiC8tSfub+xBiUx51NkMN4zNRCsFwXuwhjFD2RTj2hj3Ty2KmWHgfo0nAHv62LOzbYAjvdXtm82HPYNchL5yyNCXSGnLjCzGvEcLX9auw57SyCIUojcYQfBOHM3sVtrzGAl8FhvA+pe4tA8Oob7GG64iXgtJoDMGCeQ32HdHhrMgvwQieS3E5raMFTSuTUIhSCYZDgWStVeqesMPyXEJzOIUtlnWidILh3pzDYItJ9F0XX2xn2DLFxUgtFWXUGBIO7V1i6aA0iJW6C/zR7kMfhR3P8lktg+aaUUrBcFj7ilg0AdbNyNEoKaUalbTDt/xx2IVVlnHQsLy+JyFipfNe1kdJKbPGEEfADjUBPib41nMX30OJKbVg8I26CbbR/3w6oZYTZXPKvr99qZsS4bbefAQ2vMkKyTUHwfuQG6SVQdFo3sczKDFlb0qkNf4Eu+0pBrOCM5v58zeTYScUM8ouFKL0guE4Aw1zNwv2QXasjItlZ3ECKkAlBMMZxVptrZWpn0FtsRyzHWGD+kxDUAGqojEkHFpDeRL+DHV+pmnZgWlF+KNguNoPdRGvfyPTeBQAr7st02ym2HgllREMh5WXWZahp9Uw9TAK9z1o7PWmGdQHWDk3Ma2DLuAE4kH+qSD9Cnh/U9zxpR+VtMOHuwH+6xVvsZIGpzmQ13ub2Qrw40peby93vqhAdcfz+yCb9bidIKYzTW75eBGvNzbud1XTGEKhjHwj5wxK05y4gPa+QqEFsiVbk7tAdX9oO+ZkXuslJtMFOp7vODR2apzc9tWxSb+tnGCwYGWyPx3+7JXimDwjmHbOibDjjIrqtxrTDazME+GJgtUxaXFOnvLD276+nfdzY9I5KteUCBelT3MBw+HHqiykVztcYwSzF+CHvOxGR7ka8vxz0HmEpKH5xDy7IvK8mzOTh/zIDod8nue9I+E0lWxKpDU0C2nhnxq3FmMRfe+Qgc7+p3GuDXLCulMdRmSAx+ue70Nnobg0jVCISmqMJk5dfh35eYMFNSTivAoM/zL8AsTP4rn3izuA11FY6eMRz0E8z4UJ55EGlZaIWySU9hqTdnW5khqjhRPgx8qug9aObEF8dw1I01dQZKGkuZkLeI8dTf/4nfomdyN55XjfLCYHlRYMPujT8HeKPsZF8/0A/r0Gsx/Aj1N4b88nHeQCyGjkk7QL4hG8r1ntH/KzTZg9xLRBwu/lmpBpB+1KNyWChSM7C3VEffxUVbgKTqvpb3mvJRV0HM+zEjLtaMRnUESeNJGTZYKwm3xb+RtNvF2O5LiiC3n8RGSk8oIh3Pj/BpSDHVgRNyMjfAYtFKbRVH9EQ4jSOILLbnZcHrfHnhAMkbIjF5rjWAmnICd8Bu0sYLVgJyQUDyMHPSMYImBk3jT8mZXg0wQ13RM03BwLf3ZOM5HViaqPStopUmN4W7W7KDrboLES68M+PkIhekowXEzMzO27AVfx2nNggNsET9GN826Gtz/PcSk86ammRFAdr4rG3ECI3QujeJ1pXWtvMj7HODT2kstio7o778Nk//hea0r0xr3CrJsb9h44EMDFkOfU6GNehp9cbyUUoucEQ7CALkG2Qs3LTF5rLgJAjaFdrr+R4Se78DdmEYR6rilpwkLSGohWJ01jY7SgEdDGAwHCLvLeZb+RNxaXyS6LPSsYwu1fYumw1IqEwsrfZQm8Z5nd+TQJml6fwHt7EB70ZFPSxHl7hfAmPyOQUGwJ//vVEsHNbs0nNz2tMQQLaBgaoxSrQPCKFTZ2wDjON+9zY2baDMdqq1BZum2W14m7pzWGYMFoOGkZenH3AEKh/pA6sUlCIQMlLYhpJ8qke5D1+bXISc8LhmBFKvSiRbyNQ90w0prr0LD5jEPW6tvw+lotncm/t2NK6vhOirPliKPnm5JWWEjaWSnvNpwyi7MwDv4QKVdVNTcziddf1PbbTZndguRJsF352+uRgX4TDM2KKhhLVs8yNUdjBoyj9vJ+5HiUtKYhDTU5xmhZ+7EtQGc7T/EOGqOop5GSvmhKmrhZ0TRuA+0cEEAo1Bm+IOEwrXlM6CQUwoXb1sLbYzHnkQFSpt2S+kowhOtvZNn79RgXwMWaqYh3fzhYTRfTO0hAZoQubFOcmePWFMbUM6l91ZS0wkKSit444bB7WOBbwf7acgtY2OFr9SNkvpfLgZvnlkbUdHrUIqJWbEelCU3ddxqjBfmQxu0Lshj2MT2bdJru1sTZ2LxCIVx4SEUhujviaw2LU43O+lZjCL5dCnHQabEtSDgkXlMjm4vbPlbUoP3ymuHFXEvRAbT9d+v8SKq45f2sMZr9jagVyQMGwoVDavVqf8VdayNroRA85wxmo/DhtRdZlU9J+m1fC4ZwS/TntHx0Ij9LY8qfGb7BBzBTWAJ5hR3OtFaoazVR4H4mNZuT0JgmF4fyXmKH7H3dlDRxuy1rLuAlFmKwzXx5HbXvj2WdbDK+BzWfijE6l/fRcRRTC0ZNJH3flNREUwtGTSTvAwAA///2y1mvAAAABklEQVQDALNzu4AFm6hAAAAAAElFTkSuQmCC");
          if Du then
            if type(mu) == "string" then
              if not(mu:sub(2, 4) == "PNG") then
              return;
            end;
            else
            return;
          end;
          else
          return;
        end;
        pcall(makefolder, "TRINITY");
        pcall(writefile, h, mu);
      end;
    end;
    F, b = pcall(getcustomasset, h);
      if F then
        if type(b) == "string" then
        P.Set({ Image = b });
      end;
    end;
  end);
  Y.Name = Z(Y.Hero, i, 1.4, 1.85, 1.6, H, "Venyx");
  Y.About = Z(Y.Hero, i, 3.4, 2.4, 0.9, R, "Smoother, faster and more ways to steal.", l, true);
    Y.Switch = Q:Button({ Parent = Y.Hero, Y = 2.15, Width = 5, Height = 2.3, Text = "Try now", Font = H, Color = "#0D0E12", Scale = 1.2, Background = "#FFFFFF", BackgroundTransparency = 0, HoverTransparency = 0.1, PressTransparency = 0.2, Corner = 0.45, Callback = function(h) if o then
    return;
  end;
  h.Set({ Text = "<b>Loading...</b>", Background = "#2EB070" });
  o = true;
end
});
Y.Card = _("Features", w, 2 * K + 0.6);
  for h, w in ipairs(q) do
  A = 0.35 + math.floor((h - 1) / 2) * K;
  E[h] = { Z(Y.Card, 0, A, 1.25, 1, H, utf8.char(10003)), Z(Y.Card, 0, A, 1.25, 1.02, x, w[1]), Z(Y.Card, 0, A + 1.3, 1.3, 0.88, R, w[2], l) };
end;
Y.Loader = _("Loader", C, 3.6);
Y.Code = Z(Y.Loader, 0.55, 0.35, 2.9000000000000004, 0.8, B, j, "#E8E9EE", true);
Y.Copy = Q:Button({ Parent = Y.Loader, Y = 0.8, Width = 3.4, Height = 2, Text = "Copy", Font = x, Background = "#2B2D35", BackgroundTransparency = 0, HoverTransparency = 0.15, PressTransparency = 0.3, Corner = 0.35, Callback = U });
Q:SetContentLines(N);
Q:OnResize(L);
end;
local L, j = Xu.Venyx, { Name = "Venyx", ShowTitle = false, Layout = "free" };
j.Style, j.Build = { TextScale = 1.15, LineHeight = 1.1, MinLines = N, MaxLines = 18, Padding = 0, BackgroundTransparency = 1, StrokeTransparency = 1, ScrollBarColor = Color3.fromRGB(170, 174, 184), TextColor = Color3.new(1, 1, 1), TextStrokeTransparency = 1 }, y;
L:Surface(j);
end);
    S("56_shrine#1", function() pcall(function() local L, j = ipairs, { gethui and gethui(), z("CoreGui") };
      for l, l in L(j) do
        for L, L in ipairs(l:GetChildren()) do
          if L.Name == "ShrineFinder" then
          L:Destroy();
        end;
      end;
    end;
  end);
    if f.ShrineFinder then
    pcall(f.ShrineFinder);
  end;
  local L, j = z("TweenService"), Enum;
  local l = Color3.fromRGB;
  local K = UDim2.new;
  local h = UDim2.fromOffset;
  local w = UDim2.fromScale;
  local y = Vector2.new;
  local i = Color3.new(1, 1, 1);
  local C = Color3.new(0, 0, 0);
  local N = l(255, 214, 90);
  local q = j.EasingStyle.Back;
  local Y = j.TextXAlignment.Center;
  local E = j.TextXAlignment.Left;
  local o, Q, U, A, H = j.ScaleType.Fit, "rbxasset://fonts/families/GothamSSm.json", 19.637875755794113, { { id = "Divine", n = 0, ld = true, pets = { "ArchAngel", "World Burner" }, out = "Aetheron" }, { id = "Eternal", n = 1, ld = true, pets = { "Pegasus", "Skeleton Horse" }, out = "Equinox" }, { id = "Enchanted", n = 2, pets = { "Royal Skywhale", "Cosmic Lion" }, out = "World Spirit" }, { id = "Xenorath", n = 4, pets = { "Nebuloth Kraken", "Obsidian Rex" }, out = "Xenorath" }, { id = "Prismatic", n = 5, pets = { "Avalanche Brute", "Prismtusk" }, out = "Prismatic Behemoth" } }, { };
  H.blue = { l(0, 110, 255), l(0, 205, 255), l(0, 32, 92), l(175, 225, 255) };
  H.gray = { l(84, 86, 104), l(128, 130, 150), l(22, 22, 28), l(190, 192, 206) };
  H.red = { l(205, 0, 0), l(255, 70, 70), l(75, 0, 0), l(255, 185, 185) };
  local x, R, B, _, Z, P, F, b = { a = "AnchorPoint", p = "Position", s = "Size", z = "ZIndex", v = "Visible", bt = "BackgroundTransparency", bc = "BackgroundColor3", o = "LayoutOrder", t = "Text", i = "Image", st = "ScaleType", bs = "BorderSizePixel" }, { }, { }, { }, { }, { }, { }, { __mode = "k" };
    for r, r in ipairs(A) do
    R[r.id], B[r.n] = r, r;
      for ju, Du in ipairs(r.pets) do
      _[Du] = { t = r, s = ju };
    end;
  end;
  local r = setmetatable({ }, b);
  local ju, Du, mu, zu, gu, Xu, Ju, Su, au, Tu, fu, pu, Wu = setmetatable({ }, b), { }, { }, { status = { }, have = { } }, { v = 0, kick = 1 }, { }, { }, { }, { }, { }, { }, { }, { n = 0 };
  local b, lu, Gu, Vu, Ku, hu, wu = f.ShrineBase or "https://chillihub.pro/shrine";
  local yu, iu, ku, Cu = 760, 510, 1;
  local vu, Nu, qu, tu, Yu, cu = false, 1, "", 1;
  local nu, su = false;
  local Eu, ou = false;
  local Qu, Uu, Au, Hu, xu, Ru, Mu, Ou = true, 0, 0, 0, 0, false, 0;
  local Bu, _u = false, c;
    local function Zu()
  end;
  local Pu, Fu, bu, ru, Im, Lm, um, jm, Dm, mm;
    local function zm(gm) local Xm, Jm = D[20];
      if Xm then
      local Sm = D[20];
      Jm = Sm.tr;
      else
      Jm = Xm;
    end;
    Xm = nil;
      if Jm then
      local Sm = D[20];
      Xm = Sm.tr(gm);
      else
      Xm = Jm;
    end;
    return Xm or gm;
  end;
  local gm;
    d(a.TeleportInitFailed, function(Xm, Jm, Sm) local am, Tm = gm, D[1];
      if Xm ~= Tm then
      return;
      elseif not am then
      return;
      elseif os.clock() - am.t > 30 then
      return;
    end;
      if am.n < 1 then
        if Jm ~= j.TeleportResult.GameFull then
        am.n = 1;
          task.delay(1, function() pcall(a.TeleportToPlaceInstance, a, am.pl, am.job, D[1]);
        end);
        return;
      end;
    end;
    gm = nil;
    Zu(zm("Could not join") .. ": " ..(Sm ~= "" and Sm or tostring(Jm)):gsub("Enum%.TeleportResult%.", ""));
  end);
    local function Xm(Jm) Zu(Jm);
      if not(Eu) then
      pcall(_u, "Fusion Finder",(zm(Jm):gsub("<[^>]->", "")));
    end;
  end;
    local function _u(Jm, Sm, am) local Tm = { Parent = am };
      for am, em in next, Sm, nil do
      Tm[x[am] or am] = em;
    end;
    return W(Jm, Tm);
  end;
    local function x(Jm) local Sm = v(Jm);
    return tostring(Sm and Sm.Icon or "");
  end;
    local function Jm(Sm, ...) local am = { ... };
      for Tm, Tm in ipairs(am) do
      Sm = Sm and(Sm:FindFirstChild(Tm));
    end;
    return Sm;
  end;
    local function Sm(am, Tm) local em = am:FindFirstChild(Tm);
      if em then
      em:Destroy();
    end;
  end;
    local function am(Tm, em) return("<font color=\"#%s\">%s</font>"):format(Tm, em);
  end;
    local function Tm(em) return am("C8C8D8", em);
  end;
    local function em(fm) return am("FFD65A",("x%.2f"):format(fm));
  end;
    local function fm(dm) local pm = 0;
      while dm >= 1000 and pm < #k do
      dm, pm = dm / 1000, pm + 1;
    end;
    return dm, pm;
  end;
    local function dm(pm) return(("%.1f"):format(pm):gsub("%.0$", ""));
  end;
    local function pm(Wm) local lm, Gm = fm(Wm);
    return "$" ..(Gm == 0 and tostring(math.floor(lm)) or dm(lm) .. k[Gm]) .. "/s";
  end;
    local function Wm(lm) return am("00FF00", pm(lm));
  end;
    local function lm(Gm) Gm = math.max(0, os.time() - Gm);
    return Gm < 60 and "just now" or Gm < 3600 and math.floor(Gm / 60) .. "m ago" or math.floor(Gm / 3600) .. "h ago";
  end;
    local function Gm(Vm, Km, hm) local wm = Vm .. Km;
      if P[wm] == nil then
        local ym, im = pcall(function() return require(X.Shared.Util.AssetItems).WeightKg({ Category = Vm, Scale = Km, Mutations = hm or { } });
      end);
      im = ym and tonumber(im);
      P[wm] = false;
        if im then
        local Vm, Km = fm(im);
        P[wm] =(Vm >= 10 and tostring(math.floor(Vm + 0.5)) or dm(Vm)) ..(k[Km] or "") .. " kg";
      end;
    end;
    return P[wm] or "";
  end;
    local function k(P, fm, dm) return em(fm) .. "  " .. am("AEB8CC", Gm(P, fm, dm));
  end;
    local function P(fm) return zu.status[fm.tier] ~= "COMPLETED" and zu.have[R[fm.tier].pets[3 - fm.side]] ~= nil;
  end;
    local function fm(dm, Vm, Km, hm, wm) local ym = L:Create(dm, TweenInfo.new(Km or 0.16, hm or j.EasingStyle.Quad, wm or j.EasingDirection.Out), Vm);
    ym:Play();
    return ym;
  end;
    local function L(dm, Vm, Km, hm) local wm = W("UIListLayout", { FillDirection = Vm and j.FillDirection.Horizontal or j.FillDirection.Vertical, Padding = UDim.new(0, Km or 0), SortOrder = j.SortOrder.LayoutOrder, VerticalAlignment = Vm and j.VerticalAlignment.Center or j.VerticalAlignment.Top, Parent = dm });
      if hm == 1 then
      wm.HorizontalAlignment = j.HorizontalAlignment.Center;
      elseif hm then
        pcall(function() wm.HorizontalFlex = j.UIFlexAlignment.Fill;
      end);
    end;
  end;
    local function dm(Vm, Km, hm, wm, ym) W("UIPadding", { PaddingLeft = UDim.new(0, Km), PaddingRight = UDim.new(0, hm), PaddingTop = UDim.new(0, wm), PaddingBottom = UDim.new(0, ym), Parent = Vm });
  end;
      local function Vm(Km, hm) pcall(function() Km.StrokeSizingMode = j.StrokeSizingMode.FixedSize;
    end);
    Km.Thickness = hm;
  end;
      local function Km(hm) for wm, ym in ipairs(hm:GetDescendants()) do
        if ym:IsA("UIStroke") then
        wm = ym.Parent;
        Vm(ym,(wm:IsA("TextLabel") or wm:IsA("TextBox")) and 1.8 or ym.Name == "UIStrokeClr" and 1.4 or wm:IsA("ImageButton") and 2.2 or 1.6);
      end;
    end;
  end;
    local function hm(wm, ym, im, km, Cm, vm) local Nm = Ku:Clone();
    Nm.AnchorPoint, Nm.Position, Nm.Size, Nm.Text, Nm.RichText, Nm.TextScaled, Nm.TextSize, Nm.TextWrapped, Nm.ZIndex, Nm.TextXAlignment, Nm.TextTruncate = y(), im, km, ym, true, false, Cm, false, 3, vm or E, j.TextTruncate.AtEnd;
    Nm.Parent = wm;
    Vm(Nm.UIStroke, math.clamp(Cm * 0.13, 1.2, 2.8));
    return Nm;
  end;
      local function wm(ym, im) for km, km in ipairs(ym:GetChildren()) do
        if km:IsA("UIGradient") then
        km:Destroy();
      end;
    end;
    local km = im and(v(im));
    im = km and km.Rarity and km.Rarity.RarityGradient;
      if typeof(im) == "Instance" then
      im:Clone().Parent = ym;
    end;
    return ym;
  end;
    local function v(ym, im, km, Cm, vm, Nm) local qm = D[74];
    wm(hm(ym, "<b>" .. qm(im) .. "</b>", km, Cm, vm, Nm), im).TextColor3 = i;
  end;
    local function ym(im, km, Cm, vm) if not(hu) then
    return hm(im, am("00FF00", km), Cm, vm, vm.Y.Offset - 2);
  end;
  local Nm = hu:Clone();
    for qm, qm in ipairs(Nm:GetChildren()) do
      if not(qm:IsA("UIStroke")) then
        if not(qm:IsA("UIGradient")) then
        qm:Destroy();
      end;
    end;
  end;
  Nm.AnchorPoint = y();
  Nm.Position = Cm;
  Nm.Size = vm;
  Nm.Text = km;
  Nm.TextScaled = true;
  Nm.TextXAlignment = E;
  Nm.ZIndex = 3;
  Nm.Visible = true;
  Nm.Parent = im;
  return Nm;
end;
  local function im(km, Cm, vm, Nm, qm, tm) return ym(km, pm(t(Cm, vm, Nm)), qm, tm);
end;
  local function km(Cm, vm, Nm, qm) local tm = wm(ym(Cm, vm, Nm, qm));
  tm.RichText, tm.FontFace = true, Font.new(tm.FontFace.Family, j.FontWeight.ExtraBold, j.FontStyle.Normal);
end;
  local function Cm(vm, Nm, qm, tm) _u("ImageLabel", { s = h(Nm, Nm), p = w(0.5, 0.5), a = y(0.5, 0.5), bt = 1, i = x(vm), st = o, z = 3 }, _u("ImageLabel", { s = h(Nm * 1.5, Nm * 1.5), p = tm, a = y(0.5, 0.5), bt = 1, i = "rbxassetid://109516122757226", ImageTransparency = 0.5, z = 2 }, qm));
end;
    local function vm(Nm, qm, tm) for Ym, cm in ipairs(qm or { }) do
      if Z[cm] then
      _u("ImageLabel", { s = h(tm, tm), bt = 1, i = Z[cm], st = o, o = Ym, z = 24 }, Nm);
    end;
  end;
end;
  local function Nm(qm, tm, Ym, cm, nm, sm, Em) if tm then
    if #tm > 0 then
    local om = _u("Frame", { a = cm, p = nm, s = sm, bt = 1, z = 24 }, qm);
    L(om, true, Em, 1);
    vm(om, tm, Ym);
  end;
end;
end;
  local function qm(tm, Ym, cm, nm, sm) return _u("Frame", { s = Ym, p = cm or K(), a = nm or y(), o = sm or 0, bt = 1 }, tm);
end;
  local function tm(Ym, cm) Ym.AnchorPoint, Ym.Position, Ym.Size = y(0.5, 0.5), w(0.5, 0.5), w(1, 1);
  Ym.Parent = cm;
  return W("UIScale", { Parent = Ym });
end;
  local function Ym(cm, nm, sm) local Em = cm:IsA("GuiButton") and cm or _u("TextButton", { t = "", bt = 1, s = w(1, 1), z = 9 }, cm);
  Em.AutoButtonColor = false;
  Em.Active = true;
    local function cm() fm(nm, { Scale = 1.06 });
  end;
  Em.MouseEnter:Connect(cm);
    local function cm() fm(nm, { Scale = 1 });
  end;
  Em.MouseLeave:Connect(cm);
    local function cm() fm(nm, { Scale = 0.92 }, 0.08);
  end;
  Em.MouseButton1Down:Connect(cm);
    local function cm() fm(nm, { Scale = 1.06 }, 0.25, q);
  end;
  Em.MouseButton1Up:Connect(cm);
    Em.Activated:Connect(function() F.snd.PlaybackSpeed = 0.93 + math.random() * 0.13;
    F.snd:Play();
    sm();
  end);
end;
  local function cm(nm, sm) Ym(nm, nm:FindFirstChild("PressScale") or W("UIScale", { Parent = nm }), sm);
end;
  local function nm(sm, Em) sm.Scale = 0.8;
    task.delay((Em or 0) * 0.03, function() fm(sm, { Scale = 1 }, 0.32, q);
  end);
end;
  local function sm(Em, om, Qm) if not(Du[Em]) then
  Du[Em] = true;
  nm(om, Qm);
end;
end;
  local function Em(om, Qm, Um, Am, Hm, xm, Rm, Mm, Om) local Bm, _m = qm(om, Am, xm, Rm, Mm), Vu:Clone();
  _m.BackgroundColor3, _m.Price.Text = i, Qm;
  xm = tm(_m, Bm);
    local function om(Qm) Qm = H[Qm];
    _m.UIGradient.Color, _m.UIStroke.Color, _m.UIStrokeClr.Color = Qm and ColorSequence.new(Qm[1], Qm[2]) or Vu.UIGradient.Color, Qm and Qm[3] or Vu.UIStroke.Color, Qm and Qm[4] or Vu.UIStrokeClr.Color;
  end;
  om(Um);
  Km(_m);
  Vm(_m.Price.UIStroke, math.clamp(Am.Y.Offset * 0.07, 1.4, 2.4));
  Ym(_m, xm, Hm);
    ju[Bm] = function(H, Qm) if H then
    _m.Price.Text = H;
  end;
    if Qm then
    om(Qm);
  end;
end;
  if Om then
  Hm = _m.Price.Size;
  _m.Price.Size = K(Hm.X.Scale * 0.85, Hm.X.Offset, Hm.Y.Scale * 0.85, Hm.Y.Offset);
end;
return Bm, _m;
end;
  local function H(om, Qm, Um, Am, Hm, xm, Rm, Mm) return Em(om, Qm, Um, Am, Hm, xm, Rm, Mm, true);
end;
  local function om(Qm, Um, Am, Hm) local xm, Rm = qm(Qm, Um, Am, nil, Hm), Gu:Clone();
    for Qm, Qm in ipairs(Rm:GetChildren()) do
      if not(Qm:IsA("UIStroke")) then
      Qm:Destroy();
    end;
  end;
  Rm.Active = false;
    pcall(function() Rm.Selectable = false;
  end);
  Hm = tm(Rm, xm);
  Vm(Rm.UIStroke, 2);
  return Rm, xm, Hm;
end;
  local function Qm(Um, Am, Hm) return _u("ScrollingFrame", { p = Am, s = Hm, bt = 1, bs = 0, ScrollBarThickness = 5, ScrollBarImageColor3 = l(21, 21, 21), CanvasSize = K(), AutomaticCanvasSize = j.AutomaticSize.Y, ScrollingDirection = j.ScrollingDirection.Y }, Um);
end;
    local function Um(Am) for Hm, Hm in ipairs(Am:GetChildren()) do
      if Hm:IsA("GuiObject") then
      Hm:Destroy();
    end;
  end;
end;
  local function Am(Hm, xm) W("UICorner", { CornerRadius = UDim.new(xm, xm == 1 and 0 or 4), Parent = Hm });
end;
  local function Hm(xm, Rm, Mm, Om, Bm, _m) return _u("TextBox", { p = Mm, s = Om, bt = 1, t = "", PlaceholderText = Rm, PlaceholderColor3 = _m, FontFace = Font.new(Q, j.FontWeight.Bold), TextSize = 15, TextColor3 = Bm, TextXAlignment = E, ClearTextOnFocus = false, z = 4 }, xm);
end;
  local function xm(Rm, Mm, Om, Bm, _m) local Zm = lu:Clone();
    for Pm, Pm in ipairs(Zm:GetChildren()) do
      if not(Pm.Name == "Header" or Pm.Name == "Close" and Om == 66) then
        if not(Pm:IsA("UIStroke")) then
        Pm:Destroy();
      end;
    end;
  end;
  Zm.AnchorPoint, Zm.Position, Zm.Size = y(0.5, 0.5), w(0.5, 0.5), h(Rm, Mm);
  Zm.Visible = true;
  Km(Zm);
  Rm, Mm = ipairs, { Zm, Zm.Header };
    for Pm, Pm in Rm(Mm) do
      for Rm, Rm in ipairs(Pm:GetChildren()) do
        if Rm:IsA("UIStroke") then
        Vm(Rm, Rm.Color.R < 0.2 and Bm or _m);
      end;
    end;
  end;
  Zm.Header.Size = K(1, 0, 0, Om);
  return Zm;
end;
  local function Rm(Mm, Om, Bm, _m) local Zm = Mm.Header;
  Zm.Title.Text, Zm.Title2Stroke.Text = Om, Om;
  Vm(Zm.Title.UIStroke, Bm);
  Vm(Zm.Title2Stroke.UIStroke, _m);
end;
  local function Mm() local Om, Bm, _m = { }, { }, D[67];
  local Zm = _m();
    if Zm then
      if not(type(Zm.Inventory) == "table") then
      return;
    end;
    else
    return;
  end;
    for Pm, Pm in ipairs(type(Zm.EquippedAssets) == "table" and Zm.EquippedAssets or { }) do
    Bm[Pm] = true;
  end;
    for Pm, Fm in next, Zm.Inventory, nil do
    _m = type(Fm) == "table" and _[Fm.Category];
      if _m then
      local Zm, bm = type(Fm.Mutations) == "table" and Fm.Mutations or { }, tonumber(Fm.Scale) or 1;
      local rm, It, Lt = #Om + 1, { uid = Pm, id = Fm.Category, sc = bm, muts = Zm, v = t(Fm.Category, bm, Zm) }, zu.status[_m.t.id] == "COMPLETED" and "Shrine done" or Fm.IsFavorite and "Favorited" or Bm[Pm] and "In your pen";
      bm = Lt or Fm.IsStolenDNA and "Stolen DNA" or Fm.InFuse and "In a fuse";
      It.why, Om[rm] = bm or nil, It;
    end;
  end;
    table.sort(Om, function(Bm, _m) if Bm.why == nil ~=(_m.why == nil) then
    return Bm.why == nil;
  end;
  return Bm.v > _m.v;
end);
pu = Om;
zu.have = { };
  for Bm, Bm in ipairs(Om) do
    if not(Bm.why) then
    zu.have[Bm.id] = zu.have[Bm.id] or Bm.sc;
  end;
end;
end;
  local function Om(Bm, _m, Zm, Pm, Fm, bm) local rm, It, Lt = _[Bm].t.out, t(Bm, _m, Zm), Pm and not _[Bm].t.ld and t(Pm, Fm, bm) or 0;
    if Lt > It then
    _m, Zm, It = Fm, bm, Lt;
    else
  end;
  bm = t(rm, 1, Zm);
  Bm = nil;
    if bm > 0 then
      if t(rm, _m, Zm) < It then
      Pm = It / bm;
      Bm = Pm <= U and Pm ^ 0.5405405405405405 or 5 *(Pm / U) ^ 0.8333333333333334;
      else
      Bm = _m;
    end;
    else
    Bm = _m;
  end;
  return rm, Bm, math.max(t(rm, Bm, Zm), It);
end;
  local function U(Bm) local _m = R[Bm.tier].pets[3 - Bm.side];
    if cu then
      if cu.id == _m then
      Bm = cu;
      return Bm;
    end;
  end;
  Bm = pu;
    for Zm, Zm in ipairs(Bm) do
      if Zm.id == _m then
        if not(Zm.why) then
        return Zm;
      end;
    end;
  end;
end;
  local function Bm(_m, Zm) local Pm = U(_m);
    if not(Pm) then
    return "";
  end;
  local Fm, bm, rm = Om(Pm.id, Pm.sc, Pm.muts, R[_m.tier].pets[_m.side], _m.sc, _m.muts);
  _m = D[74];
  return(Zm and "" or Tm("You get ")) .. am("FFD65A", _m(Fm)) .. " " .. Wm(rm) .. " " .. em(bm);
end;
  local function _m(Zm, Pm, Fm, bm, rm, It, Lt, ut) local jt = _u("Frame", { p = h(Pm, 0), s = K(0, Fm, 1, 0), bt = 1 }, Zm);
  hm(jt, am("FFD65A", "<b>" .. bm .. "</b>"), h(- 40, - 6), K(1, 80, 0, 24), 19, Y);
  Cm(rm, 84, jt, K(0.5, 0, 0, 66));
  v(jt, rm, h(0, 112), K(1, 0, 0, 22), 20, Y);
    if not(It) then
    return hm(jt, am("FF6868", ut or ""), h(0, 140), K(1, 0, 0, 20), 16, Y);
  end;
  im(jt, rm, It, Lt, h(0, 138), K(1, 0, 0, 26)).TextXAlignment = Y;
  hm(jt, k(rm, It, Lt), h(0, 166), K(1, 0, 0, 18), 17, Y);
  Nm(jt, Lt, 20, y(0.5, 0), K(0.5, 0, 0, 188), K(1, 0, 0, 20), 2);
end;
  local function Zm(Pm) local Fm, bm = pcall(m.HttpGet, m, b .. Pm);
    if Fm then
      if type(bm) ~= "string" then
      return nil;
    end;
    else
    return nil;
  end;
  Fm, Pm = pcall(T.JSONDecode, T, bm);
  return Fm and type(Pm) == "table" and Pm or nil;
end;
  local function Pm(Fm) local bm = { };
    for rm, It in next, Fm, nil do
    bm[#bm + 1] = rm .. "=" .. T:UrlEncode(tostring(It));
  end;
  return table.concat(bm, "&");
end;
local Fm = bit32.bxor;
local bm = bit32.band;
local rm = bit32.rshift;
local It = bit32.lshift;
    local function Lt(ut, jt) for Dt = 1, #ut, 1 do
    jt = Fm(jt, ut:byte(Dt));
    jt =(jt % 256 * 16777216 + jt * 403) % 4294967296;
  end;
  return jt;
end;
  local function ut(jt) jt = Fm(jt, It(jt, 13));
  jt = Fm(jt, rm(jt, 17));
  return Fm(jt, It(jt, 5));
end;
  local function It(jt, Dt) jt.ts = math.floor(V() * 1000);
  jt = T:JSONEncode(jt);
  local V, mt =("%08x%08x"):format(math.random(0, 2147483646), math.random(0, 2147483646)), { };
  local zt, gt =(Lt(Dt .. V, 2166136261)),(Lt(V .. Dt, 2654435769));
    for Xt = 1, #jt, 1 do
    zt, gt = ut(zt), ut(gt);
    mt[Xt] =("%02x"):format(Fm(jt:byte(Xt), bm(Fm(rm(zt, 8), rm(gt, 16)), 255)));
  end;
  local Fm = table.concat(mt);
  local bm, rm = Lt(Fm .. Dt, 3735928559), I[118](Lt(Dt .. Fm, 3405691582));
  return("c3.%s.%s.%08x%08x"):format(V, Fm, bm, I:Vy(rm));
end;
local V = { update = "Fusion Finder was updated, get the new script",["in use"] = "This account uses Fusion Finder on another device", busy = "Too many accounts on this network", slow = "Too fast, wait a moment",["type listed"] = "You already listed this pet, one of each pet",["too many offers"] = "You can list up to 8 pets",["bad pet"] = "That pet was not accepted",["bad account"] = "Roblox account not found",["bad invite"] = "Invite not accepted", empty = "Links are not allowed in chat", done = "This shrine is already done for you or for them", offline = "They just went offline, try another player",["in room"] = "You are in a room, finish or cancel it first", joining = "Wait, one of you is joining the other's server" };
  local function Fm(bm) return zu.status[bm] == "COMPLETED";
end;
  local function bm() local rm = { };
    for Lt, ut in next, zu.status, nil do
      if ut == "COMPLETED" then
        if R[Lt] then
        rm[#rm + 1] = Lt;
      end;
    end;
  end;
  table.sort(rm);
  return table.concat(rm, ",");
end;
  local function rm(Lt, ut) return Lt and Lt.e and(V[Lt.e] or(ut or "") .. tostring(Lt.e)) or "Could not reach the server";
end;
  local function V() local Lt = D[1];
  local ut = "ChilliLibrary/ShrineFinder_" .. Lt.UserId .. ".txt";
    if not(gu.tried) then
    gu.tried = true;
    local jt, Dt = pcall(readfile, ut);
    local mt, zt = tostring(jt and Dt or ""):match("^([%w_-]+)|([%w_-]+)$");
      if mt then
      Lt = Zm("/me?" .. Pm({ s = mt, v = 0 }));
        if Lt then
          if Lt.inn ~= nil then
          gu.s = mt;
          gu.k = zt;
          gu.v = 0;
            if Lt.post then
            task.spawn(Lm, "unlist");
          end;
          return mt;
        end;
      end;
    end;
  end;
    if os.clock() <(gu.hiAt or 0) then
    return;
  end;
    local jt, Dt = pcall(function() return z("RbxAnalyticsService"):GetClientId();
  end);
    local mt, zt = pcall(function() return gethwid and gethwid();
  end);
  local gt, Xt = { }, D[1];
  gt.uid = Xt.UserId;
  Lt, Xt = jt and tostring(Dt);
    if Lt then
    Xt = Lt;
    else
    Dt = nil;
    Dt, Xt = D[1], tostring(D[1].UserId);
  end;
  gt.cid = Xt;
  gt.hw = mt and zt and tostring(zt) or "";
  mt = Zm("/hi?d=" .. It(gt, "sHr3-hI-q7Vx2mKp9ZwT4n"));
  gu.s, gu.k = mt and mt.ok and mt.s or nil, mt and mt.k;
  gu.v = 0;
  gu.closed = mt and mt.e == "closed" or nil;
    if gu.s then
    pcall(makefolder, "ChilliLibrary");
    pcall(writefile, ut, gu.s .. "|" .. tostring(gu.k));
    else
    gu.hiAt = os.clock() + 15;
      if not(gu.closed) then
        if(mt and mt.e) ~= gu.he then
        gu.he = mt and mt.e;
        Zu(rm(mt));
      end;
    end;
  end;
  return gu.s;
end;
  local function Lt(ut) return Zm("/a?s=" .. gu.s .. "&d=" .. It(ut, gu.k));
end;
gu.L = { };
  local function It(ut) local jt = _[ut];
  return jt.t.id .. "|" .. jt.s;
end;
  local function ut() nu = cu ~= nil and gu.L[It(cu.id)] ~= nil;
    if F.listB then
    ju[F.listB](nu and "LISTED" or "LIST ME", nu and "blue" or "green");
  end;
end;
  local function jt(Dt) local mt = gu.L[Dt];
    if not(mt) then
    return;
  end;
  gu.L[Dt] = nil;
  Dt = #Su;
    for zt = Dt, 1, - 1 do
      if Su[zt].id == mt.id then
      table.remove(Su, zt);
    end;
  end;
end;
  local function Dt(mt) local zt, gt, Xt = table.insert, Su, { id = mt.id, mine = true, tier = mt.tier, side = mt.side, sc = mt.sc, muts = mt.muts };
  Xt.at = os.time();
  zt(gt, 1, Xt);
end;
    local function mt() for zt, gt in next, gu.L, nil do
    local Xt = os.time() - gt.at < 600 and Lm("list", { tier = R[gt.tier].n, side = gt.side, sc =("%.3f"):format(gt.sc), muts = table.concat(gt.muts or { }, ",") });
    jt(zt);
      if Xt then
        if Xt.ok then
        gt.id = Xt.id;
        gu.L[zt] = gt;
        Dt(gt);
      end;
    end;
  end;
  ut();
end;
  Lm = function(zt, gt) gt = gt or { };
  gt.a, gt.dn = zt, bm();
    if not(gu.s) then
      if not(V()) then
      return nil;
    end;
  end;
  local Xt = Lt(gt);
    if Xt then
      if Xt.e == "expired" then
        if V() then
          if next(gu.L) then
            if zt ~= "list" then
              if zt ~= "unlist" then
              mt();
            end;
          end;
        end;
        Xt =(Lt(gt));
        else
      end;
      else
    end;
    else
  end;
  gu.kick = 0;
  return Xt;
end;
  local function Lt(zt) local gt, Xt, Jt = { }, { }, { Su, zt };
    for zt, zt in ipairs(Jt) do
      for Jt, Jt in ipairs(zt) do
      gt[Jt.id] = Jt;
      Xt[#Xt + 1] = Jt;
    end;
  end;
  Xu, Ju = Xt, gt;
end;
  local function zt() local gt, Xt = { }, Xu;
    for Jt, Jt in ipairs(Xt) do
      if Jt.rq then
      gt[#gt + 1] = Jt;
      elseif Jt.mid then
      gt[#gt + 1] = Jt;
    end;
  end;
  return gt;
end;
  local function gt() local Xt, Jt = pcall(m.HttpGet, m, b .. "/list.js?t=" .. os.time());
  gu.fail = Xt and type(Jt) == "string" and Jt:sub(1, 1) == "{" and 0 or(gu.fail or 0) + 1;
    if Xt then
      if type(Jt) ~= "string" then
      return;
      elseif Jt == gu.raw then
      return;
    end;
    else
    return;
  end;
  local b, St = pcall(T.JSONDecode, T, Jt);
    if b then
      if type(St) ~= "table" then
      return;
      elseif type(St.p) ~= "table" then
      return;
    end;
    else
    return;
  end;
  gu.raw, gu.closed = Jt, St.closed == 1 or nil;
  Xt, b = { }, { };
    for at, at in next, gu.L, nil do
    b[at.id] = true;
  end;
  local at, Tt = ipairs, St.p;
    for et, ft in at(Tt) do
    et = B[tonumber(ft[2]) or - 1];
      if et then
      St = Ju;
      Jt = St[ft[1]] or { id = ft[1], seen = os.clock() };
      Jt.mine, Jt.tier, Jt.side, Jt.sc, Jt.at = b[ft[1]], et.id, tonumber(ft[3]) or 1, tonumber(ft[4]) or 1, tonumber(ft[6]) or os.time();
      Jt.muts = type(ft[5]) == "string" and ft[5] ~= "" and ft[5]:split(",") or nil;
      Xt[#Xt + 1] = Jt;
    end;
  end;
  Su = Xt;
  Lt(zt());
  Pu();
end;
  local function B(b, Xt) local Jt = Ju[b] or { id = b };
  Jt.tier, Jt.side, Jt.sc, Jt.at, Jt.muts = Xt.tier, Xt.side, Xt.sc, Xt.at, #Xt.muts > 0 and Xt.muts or nil;
  return Jt;
end;
  local function b() if not(gu.s) then
  return;
end;
local Xt = Zm("/me?" .. Pm({ s = gu.s, v = gu.v }));
  if Xt then
    if Xt.e == "expired" then
      if V() then
        if next(gu.L) then
        mt();
      end;
    end;
    return;
  end;
end;
  if Xt then
    if Xt.inn == nil then
    return;
  end;
  else
  return;
end;
local Zm, Pm = Xt.pend or 0, false;
  if type(Xt.posts) == "table" then
  local mt = { };
    for Jt, Jt in ipairs(Xt.posts) do
    mt[Jt] = true;
  end;
    for Jt, St in next, gu.L, nil do
      if mt[St.id] then
      else
        if os.time() - St.at > 5 then
        jt(Jt);
        Pm = true;
        else
      end;
    end;
  end;
    if Pm then
    ut();
      if gu.pend then
        if Zm > gu.pend then
        Xm("Your offer ended after 10 minutes, press LIST ME to list again");
      end;
    end;
  end;
end;
gu.pend = Zm;
gu.v = Xt.v;
  for mt, Jt in next, au, nil do
    if Jt == "out" then
    au[mt] = nil;
  end;
end;
  for mt, mt in ipairs(Xt.out or { }) do
  au[mt] = "out";
end;
local mt, Jt, St = { }, { }, { };
  for at, at in ipairs(Xt.inn or { }) do
  Pm = "r:" .. at.id;
  Zm = B(Pm, at);
  Zm.rq = at.id;
  mt[#mt + 1] = Zm;
  Jt[Pm] = true;
  au[Pm] = "in";
end;
  for at, Tt in ipairs(Xt.m or { }) do
  Pm = "m:" .. Tt.id;
  at, Zm = B(Pm, Tt), { };
  at.mid, at.uid, at.dn = Tt.id, Tt.uid ~= 0 and Tt.uid or nil, Tt.dn ~= "" and Tt.dn or "Partner";
    if Tt.jn == 2 then
      if at.jn ~= 2 then
      Xm("Your partner is joining your server");
    end;
  end;
  at.jn = Tt.jn;
  local B = at.uid ~= nil and g:GetPlayerByUserId(at.uid) ~= nil;
    if B then
      if not(at.here) then
      Xm("Your partner is in your server");
    end;
  end;
  at.here = B;
  B = Tt.on == false and Tt.jn ~= 2;
    if B then
      if not(at.off) then
      Xm("Your partner went offline");
    end;
  end;
  at.off = B;
  mt[#mt + 1] = at;
  Jt[Pm] = true;
  au[Pm], St[Tt.tier] = "ok", Pm;
    for B, B in ipairs(Tt.msgs) do
    Zm[#Zm + 1] = { me = B.me, kind = B.k ~= "text" and B.k or nil, t = B.t, n = B.n, max = B.x, pl = B.p };
  end;
  Tu[Pm] = Zm;
end;
  for B, at in next, au, nil do
    if at == "in" then
      if not(Jt[B]) then
      au[B] = nil;
      Tu[B] = nil;
    end;
    elseif at == "ok" then
      if not(Jt[B]) then
      au[B] = nil;
      Tu[B] = nil;
    end;
  end;
end;
fu = St;
Lt(mt);
mt, Pm = next, gu.L;
  for B, at in mt, Pm, nil do
  Zm = fu;
    if Zm[at.tier] then
    jt(B);
  end;
end;
ut();
  if Xt.ended then
    if Xt.ended.id ~= gu.ended then
    mt = Xt.ended.why;
    gu.ended = Xt.ended.id;
    Zm, Pm = Zu, mt == "done" and "Shrine done!" or mt == "idle" and "Match ended: no reply for 5 minutes";
    Zm(Pm or mt == "left" and "Your partner left" or "Your partner cancelled the match");
  end;
end;
Xt = not gu.seen;
gu.seen = gu.seen or { };
mt = next;
  for B in mt, Jt, nil do
    if not(gu.seen[B]) then
    gu.seen[B] = true;
    St = Ju[B];
      if B:sub(1, 2) == "m:" then
        if gu.want ~= B then
        Xm(zm("Matched!") .. " " .. Bm(St));
          if not(su) then
          gu.want = B;
        end;
          if Eu then
          elseif Xt then
          else
          mm(true);
        end;
      end;
      elseif Xt then
      else
      Xm(zm("New request:") .. " " .. D[74](R[St.tier].pets[St.side]) .. "  " .. Bm(St));
    end;
  end;
end;
  if gu.want then
  St = Ju;
    if St[gu.want] then
    mt = Ju;
    su = mt[gu.want];
    gu.want = nil;
    um(2);
  end;
end;
  if su then
  Xt, mt = Jt[su.id];
    if Xt then
    St = Ju;
    mt = St[su.id];
    else
    mt = Xt;
  end;
  su = mt or nil;
end;
Pu();
Fu();
bu();
end;
  local function B(Xm, Zm) local Pm = au[Xm.id];
    local function mt(Xt, Jt, St) H(Zm, Xt, Jt, h(98, 30), St, K(1, - 9, 1, - 9), y(1, 1));
  end;
    if Xm.mine then
        mt("YOURS", "gray", function() jm("Remove offer?", function(Zm) _m(Zm, 137, 250, "YOU GIVE", R[Xm.tier].pets[Xm.side], Xm.sc, Xm.muts);
          end, "REMOVE", "red", function() for Zm, Xt in next, gu.L, nil do
            if Xt.id == Xm.id then
            task.spawn(Lm, "unlist", { id = Xt.id });
            jt(Zm);
          end;
        end;
        ut();
        Lt(zt());
        Pu();
        Zu("You left the list");
      end, 560, 372);
    end);
    return;
  end;
    if Pm == "ok" then
      mt("CHAT", "blue", function() Im(Xm);
    end);
    return;
  end;
    if Pm == "out" then
      mt("SENT", "gray", function() Zu("Waiting for them to accept");
    end);
    return;
  end;
    if Pm == "in" then
      mt("OPEN", "blue", function() um(2);
    end);
    return;
  end;
  Pm = fu;
    if Pm[Xm.tier] then
      mt("MATCHED", "gray", function() Zu("You already have a partner for this shrine");
    end);
    return;
  end;
    if next(fu) then
      mt(zm("IN ROOM"), "gray", function() Zu("You are in a room, finish or cancel it first");
    end);
    return;
  end;
    if Fm(Xm.tier) then
      mt(zm("DONE"), "gray", function() Zu("You already finished this shrine");
    end);
    return;
  end;
    mt("REQUEST", nil, function() local Zm = U(Xm);
      if not Zm then
      local Pm = Zu;
      return Pm("You need the matching pet in your bag");
    end;
    au[Xm.id] = "out";
    Pu();
    Zu("Request sent! " .. Bm(Xm));
      task.spawn(function() local Pm, mt, Xt = Lm, { to = Xm.id }, Zm.sc;
      mt.sc =("%.3f"):format(Xt);
      mt.muts = table.concat(Zm.muts or { }, ",");
      Xt = Pm("req", mt);
        if not(Xt and Xt.ok) then
        au[Xm.id] = nil;
        Pu();
        Pm, mt = Zu, Xt and Xt.e == "gone" and "That offer is gone" or Xt and Xt.e == "declined" and("They declined you, try again in %ds"):format(tonumber(Xt.w) or 30);
        Pm(mt or rm(Xt, "Could not send: "));
      end;
    end);
  end);
end;
  local function Xm(Zm, Pm) r[Pm.tm] = nil;
  Pm.h:Destroy();
  mu[Zm] = nil;
end;
  local function Zm(Pm) local mt, Xt, Jt, St, at = { }, { }, 0, ipairs, Su;
    for Su, Tt in St(at) do
    local et, ft, dt = R[Tt.tier].pets[Tt.side], if Cu then
    Tt.tier == Cu
    else
    not Cu;
      if ft then
      Su = Tt.mine;
        if Su then
        dt = Su;
        else
        local Su =(if Yu then
        et == Yu
        else
        not Yu) and(if vu then
        P(Tt)
        else
        not vu);
          if Su then
          local pt = qu == "";
            if pt then
            dt = pt;
            else
            local pt = D[74];
            dt = pt(et):lower():find(qu, 1, true);
          end;
          else
          dt = Su;
        end;
      end;
      else
      dt = ft;
    end;
      if dt then
      Tt.v = t(et, Tt.sc);
      mt[#mt + 1] = Tt;
    end;
  end;
    table.sort(mt, function(Su, Tt) if Su.mine ~= Tt.mine then
    return Su.mine == true;
  end;
    if Nu == 2 then
    return Su.v > Tt.v;
  end;
    if Nu == 3 then
    return Su.sc > Tt.sc;
  end;
  return Su.at > Tt.at;
end);
  if Pm then
  St = F;
  St.frz = St.frz or os.clock();
  at = { };
    for Su, Su in ipairs(mt) do
      if mu[Su.id] then
      at[#at + 1] = Su;
      else
      Jt = if(Su.seen or 0) > F.frz then
      Jt + 1
      else
      Jt;
    end;
  end;
    table.sort(at, function(Su, Tt) return mu[Su.id].h.LayoutOrder < mu[Tt.id].h.LayoutOrder;
  end);
  mt = at;
  else
  F.frz = nil;
end;
F.pill.Visible = Pm and Jt > 0;
  if F.pill.Visible then
  ju[F.pill](("+%d NEW OFFER%s"):format(Jt, Jt == 1 and "" or "S"));
end;
local Su, Jt, Tt = false, 0, false;
  for et, ft in ipairs(mt) do
    if et > 50 then
    break;
  end;
  Su = Su or ft.mine == true;
  St, at = R[ft.tier].pets[ft.side], cu and _[cu.id];
  local dt, pt, Wt = k(St, ft.sc, ft.muts), P(ft), t(St, ft.sc, ft.muts);
    if at then
      if at.t.id == ft.tier then
        if at.s ~= ft.side then
          if at.t.ld then
          else
          local P, P, lt = Om(cu.id, cu.sc, cu.muts, St, ft.sc, ft.muts);
          dt = em(ft.sc) .. "  " .. am("AEB8CC", "Est.") .. " " .. Wm(lt) .. " " .. em(P);
        end;
        else
      end;
      else
    end;
    else
  end;
  local P, em, lt, Gt = tostring(ft.mine), ft.at, tostring(au[ft.id]), fu;
  local Vt, Kt = tostring(Gt[ft.tier]), I[118](tostring(pt));
  local ht, wt =("%s|%s|%s|%s|%s|%s|%s"):format(P, em, dt, Wt, lt, Vt, I:Vy(Kt)), mu[ft.id];
  Xt[ft.id] = true;
    if wt then
      if wt.sig ~= ht then
      Xm(ft.id, wt);
      wt = nil;
      else
    end;
    else
  end;
    if wt then
    wt.h.LayoutOrder, wt.h.Visible = et, true;
    Kt = lm(ft.at);
      if wt.tm.Text ~= Kt then
      wt.tm.Text = Kt;
    end;
    else
      if Jt < 15 then
      Jt += 1;
      em, P, lt = om(F.grid, K(), nil, et);
        if ft.mine then
        em.UIStroke.Color = N;
        elseif pt then
        em.UIStroke.Color = l(60, 200, 0);
      end;
      Cm(St, 88, em, K(0, 44, 0.5, 0));
      v(em, St, h(88, 7), K(1, - 200, 0, 20), 18);
      Gt = hm(em, lm(ft.at), K(1, - 9, 0, 8), h(110, 18), 15, j.TextXAlignment.Right);
      Gt.AnchorPoint = y(1, 0);
      r[Gt] = ft;
      Nm(em, ft.muts, 16, y(0.5, 1), K(0, 44, 1, - 4), h(82, 16), 0);
      ym(em, pm(Wt), h(88, 31), K(1, - 222, 0, 24));
      km(em, dt, h(88, 59), K(1, - 200, 0, 19));
      B(ft, em);
      mu[ft.id] = { h = P, tm = Gt, sig = ht };
      sm(ft.mine and "mine" or ft.id, lt, math.min(et, 8));
      else
      Tt = true;
    end;
  end;
end;
  if Tt then
  Ru, Mu = true, 0;
end;
  if not(Su) then
  Du.mine = nil;
end;
at = 0;
  for B, P in next, mu, nil do
    if Xt[B] then
    else
      if Pm then
      P.h.Visible = false;
      else
      at += 1;
        if at > 100 then
        Xm(B, P);
        elseif Ju[B] then
        P.h.Visible = false;
        else
        Xm(B, P);
      end;
    end;
  end;
end;
St = F;
  for B, P in next, St.FI, nil do
  at = B ~= "All" and zu.status[B] == "COMPLETED";
  P.ok.Visible, P.b.Icon.ImageTransparency = at, at and 0.3 or 0;
end;
  if not(F.noRow) then
  St = F;
  St.noRow = qm(St.grid, K());
  hm(F.noRow, Tm("No partner matches yet"), K(0, 0, 0.5, - 10), K(1, 0, 0, 20), 15, Y);
end;
F.noRow.Visible = #mt == 0;
end;
  local function B(P, Du, mu, Su, Xm, em, Pm) local mt = _u("TextLabel", { p = Su, s = Xm, bt = 1, t = Du, RichText = false, TextWrapped = true, FontFace = Font.new(Q, j.FontWeight.Heavy), TextSize = mu, TextColor3 = em or l(240, 240, 248), TextXAlignment = Pm or E, TextYAlignment = j.TextYAlignment.Center, z = 5 }, P);
  W("UIStroke", { Color = C, Thickness = mu > 12 and 1.6 or 1.2, Parent = mt });
  return mt;
end;
  local function E(Q, P, Du, mu, Su, Xm) Am(_u("ImageLabel", { a = Du, p = mu, s = h(Su, Su), bc = i, bt = 0.9, bs = 0, st = o, z = Xm, i =("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(P or 1) }, Q), 1);
end;
  local function Q(P, Du, mu) local Su, Xm =(Tu[su.id] or { })[Du - 1], P.me == true;
  local em = Du == 1 and 0 or Su and Su.me == true == Xm and 5 or 12;
  local Pm = Xm and 1 or 0;
    local function mt(Xt, Jt) local St = _u("Frame", { s = K(1, 0, 0, Xt + em), bt = 1, o = Du }, F.msgs);
      if em ~= 5 then
      local Du;
        if Xm then
        local at = D[1];
        Du = at.UserId;
        else
        Du = Xm;
      end;
      E(St, Du or su.uid, y(Pm, 0), K(Pm, 0, 0, em), 32, 5);
    end;
    local Du = _u("Frame", { bs = 0 });
    local at = tm(Du, qm(St, h(Jt, Xt), K(Pm, Xm and - 40 or 40, 0, em), y(Pm, 0)));
    Am(Du, 0);
    Du.BackgroundColor3, Du.BackgroundTransparency = Xm and i or l(120, 190, 255), Xm and 0.83 or 0.8;
      if mu then
      nm(at);
    end;
    return Du;
  end;
    if P.kind == "join" then
    B(mt(30, 260), Xm and zm("You are joining their server...") or(su and su.dn or "Partner") .. " " .. zm("is joining your server..."), 14, h(14, 0), K(1, - 28, 1, 0), N);
    return;
  end;
    if P.kind then
    local Du = P.kind == "server";
    local mu, em = not Xm or Du, Du and(P.n or 0) >=(P.max or 1);
    Su = mt(40, mu and 260 or 200);
    B(Su, Xm and(Du and "YOU SHARED YOUR SERVER" or "YOU SHARED YOUR NAME") or Du and "SERVER INVITE" or "ROBLOX NAME", 11, h(14, 4), K(1, mu and - 100 or - 28, 0, 13), N);
    B(Su, Du and("%d/%d players%s"):format(P.n or 0, P.max or 0, em and "  <font color=\"#FF6868\">FULL</font>" or "") or "@" .. P.t, 15, h(14, 18), K(1, mu and - 100 or - 28, 0, 18)).RichText = true;
      if mu then
      local mu, Xm = Du and "JOIN" or "COPY", Du and(em and "gray" or "green");
        H(Su, mu, Xm or "blue", h(70, 28), function() if not(Du) then
        pcall(setclipboard, P.t);
        local Du = Zu;
        return Du("Name copied!");
      end;
        if P.t == m.JobId then
        local Du = Zu;
        return Du("You are already in this server");
      end;
        if em then
        local Du = Zu;
        return Du("Their server is full");
      end;
      Zu("Teleporting to their server...");
      local Du = su and su.mid;
        task.spawn(function() local mu = not Du;
          if Du then
            task.spawn(function() pcall(Lm, "join", { m = Du });
            mu = true;
          end);
        end;
        local Du = os.clock();
          while true do
          local Xm = not mu and os.clock() - Du < 1.5;
            if not Xm then
            break;
          end;
          task.wait();
        end;
        gm = { t = os.clock(), n = 0, pl = tonumber(P.pl) or m.PlaceId, job = P.t };
        local Du, Du, mu = D[1], pcall(a.TeleportToPlaceInstance, a, gm.pl, P.t, D[1]);
          if not(Du) then
          Zu(zm("Could not join") .. ": " .. tostring(mu):sub(1, 60));
        end;
      end);
    end, K(1, - 10, 0.5, 0), y(1, 0.5));
  end;
  return;
end;
Su = z("TextService"):GetTextSize(P.t, 15, j.Font.GothamBlack, y(236, 10000));
B(mt(math.max(math.ceil(Su.Y) + 8, 26), math.max(math.ceil(Su.X) + 28, 52)), P.t, 15, h(14, 0), K(1, - 28, 1, 0), nil, Su.X + 28 < 52 and Y or nil);
end;
  local function a(B) return B and tostring(B.me) ..(B.kind or "") .. tostring(B.t) or "";
end;
    local function B() task.delay(0.05, function() F.msgs.CanvasPosition = y(0, 100000);
  end);
end;
  bu = function() local P, Du = su and Tu[su.id] or { }, F.thHead;
  local mu = su ~= nil and Wu.p == su.id and #P >= Wu.n and #P - Wu.n < 60 and a(P[Wu.n]) == Wu.sig;
  Du:ClearAllChildren();
    if not(mu) then
    Um(F.msgs);
  end;
  F.thBody.Visible, F.emptyC.Visible = su ~= nil, su == nil;
    if not(su) then
    Wu.p = nil;
    return;
  end;
  local Su = su;
  local gm = R[Su.tier].pets[Su.side];
  E(Du, Su.uid, y(0.5, 0.5), h(30, 28), 40, 4);
  local E, Xm = Su.dn or "Partner", Su.here and "  <font color=\"#7CF25A\">" .. zm("in your server") .. "</font>" or Su.jn == 2 and "  <font color=\"#FFD24A\">" .. zm("joining your server") .. "</font>";
  hm(Du, "<b>" .. E .. "</b>" ..(Xm or Su.off and "  <font color=\"#FF6868\">" .. zm("offline") .. "</font>" or ""), h(58, 7), K(1, - 170, 0, 22), 19);
  hm(Du, Bm(Su), h(58, 31), K(1, - 170, 0, 18), 14);
    H(Du, "CANCEL", "red", h(84, 26), function() local Du = Su.jn;
      if Du then
        if Du > 0 then
          if not(Su.here) then
          local Du = Zu;
          return Du("Wait, one of you is joining the other's server");
        end;
      end;
    end;
      jm("Cancel match?", function(Du) _m(Du, 137, 250,("Stop fusing with %s?"):format(Su.dn or "your partner"), gm, Su.sc, Su.muts);
      hm(Du, Bm(Su), K(0, 0, 1, - 50), K(1, 0, 0, 26), 21, Y);
      hm(Du, Tm("The chat closes and both of you go back to the list."), K(0, 0, 1, - 20), K(1, 0, 0, 20), 16, Y);
      end, "YES, CANCEL", "red", function() Dm(Su, false);
    end, 560, 396);
  end, K(1, - 10, 0, 28), y(1, 0.5));
  E = mu and Wu.n + 1 or math.max(1, #P - 59);
  Wu.p, Wu.n, Wu.sig = Su.id, #P, a(P[#P]);
    if E > #P then
    return;
  end;
    for Du = E, #P, 1 do
    Q(P[Du], Du, mu and not P[Du].me);
  end;
  B();
end;
    local function E(P) task.spawn(function() local Du = Lm("accept", { id = P.rq });
      if not(Du and Du.ok) then
      local mu = Zu;
      return mu(rm(Du, "Could not match: "));
    end;
    Zu("Matched! " .. Bm(P));
      for mu, Su in next, gu.L, nil do
        if Su.tier == P.tier then
        jt(mu);
      end;
    end;
    ut();
    gu.want = "m:" .. tostring(Du.id);
    b();
  end);
end;
  Fu = function() local P, Du, mu = F.side, 0, { };
  Um(P);
    local function Su(gm) if not(mu[gm]) then
    mu[gm] = true;
    Du += 1;
    hm(qm(P, K(1, 0, 0, 22), nil, nil, Du), "<b>" .. gm .. "</b>", K(), w(1, 1), 15);
  end;
end;
  local function mu(gm, Xm) Du += 1;
  local em = R[gm.tier];
  local Um = em.pets[gm.side];
  local Pm = em.pets[3 - gm.side];
  local mt, Xt, Xt = om(P, K(1, 0, 0, Xm and 144 or 104), nil, Du);
    if su == gm or Xm then
    mt.UIStroke.Color = N;
    Vm(mt.UIStroke, su == gm and 3 or 2);
  end;
  Cm(Um, 52, mt, h(42, 38));
  v(mt, Um, h(76, 8), K(1, - 84, 0, 19), 17);
  im(mt, Um, gm.sc, gm.muts, h(76, 29), K(1, - 84, 0, 21));
  km(mt, k(Um, gm.sc, gm.muts), h(76, 52), K(1, - 84, 0, 16));
  Nm(mt, gm.muts, 14, y(0.5, 0), h(42, 62), h(70, 14), 0);
  hm(mt, Bm(gm, true), h(8, Xm and 78 or 80), K(1, - 14, 0, Xm and 24 or 18), Xm and 18 or 14);
    if Xm then
    em = _u("Frame", { p = K(0, 8, 1, - 38), s = K(1, - 16, 0, 30), bt = 1 }, mt);
    L(em, true, 6, 2);
      H(em, "ACCEPT", nil, h(100, 30), function() if Fm(gm.tier) then
      local k = Zu;
      return k("You already finished this shrine");
    end;
      if next(fu) then
      local k = Zu;
      return k("You are in a room, finish or cancel it first");
    end;
    local k = fu;
      if k[gm.tier] then
      local k = Zu;
      return k("You already have a partner for this shrine");
    end;
    local k = U(gm);
      jm("Accept partner?", function(v) _m(v, 0, 250, "THEY GIVE", Um, gm.sc, gm.muts);
      _m(v, 274, 250, "YOU GIVE", Pm, k and k.sc, k and k.muts, "Not in your bag");
      hm(v, Bm(gm), K(0, 0, 1, - 30), K(1, 0, 0, 30), 24, Y);
      end, "ACCEPT", nil, function() E(gm);
    end, 560, 372);
  end, nil, nil, 1);
      H(em, "DECLINE", "red", h(100, 30), function() jm("Decline request?", function(k) _m(k, 137, 250, "THEY GIVE", Um, gm.sc, gm.muts);
      hm(k, Bm(gm), K(0, 0, 1, - 30), K(1, 0, 0, 30), 24, Y);
      end, "DECLINE", "red", function() au[gm.id] = nil;
      Pu();
      Fu();
      task.spawn(Lm, "decline", { id = gm.rq });
    end, 560, 372);
  end, nil, nil, 2);
  else
    Ym(mt, Xt, function() su = gm;
    Fu();
    bu();
  end);
end;
sm((Xm and "rq:" or "ch:") .. gm.id, Xt, Du);
end;
local k, v, E = { }, 0, Xu;
  for U, U in ipairs(E) do
    if au[U.id] == "in" then
    k[#k + 1] = U;
  end;
end;
  table.sort(k, function(U, gm) return(U.at or 0) >(gm.at or 0);
end);
E = #k;
  if P.CanvasPosition.Y > 8 and F.rqS then
  local U = { };
    for gm, gm in ipairs(k) do
      if F.rqS[gm.id] then
      U[#U + 1] = gm;
      else
      v += 1;
    end;
  end;
  k = U;
  else
  F.rqS = { };
    for U, gm in ipairs(k) do
      if U <= 20 then
      F.rqS[gm.id] = true;
    end;
  end;
end;
  if F.rqPill then
  F.rqPill.Visible = v > 0;
end;
  if v > 0 then
    if F.rqPill then
    ju[F.rqPill](("+%d NEW REQUEST%s"):format(v, v == 1 and "" or "S"));
  end;
end;
  for v, U in ipairs(k) do
    if v > 20 then
    break;
  end;
  Su("REQUESTS");
  mu(U, true);
end;
local k = Xu;
  for v, v in ipairs(k) do
    if au[v.id] == "ok" then
    Su("CHATS");
    mu(v);
  end;
end;
  if Du == 0 then
  hm(qm(P, K(1, 0, 0, 40), nil, nil, 1), Tm("No chats yet"), K(0, 0, 0.5, - 9), K(1, 0, 0, 18), 14, Y);
end;
k = tostring(E);
F.dot.Visible, F.dotT.Text, F.dot.Size = E > 0, k, h(#k > 2 and #k * 11 + 8 or 28, 28);
end;
  jm = function(k, v, E, U, P, Du, mu) local Xu = _u("TextButton", { s = w(1, 1), bc = C, bt = 0.45, t = "", AutoButtonColor = false, z = 60 }, F.gui);
  local Su = xm(Du, mu, 50, 5, 2);
  Su.Parent = Xu;
  Rm(Su, k, 2.4, 4);
  v(_u("Frame", { p = h(18, 60), s = K(1, - 36, 1, - 124), bt = 1 }, Su));
    local function k() Xu:Destroy();
  end;
  H(Su, "BACK", "gray", h(150, 42), k, K(0.5, - 8, 1, - 14), y(1, 1));
    H(Su, E, U, h(150, 42), function() k();
    P();
  end, K(0.5, 8, 1, - 14), y(0, 1));
  E = workspace.CurrentCamera.ViewportSize;
  U = math.min(ku * 1.15, Du and 0.96 * E.X / Du or 9, mu and 0.92 * E.Y / mu or 9);
  fm(W("UIScale", { Scale = U * 0.8, Parent = Su }), { Scale = U }, 0.32, q);
end;
  Dm = function(k, v, E) if not(k) then
  return;
end;
  if k.mid then
  task.spawn(Lm, "end", { m = k.mid, done = v and 1 or 0, here = k.here and 1 or 0 });
end;
local U, H, P;
U, H, P, au[k.id] = fu, k.tier, k.id, nil;
U[H], Tu[P] = nil, nil;
  if v then
  zu.status[k.tier] = "COMPLETED";
end;
  if su == k then
  su = nil;
end;
Pu();
Fu();
bu();
H = E or v and "Shrine done!";
Zu(H or "Match cancelled");
end;
  local function k(v, E, U) local H = Tu[su.id];
  H[#H + 1] = v;
  Q(v, #H);
  Wu.n, Wu.sig = #H, a(v);
  B();
  E.m = su.mid;
    task.spawn(function() local a = Lm("msg", E);
      if a and a.ok and U then
      Zu(U);
      elseif a then
        if a.e then
          if a.e ~= "gone" then
          Zu(rm(a));
        end;
      end;
    end;
  end);
end;
  local function a(v) v = tostring(v or ""):gsub("^%s+", ""):gsub("%s+$", ""):sub(1, 120);
    if v ~= "" then
      if su then
      F.tb.Text = "";
      k({ me = true, t = v }, { t = v });
    end;
  end;
end;
  local function v(E, Q, U, H) if su then
  k({ me = true, kind = E, t = Q, n = U, max = H, pl = m.PlaceId }, { k = E, t = Q, n = U, x = H, p = m.PlaceId },(U and "Server" or "Name") .. " shared with your partner!");
end;
end;
  Im = function(k) su = k;
  Tu[k.id] = Tu[k.id] or { };
  um(2);
  Fu();
  bu();
end;
  Pu = function() Ru = true;
end;
  local function k(E, Q) if not(cu) then
  return;
end;
local U, H, B = It(cu.id), _[cu.id], cu;
  if E then
    if gu.L[U] then
    local E = Zu;
    return E("You already listed this pet, one of each pet");
  end;
  ju[F.listB]("LISTED", "blue");
  local E = Lm("list", { tier = H.t.n, side = H.s, sc =("%.3f"):format(B.sc), muts = table.concat(B.muts or { }, ",") });
    if E and E.ok then
    local P = { id = E.id, tier = H.t.id, side = H.s, sc = B.sc, muts = B.muts and #B.muts > 0 and B.muts or nil, at = os.time() };
    gu.L[U] = P;
    Dt(P);
      if Q then
      Zu("You are listed! Players can send you a request");
    end;
    else
    Zu(rm(E, "Could not list: "));
  end;
  else
  local E = gu.L[U];
    if E then
    task.spawn(Lm, "unlist", { id = E.id });
    jt(U);
  end;
    if Q then
    Zu("You left the list");
  end;
end;
ut();
Lt(zt());
Pu();
end;
  local function E() local Q = F.offBox;
  Q:ClearAllChildren();
  ju[F.pickB](cu and "CHANGE" or "CHOOSE PET", cu and "gray" or "blue");
    if not(cu) then
    return hm(Q, Tm("Choose the shrine pet you want to give"), h(14, 19), K(1, - 20, 0, 20), 16);
  end;
  local U, H, B = Om(cu.id, cu.sc, cu.muts);
  Cm(cu.id, 42, Q, K(0, 32, 0.5, 0));
  local P = D[74];
  hm(Q, "<b>" .. P(cu.id) .. "</b>  " .. Wm(t(cu.id, cu.sc, cu.muts)) ..("  x%.2f"):format(cu.sc), h(62, 9), K(1, - 66, 0, 20), 17);
  hm(Q, Tm("Est. ") .. am("FFD65A", D[74](U)) .. " " .. Wm(B) ..(" x%.2f "):format(H) .. am("AEB8CC", Gm(U, H, cu.muts)), h(62, 30), K(1, - 66, 0, 17), 14);
end;
  local function t(Q, U) local H = F.INVT:Clone();
  local B = H.BaseTemplate.Mutations;
  H.Name, H.LayoutOrder, H.Visible, H.AutoButtonColor, H.BackgroundColor3, H.BackgroundTransparency, H.UIStroke.Thickness = "Pet", U, true, false, C, 0.5, 0;
  H.BaseTemplate.Amount.Visible, B.Visible, H.FavIcon.Visible, H.Icon.Image, H.Icon.ImageColor3 = false, false, false, x(Q.id), Q.why and l(110, 110, 110) or i;
  wm(H.ToolName, Q.id);
  wm(H.Shadow, Q.id);
  U = nil;
  U, H.ToolName.Text, H.Shadow.Visible, H.Weight.Visible, H.Weight.Text, H.Weight.Size = D[74], D[74](Q.id), true, true,("x%.2f"):format(Q.sc), w(0.44, 0.17);
  ym(H, pm(Q.v), w(0.05, 0.03), w(0.5, 0.16)).ZIndex = 24;
    if #Q.muts > 0 then
    B.Visible, B.Position, B.Size, B.ZIndex, B.Template.Visible = true, w(0.05, 0.19), w(0.9, 0.15), 24, false;
      for P, P in ipairs(B:GetChildren()) do
        if P:IsA("UIListLayout") then
        P.SortOrder, P.Padding = j.SortOrder.LayoutOrder, UDim.new(0, 3);
      end;
    end;
    vm(B, Q.muts, 22);
  end;
    if Q.why then
    U = hm(H, am("FF6868", Q.why), w(0, 0.42), w(1, 0.17), 14, Y);
    H.BackgroundTransparency = 0.75;
    U.TextScaled = true;
    U.ZIndex = 25;
    U.BackgroundTransparency = 0.35;
    U.BackgroundColor3 = C;
  end;
    if cu then
      if cu.uid == Q.uid then
      H.UIStroke.Color, H.UIStroke.Thickness = N, 3;
    end;
  end;
  H.Parent = F.pgrid;
    if not(Q.why) then
      Ym(H, H:FindFirstChild("ButtonUIScale") or W("UIScale", { Parent = H }), function() cu = Q;
      ut();
      F.picker.Visible = false;
      E();
      Pu();
      Fu();
      bu();
      Zu(D[74](Q.id) .. " selected, press LIST ME");
    end);
  end;
end;
  local function C() local Q = D[9];
  local U, U, H = Q("RF/ShrineFusion/AskState");
    if U then
      if type(H) == "table" then
        if not(type(H.Status) == "table") then
        return;
      end;
      else
      return;
    end;
    else
    return;
  end;
  U = bm();
  zu.status = H.Status;
    if bm() == U then
    return;
  end;
  pcall(Mm);
  Bu = true;
  Q = false;
    for U, H in next, gu.L, nil do
      if Fm(H.tier) then
      task.spawn(Lm, "unlist", { id = H.id });
      jt(U);
      Q = true;
      else
    end;
  end;
    if cu then
      if Fm(_[cu.id].t.id) then
      cu = nil;
    end;
  end;
  ut();
    if Q then
    Zu("You finished this shrine, your offer was removed");
  end;
  task.spawn(Lm, "st");
  Pu();
end;
  local function Q() task.spawn(C);
  local U, H = ipairs, F.pgrid;
    for B, B in U(H:GetChildren()) do
      if B.Name == "Pet" then
      B:Destroy();
    end;
  end;
  U = pu;
    for H, B in ipairs(U) do
    t(B, H);
  end;
  F.picker.EmptyState.Visible, F.picker.Visible, F.psc.Scale = #pu == 0, true, 0.6;
  fm(F.psc, { Scale = 1 }, 0.3, q);
end;
  um = function(t) tu = t;
  local U, H = ipairs, F.tabs;
    for B, _ in U(H) do
    _.BackgroundColor3 = B == t and i or l(104, 111, 122);
    F.pages[B].Visible = B == t;
  end;
  nm(F.pages[t]:FindFirstChildOfClass("UIScale") or W("UIScale", { Parent = F.pages[t] }));
end;
  local function t() if F.grid then
  F.grid.CanvasPosition = Vector2.zero;
end;
F.frz = nil;
end;
  local function U(H) t();
  Cu, Yu = H, nil;
  local B = H and R[H];
    if B then
    local _, P = ipairs, B.pets;
      for Du, mu in _(P) do
        if cu and cu.id == mu then
        Yu = B.pets[3 - Du];
        elseif not(cu) then
          if zu.have[mu] then
          Yu = B.pets[3 - Du];
        end;
      end;
    end;
  end;
  ru();
  B = F;
    for _, P in next, B.FI, nil do
    local B, Du, mu = _ ==(H or "All"), P.sc, { };
    mu.Scale = B and 1.12 or 0.92;
    fm(Du, mu, 0.2);
    P.b.SectionTitle.TextColor3 = B and N or i;
  end;
  Pu();
end;
  ru = function() local N = Cu and R[Cu];
  F.q.Parent.Parent.Visible, F.wantBox.Visible = not N, N ~= nil;
  ju[F.WB[0]]("BOTH", Yu == nil and "blue" or "gray");
    for H = 1, 2, 1 do
    local B, _ = ju[F.WB[H]];
      if N then
      local P = D[74];
      _ = P(N.pets[H]):upper();
      else
      _ = N;
    end;
    local P, Du = _ or "";
      if N then
      _ = Yu;
      Du = _ == N.pets[H];
      else
      Du = N;
    end;
    B(P, Du and "blue" or "gray");
    F.WI[H].Image = N and x(N.pets[H]) or "";
  end;
end;
  mm = function(N) if N == Eu then
  return;
end;
Eu = N;
  if N then
    task.spawn(function() pcall(Mm);
    Bu = true;
  end);
  gu.kick = 0;
  E();
  U(Cu);
  Fu();
  bu();
  um(tu);
  F.gui.Enabled, F.wsc.Scale = true, ku * 0.6;
  fm(F.wsc, { Scale = ku }, 0.32, q);
  else
  local H, B = F.wsc, { };
  B.Scale = ku * 0.6;
    fm(H, B, 0.18, j.EasingStyle.Quad, j.EasingDirection.In).Completed:Once(function() if not(Eu) then
    F.gui.Enabled = false;
  end;
end);
end;
  if ou then
    task.spawn(pcall, function() if N then
    ou:select();
    else
    ou:deselect();
  end;
end);
end;
end;
  local function N() local H = D[1];
  local B, _ = H.PlayerGui, z("SoundService");
  local P, Du, mu = B.PetFuse.FuseMain, Jm(B, "HUD", "GameHUD", "BottomLeft", "Money", "Value"), Jm(B, "Index", "Frame", "TabButtons", "World");
  lu, hu, wu = P, Du, mu;
  local zu, Xu, Su, Tu, Wu = F, lu.FuseInputs.Input1, lu.Fuse, lu.Info1, Jm(X, "Controllers", "GUI", "BackpackController", "Main", "InventoryTemplate");
  Gu, Vu, Ku = Xu, Su, Tu;
  zu.INVT = Wu;
    pcall(function() local lu, Gu = next, D[34];
    local Vu, Ku = Gu.Mut.All();
      for Gu, hu in lu, Vu, Ku do
      Z[Gu] = hu.IconAssetId and "rbxassetid://" .. tostring(hu.IconAssetId);
    end;
  end);
  Z.Boss, Z.Scrambled, Z.Enchanted, Z.Nitro, Z.Spectral = s.fractured, s.scramble, s.essence, s.nitro, s.spectral;
  task.spawn(C);
  P = F;
  P.snd = W("Sound", { SoundId = "rbxassetid://100671636189844", Volume = 3.4, Parent = _ });
    pcall(function() F.snd.SoundGroup = _:FindFirstChild("Gameplay");
  end);
  local _ = z("CoreGui");
    pcall(function() local Z = gethui();
      if typeof(Z) == "Instance" then
      _ = Z;
    end;
  end);
  P, Xu = W("ScreenGui", { ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 40, ZIndexBehavior = j.ZIndexBehavior.Sibling, Enabled = false, Parent = _ }), xm(yu, iu, 66, 6, 2.2);
  Wu = nil;
  Wu, P.Name = F, "ShrineFinder";
  Wu.gui = P;
  Xu.Parent = P;
  Du = Xu.Close;
  Rm(Xu, "Fusion Finder", 2.8, 4.6);
  Vm(Du.UIStroke, 2.6);
  Vm(Du.TextLabel.UIStroke, 2.6);
  Du.Size, Du.AnchorPoint, Du.Position = h(50, 50), y(0.5, 0.5), K(1, - 36, 0, 10);
  Tu = F;
  Tu.wsc = W("UIScale", { Parent = Xu });
    local function _() local Z, lu = workspace.CurrentCamera.ViewportSize, game:GetService("UserInputService");
    ku = lu.TouchEnabled and not lu.KeyboardEnabled and math.min(0.66 * Z.Y / iu, 0.97 * Z.X / yu) or math.min(0.575 * Z.Y / iu, 0.95 * Z.X /(yu + 300));
    F.wsc.Scale = ku;
  end;
  _();
  Su = F;
  Su.cv = d(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), _);
    do
    local Z, lu = om(Xu, h(600, 40), K(0.5, 0, 1, 16));
    lu.AnchorPoint = y(0.5, 0);
    lu.Visible = false;
    lu.ZIndex = 20;
    Z.BackgroundTransparency = 0.2;
    local Gu, Vu = hm(Z, "", K(), w(1, 1), 18, Y), 0;
      function Zu(Z) Vu += 1;
      local Ku = Vu;
      Z = zm(Z);
      Gu.Text, lu.Visible, lu.Position = Z, true, K(0.5, 0, 1, 4);
      fm(lu, { Position = K(0.5, 0, 1, 16) }, 0.3, q);
        task.delay(2.4, function() if Ku == Vu then
        lu.Visible = false;
      end;
    end);
  end;
end;
mu = yu - 32;
Tu, H, Wu = _u("Frame", { p = h(16, 52), s = h(mu, iu - 66), bt = 1 }, Xu), mu - 276, F;
Wu.off = _u("Frame", { s = w(1, 1), bt = 0.12, bc = l(24, 24, 34), z = 40, v = false }, Tu);
_u("UICorner", { CornerRadius = UDim.new(0, 10) }, F.off);
zu = F;
zu.offT = hm(zu.off, "", w(0.06, 0.3), w(0.88, 0.4), 24, Y);
F.offT.TextWrapped, F.offT.ZIndex = true, 41;
zu, _ = _u("Frame", { a = y(1, 0), p = h(- 14, 40), s = h(168, 150), bt = 1 }, Xu), _u("Frame", { p = K(1, 26, 0, 24), s = K(0, 96, 1, - 24), bt = 1 }, Xu);
L(zu, false, 10);
L(_, false, 6);
Wu, mu, Su, P = F, F, F, F;
F.pages = { };
Wu.tabs = { };
mu.FI = { };
Su.WB = { };
P.WI = { };
Wu, Su = ipairs, { "Find", "Chats" };
  for q, Z in Wu(Su) do
  F.pages[q] = _u("Frame", { a = y(0.5, 0.5), p = w(0.5, 0.5), s = w(1, 1), bt = 1, v = q == 1 }, Tu);
  P, mu = qm(zu, K(1, 0, 0, 64), nil, nil, q), wu:Clone();
  mu.TextLabel.Text = Z;
    if q == 2 then
    mu.Icon.Image, mu.Icon.Size = u[2]("chat"), w(0.3, 0.9);
  end;
  Z = tm(mu, P);
  Km(mu);
  Vm(mu.UIStroke, 3);
  Vm(mu.StrokeHolder.UIStrokeClr, 2.4);
  Vm(mu.TextLabel.UIStroke, 2.6);
    Ym(mu, Z, function() um(q);
  end);
  F.tabs[q] = mu;
end;
mu = F;
mu.dot = _u("Frame", { a = y(0.5, 0.5), p = K(1, - 19, 0, 17), s = h(28, 28), bc = l(255, 20, 20), z = 10, v = false }, F.tabs[2]);
Am(F.dot, 1);
W("UIStroke", { Thickness = 2.4, Parent = F.dot });
zu = F;
zu.dotT = hm(zu.dot, "", w(0.5, 0.5), K(1, - 6, 1, - 6), 18, Y);
F.dotT.AnchorPoint, F.dotT.TextScaled, F.dotT.ZIndex = y(0.5, 0.5), true, 11;
Wu, Tu = Jm(B, "RobuxShop", "Frame", "ButtonsHolder", "Featured"), { { id = "All" }, table.unpack(A) };
  for q, A in ipairs(Tu) do
  zu, P = qm(_, K(1, 0, 0, math.min(86, math.floor((iu - 60) / #Tu))), nil, nil, q), Wu:Clone();
  P.SectionTitle.Text, P.SectionTitle.TextColor3, P.Icon.Image = A.id, i, A.out and x(A.out) or wu.Icon.Image;
  Sm(P, "NavigationTouchTarget");
  q = tm(P, zu);
  P.Size = h(72, 72);
  Vm(P.SectionTitle.UIStroke, 2.2);
    Ym(P, q, function() U(A.out and A.id);
  end);
  local U, Z, lu = F.FI, A.id, { b = P, sc = q };
  lu.ok, U[Z] = _u("ImageLabel", { a = y(1, 1), p = K(1, 0, 1, - 18), s = h(34, 34), bt = 1, i = s.check, st = o, v = false, z = 10 }, P), lu;
end;
mu = F.pages[1];
Wu = _u("Frame", { s = K(1, 0, 0, 34), bt = 1 }, mu);
L(Wu, true, 8);
local q, s;
  q = Em(Wu, "CAN FUSE", "gray", h(130, 34), function() vu = not vu;
  ju[q](nil, vu and "green" or "gray");
  Pu();
end, nil, nil, 1);
  s = Em(Wu, "NEWEST", "blue", h(130, 34), function() Nu = Nu % 3 + 1;
  ju[s](({ "NEWEST", "MOST $/S", "BIGGEST" })[Nu]);
  t();
  Pu();
end, nil, nil, 2);
zu = om(Wu, h(H, 34), nil, 3);
zu.BackgroundTransparency = 0.3;
P = F;
P.q = Hm(zu, "Search pet...", h(10, 0), K(1, - 20, 1, 0), i, l(160, 160, 175));
  d(F.q:GetPropertyChangedSignal("Text"), function() qu = F.q.Text:lower();
  t();
  Pu();
end);
_ = F;
_.wantBox = _u("Frame", { s = h(H, 34), bt = 1, o = 4, v = false }, Wu);
L(F.wantBox, true, 8);
  F.WB[0] = Em(F.wantBox, "BOTH", "gray", h(80, 34), function() Yu = nil;
  t();
  ru();
  Pu();
end, nil, nil, 0);
  for i = 1, 2, 1 do
    P, Wu = Em(F.wantBox, "", "gray", K(0,(H - 96) / 2, 0, 34), function() Yu = R[Cu].pets[i];
    t();
    ru();
    Pu();
  end, nil, nil, i);
  _ = Wu.Price;
  F.WB[i], _.AnchorPoint, _.Position, _.Size = P, y(0.5, 0.5), K(0.5, 18, 0.5, 0), K(1, - 60, _.Size.Y.Scale, _.Size.Y.Offset);
  F.WI[i] = _u("ImageLabel", { a = y(0, 0.5), p = K(0, 6, 0.5, 0), s = h(40, 40), bt = 1, st = o, z = 8 }, Wu);
end;
P = F;
P.grid = Qm(mu, h(0, 42), K(1, 0, 1, - 108));
W("UIGridLayout", { CellSize = K(0.5, - 5, 0, 86), CellPadding = h(8, 8), SortOrder = j.SortOrder.LayoutOrder, Parent = F.grid });
dm(F.grid, 2, 8, 2, 4);
  d(F.grid:GetPropertyChangedSignal("CanvasPosition"), function() if F.grid.CanvasPosition.Y <= 8 then
    if F.pill.Visible then
    Pu();
  end;
end;
end);
H = F;
  H.pill = Em(mu, "NEW OFFERS", "blue", h(200, 30), function() F.grid.CanvasPosition = Vector2.zero;
  Pu();
end, K(0.5, 0, 0, 46), y(0.5, 0));
F.pill.Visible, F.pill.ZIndex = false, 40;
zu, H = om(mu, K(1, 0, 0, 58), K(0, 0, 1, - 58)), F;
H.offBox = _u("Frame", { s = K(1, - 270, 1, 0), bt = 1 }, zu);
H = F;
  H.pickB = Em(zu, "CHOOSE PET", "blue", h(130, 40), function() Q();
end, K(1, - 146, 0.5, 0), y(1, 0.5));
_ = F;
  _.listB = Em(zu, "LIST ME", nil, h(126, 40), function() if not(cu) then
  return Q();
end;
task.spawn(k, not nu, true);
end, K(1, - 10, 0.5, 0), y(1, 0.5));
local j = B.PetFuse.FusePetInventory:Clone();
j.Visible, j.ZIndex, j.AnchorPoint, j.Position, j.Size = false, 50, y(0.5, 0.5), w(0.5, 0.5), h(yu, iu);
Sm(j, "IncludeEquipped");
Sm(j, "UIAspectRatioConstraint");
j.Header.Title.Text, j.Header.Title2Stroke.Text, j.Title.Text, j.EmptyState.Text = "Choose Pet", "Choose Pet", "Select the pet you will give!", "No shrine pet in your bag yet.";
H = nil;
H, j.Parent = F, Xu;
H.picker = j;
  pcall(function() j.Title.UITextSizeConstraint.MaxTextSize = 26;
end);
P, B, H, Wu = F, F, W("UIScale", { Parent = j }), j.ScrollingFrame;
P.psc = H;
B.pgrid = Wu;
F.pgrid.UIGridLayout.CellSize, F.pgrid.UIGridLayout.CellPadding = h(156, 156), h(14, 14);
  cm(j.Close, function() j.Visible = false;
end);
H, zu = F.pages[2], F;
zu.side = Qm(H, K(), K(0, 240, 1, 0));
P = F;
  P.rqPill = Em(H, "NEW REQUESTS", "blue", h(210, 30), function() F.side.CanvasPosition = Vector2.zero;
  F.rqS = nil;
  Fu();
end, K(0, 120, 0, 6), y(0.5, 0));
F.rqPill.Visible, F.rqPill.ZIndex = false, 40;
  d(F.side:GetPropertyChangedSignal("CanvasPosition"), function() if F.side.CanvasPosition.Y <= 8 then
    if F.rqPill.Visible then
    Fu();
  end;
end;
end);
L(F.side, false, 6);
dm(F.side, 2, 10, 2, 4);
Tu, P, zu = om(H, K(1, - 250, 1, 0), h(250, 0)), F, F;
Xu, Su = _u("Frame", { s = K(1, 0, 0, 58), bt = 1 }, Tu), _u("Frame", { p = h(0, 58), s = K(1, 0, 1, - 58), bt = 1 }, Tu);
P.thHead = Xu;
zu.thBody = Su;
zu = F;
zu.msgs = Qm(zu.thBody, K(), K(1, 0, 1, - 58));
L(F.msgs, false, 0);
dm(F.msgs, 12, 14, 12, 8);
mu = _u("Frame", { p = K(0, 10, 1, - 48), s = K(1, - 20, 0, 40), bt = 1 }, F.thBody);
  Em(mu, "SERVER", "blue", h(92, 40), function() v("server", m.JobId, #g:GetPlayers(), g.MaxPlayers);
end, K());
  Em(mu, "NAME", "gray", h(76, 40), function() local L = D[1];
  v("name", L.Name);
end, h(98, 0));
Xu = _u("Frame", { p = h(182, 0), s = K(1, - 270, 1, 0), bc = l(24, 24, 32), bs = 0 }, mu);
W("UICorner", { CornerRadius = UDim.new(0, 10), Parent = Xu });
W("UIStroke", { Color = l(82, 82, 107), Thickness = 1.5, Parent = Xu });
B = F;
B.tb = Hm(Xu, "Message...", h(12, 0), K(1, - 24, 1, 0), l(240, 240, 248), l(120, 124, 150));
  Em(mu, "SEND", nil, h(80, 40), function() a(F.tb.Text);
end, w(1, 0), y(1, 0));
Wu = F;
Wu.emptyC = hm(Tu, Tm("Accept a request, or send one from Find"), K(0, 10, 0.5, - 11), K(1, - 20, 0, 22), 16, Y);
  d(F.tb.FocusLost, function(L) if L then
  a(F.tb.Text);
end;
end);
  cm(Du, function() mm(false);
end);
    task.spawn(function() pcall(function() local L = require(X.Packages.TopBarPlus);
      for j, j in pairs(L.getIcons()) do
        if j.name == "ChilliShrineFusion" then
        j:destroy();
      end;
    end;
    local j = next(L.getIcons()) ~= nil;
    ou = L.new():setName("ChilliShrineFusion"):setImage(x("Xenorath")):setImageScale(0.85):setCaption("Fusion Finder"):setOrder(102);
      if not(j) then
      ou:align("Right");
    end;
      ou:bindEvent("selected", function() f.ShrineFinderWant = true;
    end);
      ou:bindEvent("deselected", function() f.ShrineFinderWant = false;
    end);
  end);
    if not(ou) then
    f.ShrineFinderWant = true;
  end;
end);
end;
  local L = d(e, function() local j = os.clock();
    if Uu ~= 1 then
      if Uu ~= 0 then
      return;
      elseif j < Hu then
      return;
    end;
    Hu = j + 2;
    local g = D[1];
      if not(Jm(g, "PlayerGui", "PetFuse", "FuseMain")) then
      return;
    end;
      if pcall(N) then
      Uu = 1;
      else
      pcall(game.Destroy, F.gui);
      pcall(game.Destroy, F.snd);
        if F.cv then
        F.cv:Disconnect();
      end;
      F = { };
      Au += 1;
      Uu = Au >= 3 and - 1 or 0;
    end;
    return;
  end;
    if Ru then
      if Eu then
        if j >= Mu then
        local g;
        g, Ru = j + 0.25, false;
        Mu = g;
        Zm(F.grid.CanvasPosition.Y > 8);
      end;
    end;
  end;
    if Eu and j >= xu then
    xu = j + 20;
      for g, X in next, r, nil do
      g.Text = lm(X.at);
    end;
  end;
    if Ou then
    j = Ou;
    Ou = nil;
      if fu[j] then
      local g = Ju;
      Dm(g[fu[j]], true);
    end;
  end;
  j = f.ShrineFinderWant;
    if j ~= nil then
    f.ShrineFinderWant = nil;
    mm(j);
  end;
    if Bu then
    Bu = false;
      if cu then
      j = pu;
        for g, g in ipairs(j) do
          if g.uid == cu.uid then
          cu = g;
        end;
      end;
    end;
    E();
    Pu();
    Fu();
    bu();
  end;
end);
  task.spawn(function() local j, g, X = 0, 0, 0;
    while true do
    local a = Qu;
      if not a then
      break;
    end;
    task.wait(0.25);
    local W, l = os.clock(), next(fu) ~= nil or next(au) ~= nil;
    l = next(gu.L) ~= nil or l;
    a = gu.closed or(gu.fail or 0) >= 2;
      if F.off then
        if F.off.Visible ~=(a and true or false) then
        F.off.Visible = a and true or false;
      end;
    end;
      if a then
        if F.offT then
        local K, h, w = "Fusion Finder is closed for now. It will be back soon.", D[20];
          if h then
          local y = D[20];
          w = y.tr;
          else
          w = h;
        end;
        h = nil;
          if w then
          local y = D[20];
          h = y.tr(K);
          else
          h = w;
        end;
        K = h or K;
          if F.offT.Text ~= K then
          F.offT.Text = K;
        end;
      end;
    end;
      if Eu or next(gu.L) then
        if W >=(gu.stAt or 0) then
        gu.stAt = W + 20;
        task.spawn(C);
      end;
    end;
      if Eu then
        if not(gu.s) then
        V();
      end;
    end;
      if Eu then
        if W >= j then
        a = W + 1;
        gt();
        j = a;
        else
      end;
      else
    end;
    a = gu.s and(Eu or l);
    local j = a and(W >= g or gu.kick == 0);
      if j then
      local V, K = Eu;
        if V then
        a = tu == 2 and su and 1 or l and 1.5;
        K = a or 5;
        else
        K = V;
      end;
      g = W +(K or 3);
      gu.kick = 1;
      b();
      else
    end;
      if next(fu) then
        if W >= X then
        a, j = W + 3, D[67];
        local g = j();
          if g and type(g.ShrineFusion) == "table" then
          local j = fu;
            for W in next, j, nil do
              if type(g.ShrineFusion[W]) == "table" then
              Ou = W;
            end;
          end;
        end;
        X = a;
        else
      end;
      else
    end;
  end;
end);
  local function j() Qu = false;
  L:Disconnect();
    if F.cv then
    F.cv:Disconnect();
  end;
  pcall(game.Destroy, F.gui);
  pcall(game.Destroy, F.snd);
    if ou then
    local L = ou;
      task.spawn(pcall, function() L:destroy();
    end);
  end;
    if f.ShrineFinder == j then
    f.ShrineFinder = nil;
  end;
end;
f.ShrineFinder = j;
  table.insert(D[20].cleanup, function() if f.ShrineFinder == j then
  j();
end;
end);
end);
    S("57_fake#1", function() local function L(j, g) local X, a = j and j.Parent and j.Text ~= g;
      if X then
      local W, l = j.Text, D[20];
      local j, V = l.tr;
        if j then
        l = D[20];
        V = l.tr(g);
        else
        V = j;
      end;
      a = W ~=(V or g);
      else
      a = X;
    end;
    return a;
  end;
  local j, g = setmetatable, { __mode = "k" };
  local X = j({ }, g);
    local function j(g, a) if L(g, a) then
    local W = X[g];
      if W then
        if W >= 5 then
        return;
      end;
    end;
    else
    return;
  end;
  X[g] =(X[g] or 0) + 1;
  local X, W = pcall(getconnections, g:GetPropertyChangedSignal("Text"));
    if X then
      for X, X in ipairs(W) do
      pcall(X.Disable, X);
    end;
  end;
  g.Text = a;
end;
    task.spawn(function() while true do
    local g = D[56];
      if not g then
      break;
    end;
    g = D[20];
      if not(g.fake) then
        if L(M.tl, M.t0) then
        local X = D[20];
        X.fake = true;
        else
        local X = D[20];
          if L(X.fbL, "Finder") then
          local L = D[20];
          L.fake = true;
          else
          local L = D[20];
            if L.fakeG then
            local L = D[20];
              if L.fakeG() then
              local L = D[20];
              L.fake = true;
            end;
          end;
        end;
      end;
    end;
    g = D[20];
      if g.fake then
      local L = D[20];
      j(L.fbL, "Finder");
    end;
    task.wait(1);
  end;
end);
end);
  S("58_promo#1", function() local L, j, g, X, a = "https://chillihub.pro/hubpromo.js", "https://chillihub.pro/api/hubpromo/ev", "chilli", "ChilliLibrary", "ChilliLibrary/SAE_Promo.json";
  local W = z("TweenService");
  local l = request or http_request or syn and syn.request or http and http.request;
  local V = Color3.fromRGB;
  local K = UDim2.new;
  local h = UDim.new;
  local w = Vector2.new;
  local y, i = Font.new("rbxasset://fonts/families/LuckiestGuy.json"), "rbxasset://fonts/families/BuilderSans.json";
  local k = Font.new(i, Enum.FontWeight.Heavy);
  local C = Font.new(i, Enum.FontWeight.Bold);
  local v = Font.new(i, Enum.FontWeight.Medium);
  local i = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold);
    local function N(q) return "$" ..("%.2f"):format(q):gsub("%.?0+$", "");
  end;
    local function q(t, Y) local s, E, o = tostring(t or ""):match("^#?(%x%x)(%x%x)(%x%x)$");
    return s and V(tonumber(s, 16), tonumber(E, 16), tonumber(o, 16)) or Y;
  end;
    local function t(Y, s, E) local o = Instance.new(Y);
      for Y, Q in next, s, nil do
      o[Y] = Q;
    end;
    o.Parent = E;
    return o;
  end;
    local function Y(s, E) t("UIStroke", { Color = V(22, 9, 6), Thickness = E or 1.5 }, s);
    return s;
  end;
    local function s(E, o) t("UICorner", { CornerRadius = h(0, o) }, E);
  end;
    local function E(o, Q, U, A) return t("UIStroke", { Color = Q, Thickness = U, Transparency = A or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o);
  end;
    local function o(Q, U, A, H, x) local R = W:Create(Q, TweenInfo.new(U, H or Enum.EasingStyle.Quint, x or Enum.EasingDirection.Out), A);
    R:Play();
    return R;
  end;
    local function Q(U, A, H, x, R, B) local _ = W:Create(U, TweenInfo.new(A, R or Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, - 1, x ~= false, B or 0), H);
    _:Play();
    return _;
  end;
    local function U(A, H) H.BackgroundTransparency, H.TextColor3 = 1, H.TextColor3 or V(255, 255, 255);
    H.RichText = true;
    return t("TextLabel", H, A);
  end;
      local function A() local H, x = pcall(function() local R = I[118](readfile(a));
      return T:JSONDecode(I:Vy(R));
    end);
    return H and type(x) == "table" and x or { };
  end;
  local H = pcall(isfile, "ChilliFinder_vault.dat") and isfile("ChilliFinder_vault.dat");
    local function x(R, B) if l then
    local _, Z, P = task.spawn, pcall, { Url = j, Method = "POST", Headers = {["Content-Type"] = "application/json" } };
    P.Body = T:JSONEncode({ id = R.id, b = g, e = B, a = H and "back" or "new" });
    _(Z, l, P);
  end;
end;
  local function j(l) local R, B = os.time(), A();
    if l.on ~= true then
    return false;
    elseif type(l.brands) == "table" then
      if l.brands[g] == false then
      return false;
    end;
  end;
    if(tonumber(l.start) or 0) > R * 1000 then
    return false;
    else
    local g = tonumber(l["end"]);
      if g then
        if g > 0 then
          if l["end"] < R * 1000 then
          return false;
        end;
      end;
    end;
  end;
    if B.id ~= l.id then
    return true;
  end;
  local g = tonumber(l.max);
    if g then
      if g > 0 then
        if(B.n or 0) >= l.max then
        return false;
      end;
    end;
  end;
    if l.mode == "once" then
    return false;
  end;
    if l.mode == "daily" then
    return os.date("%Y-%m-%d", B.last or 0) ~= os.date("%Y-%m-%d", R);
  end;
    if l.mode == "hours" then
    return R -(B.last or 0) >=(tonumber(l.hours) or 6) * 3600;
  end;
  return true;
end;
  local function g(l) if type(l.image) ~= "string" then
  return u[2]("hero");
  elseif not(l.image:match("^https://")) then
  return u[2]("hero");
end;
  local R, B = pcall(function() local _ = X .. "/Assets/promo_" .. l.image:gsub("[^%w]", ""):sub(- 40) ..(l.image:match("%.png") and ".png" or ".jpg");
    if not(isfile(_)) then
    writefile(_, m:HttpGet(l.image));
  end;
  return getcustomasset(_);
end);
local X = R and B or u[2]("hero");
return X;
end;
  local function X(l) local R = H and type(l.back) == "table" and l.back or type(l.content) == "table" and l.content or { };
  local H = q(R.accent, V(255, 106, 61));
  local B = H:Lerp(V(255, 220, 120), 0.55);
  local _, Z, P, F, b = type(R.plans) == "table" and R.plans or { }, math.max(0, tonumber(l.duration) or 15), false, false;
  local r = Z;
  local ju = gethui and gethui() or z("CoreGui");
  local Du = t("ScreenGui", { Name = T:GenerateGUID(false):sub(1, 8), IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 900000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Enabled = false }, ju);
  local mu = t("Frame", { Size = K(1, 0, 1, 0), BackgroundColor3 = V(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0 }, Du);
  ju = math.clamp(tonumber(R.dayOff) or 0, 0, 90);
  local zu, gu, Xu, Ju = ju > 0 and 117 or 106,(R.strip or "") ~= "" and 40 or 14,(R.sub or "") ~= "" and 214 or 184, 600;
  local Su = Xu +(#_ > 0 and gu + zu or 0) + 104;
  local au = t("Frame", { AnchorPoint = w(0.5, 0.5), Position = K(0.5, 0, 0.5, 30), Size = K(0, Ju, 0, Su), BackgroundTransparency = 1 }, Du);
  local Tu = t("UIScale", { }, au);
    local function fu() local pu = workspace.CurrentCamera.ViewportSize;
    return math.min(1,(pu.X - 24) / Ju,(pu.Y - 24) / Su);
  end;
  local Ju = t("ImageLabel", { AnchorPoint = w(0.5, 0.5), Position = K(0.5, 0, 0.5, 0), Size = K(1, 260, 1, 260), BackgroundTransparency = 1, Image = u[2]("glow"), ImageColor3 = H, ImageTransparency = 1 }, au);
  local pu = t("CanvasGroup", { Size = K(1, 0, 1, 0), BackgroundColor3 = V(14, 10, 11), GroupTransparency = 1 }, au);
  s(pu, 18);
  local Wu = E(pu, V(255, 255, 255), 1.6);
  local lu, Gu = t("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, H), ColorSequenceKeypoint.new(0.5, V(255, 230, 160)), ColorSequenceKeypoint.new(1, H) }), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.75), NumberSequenceKeypoint.new(1, 0.1) }) }, Wu), t("ImageLabel", { Size = K(1, 0, 0, Xu), BackgroundTransparency = 1, Image = g(l), ScaleType = Enum.ScaleType.Crop }, pu);
  s(Gu, 18);
  Wu = K(0.768, 0, 0.512, 0);
  local g, Vu, Ku, hu, wu, yu = t("ImageLabel", { AnchorPoint = w(0.5, 0.5), Position = Wu, Size = K(0, 330, 0, 330), BackgroundTransparency = 1, Image = u[2]("sweep"), ImageColor3 = B, ImageTransparency = 0.45 }, Gu), { }, { }, type(R.pets) == "table" and #R.pets > 0 and R.pets or { "Obsidian Rex", "Royal Skywhale", "World Burner" }, next, D[34];
  local iu, ku = yu.Assets;
    if iu then
    yu = D[34];
    ku = yu.Assets.Directory;
    else
    ku = iu;
  end;
    for Cu, vu in wu, ku or { }, nil do
    iu = type(vu) == "table" and table.find(hu, vu.DisplayName);
      if iu then
        if vu.Icon then
        Ku[#Ku + 1] = { i = iu, img = type(vu.Icon) == "number" and "rbxassetid://" .. vu.Icon or vu.Icon, col = n(Cu) };
      end;
    end;
  end;
    table.sort(Ku, function(n, Cu) return n.i < Cu.i;
  end);
  hu, iu = { { 0, - 6, 140 }, { - 104, 30, 92 }, { 104, 28, 92 } }, ipairs;
    for n, Cu in iu(Ku) do
      if n > 3 then
      break;
    end;
    yu = hu[n];
    wu = Wu + K(0, yu[1], 0, yu[2]);
    local vu, Nu = t("ImageLabel", { AnchorPoint = w(0.5, 0.5), Position = wu, Size = K(0, yu[3] * 1.9, 0, yu[3] * 1.9), BackgroundTransparency = 1, Image = u[2]("glow"), ImageColor3 = Cu.col or H, ImageTransparency = 0.45, ZIndex = 2 }, Gu), t("Frame", { AnchorPoint = w(0.5, 0.5), Position = wu, Size = K(0, yu[3], 0, yu[3]), BackgroundTransparency = 1, ZIndex = 3 }, Gu);
    Vu[n] = { t("ImageLabel", { AnchorPoint = w(0.5, 0.5), Position = K(0.5, 0, 0.5, 0), Size = K(0, 0, 0, 0), BackgroundTransparency = 1, Image = Cu.img, ZIndex = 3 }, Nu), vu, 1.9 + n * 0.35 };
  end;
  t("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 0.25) }) }, Gu);
  Ku = t("Frame", { Position = K(0, 22, 0, 16), Size = K(0, 380, 0, 42), BackgroundTransparency = 1, ZIndex = 4 }, Gu);
  t("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = h(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Ku);
  t("ImageLabel", { Size = K(0, 38, 0, 38), BackgroundTransparency = 1, Image = u[2]("logo"), ZIndex = 4 }, Ku);
  ku, yu = ColorSequenceKeypoint.new, U(Ku, { LayoutOrder = 1, Size = K(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = tostring(R.kicker or ""), FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Italic), TextSize = 28, ZIndex = 4 });
  t("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ku(0, V(255, 236, 140)), ku(0.486, V(255, 214, 90)), ku(0.519, V(255, 170, 40)), ku(1, V(255, 190, 60)) }) }, yu);
  t("UIGradient", { Rotation = 90, Color = ColorSequence.new(V(40, 14, 4), V(20, 6, 2)) }, t("UIStroke", { Thickness = 2, Color = V(255, 255, 255), LineJoinMode = Enum.LineJoinMode.Round }, yu));
  hu = U(Gu, { Position = K(0, 26, 0, 68), Size = K(0, 320, 0, 70), Text = tostring(R.title or ""), FontFace = y, TextSize = 26, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, ZIndex = 4, LineHeight = 1.05 });
  iu = t("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, V(255, 255, 255)), ColorSequenceKeypoint.new(0.45, V(255, 255, 255)), ColorSequenceKeypoint.new(0.5, B), ColorSequenceKeypoint.new(0.55, V(255, 255, 255)), ColorSequenceKeypoint.new(1, V(255, 255, 255)) }), Rotation = 20 }, hu);
  U(Gu, { Position = K(0, 26, 0, 156), Size = K(0, 340, 0, 46), Text = tostring(R.sub or ""), FontFace = v, TextSize = 18, TextColor3 = V(240, 230, 224), TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, ZIndex = 4 });
  local u = t("TextButton", { AnchorPoint = w(1, 0), Position = K(1, - 14, 0, 14), Size = K(0, 32, 0, 32), BackgroundColor3 = V(0, 0, 0), BackgroundTransparency = 0.45, Text = "", AutoButtonColor = false, ZIndex = 6 }, pu);
  s(u, 16);
  local n, Cu = E(u, V(255, 255, 255), 1, 0.7), { 45, - 45 };
    for vu, vu in ipairs(Cu) do
    t("Frame", { AnchorPoint = w(0.5, 0.5), Position = K(0.5, 0, 0.5, 0), Size = K(0, 14, 0, 2), Rotation = vu, BackgroundColor3 = V(255, 255, 255), BorderSizePixel = 0, ZIndex = 7 }, u);
  end;
    local function vu() o(u, 0.15, { BackgroundTransparency = 0.15 });
    o(n, 0.15, { Transparency = 0.2 });
  end;
  u.MouseEnter:Connect(vu);
    local function Nu() o(u, 0.15, { BackgroundTransparency = 0.45 });
    o(n, 0.15, { Transparency = 0.7 });
  end;
  u.MouseLeave:Connect(Nu);
  vu = nil;
  yu = "<font face=\"BuilderSans\" weight=\"bold\" size=\"17\" color=\"#D8E8D0\">%s</font>";
    if #_ > 0 then
    Cu, ku = math.min(#_, 4), 12;
    Ku =(564 - ku *(Cu - 1)) / Cu;
      for n = 1, Cu, 1 do
      wu = _[n];
      Nu = wu.hot == true;
      local qu, tu = q(wu.color, Nu and V(255, 196, 74) or B), t("Frame", { Position = K(0, 18 +(n - 1) *(Ku + ku), 0, Xu + gu), Size = K(0, Ku, 0, zu), BackgroundColor3 = V(24, 17, 16) }, pu);
      s(tu, 12);
      hu = E(tu, Nu and qu or V(255, 255, 255), Nu and 1.6 or 1, Nu and 0 or 0.88);
        if Nu then
        t("UIGradient", { Color = ColorSequence.new(qu, H), Rotation = 0 }, hu);
      end;
      t("UIGradient", { Rotation = 90, Color = ColorSequence.new(V(255, 255, 255), V(200, 190, 190)) }, tu);
      U(tu, { Position = K(0, 12, 0, - 1), Size = K(1, - 24, 0, 16), Text = tostring(wu.name or ""), FontFace = i, TextSize = 15, TextColor3 = qu, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top });
        if wu.tag then
        U(tu, { Position = K(0, 12, 0, 0), Size = K(1, - 24, 0, 16), Text = tostring(wu.tag), FontFace = C, TextSize = 13, TextColor3 = V(168, 154, 150), TextXAlignment = Enum.TextXAlignment.Right, TextYAlignment = Enum.TextYAlignment.Top });
      end;
      local i, q, zu, gu = tonumber(tostring(wu.old or ""):match("[%d%.]+")), tonumber(wu.price) or 0, tostring(wu.unit or "/h"), U(tu, { Position = K(0, 12, 0, ju > 0 and 24 or 38), Size = K(1, - 26, 0, 38), Text = "", FontFace = y, TextSize = 36, TextXAlignment = Enum.TextXAlignment.Left });
      t("UIGradient", { Rotation = 90, Color = ColorSequence.new(V(196, 255, 120), V(64, 214, 52)) }, gu);
      t("UIStroke", { Color = V(12, 40, 10), Thickness = 2 }, gu);
        if ju > 0 then
        gu.Text = N(q *(1 - ju / 100)) .. yu:format(zu);
        qu = t("Frame", { Position = K(0, 12, 0, 65), Size = K(0, 0, 0, 22), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = V(110, 228, 156), BackgroundTransparency = 0.84 }, tu);
        s(qu, 6);
        t("UIPadding", { PaddingLeft = h(0, 7), PaddingRight = h(0, 7) }, qu);
        U(qu, { Size = K(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text =("with 24h booking  -%d%%"):format(ju), FontFace = C, TextSize = 14, TextColor3 = V(150, 245, 180) });
        U(tu, { Position = K(0, 14, 0, 93), Size = K(1, - 28, 0, 17), Text =("1 hour: %s%s/h"):format(i and "<s>" .. tostring(wu.old) .. "</s>  " or "", N(q)), FontFace = v, TextSize = 15, TextColor3 = V(196, 162, 158), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd });
        else
          if i then
          U(tu, { Position = K(0, 14, 0, 30), Size = K(1, - 28, 0, 16), Text = "<s>" .. tostring(wu.old) .. "</s>", FontFace = C, TextSize = 14, TextColor3 = V(150, 136, 132), TextXAlignment = Enum.TextXAlignment.Left });
        end;
        gu.Text = N(q) .. yu:format(zu);
        U(tu, { Position = K(0, 14, 0, 88), Size = K(1, - 28, 0, 16), Text = tostring(wu.note or ""), FontFace = v, TextSize = 15, TextColor3 = V(186, 172, 168), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd });
      end;
      tu.Position = tu.Position + K(0, 0, 0, 18);
        task.delay(0.18 + n * 0.07, function() o(tu, 0.45, { Position = tu.Position - K(0, 0, 0, 18) });
      end);
    end;
      if R.strip then
        if R.strip ~= "" then
        local y = t("Frame", { Position = K(0, 18, 0, Xu + 12), Size = K(1, - 36, 0, 22), BackgroundTransparency = 1 }, pu);
        local i = t("Frame", { AnchorPoint = w(0, 0.5), Position = K(0, 2, 0.5, 0), Size = K(0, 8, 0, 8), BackgroundColor3 = V(110, 228, 156) }, y);
        s(i, 4);
        U(y, { Position = K(0, 18, 0, 0), Size = K(1, - 18, 1, 0), Text = tostring(R.strip), FontFace = C, TextSize = 16, TextColor3 = V(246, 238, 232), TextXAlignment = Enum.TextXAlignment.Left });
        vu = i;
        else
      end;
      else
    end;
    else
  end;
  local y, i = Su - 88;
    local function v(N) if P then
    return;
  end;
  P = true;
  x(l, N);
    if i then
      if i[1].Parent then
      i[1].DisplayOrder = i[2];
    end;
  end;
    if b then
    b:Disconnect();
  end;
  o(pu, 0.2, { GroupTransparency = 1 }, Enum.EasingStyle.Quad);
  o(au, 0.2, { Position = K(0.5, 0, 0.5, 12) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
  o(mu, 0.25, { BackgroundTransparency = 1 });
  o(Ju, 0.2, { ImageTransparency = 1 });
    task.delay(0.24, function() Du:Destroy();
  end);
end;
  local function N(q, n) if type(q) ~= "table" then
  return;
  elseif P then
  return;
end;
  if q.act == "finder" then
    if f.ChilliFinderPanelOpen then
    pcall(f.ChilliFinderPanelOpen);
    local ju = f.ChilliFinderGui;
      if ju then
        if ju.Parent then
        i = i or { ju, ju.DisplayOrder };
        ju.DisplayOrder = Du.DisplayOrder + 1;
      end;
    end;
    return x(l, "click");
  end;
end;
  if q.url then
    if n:GetAttribute("busy") then
    return;
  end;
  else
  return;
end;
local i, ju = pcall(setclipboard or toclipboard, q.url), n.Text;
c(i and "Link Copied" or "Copy This Link", i and "Paste it in your browser to book." or tostring(q.url));
x(l, "click");
n:SetAttribute("busy", true);
n.TextSize, n.Text = 16, i and "Link copied! Paste it in your browser" or tostring(q.url);
  task.delay(2.5, function() if n.Parent then
  n:SetAttribute("busy", nil);
  n.TextSize = 21;
  n.Text = ju;
end;
end);
end;
  local function l(i, q, c, n) local ju = t("TextButton", { Position = K(0, q, 0, y), Size = K(0, c, 0, 48), BackgroundColor3 = n and H or V(30, 22, 21), Text = "", AutoButtonColor = false, ClipsDescendants = true }, pu);
  s(ju, 12);
    if n then
    t("UIGradient", { Color = ColorSequence.new(B, H), Rotation = 0 }, ju);
    else
    E(ju, V(255, 255, 255), 1, 0.8);
  end;
  local y = Y(U(ju, { Size = K(1, - 16, 1, 0), Position = K(0, 8, 0, 0), Text = tostring(i.text or ""), FontFace = k, TextSize = 21, TextColor3 = V(255, 255, 255), TextWrapped = true, ZIndex = 3 }), 2);
  local k = t("UIScale", { }, ju);
    local function q() o(k, 0.15, { Scale = 1.03 });
  end;
  ju.MouseEnter:Connect(q);
    local function q() o(k, 0.15, { Scale = 1 });
  end;
  ju.MouseLeave:Connect(q);
    local function q() o(k, 0.08, { Scale = 0.97 });
  end;
  ju.MouseButton1Down:Connect(q);
    local function k() N(i, y);
  end;
  ju.MouseButton1Click:Connect(k);
  return ju;
end;
Cu, Xu, _ = type(R.cta) == "table" and R.cta, type(R.cta2) == "table" and R.cta2;
  if Cu and Xu then
  _ = l(Cu, 18, 320.15999999999997, true);
  l(Xu, 350.15999999999997, 231.84, false);
  else
  _ = if Cu then
  (l(Cu, 18, 564, true))
  else
  _;
end;
yu = _ and t("Frame", { Position = K(- 0.4, 0, 0, 0), Size = K(0, 60, 1, 0), BackgroundColor3 = V(255, 255, 255), BackgroundTransparency = 0.55, BorderSizePixel = 0, Rotation = 18, ZIndex = 2 }, _);
  if yu then
  t("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }) }, yu);
end;
Nu = t("Frame", { AnchorPoint = w(0, 1), Position = K(0, 18, 1, - 14), Size = K(1, - 150, 0, 4), BackgroundColor3 = V(44, 34, 32), BorderSizePixel = 0, Visible = Z > 0 }, pu);
s(Nu, 2);
_ = t("Frame", { Size = K(1, 0, 1, 0), BackgroundColor3 = H, BorderSizePixel = 0 }, Nu);
s(_, 2);
t("UIGradient", { Color = ColorSequence.new(B, H) }, _);
local l = U(pu, { AnchorPoint = w(1, 1), Position = K(1, - 18, 1, - 8), Size = K(0, 120, 0, 16), Text = "", FontFace = C, TextSize = 14, TextColor3 = V(176, 162, 158), TextXAlignment = Enum.TextXAlignment.Right, Visible = Z > 0 });
  local function V() v("close");
end;
u.MouseButton1Click:Connect(V);
ku = D[20];
  if ku.langRoot then
  pcall(D[20].langRoot, Du);
end;
local u, V = { Gu, g }, false;
  for y, y in ipairs(Vu) do
  u[#u + 1] = y[1];
end;
    task.spawn(function() pcall(function() z("ContentProvider"):PreloadAsync(u);
  end);
  V = true;
end);
hu = os.clock();
  while true do
  Nu = not V and os.clock() - hu < 4;
    if not Nu then
    break;
  end;
  task.wait(0.1);
end;
Du.Enabled = true;
Tu.Scale = fu();
o(mu, 0.35, { BackgroundTransparency = 0.45 });
o(pu, 0.35, { GroupTransparency = 0 }, Enum.EasingStyle.Quad);
o(au, 0.5, { Position = K(0.5, 0, 0.5, 0) });
o(Ju, 0.8, { ImageTransparency = 0.55 });
  task.delay(0.8, function() Q(Ju, 1.8, { ImageTransparency = 0.72 });
end);
  b = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() if not(P) then
  Tu.Scale = fu();
end;
end);
Q(g, 3.2, { Rotation = 360 }, false, Enum.EasingStyle.Linear);
Q(lu, 6, { Rotation = 360 }, false, Enum.EasingStyle.Linear);
iu.Offset = w(- 1.2, 0);
Q(iu, 1.6, { Offset = w(1.2, 0) }, false, Enum.EasingStyle.Quad, 1.4);
  if vu then
  Q(vu, 0.9, { BackgroundTransparency = 0.6 });
end;
  if yu then
  yu.Position = K(- 0.4, 0, - 0.2, 0);
  Q(yu, 0.9, { Position = K(1.3, 0, - 0.2, 0) }, false, Enum.EasingStyle.Quad, 1.6);
end;
  for u, z in ipairs(Vu) do
    task.delay(0.25 + u * 0.08, function() o(z[1], 0.5, { Size = K(1, 0, 1, 0) }, Enum.EasingStyle.Back);
    Q(z[2], z[3] * 1.1, { ImageTransparency = 0.2 });
    task.wait(0.6 + u * 0.9);
      while true do
      local u = if P then
      not P
      else
      Du.Parent;
        if not u then
        break;
      end;
      o(z[1], 0.2, { Position = K(0.5, 0, 0.5, - 12) }, Enum.EasingStyle.Quad);
      task.wait(0.2);
      o(z[1], 0.45, { Position = K(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Bounce);
      task.wait(3.2);
    end;
  end);
end;
  for u = 1, 4, 1 do
  ku, Xu = u * 1.9, 60 + u * 22;
  local z = t("Frame", { AnchorPoint = w(0.5, 0.5), Position = Wu + K(0, math.cos(ku) * Xu, 0, math.sin(ku) * Xu * 0.8), Size = K(0, 6, 0, 6), BackgroundColor3 = B, ZIndex = 1 }, Gu);
  t("UICorner", { CornerRadius = h(0.5, 0) }, z);
    task.delay(u * 0.45, function() Q(z, 1.8, { Size = K(0, 26, 0, 26), BackgroundTransparency = 1 }, false, Enum.EasingStyle.Quad);
  end);
end;
  if Z > 0 then
  local u = W:Create(_, TweenInfo.new(Z, Enum.EasingStyle.Linear), { Size = K(0, 0, 1, 0) });
  u:Play();
    pu.MouseEnter:Connect(function() F = true;
    u:Pause();
  end);
    pu.MouseLeave:Connect(function() F = false;
    u:Play();
  end);
    task.spawn(function() local u = os.clock();
    local z;
      while true do
      local g = if P then
      not P
      else
      Du.Parent;
        if not g then
        break;
      end;
      g = os.clock();
        if not(F) then
        local W = r;
        r = W -(g - u);
      end;
      local W = F and "Paused" or("Closes in %ds"):format(math.max(0, math.ceil(r)));
        if W ~= z then
        l.Text = W;
        z = W;
        else
      end;
        if r <= 0 then
        v("auto");
        u = g;
        break;
      end;
      task.wait(0.1);
      u = g;
    end;
  end);
end;
  table.insert(D[20].cleanup, function() if Du.Parent then
  Du:Destroy();
end;
end);
end;
    local function u(z) local g, W = pcall(function() local l, V = math.floor, os.time() / 120;
    local K = I[118](m:HttpGet(L .. "?t=" .. l(V)));
    return T:JSONDecode(I:Vy(K));
  end);
    if g then
      if type(W) == "table" then
        if not(z) then
          if not(j(W)) then
          return;
        end;
      end;
      else
      return;
    end;
    else
    return;
  end;
  task.wait(math.clamp(tonumber(W.delay) or 4, 0, 60));
    if not D[56] then
    return;
  end;
  g = A();
  pcall(writefile, a, T:JSONEncode({ id = W.id, n =(g.id == W.id and g.n or 0) + 1, last = os.time() }));
  x(W, "show");
  X(W);
end;
  function f.ChilliPromoShow() task.spawn(u, true);
end;
task.spawn(u);
end);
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
end);
  f.ChilliHubSaeCleanup = function() local I = D[1];
  local L, u = I.Character;
    if L then
    I = D[1];
    u = I.Character:GetAttribute("InvisApplied");
    else
    u = L;
  end;
  D[56] = false;
  L = D[20];
    for j, j in ipairs(L.cleanup or { }) do
    pcall(j);
  end;
    for j, j in ipairs(p) do
    pcall(j.Disconnect, j);
  end;
  I = D[25];
  I.god = false;
  pcall(eu);
  L = D[8];
    if L() then
    pcall(du, D[8]());
  end;
  pcall(M.Destroy, M);
    if f.StopChilliLink then
    pcall(f.StopChilliLink);
  end;
  f.ChilliHubSaeCleanup = nil;
      task.spawn(function() for I = 1, 2, 1 do
      task.wait(0.5);
      I = D[9];
      I("RF/Treadmill/AskDoff");
    end;
      if u then
      local I = D[20];
      I.respawn(true);
    end;
  end);
end;
M:Finish();
  if #J > 0 then
  pcall(writefile, "ChilliLibrary/SAE_LoadErrors.txt", os.date("!%Y-%m-%d %H:%M:%S") .. " SAE v2411\10" .. table.concat(J, "\10"));
end;
pcall(writefile, "ChilliLibrary/SAE_LoadPart.txt", "done");
pcall(getgenv().ChilliHubLoadStep, 10);
  task.delay(1, pcall, function() loadstring(game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/refs/heads/main/DiscordLink"))();
end);
end;
end;
  end
