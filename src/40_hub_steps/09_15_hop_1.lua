-- hub step 9  15_hop#1  (e107_91.lua line 6870, 18421 chars)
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
end)
