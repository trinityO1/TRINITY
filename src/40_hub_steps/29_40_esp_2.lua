-- hub step 29  40_esp#2  (e107_91.lua line 16508, 7642 chars)
S("40_esp#2", function() local L = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold);
  local K, N, o;
    local function U() K = W("ScreenGui", { Parent = gethui and gethui() or z("CoreGui"), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 49, Enabled = false });
    N, o = W("Frame", { Parent = K, BackgroundTransparency = 1, ClipsDescendants = true }), { };
  end;
  U();
  local x = false;
    table.insert(D[20].cleanup, function() x = true;
    K:Destroy();
  end);
  local R, ju = setmetatable, { __mode = "k" };
  local Du = R({ }, ju);
  local zu;
  local Su, Tu = 0, { "K", "M", "B", "T", "Qa", "Qi" };
    local function fu(pu) local Wu = 0;
      while pu >= 1000 and Wu < #Tu do
      pu, Wu = pu / 1000, Wu + 1;
    end;
    return(pu >= 100 and tostring(math.floor(pu + 0.5)) or("%.1f"):format(pu):gsub("%.0$", "")) ..(Tu[Wu] or "") .. "/s";
  end;
  R, ju = setmetatable, { __mode = "k" };
  local Tu = R({ }, ju);
    local function ju(pu, Wu, lu, Gu) if lu > 4 then
    return;
    elseif Gu[pu] then
    return;
  end;
  Gu[pu] = true;
    if type(pu) == "function" then
      if islclosure then
        if not(islclosure(pu)) then
        return;
      end;
    end;
    local Vu, Ku = pcall(debug.getupvalues, pu);
      for hu, wu in next, Vu and Ku or { }, nil do
      hu = ju(wu, Wu, lu + 1, Gu);
        if hu then
        return hu;
      end;
    end;
    elseif type(pu) == "table" then
      if rawget(pu, "Frame") == Wu then
      return pu;
    end;
      for Vu, Ku in next, pu, nil do
        if type(Ku) == "table" or type(Ku) == "function" then
        Vu = ju(Ku, Wu, lu + 1, Gu);
          if Vu then
          return Vu;
        end;
      end;
    end;
  end;
end;
  local function pu() local Wu = D[1];
  local lu = Wu.PlayerGui:FindFirstChild("BackpackGui");
  Wu = lu and(lu:FindFirstChild("Backpack"));
    if Wu then
      if getconnections then
        if debug then
          if not(debug.getupvalues) then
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
  local Gu, Vu = { }, Wu:FindFirstChild("Main");
  Vu = Vu and(Vu:FindFirstChild("Inventory"));
  Vu = Vu and(Vu:FindFirstChild("ScrollingFrame"));
  local Ku, hu = ipairs, { Wu:FindFirstChild("Hotbar"), Vu };
    for Vu, wu in Ku(hu) do
      for Ku, Ku in ipairs(wu and wu:GetChildren() or { }) do
        if Ku:IsA("GuiButton") then
        Vu = Tu[Ku];
          if Vu == nil or type(Vu) == "number" and os.clock() - Vu > 30 then
          Wu, lu = pcall(getconnections, Ku.Activated);
            for hu, hu in ipairs(Wu and lu or { }) do
            Vu = hu.Function and ju(hu.Function, Ku, 0, { });
              if Vu then
              break;
            end;
          end;
          Tu[Ku] = Vu or os.clock();
          else
        end;
          if type(Vu) == "table" then
          Gu[#Gu + 1] = Vu;
        end;
      end;
    end;
  end;
  return Gu;
end;
  local function ju(Tu, Wu) local lu, Gu = pcall(Tu.GetAttribute, Tu, Wu);
  return lu and Gu or nil;
end;
  local function Tu(Wu) local lu, Gu =("%s|%s|%s|%s"):format(tostring(ju(Wu, "Category")), tostring(ju(Wu, "Scale")), tostring(ju(Wu, "BaseMutation")), tostring(ju(Wu, "Mutations"))), Du[Wu];
    if Gu then
      if Gu[1] == lu then
      return Gu[2];
    end;
  end;
  local Vu, Ku = { }, { };
    local function hu(wu) wu = type(wu) == "string" and wu:match("^%s*(.-)%s*$") or "";
      if wu ~= "" then
        if wu ~= "Normal" then
          if wu ~= "None" then
            if not(Ku[wu]) then
            Ku[wu] = true;
            Vu[#Vu + 1] = wu;
          end;
        end;
      end;
    end;
  end;
  hu(ju(Wu, "BaseMutation"));
    for Ku in tostring(ju(Wu, "Mutations") or ""):gmatch("[^,]+") do
    hu(Ku);
  end;
  hu = ju(Wu, "Scale");
    if hu then
    else
    local Ku, wu, wu = tonumber(ju(Wu, "Weight")), D[22], tonumber(D[22]("Rec", "WeightKgForScale", ju(Wu, "Category"), 1));
    hu = Ku and wu and wu > 0 and(Ku / wu) ^ 0.3333333333333333 or 1;
  end;
  Gu = t(ju(Wu, "Category"), hu, Vu);
  Du[Wu] = { lu, Gu };
  return Gu;
end;
  local function Du() local Wu = W("TextLabel", { BackgroundTransparency = 1, FontFace = L, TextScaled = true, TextColor3 = Color3.new(1, 1, 1), Text = "", ZIndex = 5 });
  W("UIGradient", { Parent = Wu, Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(196, 255, 176)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(88, 255, 74)), ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 176, 14)) }) });
  local L = W("UIStroke", { Parent = Wu, Color = Color3.new(1, 1, 1), Thickness = 1.6, Transparency = 0.05, LineJoinMode = Enum.LineJoinMode.Round });
  W("UIGradient", { Parent = L, Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(10, 70, 0), Color3.fromRGB(2, 22, 0)) });
  return { l = Wu, k = L };
end;
    local function L(Wu, lu) while Wu and Wu ~= lu do
      if Wu:IsA("GuiObject") then
        if not(Wu.Visible) then
        return false;
      end;
    end;
    Wu = Wu.Parent;
  end;
  return Wu == lu;
end;
R = D[61];
  d(R.RenderStepped, function() if x then
  return;
end;
  if K.Parent == nil or N.Parent ~= K then
  pcall(K.Destroy, K);
  U();
end;
local U = D[1];
local x = U:FindFirstChildOfClass("PlayerGui");
local R, Wu = x and(x:FindFirstChild("BackpackGui")), D[25];
  if not(Wu.espInv and R and R:IsA("ScreenGui") and R.Enabled) then
    if K.Enabled then
    K.Enabled = false;
  end;
  return;
end;
  if os.clock() > Su then
  Su = os.clock() + 2;
  zu = pu() or zu;
end;
  if not(zu) then
  return;
end;
local Su, pu, lu, Gu, Vu, Ku, hu = K, K, K, K, R.IgnoreGuiInset, R.ScreenInsets, R.DisplayOrder + 1;
Su.Enabled = true;
pu.IgnoreGuiInset = Vu;
lu.ScreenInsets = Ku;
Gu.DisplayOrder = hu;
Gu = R:FindFirstChild("Backpack");
Gu = Gu and(Gu:FindFirstChild("Main"));
Gu = Gu and(Gu:FindFirstChild("Inventory"));
Gu = Gu and(Gu:FindFirstChild("ScrollingFrame"));
Vu, U = Gu ~= nil and L(Gu, R), K.AbsolutePosition;
N.Visible = Vu;
  if Vu then
  x, lu, pu, Ku = Gu.AbsolutePosition - U, Gu.AbsoluteSize, N, N;
  hu, Wu = UDim2.fromOffset(x.X, x.Y), UDim2.fromOffset(lu.X, lu.Y);
  pu.Position = hu;
  Ku.Size = Wu;
end;
hu, Wu = { }, zu;
  for zu, wu in next, Wu, nil do
  lu, zu = type(wu) == "table" and rawget(wu, "Frame"), type(wu) == "table" and rawget(wu, "Tool");
  pu = typeof(lu) == "Instance" and(typeof(zu) == "Instance" and zu.Parent ~= nil or type(zu) == "table" and type(rawget(zu, "GetAttribute")) == "function");
    if pu and(ju(zu, "ItemType") or "Asset"):sub(1, 5) == "Asset" and ju(zu, "Category") then
    Su = Gu ~= nil and lu:IsDescendantOf(Gu);
    Ku =(if Su then
    Vu
    else
    not Su) and L(lu, R) and Tu(zu) or 0;
      if Ku > 0 then
      local L = o[wu] or Du();
      o[wu] = L;
      hu[wu] = true;
      local R = Su and N or K;
        if L.l.Parent ~= R then
          if not(pcall(function() L.l.Parent = R;
          end)) then
          o[wu] = nil;
          continue;
        end;
      end;
      local K, N = lu.AbsolutePosition -(Su and Gu.AbsolutePosition or U), lu.AbsoluteSize;
      L.l.Position, L.l.Size = UDim2.fromOffset(K.X + N.X * 0.06, K.Y + N.Y * 0.05), UDim2.fromOffset(N.X * 0.88, N.Y * 0.23);
      L.k.Thickness = math.clamp(N.Y / 52, 1, 2.2);
      K = fu(Ku);
        if L.l.Text ~= K then
        L.l.Text = K;
      end;
      L.l.Visible = true;
    end;
  end;
end;
x = o;
  for L, K in next, x, nil do
    if not(hu[L]) then
      if K.l.Visible then
      K.l.Visible = false;
    end;
  end;
end;
end);
end)
