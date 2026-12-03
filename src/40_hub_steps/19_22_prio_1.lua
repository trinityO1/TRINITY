-- hub step 19  22_prio#1  (e107_91.lua line 10411, 15988 chars)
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
end)
