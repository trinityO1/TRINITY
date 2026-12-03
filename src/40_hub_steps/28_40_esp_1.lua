-- hub step 28  40_esp#1  (e107_91.lua line 15497, 31741 chars)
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
end)
