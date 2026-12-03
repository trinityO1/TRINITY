-- hub step 16  20_farm#7  (e107_91.lua line 8944, 8588 chars)
S("20_farm#7", function() local o = Lu({ name = "Favorite", gap = 3, pend = { } });
          local x = Xu["Auto Favorite"];
          local ju, zu, Tu = B("favTx", x:Text("Favorite Preview", "Favorite matches  -  0 pets")), { }, { };
          local fu = P(x, "Auto Favorite Pet", "fav", false, nil, "Favorite pets matching the rules below");
            x:Button("Favorite Pets Now", "Favorite", function() local pu = D[20];
            pu.favNow = "rules";
            o.at = 0;
          end, "Favorite matching pets once", "Done!", fu);
          local pu = D[25];
          pu.favMatch = "All picked rules";
            x:Dropdown("Favorite Rule", { "Match Any", "Match All" }, "Match All", function(Wu) local lu = D[25];
            lu.favMatch = Wu == "Match Any" and "Any picked rule" or "All picked rules";
          end, false, "Pass any check or all checks", fu);
          local Wu, lu = { "Off" }, D[20];
            for Gu, Gu in ipairs(lu.RNUM) do
            Wu[#Wu + 1] = Gu;
          end;
            x:Dropdown("Favorite Min Rarity", Wu, "Off", function(Gu) local Vu = D[20];
            zu.rar = Vu.minRar(Gu);
          end, false, "Favorite pets of the chosen rarity and every rarity above it (Off = skip)", fu);
          Wu = { "Any Mutation" };
            for Gu = 2, #U, 1 do
            Wu[#Wu + 1] = U[Gu];
          end;
            local function U(Gu) zu.any = table.find(Gu, "Any Mutation") ~= nil;
            zu.mut = A(Gu, R);
              if zu.mut then
              zu.mut["Any Mutation"] = nil;
                if not(next(zu.mut)) then
                zu.mut = nil;
              end;
            end;
          end;
          x:Dropdown("Favorite Mutations", Wu, { }, U, true, "Mutation check (empty = skip)", fu);
            x:Slider("Min Favorite Value", 0, 0, 0, function(R) zu.minV = R > 0 and R or nil;
          end, "log", nil, "Value check (0 = skip)", fu);
          lu = D[20];
            U, pu = lu.eggList, function(R) local Wu = D[20];
            Tu = Wu.names(R) or { };
          end;
          x:Dropdown("Always Favorite Species", U, { }, pu, true, "Always favorite these species", fu);
          P(x, "Auto Favorite Equipped", "favEq", false, nil, "Keep equipped pets favorited");
          P(x, "Auto Unfavorite Equipped", "unfav", false, nil, "Unfavorite equipped pets not in the rules");
            x:Button("Favorite Equipped Now", "Favorite", function() local U = D[20];
            U.favNow = "eq";
            o.at = 0;
          end, "Favorite all equipped pets once", "Done!");
            x:Button("Unfavorite Equipped Now", "Unfavorite", function() local U = D[20];
            U.favNow = "uneq";
            o.at = 0;
          end, "Unfavorite all equipped pets once", "Done!");
            o.on = function() local U = D[25];
            local x, R = U.fav;
              if x then
              R = x;
              else
              U = D[25];
              R = U.favEq;
            end;
            x = nil;
              if R then
              x = R;
              else
              U = D[25];
              x = U.unfav;
            end;
            R = nil;
              if x then
              R = x;
              else
              U = D[20];
              R = U.favNow ~= nil;
            end;
            return R or(au("Farm"));
          end;
            local function U(x) local R, fu, pu = Tu, x.n;
              if fu then
              pu = fu;
              else
              local Wu = D[74];
              pu = Wu(x.cat);
            end;
              if R[pu] then
              return true;
            end;
            fu, pu = 0, 0;
              if zu.rar then
              fu, pu = 1, pu +(zu.rar[x.r] and 1 or 0);
              else
            end;
              if zu.mut or zu.any then
              fu += 1;
              local Wu, lu = zu.any and #x.m > 0;
                if Wu then
                lu = Wu;
                else
                R = zu.mut;
                  if R then
                  local Wu = D[70];
                  lu = Wu({ mut = zu.mut }, x);
                  else
                  lu = R;
                end;
              end;
              pu = pu +(lu and 1 or 0);
              else
            end;
            R = zu.minV;
              if R then
                if R > 0 then
                local Wu, lu = fu + 1, pu +(x.v >= zu.minV and 1 or 0);
                fu, pu = Wu, lu;
                else
              end;
              else
            end;
            R, x = fu > 0;
              if R then
              local Wu = D[25];
              x = Wu.favMatch == "Any picked rule" and pu > 0 or pu == fu;
              else
              x = R;
            end;
            return x;
          end;
            o.fn = function() local x = D[67];
            local R = x();
              if not(R) then
              return;
            end;
            local fu, pu, Wu = N(R), zu.rar or zu.mut or zu.any or(zu.minV or 0) > 0 or next(Tu) ~= nil, D[20];
            local zu, Tu = Wu.favNow, D[20];
            Tu.favNow = nil;
            local lu, Gu, Vu, Ku, hu, wu = next, type(R.Inventory) == "table" and R.Inventory or { }, 0, 0, 0, 0;
              for yu, iu in lu, Gu, nil do
                if type(iu) == "table" then
                  if U(Y(iu)) then
                  x = Vu + 1;
                  Vu, Ku = x, if iu.IsFavorite then
                  Ku
                  else
                  Ku + 1;
                  else
                end;
                else
              end;
              hu = if type(iu) == "table" then
                if iu.IsFavorite then
                hu + 1
                else
                hu
                else
                hu;
                  if wu >= 25 then
                  break;
                end;
                  if type(iu) == "table" then
                    if(o.pend[yu] or 0) < os.clock() then
                    Tu = D[25];
                    Wu, R =(Tu.favEq or zu == "eq") and fu[yu];
                      if Wu then
                      R = Wu;
                      else
                      local x = D[25];
                      local Tu, Wu = x.fav;
                        if Tu then
                        Wu = Tu;
                        else
                        x = D[25];
                        Wu = x.unfav;
                      end;
                      R =(Wu or zu == "rules") and U(Y(iu));
                    end;
                    local U;
                    local x = iu.IsFavorite;
                    local Tu, Wu = not x;
                      if x then
                      Wu = Tu;
                      else
                      local Tu = D[25];
                      local lu =(Tu.favEq or zu == "eq") and fu[yu];
                        if lu then
                        Wu = lu;
                        else
                        Tu = D[25];
                        Wu =(Tu.fav or zu == "rules") and R;
                      end;
                    end;
                      if Wu then
                      U = true;
                      else
                        if iu.IsFavorite then
                          if fu[yu] then
                            if zu == "uneq" then
                            U = false;
                            else
                            x = D[25];
                            U = if x.unfav then
                              if pu then
                                if R then
                                U
                                else
                                false
                                else
                                U
                                else
                                U;
                              end;
                              else
                            end;
                            else
                          end;
                        end;
                          if U ~= nil then
                          Wu = wu + 1;
                          o.pend[yu] = os.clock() + 4;
                          l("RE/PetSatchel/WriteFavourite", yu, U);
                          task.wait(0.12);
                          wu = Wu;
                          else
                        end;
                        else
                      end;
                      else
                    end;
                  end;
                  ju(("Favorite matches  -  %d pets, %d to mark  |  %d favorited"):format(Vu, Ku, hu));
                end;
              end)
