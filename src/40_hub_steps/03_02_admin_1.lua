-- hub step 3  02_admin#1  (e107_91.lua line 1458, 8277 chars)
S("02_admin#1", function() local Tu = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.ExtraBold);
  local eu, fu, du, pu, Wu, lu, Gu, Vu, Ku, hu = Font.new("rbxassetid://12187365977", Enum.FontWeight.Bold), 0.7, 2.1, 5.6, 0.95, 0.0909, 1.35, "#9AA3B5", "rbxassetid://116524274262912", 3.3;
  local wu, yu = { live = { "LIVE", "#4DFF7A" }, active = { "ACTIVE", "#4DFF7A" }, wait = { "WAITING", "#FFC24D" }, off = { "OFF", Vu } }, { Treadmill = "rbxassetid://84421204509494",["Sci-FiTreadmill"] = "rbxassetid://81563639782445", FlameTreadmill = "rbxassetid://103122274001487", CelebrityTreadmill = "rbxassetid://75188836342954", GoldenTreadmill = "rbxassetid://99555941892079",["The FreezeTreadmill"] = "rbxassetid://97611802500180",["Lucky BlockTreadmill"] = "rbxassetid://85546442623094", HackerTreadmill = "rbxassetid://114661675379027", DemonicTreadmill = "rbxassetid://99849961715962", AngelicTreadmill = "rbxassetid://104277706019985", AstralTreadmill = "rbxassetid://118444572497588" };
    local function iu(ku) return workspace:GetAttribute(ku);
  end;
    local function ku(Cu) local vu = game;
      if not(Cu:IsDescendantOf(vu)) then
      return false;
    end;
      while Cu do
        if Cu:IsA("GuiObject") then
          if not(Cu.Visible) then
          return false;
        end;
      end;
        if Cu:IsA("LayerCollector") then
        return Cu.Enabled;
      end;
      Cu = Cu.Parent;
    end;
    return false;
  end;
    local function Cu(vu) local Nu = vu.Set;
      vu.Set = function(qu) local tu;
        for Yu, cu in next, qu, nil do
          if vu.Spec[Yu] ~= cu then
          tu = tu or { };
          tu[Yu] = cu;
          else
        end;
      end;
        if tu then
        Nu(tu);
      end;
    end;
    return vu;
  end;
    local function vu(Nu) return(tostring(Nu):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"));
  end;
    local function Nu(qu, tu) local Yu, cu, nu, su, Eu, ou, Qu, Uu, Au, Hu, xu, Ru, Mu, Ou, Bu;
      local function _u() local Zu, Pu = math.max(1, Hu - hu - 0.5), Mu and Ou;
      local Fu = Pu and math.max(1, Zu - Gu - 0.3) or Zu;
      su.Set({ Visible = Mu });
      local bu, ru = Eu.Set, { Visible = Mu };
      ru.Width = math.max(1, Zu - pu - 0.3);
      bu(ru);
      ru, bu = ou.Set, { Visible = Mu };
      bu.X = hu + Zu - pu;
      ru(bu);
      Uu.Set({ Visible = Mu, Width = Fu });
      ru = nil;
        if Pu then
        local bu, Im, Lm, um = math.min, Uu.Get().TextBounds.X, math.max, xu;
        ru = hu + bu(Fu, Im / Lm(um / math.max(Hu, 1), 1)) + 0.25;
        else
        ru = hu;
      end;
      Au.Set({ Visible = Pu, X = ru });
      Zu = 0.2 +(Mu and 2.6 or 0) + 0.15;
      cu.Set({ Width = Hu, Height = Zu });
      nu.Set({ Height = Zu });
        if Zu ~= Ru then
        Ru = Zu;
        Yu:SetContentLines(Zu);
      end;
    end;
      local function Ru() local Zu, Pu, Fu, bu, ru, Im = tu();
      local tu, Lm = wu[Fu], Im ~= nil;
      nu.Set({ Background = tu[2] });
      su.Set({ Image = bu, StrokeColor = tu[2] });
      Fu, bu = Eu.Set, { };
      bu.Text = "<b>" .. vu(Zu) .. "</b>";
      Fu(bu);
      ou.Set({ StrokeColor = tu[2] });
      bu, Zu = Qu.Set, { Text = vu(ru or tu[1]) };
      Zu.Color = Color3.fromHex(tu[2]);
      bu(Zu);
      bu, Fu = Uu.Set, { };
      Fu.Text = "<font color=\"" .. Vu .. "\">" .. vu(Pu) .. "</font>";
      bu(Fu);
        if Lm then
        Au.Set({ Image = Im });
      end;
        if Ou ~= Lm then
        Ou, Mu, Bu = Lm, true, true;
        elseif Lm then
        Ou, Mu, Bu = Lm, true, true;
        elseif not(Mu) then
        Ou, Mu, Bu = Lm, true, true;
      end;
    end;
      qu:Surface({ Name = "Status", ShowTitle = false, Layout = "free", Style = { TextScale = 1, LineHeight = 1.1, MinLines = 2, MaxLines = 24, BackgroundTransparency = 0.5, TextColor = Color3.new(1, 1, 1), TextStrokeTransparency = 0.7 }, Build = function(wu) Yu = wu;
      cu = Cu(wu:Frame({ Width = 1, Height = 2, Corner = 0.35 }));
      nu = Cu(wu:Frame({ Parent = cu, Width = 0.22, Height = 2, Corner = 0.11, Background = Vu }));
      su = Cu(wu:Image({ Parent = cu, X = fu, Y = 0.45, Width = du, Height = du, Corner = 0.35, BackgroundTransparency = 0.45, StrokeThickness = lu, Visible = false }));
      Eu = Cu(wu:Text({ Parent = cu, X = hu, Y = 0.5, Height = 1.1, Scale = 1.05, Wrap = false, Font = Tu, TextStrokeTransparency = 1, Visible = false }));
      ou = Cu(wu:Frame({ Parent = cu, Y = 0.55, Width = pu, Height = Wu, Corner = 0.3, BackgroundTransparency = 0.35, StrokeThickness = lu, Visible = false }));
      Qu = Cu(wu:Text({ Parent = ou, Width = pu, Height = Wu, Scale = 0.78, Wrap = false, Align = "Center", VAlign = "center", Font = eu, TextStrokeTransparency = 1 }));
      Uu = Cu(wu:Text({ Parent = cu, X = hu, Y = 1.5999999999999999, Height = 1, Scale = 0.92, Wrap = false, Visible = false }));
      Au = Cu(wu:Image({ Parent = cu, Y = 1.5999999999999999 +(1 - Gu) / 2, Width = Gu, Height = Gu, Corner = 0.25, Visible = false }));
      Eu.Get().TextTruncate = Enum.TextTruncate.AtEnd;
      Uu.Get().TextTruncate = Enum.TextTruncate.AtEnd;
        wu:OnResize(function(Tu, eu, fu) if eu ~= xu then
        Tu = nil;
        Tu, xu = eu / math.max(fu, 1), eu;
        Hu, Bu = Tu, true;
      end;
    end);
  end
  });
  local Tu = 1;
    d(e, function(eu) if Yu then
      if not(ku(Yu:Root())) then
      return;
    end;
    else
    return;
  end;
  Tu += eu;
    if Tu >= 0.5 then
    Tu = 0;
    pcall(Ru);
  end;
    if Bu then
    Bu = false;
    pcall(_u);
  end;
end);
end;
  local function Tu() local eu = iu("AdminBoost_Treadmill");
  return type(eu) == "number" and eu > 1 and "x" .. eu or nil;
end;
  Nu(Xu["Capture The Egg"], function() local eu = D[25];
  local fu, du = eu.capture;
    if fu then
    eu = D[20];
    du = eu.capSt or "Waiting for Capture The Egg";
    else
    du = fu;
  end;
  fu = du or "Off";
  return "Capture The Egg", fu == "Off" and "Turn on Capture The Egg below to join the event" or fu,(iu("Event_CaptureTheEgg") or iu("Event_CaptureTheEggGameplay")) and "live" or fu == "Off" and "off" or "wait", Ku;
end);
  Nu(Xu["Admin Treadmill"], function() local eu, fu, du, pu, Wu = Tu(), workspace:FindFirstChild("AdminTreadmill"), D[25];
    if du.adminTread then
    if if eu then
    not eu
    else
      not fu then
      pu, Wu = "Waiting for the Admin Treadmill", "wait";
      else
      local lu = D[20];
        if lu.onAdmin then
        pu, Wu = "Running on the Admin Treadmill " ..(eu or "on"), "active";
        else
        pu, Wu = "Going to the Admin Treadmill " ..(eu or "on"), "live";
      end;
    end;
    else
    pu, Wu = "Turn on Use Admin Treadmill below", "off";
  end;
  du = yu.AngelicTreadmill;
    for eu, eu in ipairs(fu and fu:GetChildren() or { }) do
      if yu[eu.Name] then
      du = yu[eu.Name];
      break;
    end;
  end;
  return "Admin Treadmill", pu, Wu, du;
end);
  Nu(Xu["Instant Steal V3"], function() local eu, fu = Tu(), D[25];
  local Tu = fu.adminSteal;
  local du, pu =(if Tu then
  not Tu
  else
  "Toggle is off") or(if eu then
  not eu
  else
  "Needs Admin Treadmill to work");
    if du then
    pu = du;
    else
    Tu = D[25];
    fu = Tu.steal;
    pu = if fu then
    not fu
    else
    "Turn on Auto Steal in the Farm tab";
  end;
  fu, du = pu or "Ready, waiting for an egg, " .. eu, D[25];
    if du.adminSteal then
      if eu ~= nil then
      Tu = D[25];
        if Tu.steal == true then
        return "Instant Steal V3", fu, "active", s.tread, utf8.char(128994) .. " ACTIVE";
      end;
    end;
  end;
  Tu = D[25];
  return "Instant Steal V3", fu, "off", s.tread, utf8.char(128308) .. " INACTIVE", Tu.adminSteal and not eu and s.tread or nil;
end);
  Nu(Xu["Minigame Eggs"], function() local Tu, eu = iu("Event_RedLightGreenLight") == true and "Red Light Green Light" or iu("Event_TrexRun") == true and "T-Rex Run", D[20];
  local fu, du, pu = eu.mgSt or "Off", Tu or "Minigame Egg", D[25];
  local eu, Wu = pu.minigame and fu or "Turn on Auto Steal Minigame Egg below", D[25];
  pu = Wu.minigame;
  return du, eu,(if pu then
  not pu
  else
  "off") or(fu == "Carrying the egg home" or fu:find("^Going for")) and "active" or Tu and "live" or "wait", Ku;
end);
end)
