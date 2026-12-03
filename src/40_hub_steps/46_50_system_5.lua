-- hub step 46  50_system#5  (e107_91.lua line 24551, 12314 chars)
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
end)
