-- hub step 33  43_alien#1  (e107_91.lua line 18032, 55920 chars)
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
end)
