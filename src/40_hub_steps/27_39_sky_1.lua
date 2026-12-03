-- hub step 27  39_sky#1  (e107_91.lua line 14266, 31172 chars)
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
end)
