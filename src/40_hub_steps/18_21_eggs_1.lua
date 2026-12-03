-- hub step 18  21_eggs#1  (e107_91.lua line 9215, 49575 chars)
S("21_eggs#1", function() local L = Color3.fromRGB;
                local o = UDim2.fromScale;
                local U = UDim2.fromOffset;
                local x = Vector2.new;
                local R = UDim2.new;
                local ju = UDim.new;
                local zu = ColorSequence.new;
                local Tu = math.max;
                local fu, pu, Wu = math.floor, Enum, D[20];
                local lu = Wu.PS;
                local Wu = Color3.new(1, 1, 1);
                local Gu;
                local Vu, Ku, hu = true;
                local wu, yu = lu.Seq, lu.FormatRate;
                local iu = lu.FormatWeight;
                local ku = lu.Income;
                local Cu = lu.AssetInfo;
                local vu = Lu({ name = "GoTo", mover = true, gap = 0.5, pri = 0, soft = true });
                  vu.on = function() local Nu = Gu;
                  return Nu ~= nil;
                end;
                  vu.want = function() local Nu = Gu;
                  return Nu;
                end;
                  vu.run = function(vu, Nu) local qu = D[28];
                  Du(vu + qu(0, 3, 4), Nu);
                  Gu = nil;
                end;
                  local function Du(vu) return type(vu) == "table" and vu or { };
                end;
                  local function vu(Nu, qu, tu, Yu, cu, nu) return zu(L(Nu, qu, tu), L(Yu, cu, nu));
                end;
                  local function Nu(qu) return { TextScale = 0.84, LineHeight = 1.1, MinLines = 16, MaxLines = qu, BackgroundTransparency = 0.5, ScrollBarColor = L(170, 174, 184), TextColor = Wu, TextStrokeTransparency = 0.7 };
                end;
                  do
                  local qu = Color3.new(0, 0, 0);
                  local tu = L(18, 18, 26);
                  local Yu = L(214, 218, 236);
                  local cu = L(62, 64, 84);
                  local nu = zu(Wu);
                  local su = vu(170, 255, 140, 40, 230, 90);
                  local Eu = pu.TextXAlignment.Left;
                  local ou = pu.TextTruncate.None;
                  local Qu = pu.AutomaticSize.X;
                  local Uu = pu.AutomaticSize.Y;
                  local Au, Hu, xu = pu.SortOrder.LayoutOrder, { "Value", "Rarity", "Time Left" }, { };
                  I:ly(xu, 0, { "All", "ALL", vu(255, 255, 255, 176, 188, 220) }, { "Ready", "READY", vu(170, 255, 150, 40, 220, 90) }, { "Growing", "GROWING", vu(255, 232, 150, 255, 150, 40) }, { "Inventory", "IN BAG", vu(180, 232, 255, 70, 160, 255) });
                  local Ru = { };
                  Ru.Ready = { vu(170, 255, 150, 30, 205, 85), "HATCH NOW" };
                  Ru.Growing = { vu(255, 225, 120, 255, 130, 40), "FLY TO EGG" };
                  Ru.Inventory = { vu(160, 225, 255, 60, 140, 255), "HOLD EGG" };
                  local Mu, Ou = wu(0, 255, 110, 110, 0.2, 255, 190, 90, 0.4, 255, 245, 110, 0.6, 120, 255, 150, 0.8, 110, 200, 255, 1, 200, 120, 255), { };
                  Ou.Golden = vu(255, 246, 170, 255, 184, 0);
                  Ou.Silver = vu(255, 255, 255, 160, 176, 200);
                  Ou.Sakura = vu(255, 214, 236, 255, 110, 190);
                  Ou.GreatBloom = vu(205, 255, 230, 60, 225, 150);
                  Ou.Boss = vu(255, 190, 190, 255, 70, 70);
                  Ou.Monstrous = vu(228, 204, 255, 150, 90, 255);
                  Ou.Scrambled = vu(215, 255, 160, 40, 215, 170);
                  Ou.Rainbow = Mu;
                  Ou.Prismatic = Mu;
                  local Mu, Bu = vu(215, 245, 255, 80, 190, 255), { };
                  Bu.ETERNAL = wu(0, 196, 222, 255, 0.45, 246, 242, 255, 1, 214, 180, 255);
                  Bu.SECRET = wu(0, 240, 243, 250, 0.3, 120, 128, 146, 0.52, 30, 32, 42, 0.74, 110, 118, 136, 1, 248, 250, 255);
                  local _u = vu(255, 255, 255, 236, 240, 248);
                  local Zu = vu(255, 244, 190, 255, 196, 60);
                  local Pu, Fu = vu(235, 250, 255, 110, 200, 255), { };
                  Fu.Sort = Hu[1];
                  Fu.Spot = true;
                  Fu.Filter = "All";
                  local bu, ru, Im, Lm, um, jm, Dm, mm, zm, gm, Xm, Jm, Sm, am, Tm, em, fm, dm, pm, Wm, lm, Gm, Vm, Km = { }, { }, { }, { }, { }, 0, false, 0, 0, 0, 0;
                    local function hm(wm, ym) W("UICorner", { Parent = wm, CornerRadius = ju(ym, 0) });
                    return wm;
                  end;
                    local function wm(ym, im, km, Cm) return W("UIStroke", { Parent = ym, Color = im, Thickness = km, Transparency = Cm or 0, ApplyStrokeMode = pu.ApplyStrokeMode.Border });
                  end;
                    local function ym(im, km, Cm) return W("UIGradient", { Parent = im, Color = km, Rotation = Cm or 90 });
                  end;
                    local function im(km, Cm, vm, Nm, qm, tm, Ym, cm) cm = cm or { };
                    cm.Parent, cm.BackgroundTransparency, cm.Position, cm.Size = km, vm or 0, o(Nm, qm), o(tm, Ym);
                      if Cm then
                      cm.BackgroundColor3 = Cm;
                      cm.BorderSizePixel = 0;
                    end;
                    return W("Frame", cm);
                  end;
                    local function km(Cm, vm, Nm, qm, tm, Ym, cm, nm, sm) sm = sm or { };
                    sm.Parent, sm.AnchorPoint, sm.BackgroundTransparency, sm.Position, sm.Size, sm.ScaleType = Cm, x(vm, Nm), 1, o(qm, tm), o(Ym, cm), sm.ScaleType or pu.ScaleType.Fit;
                    sm.Image = nm;
                    return W("ImageLabel", sm);
                  end;
                    local function Cm(vm, Nm) Nm.Parent = vm;
                    Nm.AutoButtonColor = false;
                    Nm.Text = "";
                    return W("TextButton", Nm);
                  end;
                    local function vm(Nm, qm, tm, Ym, cm, nm) local sm = W("TextLabel", { Parent = Nm, BackgroundTransparency = 1, TextColor3 = Wu, TextTruncate = pu.TextTruncate.AtEnd, Text = "", FontFace = lu.RarityFont, Position = o(qm, tm), Size = o(Ym, cm) });
                      for Nm, qm in next, nm or { }, nil do
                      sm[Nm] = qm;
                    end;
                    W("UIStroke", { Parent = sm, Thickness = 1.5 });
                    return sm;
                  end;
                    local function Nm(qm, tm, Ym) return W("UIListLayout", { Parent = qm, FillDirection = pu.FillDirection.Horizontal, VerticalAlignment = tm and pu.VerticalAlignment.Center, HorizontalAlignment = Ym, SortOrder = Au, Padding = tm and ju(0, tm) });
                  end;
                    local function qm(tm, Ym) if tm.Text ~= Ym then
                    tm.Text = Ym;
                  end;
                end;
                  local function tm(Ym, cm) if Ym.Visible ~= cm then
                  Ym.Visible = cm;
                end;
              end;
                local function Ym(cm, nm) nm = Tu(6, fu(nm + 0.5));
                  if cm.TextSize ~= nm then
                  cm.TextSize = nm;
                  cm:FindFirstChildOfClass("UIStroke").Thickness = Tu(1, nm * 0.09);
                end;
                  if cm.AutomaticSize == pu.AutomaticSize.None then
                  local sm = cm:FindFirstChildOfClass("UITextSizeConstraint");
                    if sm then
                    else
                    sm = W("UITextSizeConstraint", { Parent = cm, MinTextSize = 1 });
                    cm.TextScaled = true;
                  end;
                    if sm.MaxTextSize ~= nm then
                    sm.MaxTextSize = nm;
                  end;
                end;
              end;
                  local function cm(nm, sm) for Em = 1, #sm, 2 do
                  Ym(sm[Em], nm * sm[Em + 1]);
                end;
              end;
                local function nm(sm) if Lm[sm] == nil then
                Lm[sm] = false;
                  pcall(function() local Em = X.Assets.UI.RarityGradients:FindFirstChild(sm);
                  local om = Em and(Em:IsA("UIGradient") and Em or Em:FindFirstChildWhichIsA("UIGradient", true));
                    if om then
                    Lm[sm] = om.Color;
                  end;
                end);
              end;
              return Lm[sm];
            end;
              local function Lm(sm, Em) local om, Qm = nm(Em), sm:FindFirstChild("EdgePaint");
                if not(om) then
                  if Qm then
                  Qm:Destroy();
                end;
                sm.Color = cu;
                return;
              end;
              sm.Color = Wu;
              sm.Transparency = 0;
              (Qm or W("UIGradient", { Parent = sm, Name = "EdgePaint", Rotation = 45 })).Color = om;
            end;
              local function nm(sm, Em, om) local Qm = sm:FindFirstChild("RarityPaint");
                if Qm then
                Qm:Destroy();
              end;
              W("UIGradient", { Parent = sm, Name = "RarityPaint", Color = Em, Rotation = om });
            end;
              local function sm(Em) local om = Bu[Em.Up] or Em.Tint;
                if om then
                return om;
              end;
              local Bu, om, Qm, Um = Em.Gradient, { }, { }, { };
                if Bu and(Bu:IsA("UIGradient")) then
                  for Am, Hm in ipairs(Bu.Color.Keypoints) do
                  Am = Hm.Value;
                    if Am.R * 0.299 + Am.G * 0.587 + Am.B * 0.114 >= 0.45 then
                    om[#om + 1] = Am;
                  end;
                end;
              end;
                if #om == 0 then
                om[1] = Em.Color;
              end;
              Bu = math.min(#om, 8);
                for Am = 1, Bu, 1 do
                Qm[Am] = om[math.clamp(fu((Am - 1) *(#om - 1) / Tu(Bu - 1, 1) + 1.5), 1, #om)]:Lerp(Wu, 0.36);
              end;
                if Bu == 1 then
                Qm[2] = Qm[1];
              end;
                for Bu, om in ipairs(Qm) do
                Um[Bu] = ColorSequenceKeypoint.new((Bu - 1) /(#Qm - 1), om);
              end;
              Em.Tint = zu(Um);
              return Em.Tint;
            end;
              local function Bu(Em, om) local Qm = Em.Keypoints;
                if om <= Qm[1].Time then
                return Qm[1].Value;
              end;
                for Em = 2, #Qm, 1 do
                local Um, Am = Qm[Em - 1], Qm[Em];
                  if om <= Am.Time then
                  Em = Am.Time - Um.Time;
                  return Um.Value:Lerp(Am.Value, Em > 0 and(om - Um.Time) / Em or 0);
                end;
              end;
              return Qm[#Qm].Value;
            end;
              local function Em(om, Qm, Um) local Am, Hm, xm = 90, Qm.Gradient;
                if Qm.Up == "SECRET" then
                xm = Um and _u or lu.SecretGradient;
                else
                  if Hm and(Hm:IsA("UIGradient")) then
                  xm, Am = Hm.Color, Hm.Rotation;
                  else
                  xm = zu(Qm.Color:Lerp(Wu, 0.35), Qm.Color);
                end;
                local _u = Um ==(math.cos(math.rad(Am)) < - 0.3 or math.sin(math.rad(Am)) < - 0.3) and 0.5 or 0;
                local Qm, Um = _u + 0.5, { ColorSequenceKeypoint.new(0, Bu(xm, _u)) };
                  for Hm, Hm in ipairs(xm.Keypoints) do
                    if Hm.Time > _u + 0.001 then
                      if Hm.Time < Qm - 0.001 then
                      Um[#Um + 1] = ColorSequenceKeypoint.new((Hm.Time - _u) /(Qm - _u), Hm.Value);
                    end;
                  end;
                end;
                Um[#Um + 1] = ColorSequenceKeypoint.new(1, Bu(xm, Qm));
                xm =(zu(Um));
              end;
              nm(om, xm, Am);
            end;
                local function zu(Bu, _u) local om, Qm = pcall(function() local Um = D[34];
                return Um.Rec.EggIcon(Bu);
              end);
                if om then
                  if type(Qm) == "string" then
                    if Qm ~= "" then
                    return Qm;
                  end;
                end;
              end;
              om = v(tostring(Bu.AssetCategory));
              return type(om) == "table" and type(om.Egg) == "table" and om.Egg.Icon and tostring(om.Egg.Icon) or _u.Icon or "";
            end;
              local function Bu(_u, ...) local om = D[22];
              local Qm = om("Rec", _u, ...);
              return type(Qm) == "number" and Qm or nil;
            end;
              local function _u() local om = D[34];
              local Qm = om.Egg;
                local Um, Am = pcall(function() local Hm = D[1];
                return Qm.ReadOwnerEggs(Hm.UserId);
              end);
                if Um then
                  if type(Am) ~= "table" then
                  return;
                end;
                else
                return;
              end;
              local Hm, xm, Rm = V(), { }, pairs;
                for Mm, Om in Rm(Am) do
                  if type(Om) == "table" then
                  local Am, Rm, Bm = Cu(Om.AssetCategory), tonumber(Om.AssetScale) or 0, Du(Om.Mutations);
                  Um = { Id = Mm, Info = Am, Scale = Rm, Weight = Bu("WeightKg", Om) or 0, Mutations = Bm, Income = ku(Am, Rm, Bm), Status = "Inventory", Remaining = 1 / 0, Percent = 0, EggIcon = zu(Om, Am) };
                    if Om.Placement ~= nil then
                    Am, om = pcall(Qm.IsReadyToHatch, Mm);
                      if Am and om then
                      Um.Status = "Ready";
                      Um.Remaining = 0;
                      Um.Percent = 100;
                      else
                      Um.Status = "Growing";
                      Rm = D[34];
                        if Rm.Rec then
                        Bm = D[34];
                          if Bm.Rec.GrowthSecondsRemaining then
                          local zu, om = Bu("GrowthSecondsRemaining", Om, Hm, Bu("GrowthSpeedMultiplier", Om) or 1) or 0, Bu("GrowthDuration", Om) or 0;
                          Um.Remaining = zu;
                            if om > 0 then
                            Um.Percent = math.clamp(fu((1 - zu / om) * 100), 0, 100);
                          end;
                        end;
                      end;
                    end;
                  end;
                  xm[#xm + 1] = Um;
                end;
              end;
              return xm;
            end;
              local function zu(Bu, om) if om == "" then
              return true;
            end;
            local Qm =((Bu.Info.Name .. " " .. Bu.Info.Rarity .. " " .. Bu.Status):lower());
              for Um, Um in ipairs(Bu.Mutations) do
              Qm ..= " " .. tostring(Um):lower();
            end;
            return Qm:find(om, 1, true) ~= nil;
          end;
            local function Bu(om, Qm, Um, Am) local Hm, xm = "";
              if #Qm > 0 then
              local Rm = { };
                for Mm, Om in ipairs(Qm) do
                  if Am then
                    if Mm >= Am then
                      if #Qm > Am then
                      Rm[Mm] = "+" .. #Qm - Am + 1;
                      break;
                    end;
                  end;
                end;
                Rm[Mm] = tostring(i[Om] or Om):gsub("%s*[Mm]utation$", ""):upper();
              end;
              Hm, xm = table.concat(Rm, Um or " + "), Ou[tostring(Qm[1])] or Mu;
              else
            end;
            qm(om, Hm);
              if xm then
                if om:GetAttribute("MutationKey") ~= Hm then
                om:SetAttribute("MutationKey", Hm);
                (om:FindFirstChild("MutationPaint") or W("UIGradient", { Parent = om, Name = "MutationPaint", Rotation = 90 })).Color = xm;
              end;
            end;
            return Hm ~= "";
          end;
            local function Mu(Ou, om, Qm, Um, Am, Hm) local xm = im(Ou, nil, 1, om, Qm, Um, Am);
              local function Ou(om, Qm) local Um = vm(xm, 0, 0, 0, 1, { AutomaticSize = Qu, LayoutOrder = om, TextTruncate = ou });
              ym(Um, Qm);
              return Um;
            end;
            return { Layout = Nm(xm, 8, Hm), Size = Ou(1, Zu), Weight = Ou(2, Pu) };
          end;
            local function Ou(Zu, Pu, om, Qm, Um) local Am = hm(im(Zu, L(8, 8, 12), 0.15, Pu, om, Qm, Um, { ClipsDescendants = true }), 0.5);
            wm(Am, qu, 1.5);
            Um = hm(im(Am, Wu, 0, 0, 0, 0, 1), 0.5);
            om = ym(Um, nu, 0);
            hm(im(Um, Wu, 0.78, 0, 0.08, 1, 0.34), 0.5);
            return { Fill = Um, Gradient = om, Text = vm(Am, 0, 0, 1, 1, { ZIndex = 3 }), Alpha = - 1 };
          end;
            local function Zu(Pu, om, Qm) return NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(Pu, om), NumberSequenceKeypoint.new(1, Qm) });
          end;
            local function Pu(om, Qm, Um, Am, Hm, xm) local Rm = W("UIGradient", { Parent = hm(im(om, tu, 0, 0, 0, 1, 1), Qm), Rotation = 90, Transparency = Zu(Um, Am, Hm) });
            km(om, 0, 0, 0, 0, 1, 1, "rbxassetid://90325592797235", { ImageColor3 = L(40, 40, 60), ImageTransparency = 0.88, ScaleType = pu.ScaleType.Tile, TileSize = o(0.34, xm) });
            return Rm;
          end;
            local function om(Qm, Um, Am, Hm, xm, Rm) local Mm = im(Um, tu, 0.45, 1, Am, Hm, xm, { AnchorPoint = x(1, 1) });
              if Rm then
              W("UIAspectRatioConstraint", { Parent = Mm });
            end;
            Qm.CornerBack, Qm.CornerStroke = hm(Mm, 0.5), wm(Mm, cu, 1, 0.5);
            Qm.Corner = km(Mm, 0.5, 0.5, 0.5, 0.5, 0.94, 0.94);
          end;
            local function Qm(Um) local Am = { };
            local Hm = hm(im(Tm, tu, 0.04, 0, 0, 0, 0, { LayoutOrder = Um, Visible = false }), 0.07);
            Am.Frame, Am.Stroke = Hm, wm(Hm, cu, 1.5);
            Am.Art = hm(im(Hm, Wu, 0.1, 0, 0, 1, 0.55), 0.12);
            Pu(Am.Art, 0.12, 0.45, 0.86, 0, 0.42);
            Am.Image = km(Hm, 0.5, 0, 0.5, 0.025, 0.92, 0.52);
            om(Am, Hm, 0.555, 0.27, 0.19, true);
            Um = hm(im(Hm, tu, 0.1, 0.04, 0.03, 0.25, 0.09), 0.35);
            W("UIStroke", { Parent = Um, Thickness = 1.5 });
            Am.Rank = vm(Um, 0, 0, 1, 1);
            Am.Mutation = vm(Hm, 0.96, 0.035, 0.64, 0.08, { AnchorPoint = x(1, 0), TextXAlignment = pu.TextXAlignment.Right });
            Am.Name = vm(Hm, 0.04, 0.565, 0.92, 0.085);
            Am.Rarity = vm(Hm, 0.04, 0.648, 0.92, 0.062);
            Am.Value = vm(Hm, 0.04, 0.712, 0.92, 0.088);
            ym(Am.Value, su);
            Am.Stats = Mu(Hm, 0.04, 0.8, 0.92, 0.075, pu.HorizontalAlignment.Center);
            Am.Progress = Ou(Hm, 0.06, 0.888, 0.88, 0.085);
            Am.Select = im(Hm, nil, 1, 0, 0, 1, 1, { Visible = false });
            hm(Am.Select, 0.07);
            Am.SelectStroke = wm(Am.Select, cu, 3);
            Lm(Am.SelectStroke, "Divine");
              Cm(Hm, { BackgroundTransparency = 1, Size = o(1, 1), ZIndex = 20 }).Activated:Connect(function() if Am.Id ~= nil then
              Jm, Vu = Am.Id, true;
            end;
          end);
          return Am;
        end;
          local function Um(Am) local Hm = Am.Stats;
          cm(gm, { Am.Rank, 0.062, Am.Mutation, 0.06, Am.Name, 0.078, Am.Rarity, 0.056, Am.Value, 0.082, Hm.Size, 0.062, Hm.Weight, 0.062, Am.Progress.Text, 0.062 });
          Hm.Layout.Padding = ju(0, Tu(4, fu(gm * 0.03)));
          Am.Stroke.Thickness, Am.SelectStroke.Thickness, Am.CornerStroke.Thickness = Tu(1.4, gm * 0.007), Tu(2.8, gm * 0.014), Tu(1, gm * 0.0035);
        end;
          local function Am(Hm, xm) local Rm, Mm, Om = xm.Info, tostring(xm.Id) .. "|" .. xm.Info.Category, false;
            if Hm.Key ~= Mm then
            Hm.Key = Mm;
            nm(Hm.Art, sm(Rm), 90);
            Em(Hm.Name, Rm, true);
            Em(Hm.Rarity, Rm, false);
            Lm(Hm.Stroke, Rm.Up == "DIVINE" and "Divine" or "Secret");
            Hm.Image.Image, Hm.Corner.Image = Rm.Icon or xm.EggIcon, xm.EggIcon;
            qm(Hm.Name, Rm.Name);
            qm(Hm.Rarity, Rm.Up);
            Om = true;
            else
          end;
          tm(Hm.CornerBack, xm.EggIcon ~= "" and Rm.Icon ~= nil);
          return Om;
        end;
          local function Lm(nm, sm) local Em, Hm, xm = nm.Progress, Ru[sm.Status], sm.Status == "Growing" and math.clamp(sm.Percent / 100, 0.04, 1) or 1;
          qm(nm.Value, "$" .. yu(sm.Income));
          qm(nm.Stats.Size,("x%.2f"):format(sm.Scale));
          qm(nm.Stats.Weight, iu(sm.Weight));
            if Em.Style ~= Hm then
            Em.Style = Hm;
            Em.Gradient.Color = Hm[1];
          end;
            if math.abs(xm - Em.Alpha) > 0.001 then
            Em.Alpha = xm;
            Em.Fill.Size = o(xm, 1);
          end;
          nm, Hm = Em.Text, sm.Status == "Ready" and "READY" or sm.Status ~= "Growing" and "IN BAG";
          qm(nm, Hm or sm.Remaining == 1 / 0 and "GROWING" or h(sm.Remaining) .. "  " .. sm.Percent .. "%");
        end;
          local function nm(sm, Em, Hm) sm.Id = Em.Id;
          tm(sm.Frame, true);
          Am(sm, Em);
          qm(sm.Rank, "#" .. Hm);
          Bu(sm.Mutation, Em.Mutations, "\10", 5);
          Hm = o(0.64, 0.07 * Tu(1, #Em.Mutations));
            if sm.Mutation.Size ~= Hm then
            sm.Mutation.Size = Hm;
          end;
          Lm(sm, Em);
          tm(sm.Select, Em.Id == Jm);
        end;
          local function sm() local Em = pm.Focus;
            if not Em or Km then
            return;
          end;
          Km = true;
          local Hm = tostring(Em.Id);
            pcall(function() if Em.Status == "Inventory" then
              if not(pcall(function() local xm = D[34];
              return xm.Egg.WearEggTool(Hm);
              end)) then
              local xm = D[9];
              xm("RF/EggWorld/AskWearTool", Hm);
            end;
            elseif Em.Status == "Ready" then
            local Em = D[75];
              if Em("RF/EggWorld/AskHatch", Hm) then
              task.wait(0.35);
              local Em = D[9];
              Em("RF/EggWorld/AskFinishHatch", Hm);
            end;
            else
            local Em = workspace:FindFirstChild("PlacedEggRenders");
            local xm;
            local Rm, Mm = ipairs, Em and Em:GetChildren() or { };
              for Em, Em in Rm(Mm) do
                if Em.Name:find(Hm, 1, true) or Em:GetAttribute("Uid") == Hm then
                xm = Em;
                break;
              end;
            end;
              Mm, Rm = pcall(function() return xm:IsA("Model") and xm:GetPivot() or xm.CFrame;
            end);
              if Mm then
              Gu = Rm.Position;
            end;
          end;
        end);
        Km, Vu = false, true;
      end;
        local function Gu(Km) pm = { };
        local Em, Hm, xm = hm(im(nil, tu, 0.04, 0, 0, 1, 1, { Visible = false }), 0.1), pm, pm;
        local Rm = wm(Em, cu, 1.5);
        Hm.Frame = Em;
        xm.Stroke = Rm;
        Rm = im(Em, Wu, 0.1, 0, 0, 0.3, 1);
        pm.Art = Rm;
        W("UIAspectRatioConstraint", { Parent = Rm, DominantAxis = pu.DominantAxis.Height });
        xm = pm;
        xm.Shade = Pu(hm(Rm, 0.1), 0.1, 0.5, 0.82, 0.25, 0.34);
        xm = pm;
        xm.Rays = km(Rm, 0.5, 0.5, 0.5, 0.46, 1.9, 1.9, "rbxassetid://109516122757226");
        km(Rm, 0.5, 0.5, 0.5, 0.9, 0.62, 0.14, "rbxassetid://10822615828", { ImageColor3 = L(20, 18, 34), ImageTransparency = 0.55, ScaleType = pu.ScaleType.Stretch });
        xm = pm;
        xm.Image = km(Rm, 0.5, 0.5, 0.5, 0.47, 0.9, 0.9);
        om(pm, Rm, 1, 0.31, 0.31);
        xm = im(Em, nil, 1, 0, 0, 0.6, 1);
        Rm, Hm = im(xm, nil, 1, 0, 0.03, 0.72, 0.2, { ClipsDescendants = true }), pm;
        Hm.Body, Hm.NameRow = xm, Rm;
        Nm(Rm, 10);
        Hm = pm;
        Hm.Name = vm(Rm, 0, 0, 0, 1, { AutomaticSize = Qu, LayoutOrder = 1, TextXAlignment = Eu });
        Hm = pm;
        Hm.NameLimit = W("UISizeConstraint", { Parent = Hm.Name, MaxSize = x(400, 400) });
        Hm = pm;
        Hm.Rarity = vm(Rm, 0, 0.235, 0, 1, { AutomaticSize = Qu, LayoutOrder = 2, TextTruncate = ou, TextXAlignment = Eu });
        Hm = pm;
        Hm.Mutation = vm(xm, 0, 0.235, 1, 0.12, { TextTruncate = ou, TextXAlignment = Eu });
        Hm = pm;
        Hm.Value = vm(xm, 0, 0.36, 1, 0.2, { TextXAlignment = Eu });
        ym(pm.Value, su);
        Hm = pm;
        Hm.Stats = Mu(xm, 0, 0.57, 1, 0.14);
        Rm = pm;
        Rm.Progress = Ou(xm, 0, 0.74, 1, 0.13);
        Rm = pm;
        Rm.Rank = vm(xm, 0, 0.885, 1, 0.11, { TextColor3 = Yu, TextXAlignment = Eu });
        Hm = Cm(xm, { AnchorPoint = x(1, 0), BackgroundColor3 = Wu, BorderSizePixel = 0, Position = o(1, 0.03), Size = o(0.26, 0.2), ZIndex = 20 });
        hm(Hm, 0.24);
        wm(Hm, qu, 1.5, 0.2);
        xm = pm;
        xm.ActionGradient = ym(Hm, nu);
        xm = pm;
        xm.ActionText = vm(Hm, 0.5, 0.5, 1.02, 1.12, { AnchorPoint = x(0.5, 0.5), TextTruncate = ou, ZIndex = 21 });
          local function pu() task.spawn(sm);
        end;
        Hm.Activated:Connect(pu);
        Sm:Attach(Em, Km);
      end;
        local function pu(nu, ou, Qu) local Mu = Fu.Spot and nu ~= nil;
        tm(pm.Frame, Mu);
        pm.Focus = Mu and nu or nil;
        local Ou = Mu and 7.6 or 0;
          if pm.Dock ~= Ou then
          pm.Dock = Ou;
          Sm:SetDock(Ou, { Gap = 0.35, Divider = false });
        end;
          if not(Mu) then
          return;
        end;
          if Am(pm, nu) then
          Mu = nu.Info.Up == "SECRET";
          pm.Shade.Transparency = Zu(0.5, Mu and 0.92 or 0.82, Mu and 0.72 or 0.25);
        end;
        Mu, Ou = Bu(pm.Mutation, nu.Mutations, nil, 6), pm.Rarity;
        tm(pm.Mutation, Mu);
        local Bu = Mu and pm.NameRow or pm.Body;
          if Ou.Parent ~= Bu then
          Ou.Parent, Ou.Size = Bu, o(0, Mu and 1 or 0.12);
        end;
        Lm(pm, nu);
        Bu = Ru[nu.Status];
          if pm.ActionStyle ~= Bu then
          nu = pm;
          nu.ActionStyle, nu.ActionGradient.Color = Bu, Bu[1];
          qm(pm.ActionText, Bu[2]);
        end;
        qm(pm.Rank,("#%d of %d eggs  by %s"):format(ou, Qu, Fu.Sort:lower()));
      end;
        local function nu(ou, Qu) if ou <= 0 then
        return;
        elseif Qu <= 0 then
        return;
        elseif mm == ou then
          if zm == Qu then
          return;
        end;
      end;
      mm, zm = ou, Qu;
      local Ru, Mu, Ou, Bu = Tu(8, fu(Qu * 0.7)), Tu(6, fu(Qu * 0.45)), Tu(4, fu(Qu * 0.25)), Tu(6, fu(ou * 0.012));
      local Zu, Pu, Lm, mm, zm, Km, sm = Ou * 2 + Bu, ou - Ou * 2 - Bu, am, am, pm.Frame, pm.Frame, U(Ou, Ou);
      local Em, om, Am = R(1, - Zu, 0, 0), U(Ou, Ou), R(1, - Zu, 1, - Ou * 2);
      Lm.Position = sm;
      mm.Size = Em;
      zm.Position = om;
      Km.Size = Am;
      ou = math.clamp(fu((Tu(1, Pu) + Ru) /(Qu * 8.2 + Ru)), 4, 6);
      sm = fu((Tu(1, Pu) - Ru *(ou - 1)) / ou);
      gm = fu(sm * 1.42);
      om, Am, Zu, Km, mm, Bu = Wm, Wm, lm, U(sm, gm), U(Ru, Ru), ju(0, Ru);
      om.CellSize = Km;
      Am.CellPadding = mm;
      Zu.Padding = Bu;
      zm, sm, mm, Em = em, Gm, fm, Vm;
      zm.Size, sm.Padding, mm.Size, Em.Padding = R(1, 0, 0, fu(Qu * 2.9)), ju(0, Mu), R(1, 0, 0, fu(Qu * 2.1)), ju(0, Mu);
        for Lm, Lm in ipairs(ru) do
        Lm.Frame.Size, Lm.Limit.MaxTextSize, Lm.Value:FindFirstChildOfClass("UIStroke").Thickness = R(Lm.Share, - math.ceil(Mu * 4 / 5), 1, 0), Tu(8, fu(Qu * 1.25)), Tu(1, Qu * 1.25 * 0.08);
        Ym(Lm.Caption, Qu * 0.74);
      end;
        for Lm, Lm in ipairs(Im) do
        Lm.Button.Size = R(0.25, - math.ceil(Mu * 3 / 4), 1, 0);
        Ym(Lm.Text, Qu * 0.92);
      end;
      Ym(dm, Qu * 0.72);
      Km = dm;
      Km.Size = R(1, 0, 0, fu(Qu * 1.5));
        for Mu, Mu in ipairs(bu) do
        Um(Mu);
      end;
      ou, mm, sm = 7.6 * Qu - Ou * 2, pm.Stats, pm.ActionText;
      Em = Tu(1, Pu - ou - Qu * 1.1);
      pm.Body.Position, pm.Body.Size, pm.NameLimit.MaxSize = U(ou + Qu * 0.7, 0), R(1, -(ou + Qu * 1.1), 1, 0), x(Tu(40, Em * 0.72 * 0.62), ou);
      Zu, Km, Am, Bu, Ru, Qu, zm, Ou = { }, pm.Name, pm.Mutation, pm.Rarity, pm.Value, mm.Size, mm.Weight, pm.Progress.Text;
      I:ly(Zu, 0, Km, 0.16, Am, 0.1, Bu, 0.1, Ru, 0.18, Qu, 0.105, zm, 0.105, Ou, 0.105, pm.Rank, 0.105);
      cm(ou, Zu);
      mm.Layout.Padding = ju(0, Tu(6, fu(ou * 0.05)));
      Ym(sm, math.min(ou * 0.2 * 0.52, Em * 0.26 / 7));
      sm:FindFirstChildOfClass("UIStroke").Thickness = Tu(1, sm.TextSize * 0.07);
      pm.Stroke.Thickness, pm.CornerStroke.Thickness = Tu(1.2, ou * 0.008), Tu(1, ou * 0.0045);
    end;
      local function x(R) Sm = R;
      am = W("Frame", { AutomaticSize = Uu, BackgroundTransparency = 1, Size = o(1, 0) });
      lm = W("UIListLayout", { Parent = am, SortOrder = Au });
      em = im(am, nil, 1, 0, 0, 0, 0, { LayoutOrder = 1 });
      Gm = Nm(em);
      fm = im(am, nil, 1, 0, 0, 0, 0, { LayoutOrder = 2 });
      Vm = Nm(fm);
      Tm = im(am, nil, 1, 0, 0, 1, 0, { AutomaticSize = Uu, LayoutOrder = 3 });
      Wm = W("UIGridLayout", { Parent = Tm, SortOrder = Au });
      dm = vm(am, 0, 0, 0, 0, { LayoutOrder = 4, TextColor3 = Yu });
      local o, ju = ipairs, { { s.egg, vu(255, 255, 255, 190, 200, 225), "EGGS" }, { s.egg, xu[2][3], "READY" }, { s.night, xu[3][3], "GROWING" }, { "rbxassetid://70598530577515", xu[4][3], "IN BAG" }, { s.money, su, "TOTAL / S" } };
        for vu, su in o(ju) do
        local ou = hm(im(em, tu, 0.12, 0, 0, 0, 0, { LayoutOrder = vu }), 0.22);
        wm(ou, cu, 1.2);
        km(ou, 0, 0.5, 0.04, 0.5, 0.28, 0.78, su[1]);
        local Qu = vm(ou, 0.33, 0.06, 0.65, 0.54, { TextScaled = true, TextXAlignment = Eu });
        ym(Qu, su[2]);
        ru[vu] = { Frame = ou, Value = Qu, Caption = vm(ou, 0.33, 0.58, 0.65, 0.36, { TextColor3 = Yu, TextXAlignment = Eu, Text = su[3] }), Share = vu == 5 and 0.28 or 0.18, Limit = W("UITextSizeConstraint", { Parent = Qu, MinTextSize = 6 }) };
      end;
        for vu, su in ipairs(xu) do
        o = Cm(fm, { BackgroundColor3 = Wu, BorderSizePixel = 0, LayoutOrder = vu });
        hm(o, 0.3);
        ju = { Key = su[1], Title = su[2], Button = o, Stroke = wm(o, cu, 1.2), Gradient = ym(o, su[3]), Text = vm(o, 0, 0, 1, 1) };
          o.Activated:Connect(function() Fu.Filter = su[1];
          Vu = true;
        end);
        Im[vu] = ju;
      end;
      Gu(R:Dock());
      R:Attach(am, R:Root());
        R:OnResize(function(o, o, R) pcall(nu, o, R);
      end);
    end;
      local function o() local R;
        task.spawn(function() local ju, Gu = pcall(_u);
          if ju then
          R = Gu;
        end;
      end);
        if R then
        um, R = R, R;
        else
        R = um;
      end;
      local ju, Gu, vu, nu, su = { All = #R, Ready = 0, Growing = 0, Inventory = 0 }, Fu.Sort, R, 0;
        for Eu, Eu in ipairs(vu) do
        ju[Eu.Status] += 1;
        nu, su = nu + Eu.Income, if su then
          if Eu.Income > su.Income then
          Eu
          else
          su
          else
          Eu;
        end;
          for Eu, ou in ipairs(xu) do
          qm(ru[Eu].Value, tostring(ju[ou[1]]));
        end;
        qm(ru[5].Value, "$" .. yu(nu));
          for nu, nu in ipairs(Im) do
          vu = Fu.Filter == nu.Key;
          qm(nu.Text, nu.Title .. "  " .. ju[nu.Key]);
            if nu.Active ~= vu then
            nu.Active, nu.Gradient.Enabled, nu.Button.BackgroundColor3, nu.Button.BackgroundTransparency, nu.Text.TextColor3, nu.Stroke.Color = vu, vu, vu and Wu or tu, vu and 0 or 0.15, vu and Wu or Yu, vu and qu or cu;
          end;
        end;
          table.sort(R, function(qu, tu) if Gu == Hu[2] then
            if qu.Info.RarityNumber ~= tu.Info.RarityNumber then
            return qu.Info.RarityNumber > tu.Info.RarityNumber;
          end;
        end;
          if Gu == Hu[3] then
            if qu.Remaining ~= tu.Remaining then
            return qu.Remaining < tu.Remaining;
          end;
        end;
          if qu.Income ~= tu.Income then
          return qu.Income > tu.Income;
        end;
        return tostring(qu.Id) < tostring(tu.Id);
      end);
      local Gu, qu, tu = Sm:Query():lower(), { }, R;
        for Yu, Yu in ipairs(tu) do
          if Fu.Filter == "All" or Yu.Status == Fu.Filter then
            if zu(Yu, Gu) then
            qu[#qu + 1] = Yu;
          end;
        end;
      end;
      ju, tu = R;
      vu = 0;
        for zu, Yu in ipairs(ju) do
          if Yu.Id == Jm then
          tu, vu = Yu, zu;
          break;
        end;
          if Yu == su then
          tu, vu = Yu, zu;
          else
        end;
      end;
      pu(tu, vu, #R);
      vu, ju = #qu, 0;
        for zu = 1, vu, 1 do
        tu = bu[zu];
          if tu then
          else
            if ju >= 12 then
            Vu = true;
            vu = zu - 1;
            break;
          end;
          ju += 1;
          tu = Qm(zu);
          bu[zu] = tu;
            if gm > 0 then
            Um(tu);
          end;
        end;
        nm(tu, qu[zu], zu);
      end;
        for zu = vu + 1, #bu, 1 do
        tm(bu[zu].Frame, false);
        bu[zu].Id = nil;
      end;
      ju, tu = dm, #R == 0 and "No eggs yet" or #qu > 0 and "";
      qm(ju, tu or Gu ~= "" and("No eggs match \"%s\""):format(Gu) or "No eggs in this filter");
      tm(dm, dm.Text ~= "");
    end;
    local R, ju = Xu["Egg Predictor"], Su.Predictor.page;
      R:Dropdown("Sort By", Hu, Hu[1], function(zu) if table.find(Hu, zu) then
      Fu.Sort = zu;
      Vu = true;
    end;
  end);
    R:Toggle("Preview Card", true, function(zu) Fu.Spot = zu == true;
    Vu = true;
  end);
    R:Surface({ Name = "Egg Predictor", Search = true, SearchPlaceholder = "Search eggs...", Layout = "free", OnSearch = function() Vu = true;
    end, Style = Nu(34), Build = function(R) x(R);
    Vu = true;
  end
  });
    d(e, function(x) local R = lu.IsShown(ju) and ju.AbsoluteSize.X > 0;
    local ju = R and am ~= nil and lu.IsShown(am);
      if ju then
        if not(Dm) then
        Vu = true;
      end;
    end;
    Dm = ju;
      if not(R) then
      return;
    end;
      if ju then
        if pm.Frame.Visible then
        Xm += x;
          if Xm >= 0.05 then
          pm.Rays.Rotation =(pm.Rays.Rotation + Xm * 6) % 360;
          Xm = 0;
        end;
      end;
    end;
    jm += x;
      if ju and Vu or jm >= 1 then
      jm = 0;
        if ju then
        Vu = false;
        pcall(o);
      end;
      pcall(Ku);
    end;
    hu();
  end);
end;
  do
  local o, x, R, ju, zu, Su, pu, Gu = "#9FB8FF", "#4DFF7A", "#FFC24D", "#FFFFFF", "#CDE7FF", "#FFDF8A", 2.9, 0.0909;
  local vu = lu.Paint;
  local qu = lu.Bold;
  local tu = lu.Escape;
  local Yu = lu.MutationText;
  local cu = lu.Separator();
  local nu, su, Eu, ou = wu(0, 255, 255, 255, 0.5, 222, 238, 255, 1, 255, 255, 255), 3.15, { 0, "#8F98A8", 0.3, "#C6CDDA", 0.85, "#FFFFFF", 1.45, "#7CFF9E", 1.9, "#4FE0FF", 2.85, "#6FA0FF", 3.8, "#C08BFF", 5.8, "#FF9A3D", 9.5, "#FF5C5C", 12, "#FFD34D", 20, "#FF4DE8" };
  local wu, Qu, Uu, Au, Hu, xu, Ru = { }, { }, { }, { }, 0, 0, 0.06;
  local Mu = - 1;
  local Ou = - 1;
  local Bu, _u, Zu, Pu, Fu, bu = - 1, 4, 3, false, 0;
  local ru, Im = 0.01, 150;
    local function Lm(um, jm) return qu(vu(um, jm));
  end;
    local function qu(um) return("%.2fx"):format(um);
  end;
    local function um(jm) return("%.2fx - %.2fx"):format(jm.Min, jm.Max);
  end;
    local function jm(Dm, mm) local zm = D[22];
    local gm = zm("Rec", "WeightKgForScale", Dm, mm);
    return type(gm) == "number" and gm > 0 and gm or nil;
  end;
    local function Dm(mm) return mm and cu .. vu(zu, iu(mm)) or "";
  end;
    local function mm(zm) local gm = "#FFFFFF";
      for Xm = 1, #Eu, 2 do
      gm = if zm + 0.001 >= Eu[Xm] then
      Eu[Xm + 1]
      else
      gm;
    end;
    return gm;
  end;
    local function Eu() if bu then
    local zm = bu;
    return zm;
  end;
    local zm, gm = pcall(function() local Xm = D[34];
    return(debug.getupvalues or getupvalues)(Xm.Rec.DrawAssetScale);
  end);
  local Xm, Jm = pairs, zm and type(gm) == "table" and gm or { };
    for Sm, am in Xm(Jm) do
      if type(am) == "table" then
        if type(am.SCALE_BANDS) == "table" then
        gm, Sm, zm = am.SCALE_BANDS, tonumber(am.SCALE_DOUBLING_ODDS) or ru, tonumber(am.SCALE_HARD_CAP) or Im;
        bu, ru, Im = gm, Sm, zm;
        break;
      end;
        if type(am[1]) == "table" then
          if am[1].min then
            if am[1].weight then
            bu = am;
            break;
          end;
        end;
      end;
    end;
  end;
    if not(bu) then
    gm = { 0.85, 1.05, 2000, 1.45, 1.55, 250, 1.9, 2.1, 125, 2.85, 3.15, 62.5, 3.8, 4.2, 31.25, 0.3, 0.45, 18, 0.1, 0.2, 5, 5.8, 6.2, 15.625, 9.5, 12.5, 3, 12, 17, 0.05, 20, 35, 1.0E-4 };
    bu = { };
    zm = #gm;
      for Xm = 1, zm, 3 do
      Jm = bu;
      Jm[#Jm + 1] = { min = gm[Xm], max = gm[Xm + 1], weight = gm[Xm + 2] };
    end;
  end;
  Jm = bu;
  return Jm;
end;
  local function bu(zm, gm, Xm) local Jm = D[22];
  local Sm = Jm("Fuse", "BandWeightBias", zm, gm, Xm);
    if type(Sm) == "number" then
    return Sm;
  end;
  Sm = 0.6931471805599453;
  return math.exp(math.log((zm[1] + zm[2] + zm[3]) / 3) / Sm *(math.log((gm + Xm) / 2) / Sm) * 0.6);
end;
  local function zm() local gm = D[67];
  local Xm = gm();
    if not(Xm) then
    return;
  end;
  local Jm, Sm, am, Tm = Du(Xm.FusionSlots), Du(Xm.Inventory), { }, Xm.FusionEggReward;
    for em = 1, 3, 1 do
    gm = Sm[Jm[em]];
      if type(gm) == "table" then
      am[#am + 1] = { Category = gm.Category, Scale = tonumber(gm.Scale) or 1, Mutations = Du(gm.Mutations), Raw = gm };
    end;
  end;
  return { Items = am, Locked = Xm.FusionLocked == true, Duration = tonumber(Xm.FusionDuration) or 0, Reward = Tm, Result = type(Tm) == "table" and type(Tm.Egg) == "table" and Tm.Egg or nil };
end;
  local function gm(Xm) local Jm = Xm.Get();
    if xu > 0 then
      if Jm.Text == tostring(Xm.Spec.Text or "") then
      return Jm;
    end;
  end;
  Pu = true;
end;
  local function Xm(Jm) local Sm = gm(Jm);
    if not(Sm) then
    return;
  end;
  local am, Tm = Sm.Size, Sm.TextWrapped;
  Sm.TextWrapped = false;
  Sm.Size = U(100000, Tu(1, am.Y.Offset));
  Jm = Sm.TextBounds.X;
  Sm.Size = am;
  Sm.TextWrapped = Tm;
    if Jm > 0 then
    am = xu;
    return Jm / am;
  end;
  Pu = true;
end;
  local function Jm(Sm, am) local Tm = gm(Sm);
    if not(Tm) then
    return;
  end;
  Sm = Tm.Size;
  Tm.Size = U(Tu(1, fu(am * xu + 0.5)), 100000);
  am = Tm.TextBounds.Y;
  Tm.Size = Sm;
    if am > 0 then
    Tm = xu;
    return am / Tm;
  end;
  Pu = true;
end;
  local function U(fu, gm, Sm, am, Tm) local em, fm = ou, { Parent = fu, X = gm, Width = Sm, Height = Sm, Corner = 0.35, Background = "#000000", BackgroundTransparency = am, StrokeThickness = Gu, StrokeTransparency = 0, ZIndex = Tm };
  return em:Image(fm);
end;
  local function fu(Gu, gm, Sm, am) local Tm, em = ou, { Parent = Gu, X = gm, Width = Sm, Height = 1.2, Scale = 1.2, Wrap = false, Gradient = nu, TextStrokeTransparency = 1, ZIndex = am };
  return Tm:Text(em);
end;
  local function Gu(nu, gm, Sm, am, Tm) local em, fm = ou, { Parent = nu, X = gm, Width = Sm, Height = 1.2, Scale = 0.936, Wrap = false, Font = lu.RarityFont, TextStrokeTransparency = 1, StrokeTransparency = 0.08, StrokeThickness = Tm, ZIndex = am };
  return em:Text(fm);
end;
  local function nu(gm, Sm) gm.Set({ Visible = Sm.Icon ~= nil, Image = Sm.Icon or "", StrokeColor = Sm.Color });
end;
  local function gm(Sm, am) local Tm = am.Up == "SECRET" and lu.SecretGradient or am.Gradient;
  Sm.Set({ Text = am.Up, Color = Tm ~= nil and Wu or am.Color, Gradient = Tm, GradientRotation = am.Up == "SECRET" and lu.SecretRotation or nil });
end;
  local function Wu(Sm) local am = ou:Frame({ Name = "Slot", Background = "#000000", BackgroundTransparency = 0.74, Corner = 0.35, Width = 1, Height = 1, Visible = false });
  local Tm, em = { Frame = am, Icon = U(am, 0.25, 2.3, 0.45), Name = fu(am, su, 1), Rarity = Gu(am, su, 1, nil, Ru) }, ou;
  Tm.Detail = em:Text({ Parent = am, X = su, Y = 1.2, Width = Tu(1, Hu - pu - 0.5), Height = 1, Wrap = true });
  Tm.Status = ou:Text({ Parent = am, Width = 1, Height = 1.2, Wrap = false, Align = "Right", Color = o });
  Qu[Sm] = Tm;
  return Tm;
end;
  local function Sm() if Hu <= 0 then
  return;
end;
Pu = false;
local am, Tm = Tu(1, Hu - 5.8), Xm(wu.Rarity);
  if Tm then
  Zu = Tm + 0.1;
end;
Tm = Xm(wu.Name);
  if Tm then
  _u = math.min(Tm + 0.1, Tu(1, am - Zu - 0.24));
end;
wu.Name.Set({ Width = _u });
local em, fm = wu.Rarity.Set, { X = 5.8 + _u + 0.24 };
fm.Width = Tu(0.5, math.min(Zu, am - _u - 0.24));
em(fm);
wu.Info.Set({ Width = am });
em, fm = Tu(1, Hu - pu - 0.5), 0;
  for pu, _u in ipairs(Au) do
    if _u.Handle then
    pu = _u.Gap and 0.5 or 0;
    Tm = Jm(_u.Handle, Hu);
      if Tm then
      _u.Height = Tm;
    end;
    am = Tu(1, _u.Height or 1);
    _u.Handle.Set({ Y = fm + pu, Width = Hu, Height = am });
    fm += am + 0.11 + pu;
    else
    local pu = _u.Slot;
    Tm = Jm(pu.Detail, em);
      if Tm then
      pu.DU = Tm;
    end;
    local _u = math.clamp(pu.DU or 1, 1, 4);
    Tm = Xm(pu.Status);
      if Tm then
      pu.SU = Tm + 0.23;
    end;
    local Zu = math.min(em * 0.42, Tu(2.73, pu.SU or 2.73));
    local Jm = Tu(1, em - Zu - 0.24);
    Tm = Xm(pu.Rarity);
      if Tm then
      pu.RU = Tm + 0.1;
    end;
    local am = math.min(pu.RU or 3, Jm * 0.5);
    Tm = Xm(pu.Name);
      if Tm then
      pu.NU = Tm + 0.1;
    end;
    local Xm, Tm = math.min(Tu(1, pu.NU or 4), Tu(1, Jm - am - 0.24)), Tu(_u + 1.2, 2.3) + 0.36;
    Jm =(Tm - _u - 1.2) / 2;
    pu.Frame.Set({ Y = fm, Width = Hu, Height = Tm });
    local dm, pm = pu.Icon.Set, { };
    pm.Y =(Tm - 2.3) / 2;
    dm(pm);
    pu.Name.Set({ Y = Jm, Width = Xm });
    pu.Rarity.Set({ X = su + Xm + 0.24, Y = Jm, Width = Tu(0.5, am) });
    pu.Detail.Set({ Y = Jm + 1.2, Width = em, Height = _u });
    pu.Status.Set({ X = su + em - Zu, Y = Jm, Width = Tu(0.5, Zu) });
    fm += Tm + 0.22;
  end;
end;
fm = Tu(1, fm);
  if math.abs(fm - Bu) > 0.01 then
  Bu = fm;
  ou:SetContentLines(fm);
end;
end;
  local function pu(su, Bu) local _u = su ~= nil;
  ou:SetDock(_u and 5 or 0, { Gap = 0.22 });
    for Zu, Zu in next, wu, nil do
    Zu.Set({ Visible = _u });
  end;
    if not(_u) then
    return;
  end;
  nu(wu.Icon, su);
  local Zu, Xm = wu.Name.Set, { };
  Xm.Text = tu(su.Name);
  Zu(Xm);
  gm(wu.Rarity, su);
  Zu, _u = Bu.Result, #Bu.Items;
  Xm = vu(ju,("Fusing %d of 3 pets"):format(_u));
    if Zu then
    Xm =(Lm(x, "Result locked in, claim it at the machine"));
    else
      if Bu.Reward then
      Xm =(Lm(x, "Fuse finished, claim your egg"));
      else
        if Bu.Locked then
        local Jm = Bu.Duration > 1000000000 and Bu.Duration - V() or 0;
        Xm = Lm(R, Jm > 0 and "Fusing" .. cu .. lu.FormatClock(Jm) or "Fusing");
        else
      end;
    end;
  end;
  local lu, Jm, am = Zu and(tonumber(Zu.AssetScale) or 1), wu.Info.Set, { };
  am.Text = Lm(x, yu(Zu and ku(su, lu, Zu.Mutations) or ku(su, Bu.Items[1].Scale, Bu.Items[1].Mutations))) .. "\10" .. vu(ju, Zu and("%.2fx fused egg"):format(lu) or("%d/3 loaded"):format(_u)) .. "\10" .. Xm;
  Jm(am);
end;
  Ku = function() if not(ou) then
  return;
end;
Fu = 2;
table.clear(Au);
local lu, Ku = 0, 0;
  local function su(Bu, _u) lu += 1;
  local Zu = Uu[lu];
    if Zu then
    else
    Zu = ou:Text({ Name = "Line", Width = 1, Height = 1, Wrap = true, Visible = false });
    Uu[lu] = Zu;
  end;
  Zu.Set({ Visible = true, Text = Bu });
  Au[#Au + 1] = { Handle = Zu, Gap = _u };
end;
  local function Bu(_u, Zu) su(Lm(Zu, _u), #Au > 0);
end;
  local function _u(Zu) su(vu(o, Zu));
end;
  local function Zu(Xm, Jm) su(vu(o, Xm) .. "  " .. Jm);
end;
  local function Xm(Jm) Zu("Species", Lm(Jm.Hex, "[" .. Jm.Up .. "]") .. " " .. Lm(ju, tu(Jm.Name)));
end;
local Jm = zm();
  if Jm then
    if Jm.Result then
    local zm = Jm.Result;
    local am, Tm, em = Cu(zm.AssetCategory), tonumber(zm.AssetScale) or 1, Du(zm.Mutations);
    pu(am, Jm);
    Bu("FUSE RESULT (CONFIRMED)", x);
    Xm(am);
    Zu("Size", Lm(mm(Tm), qu(Tm)) .. Dm(jm(zm.AssetCategory, Tm)));
    zm = Yu(em);
    Zu("Mutation", zm ~= "" and zm or vu(ju, "Normal"));
    Zu("Income", Lm(x, yu(ku(am, Tm, em))));
    _u("The server picks this egg when the fuse starts, it will not change");
    else
      if #Jm.Items == 0 then
      pu();
      su(Lm(ju, "Machine is empty"));
      _u("Load 3 pets of the same species to see the result odds");
      else
      local Du = Jm.Items;
      local zm, am = Du[1].Category, Cu(Du[1].Category);
      pu(am, Jm);
      Bu(("FUSE MACHINE STATUS (%d/3 PETS)"):format(#Du), ju);
      Xm(am);
        for Cu = 1, 3, 1 do
        local Xm, Jm = Du[Cu], Qu[Cu] or Wu(Cu);
        Jm.Frame.Set({ Visible = true });
        Jm.Status.Set({ Text = "SLOT " .. Cu });
          if Xm then
          nu(Jm.Icon, am);
          local Wu, nu = Jm.Name.Set, { };
          nu.Text = tu(am.Name);
          Wu(nu);
          gm(Jm.Rarity, am);
          local Wu, tu, nu = Yu(Xm.Mutations), Jm.Detail.Set, { };
          nu.Text = Lm(Su, qu(Xm.Scale)) .. Dm(jm(Xm.Category, Xm.Scale)) .. cu .. Lm(x, yu(ku(am, Xm.Scale, Xm.Mutations))) .. cu ..(Wu ~= "" and Wu or vu(o, "Normal"));
          tu(nu);
          else
          Jm.Icon.Set({ Visible = false });
          Jm.Name.Set({ Text = vu(o, "Empty") });
          Jm.Rarity.Set({ Text = "" });
          Jm.Detail.Set({ Text = vu(o, "Add a pet to this slot") });
        end;
        Au[#Au + 1] = { Slot = Jm };
        Ku = Cu;
      end;
      local Wu = 0;
        for Cu, Cu in ipairs(Du) do
        Wu += Cu.Scale;
      end;
      local Cu = Wu / #Du;
      Zu("Average Scale", Lm(Su, qu(Cu)) .. Dm(jm(zm, Cu)));
      Bu("PREDICTED SIZE PROBABILITIES", x);
        if #Du == 3 then
        local Su, Wu, qu, tu = { Du[1].Scale, Du[2].Scale, Du[3].Scale }, { }, { }, 0;
          for Yu, nu in ipairs(Eu()) do
          Yu = nu.weight * bu(Su, nu.min, nu.max);
          tu += Yu;
          local Eu, Au = #Wu + 1, { Min = nu.min, Max = nu.max, Weight = Yu };
          Au.Color, Wu[Eu] = mm(nu.min), Au;
        end;
          table.sort(Wu, function(Yu, nu) return Yu.Weight > nu.Weight;
        end);
          for Yu, nu in ipairs(Wu) do
          local Eu, Au, bu = tu > 0 and nu.Weight / tu * 100 or 0, jm(zm, nu.Min), jm(zm, nu.Max);
          Yu, Su = Lm(nu.Color, um(nu)), Au and bu;
          local nu, jm = Su and cu .. vu(zu, iu(Au) .. " - " .. iu(bu)) or "", Eu >= 10 and x or Eu >= 1 and R;
          su(Yu .. nu .. cu .. Lm(jm or o,(Eu >= 1 and "%.1f%%" or "%.3f%%"):format(Eu)));
        end;
        Zu("Size Doubling", Lm(R,("%.2f%%"):format(ru * 100)) .. vu(o,(" per roll, x2 again and again up to %dx"):format(Im)));
        local zu, iu = 0, 0;
          for Yu, nu in ipairs(Wu) do
          Su, Yu = tu > 0 and nu.Weight / tu or 0, Tu(nu.Max - nu.Min, 1.0E-9);
          local tu, Eu = math.clamp((nu.Max - Cu) / Yu, 0, 1), ru;
          zu += Su *(tu + Eu *(math.clamp((nu.Max - Cu / 2) / Yu, 0, 1) - tu));
          Yu =(nu.Min + nu.Max) / 2;
          nu, tu =(1 - ru) * ku(am, Yu), ru;
          Eu = tu * ku(am, math.min(Yu * 2, Im));
          iu = iu + Su *(nu + Eu);
        end;
        Bu("RESULT PREDICTION", ju);
        Zu("Bigger Than Average Input", Lm(zu >= 0.5 and x or R,("%.1f%%"):format(zu * 100)));
        Zu("Expected Income", Lm(x, yu(iu)));
        Zu("Mutation", vu(ju, "Normal, input mutations are not kept"));
          for ju, zu in ipairs(Du) do
          qu[ju] = zu.Raw;
        end;
        Su = D[22];
        local ju = Su("Fuse", "PriceFor", qu);
          if type(ju) == "number" then
          Zu("Fuse Cost", Lm(R,(yu(ju):gsub("/s$", ""))));
        end;
        Su = Wu[1];
          if Su then
          Zu("Estimated Value", Lm(x, yu(ku(am, Su.Min)) .. " ~ " .. yu(ku(am, Su.Max))) .. cu .. vu(o, "at ") .. Lm(Su.Color, um(Su)));
            for R, R in ipairs(Wu) do
            Su = if R.Max > Su.Max then
            R
            else
            Su;
          end;
          Zu("Best Case", Lm(Su.Color, um(Su)) .. "  " .. Lm(x, yu(ku(am, Su.Max))));
        end;
        else
        _u(("Load %d more of the same species to see the odds"):format(3 - #Du));
      end;
    end;
  end;
  else
  pu();
  su(Lm(o, "Fuse machine data is not available yet"));
end;
Bu = lu + 1;
  for o = Bu, #Uu, 1 do
  Uu[o].Set({ Visible = false });
end;
  for o = Ku + 1, #Qu, 1 do
  Qu[o].Frame.Set({ Visible = false });
end;
Sm();
Fu = 2;
end;
  hu = function() if Fu > 0 or Pu then
    if Fu > 0 then
    Fu -= 1;
  end;
  pcall(Sm);
end;
end;
  Xu["Fuse Predictor"]:Surface({ Name = "Fuse Predictor", Layout = "free", Style = Nu(42), Build = function(o) ou = o;
  o:SetDock(5, { Gap = 0.22, DividerColor = L(170, 174, 184) });
  local L = o:Dock();
  wu.Icon, wu.Name, wu.Rarity, wu.Info = U(L, nil, 5, 0.26, 8), fu(L, 5.8, nil, 9), Gu(L, 5.8, nil, 9), o:Text({ Parent = L, X = 5.8, Y = 1.2, Height = 3.8, Wrap = false, ZIndex = 9 });
    o:OnResize(function(L, L, U) if L == Mu then
      if U == Ou then
      return;
    end;
  end;
  local x, R = L / Tu(U, 1), 0.9 / Tu(o:TextSize(), 1);
  Mu, Ou, Hu, xu, Fu, Ru = L, U, x, U, 2, R;
  wu.Rarity.Set({ StrokeThickness = Ru });
    for L, L in ipairs(Qu) do
    L.Rarity.Set({ StrokeThickness = Ru });
  end;
end);
Vu = true;
end
});
end;
end)
