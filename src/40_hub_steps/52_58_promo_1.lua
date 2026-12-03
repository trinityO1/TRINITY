-- hub step 52  58_promo#1  (e107_91.lua line 32112, 22404 chars)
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
end)
