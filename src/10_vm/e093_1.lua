-- entry 093  key [1]  Function  source lines 6361-6436  3261 chars  76 lines
__vm[1] = function(I, I, I, I) return function(I, I) return function() local I = getgenv and getgenv() or _G;
      local L = Color3.fromRGB;
      local u = UDim2.fromOffset;
      local j = UDim2.new;
      I.ChilliCanvasHold = true;
      local D = game:GetService("CoreGui");
        pcall(function() local m = gethui();
          if typeof(m) == "Instance" then
          D = m;
        end;
      end);
      local m = D:FindFirstChild("ChilliHubLoading");
        if m then
        m:Destroy();
      end;
        local function m(z, g, X) local J = Instance.new(z);
          for z, S in next, X, nil do
          J[z] = S;
        end;
        J.Parent = g;
        return J;
      end;
        local function z(g, X) m("UICorner", g, { CornerRadius = UDim.new(X, X == 1 and 0 or 10) });
      end;
      local g = m("ScreenGui", nil, { Name = "ChilliHubLoading", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling });
      local X = m("Frame", g, { AnchorPoint = Vector2.new(0.5, 0), Position = j(0.5, 0, 0, 24), Size = u(260, 64), BackgroundColor3 = L(18, 18, 22), BackgroundTransparency = 0.05 });
      z(X, 0);
      m("UIStroke", X, { Color = L(255, 60, 60), Thickness = 1.5, Transparency = 0.2 });
        local function J(S, a, T, e, f, d, p) return m("TextLabel", X, { BackgroundTransparency = 1, Position = u(12, S), Size = j(1, - 24, 0, a), Font = T, TextSize = e, TextColor3 = f, TextXAlignment = d, Text = p });
      end;
      local S, a = Enum.Font.GothamBold, Enum.TextXAlignment.Left;
      J(8, 18, S, 15, L(255, 255, 255), a, "TRINITY");
      local T = J(8, 18, S, 15, L(255, 120, 90), Enum.TextXAlignment.Right, "0%");
      local S = J(27, 14, Enum.Font.GothamMedium, 12, L(170, 170, 185), a, "Loading part 1 / 10");
      a = m("Frame", X, { Position = u(12, 46), Size = j(1, - 24, 0, 8), BackgroundColor3 = L(42, 42, 50) });
      z(a, 1);
      local u = m("Frame", a, { Size = j(0, 0, 1, 0), BackgroundColor3 = L(255, 255, 255) });
      z(u, 1);
      m("UIGradient", u, { Color = ColorSequence.new(L(255, 50, 50), L(255, 150, 60)) });
      g.Parent = D;
      local D, m = "ChilliLibrary/SAE_LoadProgress.txt";
        pcall(function() if isfile(D) then
        m = tonumber(readfile(D):match("^(%d+)"));
      end;
    end);
        local function z(X) pcall(function() if not(isfolder("ChilliLibrary")) then
        makefolder("ChilliLibrary");
      end;
      writefile(D, X .. " " .. os.time());
    end);
  end;
  z(0);
  I.ChilliHubLoading = os.clock() + 30;
    I.ChilliHubLoadStep = function(D) local X = math.clamp(math.floor(tonumber(D) or 0), 0, 10);
    z(X);
      pcall(function() u.Size, T.Text = j(X / 10, 0, 1, 0), X * 10 .. "%";
      S.Text = X >= 10 and "Loaded" or "Loading part " .. X + 1 .. " / 10";
    end);
    task.wait();
      if X < 10 then
      return;
    end;
    I.ChilliHubLoadStep = nil;
    I.ChilliCanvasHold = nil;
    I.ChilliHubLoading = nil;
      if m and m < 10 then
        pcall(function() S.Text, S.TextColor3 = "Last load stopped at " .. m * 10 .. "% (part " .. m + 1 .. " / 10)", L(255, 170, 90);
      end);
      task.delay(8, pcall, g.Destroy, g);
      else
      pcall(g.Destroy, g);
    end;
  end;
end;
end;
  end
