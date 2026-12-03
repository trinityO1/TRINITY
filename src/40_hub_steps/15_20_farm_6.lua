-- hub step 15  20_farm#6  (e107_91.lua line 8820, 5573 chars)
S("20_farm#6", function() local o, x, ju = Lu({ name = "Sell", gap = 5, info = true }), Xu["Auto Sell"], { "Rarity Only", "Value Only", "Rarity And Value", "Rarity Or Value" };
            local function zu(Tu, fu, pu, Wu) local lu = { rule = "Rarity And Value", mx = pu };
            local Gu, Vu = x:Text(Tu .. " Sell Preview", Tu .. " matches  -  0 " .. Tu:lower() .. "s"), P(x, "Auto Sell " .. Tu, fu, false, nil, Wu);
                x:Button("Sell " .. Tu .. "s Now", "Sell", function() task.spawn(function() local Ku = D[20];
                local hu, wu = Ku.sellRun(fu == "sellPets" and "pets" or "eggs");
                c("Sold",(fu == "sellPets" and hu or wu) .. " " .. Tu:lower() .. "(s)");
              end);
            end, Tu == "Egg" and "Sell matching eggs once" or nil, "Sold!", Vu);
              local Ku, hu = Tu .. " Rule", function(wu) lu.rule = wu;
            end;
            x:Dropdown("Sell " .. Ku, ju, "Rarity And Value", hu, false, "Which checks must pass to sell", Vu);
            hu, Wu = Tu .. " Max Rarity", D[20];
            local ju, wu = Wu.RNUM, D[20];
            Ku, Wu = wu.RNUM[pu];
              if Ku then
              Wu = Ku;
              else
              wu = D[20];
              Wu = wu.RNUM[1];
            end;
              local function wu(yu) local iu = D[20];
              lu.mx = iu.RIDX[yu] or pu;
            end;
            Ku = Tu:lower() .. "s at or below this rarity";
            x:Dropdown(hu, ju, Wu, wu, false, "Sell " .. Ku, Vu);
              x:Slider(Tu .. " Sell Value", 0, 0, 0, function(pu) lu.v = pu;
            end, "log", nil, "Sell " .. Tu:lower() .. "s worth less than this (0 = off)", Vu);
            P(x, "Keep Mutated " .. Tu .. "s", fu .. "Keep", Tu ~= "Egg", nil, "Never sell mutated " .. Tu:lower() .. "s", Vu);
              wu, hu, Ku, ju, Wu = "Blacklist Sell " .. Tu .. "s", D[20], D[20].eggList, function(fu) local pu = D[20];
              lu.no = pu.names(fu);
            end, Tu:lower() .. "s are never sold";
            x:Dropdown(wu, Ku, { }, ju, true, "These " .. Wu, Vu);
            return lu, Gu;
          end;
          local x, ju = zu("Pet", "sellPets", 3);
          local Tu, fu = zu("Egg", "sellEggs", 7, "Sell bag eggs matching the rules below");
            local function pu(Wu, lu, Gu) local Vu, Ku = { }, ipairs;
              for hu, wu in Ku(Wu) do
              local Wu, Ku = wu.r <=(lu.mx or 0),(lu.v or 0) > 0 and wu.v < lu.v;
              hu = lu.rule == "Value Only" and Ku or lu.rule == "Rarity And Value" and Wu and(Ku or(lu.v or 0) <= 0) or lu.rule == "Rarity Or Value" and(Wu or Ku) or lu.rule == "Rarity Only" and Wu;
                if hu then
                  if not(lu.no and lu.no[wu.n]) then
                  Wu = D[25];
                    if Wu[Gu] then
                      if not(#wu.m > 0) then
                      Vu[#Vu + 1] = wu.uid;
                    end;
                    else
                    Vu[#Vu + 1] = wu.uid;
                  end;
                end;
              end;
            end;
            return Vu;
          end;
            local function Wu(lu) local Gu = D[67];
            local Vu = Gu();
              if not(Vu) then
              return 0, 0;
            end;
            Gu = D[68];
            local Ku, hu = Gu(Vu);
            local wu, yu = pu(Ku, x, "sellPetsKeep"), pu(hu, Tu, "sellEggsKeep");
            local x = #wu;
            local Tu, pu, iu, ku = #yu, 0, 0;
            hu = Q();
              pcall(function() ku = require(X.Shared.Util.AssetItems);
            end);
              for Cu, vu in ipairs(wu) do
              Gu = Vu.Inventory[vu];
              vu, Cu = pcall(ku.SalePrice, Gu);
              pu += vu and tonumber(Cu) or Y(Gu).v * 100;
            end;
            Gu = ipairs;
              for ku, Cu in Gu(yu) do
              Ku, Vu, ku = D[34], pcall(D[34].Rec.SellPrice, hu[Cu]);
              iu += Vu and tonumber(ku) or 0;
            end;
              local function Vu(Ku) local ku = { "", "K", "M", "B", "T", "Qa", "Qi" };
              local Cu = 1;
                while math.abs(Ku) >= 1000 and Cu < #ku do
                Ku, Cu = Ku / 1000, Cu + 1;
              end;
              return(Cu == 1 and "$%.0f%s" or "$%.2f%s"):format(Ku, ku[Cu]);
            end;
              O("sellTx", function() ju:Set(("Pet matches  -  %d pets for %s"):format(x, Vu(pu)));
              fu:Set(("Egg matches  -  %d eggs for %s"):format(Tu, Vu(iu)));
            end);
              if lu then
                if lu == "pets" then
                yu = { };
                else
                wu = { };
              end;
              else
              hu, Gu = D[25], D[25];
              wu, yu = if hu.sellPets then
              wu
              else
              { }, if Gu.sellEggs then
              yu
              else
              { };
            end;
              for x = 1, math.max(#wu, #yu), 50 do
              l("RE/PetSatchel/SellSelection", { Eggs = { table.unpack(yu, x, math.min(x + 49, #yu)) }, Assets = { table.unpack(wu, x, math.min(x + 49, #wu)) } });
              task.wait(0.3);
            end;
            return #wu, #yu;
          end;
            o.on = function() local x = D[25];
            local ju, Tu = x.sellPets;
              if ju then
              Tu = ju;
              else
              x = D[25];
              Tu = x.sellEggs;
            end;
            return Tu or(au("Farm"));
          end;
          o.fn = Wu;
          zu = D[20];
          zu.sellRun = Wu;
        end)
