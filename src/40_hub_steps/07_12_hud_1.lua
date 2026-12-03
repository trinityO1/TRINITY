-- hub step 7  12_hud#1  (e107_91.lua line 5320, 35374 chars)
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
end)
