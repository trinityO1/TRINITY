-- hub step 35  47_farmhud#1  (e107_91.lua line 22033, 35023 chars)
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
end)
