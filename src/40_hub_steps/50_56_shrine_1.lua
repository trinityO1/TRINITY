-- hub step 50  56_shrine#1  (e107_91.lua line 29906, 65949 chars)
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
end)
