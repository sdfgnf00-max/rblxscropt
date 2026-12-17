--[[
 .____                  ________ ___.    _____                           __                
 |    |    __ _______   \_____  \\_ |___/ ____\_ __  ______ ____ _____ _/  |_  ___________ 
 |    |   |  |  \__  \   /   |   \| __ \   __\  |  \/  ___// ___\\__  \\   __\/  _ \_  __ \
 |    |___|  |  // __ \_/    |    \ \_\ \  | |  |  /\___ \\  \___ / __ \|  | (  <_> )  | \/
 |_______ \____/(____  /\_______  /___  /__| |____//____  >\___  >____  /__|  \____/|__|   
         \/          \/         \/    \/                \/     \/     \/                   
          \_Welcome to LuaObfuscator.com   (Alpha 0.10.9) ~  Much Love, Ferib 

]]--

local obf_stringchar = string.char;
local obf_stringbyte = string.byte;
local obf_stringsub = string.sub;
local obf_bitlib = bit32 or bit;
local obf_XOR = (obf_bitlib and obf_bitlib.bxor) or function(a, b)
	a, b = a % 4294967296, b % 4294967296;
	local result, power = 0, 1;
	while (a > 0) or (b > 0) do
		local left, right = a % 2, b % 2;
		if (left ~= right) then
			result = result + power;
		end
		a, b, power = (a - left) / 2, (b - right) / 2, power * 2;
	end
	return result;
end;
local obf_tableconcat = table.concat;
local obf_tableinsert = table.insert;
local function LUAOBFUSACTOR_DECRYPT_STR_0(LUAOBFUSACTOR_STR, LUAOBFUSACTOR_KEY)
	local result = {};
	for i = 1, #LUAOBFUSACTOR_STR do
		obf_tableinsert(result, obf_stringchar(obf_XOR(obf_stringbyte(obf_stringsub(LUAOBFUSACTOR_STR, i, i + 1)), obf_stringbyte(obf_stringsub(LUAOBFUSACTOR_KEY, 1 + (i % #LUAOBFUSACTOR_KEY), 1 + (i % #LUAOBFUSACTOR_KEY) + 1))) % 256));
	end
	return obf_tableconcat(result);
end
local StrToNumber = tonumber;
local Byte = string[LUAOBFUSACTOR_DECRYPT_STR_0("\211\218\207\32", "\126\177\163\187\69\134\219\167")];
local Char = string[LUAOBFUSACTOR_DECRYPT_STR_0("\32\197\43\215", "\156\67\173\74\165")];
local Sub = string[LUAOBFUSACTOR_DECRYPT_STR_0("\39\162\75", "\38\84\215\41\118\220\70")];
local Subg = string[LUAOBFUSACTOR_DECRYPT_STR_0("\87\5\55\16", "\158\48\118\66\114")];
local Rep = string[LUAOBFUSACTOR_DECRYPT_STR_0("\185\33\0", "\155\203\68\112\86\19\197")];
local Concat = table[LUAOBFUSACTOR_DECRYPT_STR_0("\69\210\56\255\65\108", "\152\38\189\86\156\32\24\133")];
local Insert = table[LUAOBFUSACTOR_DECRYPT_STR_0("\245\89\180\67\238\67", "\38\156\55\199")];
local LDExp = math[LUAOBFUSACTOR_DECRYPT_STR_0("\164\121\121\48\3", "\35\200\29\28\72\115\20\154")];
local GetFEnv = getfenv or function()
	return _ENV;
end;
local Setmetatable = setmetatable;
local PCall = pcall;
local Select = select;
local Unpack = unpack or table[LUAOBFUSACTOR_DECRYPT_STR_0("\12\177\193\222\142\39", "\84\121\223\177\191\237\76")];
local ToNumber = tonumber;
local function VMCall(ByteString, vmenv, ...)
	local DIP = 1;
	local repeatNext;
	ByteString = Subg(Sub(ByteString, 5), LUAOBFUSACTOR_DECRYPT_STR_0("\245\24", "\161\219\54\169\192\90\48\80"), function(byte)
		if ((Byte(byte, 2) == 81) or (4593 <= 2672)) then
			local FlatIdent_1CFC3 = 0;
			while true do
				if (FlatIdent_1CFC3 == 0) then
					repeatNext = StrToNumber(Sub(byte, 1, 1));
					return "";
				end
			end
		else
			local a = Char(StrToNumber(byte, 16));
			if (repeatNext or (1168 > 3156)) then
				local FlatIdent_45CCF = 0;
				local b;
				while true do
					if (FlatIdent_45CCF == 1) then
						return b;
					end
					if (FlatIdent_45CCF == 0) then
						b = Rep(a, repeatNext);
						repeatNext = nil;
						FlatIdent_45CCF = 1;
					end
				end
			else
				return a;
			end
		end
	end);
	local function gBit(Bit, Start, End)
		if End then
			local Res = (Bit / (2 ^ (Start - 1))) % (2 ^ (((End - 1) - (Start - 1)) + 1));
			return Res - (Res % 1);
		else
			local FlatIdent_7126A = 0;
			local Plc;
			while true do
				if (FlatIdent_7126A == 0) then
					Plc = 2 ^ (Start - 1);
					return (((Bit % (Plc + Plc)) >= Plc) and 1) or 0;
				end
			end
		end
	end
	local function gBits8()
		local FlatIdent_12703 = 0;
		local a;
		while true do
			if (FlatIdent_12703 == 0) then
				a = Byte(ByteString, DIP, DIP);
				DIP = DIP + 1;
				FlatIdent_12703 = 1;
			end
			if (FlatIdent_12703 == 1) then
				return a;
			end
		end
	end
	local function gBits16()
		local FlatIdent_79729 = 0;
		local a;
		local b;
		while true do
			if (FlatIdent_79729 == 1) then
				return (b * 256) + a;
			end
			if (0 == FlatIdent_79729) then
				a, b = Byte(ByteString, DIP, DIP + 2);
				DIP = DIP + 2;
				FlatIdent_79729 = 1;
			end
		end
	end
	local function gBits32()
		local FlatIdent_475BC = 0;
		local a;
		local b;
		local c;
		local d;
		while true do
			if (FlatIdent_475BC == 0) then
				a, b, c, d = Byte(ByteString, DIP, DIP + 3);
				DIP = DIP + 4;
				FlatIdent_475BC = 1;
			end
			if (FlatIdent_475BC == 1) then
				return (d * 16777216) + (c * 65536) + (b * 256) + a;
			end
		end
	end
	local function gFloat()
		local Left = gBits32();
		local Right = gBits32();
		local IsNormal = 1;
		local Mantissa = (gBit(Right, 1, 20) * (2 ^ 32)) + Left;
		local Exponent = gBit(Right, 21, 31);
		local Sign = ((gBit(Right, 32) == 1) and -1) or 1;
		if (Exponent == 0) then
			if (Mantissa == 0) then
				return Sign * 0;
			else
				local FlatIdent_43862 = 0;
				while true do
					if (0 == FlatIdent_43862) then
						Exponent = 1;
						IsNormal = 0;
						break;
					end
				end
			end
		elseif (Exponent == 2047) then
			return ((Mantissa == 0) and (Sign * (1 / 0))) or (Sign * NaN);
		end
		return LDExp(Sign, Exponent - 1023) * (IsNormal + (Mantissa / (2 ^ 52)));
	end
	local function gString(Len)
		local FlatIdent_8F047 = 0;
		local Str;
		local FStr;
		while true do
			if (2 == FlatIdent_8F047) then
				FStr = {};
				for Idx = 1, #Str do
					FStr[Idx] = Char(Byte(Sub(Str, Idx, Idx)));
				end
				FlatIdent_8F047 = 3;
			end
			if (FlatIdent_8F047 == 1) then
				Str = Sub(ByteString, DIP, (DIP + Len) - 1);
				DIP = DIP + Len;
				FlatIdent_8F047 = 2;
			end
			if (FlatIdent_8F047 == 3) then
				return Concat(FStr);
			end
			if (FlatIdent_8F047 == 0) then
				Str = nil;
				if (not Len or (572 > 4486)) then
					local FlatIdent_7F35E = 0;
					while true do
						if (FlatIdent_7F35E == 0) then
							Len = gBits32();
							if ((1404 == 1404) and (Len == 0)) then
								return "";
							end
							break;
						end
					end
				end
				FlatIdent_8F047 = 1;
			end
		end
	end
	local gInt = gBits32;
	local function _R(...)
		return {...}, Select("#", ...);
	end
	local function Deserialize()
		local Instrs = {};
		local Functions = {};
		local Lines = {};
		local Chunk = {Instrs,Functions,nil,Lines};
		local ConstCount = gBits32();
		local Consts = {};
		for Idx = 1, ConstCount do
			local FlatIdent_A9A3 = 0;
			local Type;
			local Cons;
			while true do
				if (FlatIdent_A9A3 == 0) then
					Type = gBits8();
					Cons = nil;
					FlatIdent_A9A3 = 1;
				end
				if (1 == FlatIdent_A9A3) then
					if ((Type == 1) or (3748 < 2212)) then
						Cons = gBits8() ~= 0;
					elseif (Type == 2) then
						Cons = gFloat();
					elseif ((Type == 3) or (1180 == 2180)) then
						Cons = gString();
					end
					Consts[Idx] = Cons;
					break;
				end
			end
		end
		Chunk[3] = gBits8();
		for Idx = 1, gBits32() do
			local FlatIdent_437D4 = 0;
			local Descriptor;
			while true do
				if (FlatIdent_437D4 == 0) then
					Descriptor = gBits8();
					if (gBit(Descriptor, 1, 1) == 0) then
						local FlatIdent_94BA0 = 0;
						local Type;
						local Mask;
						local Inst;
						while true do
							if (FlatIdent_94BA0 == 1) then
								Inst = {gBits16(),gBits16(),nil,nil};
								if ((4090 < 4653) and (Type == 0)) then
									Inst[3] = gBits16();
									Inst[4] = gBits16();
								elseif (Type == 1) then
									Inst[3] = gBits32();
								elseif (Type == 2) then
									Inst[3] = gBits32() - (2 ^ 16);
								elseif ((Type == 3) or (2652 < 196)) then
									local FlatIdent_95405 = 0;
									while true do
										if (FlatIdent_95405 == 0) then
											Inst[3] = gBits32() - (2 ^ 16);
											Inst[4] = gBits16();
											break;
										end
									end
								end
								FlatIdent_94BA0 = 2;
							end
							if (FlatIdent_94BA0 == 3) then
								if (gBit(Mask, 3, 3) == 1) then
									Inst[4] = Consts[Inst[4]];
								end
								Instrs[Idx] = Inst;
								break;
							end
							if (0 == FlatIdent_94BA0) then
								Type = gBit(Descriptor, 2, 3);
								Mask = gBit(Descriptor, 4, 6);
								FlatIdent_94BA0 = 1;
							end
							if (FlatIdent_94BA0 == 2) then
								if ((4135 < 4817) and (gBit(Mask, 1, 1) == 1)) then
									Inst[2] = Consts[Inst[2]];
								end
								if (gBit(Mask, 2, 2) == 1) then
									Inst[3] = Consts[Inst[3]];
								end
								FlatIdent_94BA0 = 3;
							end
						end
					end
					break;
				end
			end
		end
		for Idx = 1, gBits32() do
			Functions[Idx - 1] = Deserialize();
		end
		return Chunk;
	end
	local function Wrap(Chunk, Upvalues, Env)
		local Instr = Chunk[1];
		local Proto = Chunk[2];
		local Params = Chunk[3];
		return function(...)
			local Instr = Instr;
			local Proto = Proto;
			local Params = Params;
			local _R = _R;
			local VIP = 1;
			local Top = -1;
			local Vararg = {};
			local Args = {...};
			local PCount = Select("#", ...) - 1;
			local Lupvals = {};
			local Stk = {};
			for Idx = 0, PCount do
				if (Idx >= Params) then
					Vararg[Idx - Params] = Args[Idx + 1];
				else
					Stk[Idx] = Args[Idx + 1];
				end
			end
			local Varargsz = (PCount - Params) + 1;
			local Inst;
			local Enum;
			while true do
				local FlatIdent_2FD19 = 0;
				while true do
					if (FlatIdent_2FD19 == 0) then
						Inst = Instr[VIP];
						Enum = Inst[1];
						FlatIdent_2FD19 = 1;
					end
					if (FlatIdent_2FD19 == 1) then
						if ((272 == 272) and (Enum <= 75)) then
							if ((100 <= 3123) and (Enum <= 37)) then
								if (Enum <= 18) then
									if ((Enum <= 8) or (1369 > 4987)) then
										if ((Enum <= 3) or (863 >= 4584)) then
											if ((Enum <= 1) or (724 >= 1668)) then
												if (Enum > 0) then
													Stk[Inst[2]] = Stk[Inst[3]] - Inst[4];
												else
													Stk[Inst[2]] = Stk[Inst[3]][Stk[Inst[4]]];
												end
											elseif (Enum == 2) then
												Stk[Inst[2]] = Stk[Inst[3]];
											else
												local FlatIdent_9147D = 0;
												local A;
												while true do
													if (FlatIdent_9147D == 0) then
														A = Inst[2];
														Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
														break;
													end
												end
											end
										elseif ((428 < 1804) and (Enum <= 5)) then
											if ((Enum > 4) or (3325 > 4613)) then
												local A = Inst[2];
												Stk[A] = Stk[A](Unpack(Stk, A + 1, Inst[3]));
											elseif (Stk[Inst[2]] or (4950 <= 4553)) then
												VIP = VIP + 1;
											else
												VIP = Inst[3];
											end
										elseif (Enum <= 6) then
											local FlatIdent_6A83E = 0;
											local A;
											while true do
												if (FlatIdent_6A83E == 0) then
													A = Inst[2];
													Stk[A] = Stk[A](Stk[A + 1]);
													break;
												end
											end
										elseif ((2665 <= 3933) and (Enum > 7)) then
											Stk[Inst[2]] = Inst[3] ^ Stk[Inst[4]];
										else
											Stk[Inst[2]] = Stk[Inst[3]] - Stk[Inst[4]];
										end
									elseif ((3273 == 3273) and (Enum <= 13)) then
										if (Enum <= 10) then
											if ((3824 > 409) and (Enum > 9)) then
												local FlatIdent_98E39 = 0;
												local A;
												local Index;
												local Step;
												while true do
													if (0 == FlatIdent_98E39) then
														A = Inst[2];
														Index = Stk[A];
														FlatIdent_98E39 = 1;
													end
													if (FlatIdent_98E39 == 1) then
														Step = Stk[A + 2];
														if ((2087 == 2087) and (Step > 0)) then
															if ((Index > Stk[A + 1]) or (3404 > 4503)) then
																VIP = Inst[3];
															else
																Stk[A + 3] = Index;
															end
														elseif ((Index < Stk[A + 1]) or (3506 <= 1309)) then
															VIP = Inst[3];
														else
															Stk[A + 3] = Index;
														end
														break;
													end
												end
											else
												Stk[Inst[2]][Inst[3]] = Stk[Inst[4]];
											end
										elseif (Enum <= 11) then
											local A = Inst[2];
											Top = (A + Varargsz) - 1;
											for Idx = A, Top do
												local FlatIdent_2D2B8 = 0;
												local VA;
												while true do
													if (FlatIdent_2D2B8 == 0) then
														VA = Vararg[Idx - A];
														Stk[Idx] = VA;
														break;
													end
												end
											end
										elseif (Enum > 12) then
											for Idx = Inst[2], Inst[3] do
												Stk[Idx] = nil;
											end
										else
											Stk[Inst[2]] = Stk[Inst[3]] + Stk[Inst[4]];
										end
									elseif (Enum <= 15) then
										if ((2955 == 2955) and (Enum > 14)) then
											Stk[Inst[2]] = Stk[Inst[3]] / Stk[Inst[4]];
										elseif (Stk[Inst[2]] ~= Stk[Inst[4]]) then
											VIP = VIP + 1;
										else
											VIP = Inst[3];
										end
									elseif (Enum <= 16) then
										if (Stk[Inst[2]] > Stk[Inst[4]]) then
											VIP = VIP + 1;
										else
											VIP = VIP + Inst[3];
										end
									elseif (Enum > 17) then
										Stk[Inst[2]] = Stk[Inst[3]] * Stk[Inst[4]];
									else
										local FlatIdent_E0D0 = 0;
										local A;
										local Results;
										local Limit;
										local Edx;
										while true do
											if (FlatIdent_E0D0 == 2) then
												for Idx = A, Top do
													local FlatIdent_759F1 = 0;
													while true do
														if (0 == FlatIdent_759F1) then
															Edx = Edx + 1;
															Stk[Idx] = Results[Edx];
															break;
														end
													end
												end
												break;
											end
											if (FlatIdent_E0D0 == 0) then
												A = Inst[2];
												Results, Limit = _R(Stk[A]());
												FlatIdent_E0D0 = 1;
											end
											if (FlatIdent_E0D0 == 1) then
												Top = (Limit + A) - 1;
												Edx = 0;
												FlatIdent_E0D0 = 2;
											end
										end
									end
								elseif (Enum <= 27) then
									if (Enum <= 22) then
										if ((Enum <= 20) or (2903 == 1495)) then
											if ((4546 >= 2275) and (Enum == 19)) then
												local A = Inst[2];
												local T = Stk[A];
												local Offset = (Inst[4] - 1) * 50;
												for Idx = A + 1, Inst[3] do
													T[(Offset + Idx) - A] = Stk[Idx];
												end
											else
												Stk[Inst[2]] = -Stk[Inst[3]];
											end
										elseif (Enum == 21) then
											local FlatIdent_324DE = 0;
											local A;
											local Results;
											local Limit;
											local Edx;
											while true do
												if (FlatIdent_324DE == 1) then
													Top = (Limit + A) - 1;
													Edx = 0;
													FlatIdent_324DE = 2;
												end
												if (0 == FlatIdent_324DE) then
													A = Inst[2];
													Results, Limit = _R(Stk[A]());
													FlatIdent_324DE = 1;
												end
												if (FlatIdent_324DE == 2) then
													for Idx = A, Top do
														local FlatIdent_81DE9 = 0;
														while true do
															if (FlatIdent_81DE9 == 0) then
																Edx = Edx + 1;
																Stk[Idx] = Results[Edx];
																break;
															end
														end
													end
													break;
												end
											end
										elseif (Stk[Inst[2]] ~= Stk[Inst[4]]) then
											VIP = VIP + 1;
										else
											VIP = Inst[3];
										end
									elseif (Enum <= 24) then
										if ((819 >= 22) and (Enum == 23)) then
											local FlatIdent_287B5 = 0;
											local A;
											while true do
												if (FlatIdent_287B5 == 0) then
													A = Inst[2];
													Stk[A](Unpack(Stk, A + 1, Inst[3]));
													break;
												end
											end
										else
											local FlatIdent_4CC24 = 0;
											local A;
											while true do
												if (FlatIdent_4CC24 == 0) then
													A = Inst[2];
													do
														return Stk[A], Stk[A + 1];
													end
													break;
												end
											end
										end
									elseif (Enum <= 25) then
										do
											return;
										end
									elseif ((3162 == 3162) and (Enum > 26)) then
										local FlatIdent_207CC = 0;
										local B;
										local K;
										while true do
											if (FlatIdent_207CC == 1) then
												for Idx = B + 1, Inst[4] do
													K = K .. Stk[Idx];
												end
												Stk[Inst[2]] = K;
												break;
											end
											if (FlatIdent_207CC == 0) then
												B = Inst[3];
												K = Stk[B];
												FlatIdent_207CC = 1;
											end
										end
									else
										local FlatIdent_AC2F = 0;
										local A;
										while true do
											if (FlatIdent_AC2F == 0) then
												A = Inst[2];
												do
													return Unpack(Stk, A, Top);
												end
												break;
											end
										end
									end
								elseif ((Enum <= 32) or (2369 > 4429)) then
									if (Enum <= 29) then
										if ((4095 >= 3183) and (Enum == 28)) then
											local A = Inst[2];
											do
												return Stk[A](Unpack(Stk, A + 1, Inst[3]));
											end
										elseif (Stk[Inst[2]] == Stk[Inst[4]]) then
											VIP = VIP + 1;
										else
											VIP = Inst[3];
										end
									elseif ((Enum <= 30) or (3711 < 1008)) then
										Stk[Inst[2]] = Stk[Inst[3]][Inst[4]];
									elseif (Enum == 31) then
										Stk[Inst[2]] = Inst[3] ~= 0;
										VIP = VIP + 1;
									else
										Stk[Inst[2]][Inst[3]] = Inst[4];
									end
								elseif (Enum <= 34) then
									if ((Enum == 33) or (1049 <= 906)) then
										if ((4513 > 2726) and not Stk[Inst[2]]) then
											VIP = VIP + 1;
										else
											VIP = Inst[3];
										end
									else
										local A = Inst[2];
										local B = Stk[Inst[3]];
										Stk[A + 1] = B;
										Stk[A] = B[Inst[4]];
									end
								elseif ((Enum <= 35) or (1481 >= 2658)) then
									local FlatIdent_68E92 = 0;
									local A;
									local B;
									while true do
										if (FlatIdent_68E92 == 1) then
											Stk[A + 1] = B;
											Stk[A] = B[Inst[4]];
											break;
										end
										if (FlatIdent_68E92 == 0) then
											A = Inst[2];
											B = Stk[Inst[3]];
											FlatIdent_68E92 = 1;
										end
									end
								elseif (Enum == 36) then
									if (Stk[Inst[2]] < Stk[Inst[4]]) then
										VIP = VIP + 1;
									else
										VIP = Inst[3];
									end
								else
									Stk[Inst[2]] = Env[Inst[3]];
								end
							elseif ((Enum <= 56) or (3220 == 1364)) then
								if (Enum <= 46) then
									if (Enum <= 41) then
										if (Enum <= 39) then
											if ((Enum > 38) or (1054 > 3392)) then
												if (Inst[2] < Stk[Inst[4]]) then
													VIP = Inst[3];
												else
													VIP = VIP + 1;
												end
											else
												Stk[Inst[2]] = Upvalues[Inst[3]];
											end
										elseif ((Enum > 40) or (676 >= 1642)) then
											Stk[Inst[2]] = Stk[Inst[3]] - Stk[Inst[4]];
										else
											local FlatIdent_3ADCC = 0;
											while true do
												if (FlatIdent_3ADCC == 0) then
													Stk[Inst[2]] = Inst[3] ~= 0;
													VIP = VIP + 1;
													break;
												end
											end
										end
									elseif ((4136 > 2397) and (Enum <= 43)) then
										if ((Enum == 42) or (4334 == 4245)) then
											local FlatIdent_2F37F = 0;
											local A;
											local Results;
											local Edx;
											while true do
												if (FlatIdent_2F37F == 1) then
													Edx = 0;
													for Idx = A, Inst[4] do
														Edx = Edx + 1;
														Stk[Idx] = Results[Edx];
													end
													break;
												end
												if (FlatIdent_2F37F == 0) then
													A = Inst[2];
													Results = {Stk[A](Unpack(Stk, A + 1, Top))};
													FlatIdent_2F37F = 1;
												end
											end
										else
											Stk[Inst[2]] = Stk[Inst[3]] / Inst[4];
										end
									elseif ((Enum <= 44) or (4276 <= 3031)) then
										local FlatIdent_5F1CB = 0;
										local B;
										local K;
										while true do
											if (FlatIdent_5F1CB == 0) then
												B = Inst[3];
												K = Stk[B];
												FlatIdent_5F1CB = 1;
											end
											if (FlatIdent_5F1CB == 1) then
												for Idx = B + 1, Inst[4] do
													K = K .. Stk[Idx];
												end
												Stk[Inst[2]] = K;
												break;
											end
										end
									elseif (Enum > 45) then
										Stk[Inst[2]] = Inst[3] ^ Stk[Inst[4]];
									else
										VIP = Inst[3];
									end
								elseif (Enum <= 51) then
									if ((Enum <= 48) or (4782 <= 1199)) then
										if ((Enum > 47) or (4864 < 1902)) then
											Stk[Inst[2]] = Stk[Inst[3]] * Inst[4];
										else
											local FlatIdent_4D434 = 0;
											local A;
											local Results;
											local Edx;
											while true do
												if (FlatIdent_4D434 == 0) then
													A = Inst[2];
													Results = {Stk[A](Unpack(Stk, A + 1, Inst[3]))};
													FlatIdent_4D434 = 1;
												end
												if (FlatIdent_4D434 == 1) then
													Edx = 0;
													for Idx = A, Inst[4] do
														local FlatIdent_61800 = 0;
														while true do
															if (FlatIdent_61800 == 0) then
																Edx = Edx + 1;
																Stk[Idx] = Results[Edx];
																break;
															end
														end
													end
													break;
												end
											end
										end
									elseif ((4839 >= 3700) and (Enum <= 49)) then
										Stk[Inst[2]] = Stk[Inst[3]] % Stk[Inst[4]];
									elseif ((Enum > 50) or (1075 > 1918)) then
										Stk[Inst[2]] = Inst[3];
									else
										local A = Inst[2];
										Stk[A] = Stk[A](Unpack(Stk, A + 1, Inst[3]));
									end
								elseif (Enum <= 53) then
									if ((396 <= 3804) and (Enum > 52)) then
										Stk[Inst[2]] = {};
									elseif (Stk[Inst[2]] <= Inst[4]) then
										VIP = VIP + 1;
									else
										VIP = Inst[3];
									end
								elseif ((Enum <= 54) or (4169 == 2187)) then
									local FlatIdent_90A41 = 0;
									local NewProto;
									local NewUvals;
									local Indexes;
									while true do
										if (FlatIdent_90A41 == 0) then
											NewProto = Proto[Inst[3]];
											NewUvals = nil;
											FlatIdent_90A41 = 1;
										end
										if (FlatIdent_90A41 == 1) then
											Indexes = {};
											NewUvals = Setmetatable({}, {[LUAOBFUSACTOR_DECRYPT_STR_0("\118\125\9\43\77\71\24", "\69\41\34\96")]=function(_, Key)
												local Val = Indexes[Key];
												return Val[1][Val[2]];
											end,[LUAOBFUSACTOR_DECRYPT_STR_0("\131\252\217\15\21\34\178\199\210\18", "\75\220\163\183\106\98")]=function(_, Key, Value)
												local FlatIdent_1B881 = 0;
												local Val;
												while true do
													if (FlatIdent_1B881 == 0) then
														Val = Indexes[Key];
														Val[1][Val[2]] = Value;
														break;
													end
												end
											end});
											FlatIdent_90A41 = 2;
										end
										if (FlatIdent_90A41 == 2) then
											for Idx = 1, Inst[4] do
												local FlatIdent_25A9F = 0;
												local Mvm;
												while true do
													if (FlatIdent_25A9F == 0) then
														VIP = VIP + 1;
														Mvm = Instr[VIP];
														FlatIdent_25A9F = 1;
													end
													if (FlatIdent_25A9F == 1) then
														if (Mvm[1] == 2) then
															Indexes[Idx - 1] = {Stk,Mvm[3]};
														else
															Indexes[Idx - 1] = {Upvalues,Mvm[3]};
														end
														Lupvals[#Lupvals + 1] = Indexes;
														break;
													end
												end
											end
											Stk[Inst[2]] = Wrap(NewProto, NewUvals, Env);
											break;
										end
									end
								elseif ((1406 == 1406) and (Enum > 55)) then
									if ((1531 < 4271) and (Stk[Inst[2]] == Stk[Inst[4]])) then
										VIP = VIP + 1;
									else
										VIP = Inst[3];
									end
								else
									Stk[Inst[2]]();
								end
							elseif ((635 == 635) and (Enum <= 65)) then
								if ((3373 <= 3556) and (Enum <= 60)) then
									if (Enum <= 58) then
										if ((Enum == 57) or (3291 < 3280)) then
											local FlatIdent_691EB = 0;
											local A;
											local Results;
											local Limit;
											local Edx;
											while true do
												if (FlatIdent_691EB == 2) then
													for Idx = A, Top do
														local FlatIdent_285D = 0;
														while true do
															if (FlatIdent_285D == 0) then
																Edx = Edx + 1;
																Stk[Idx] = Results[Edx];
																break;
															end
														end
													end
													break;
												end
												if (FlatIdent_691EB == 0) then
													A = Inst[2];
													Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, Inst[3])));
													FlatIdent_691EB = 1;
												end
												if (FlatIdent_691EB == 1) then
													Top = (Limit + A) - 1;
													Edx = 0;
													FlatIdent_691EB = 2;
												end
											end
										else
											Stk[Inst[2]] = Wrap(Proto[Inst[3]], nil, Env);
										end
									elseif ((4386 >= 873) and (Enum == 59)) then
										Stk[Inst[2]] = Inst[3] * Stk[Inst[4]];
									else
										VIP = Inst[3];
									end
								elseif (Enum <= 62) then
									if ((921 <= 1102) and (Enum == 61)) then
										local A = Inst[2];
										local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, Inst[3])));
										Top = (Limit + A) - 1;
										local Edx = 0;
										for Idx = A, Top do
											local FlatIdent_8ABD6 = 0;
											while true do
												if (FlatIdent_8ABD6 == 0) then
													Edx = Edx + 1;
													Stk[Idx] = Results[Edx];
													break;
												end
											end
										end
									else
										Stk[Inst[2]] = #Stk[Inst[3]];
									end
								elseif (Enum <= 63) then
									local FlatIdent_40070 = 0;
									local B;
									while true do
										if (FlatIdent_40070 == 0) then
											B = Stk[Inst[4]];
											if not B then
												VIP = VIP + 1;
											else
												local FlatIdent_86900 = 0;
												while true do
													if (FlatIdent_86900 == 0) then
														Stk[Inst[2]] = B;
														VIP = Inst[3];
														break;
													end
												end
											end
											break;
										end
									end
								elseif (Enum > 64) then
									Stk[Inst[2]] = -Stk[Inst[3]];
								else
									Stk[Inst[2]]();
								end
							elseif ((4706 >= 963) and (Enum <= 70)) then
								if ((Enum <= 67) or (960 <= 876)) then
									if (Enum > 66) then
										local FlatIdent_81225 = 0;
										local B;
										while true do
											if (FlatIdent_81225 == 0) then
												B = Stk[Inst[4]];
												if (not B or (2066 == 932)) then
													VIP = VIP + 1;
												else
													local FlatIdent_68856 = 0;
													while true do
														if (FlatIdent_68856 == 0) then
															Stk[Inst[2]] = B;
															VIP = Inst[3];
															break;
														end
													end
												end
												break;
											end
										end
									else
										local FlatIdent_42BD8 = 0;
										local A;
										local Step;
										local Index;
										while true do
											if (FlatIdent_42BD8 == 1) then
												Index = Stk[A] + Step;
												Stk[A] = Index;
												FlatIdent_42BD8 = 2;
											end
											if (FlatIdent_42BD8 == 0) then
												A = Inst[2];
												Step = Stk[A + 2];
												FlatIdent_42BD8 = 1;
											end
											if (FlatIdent_42BD8 == 2) then
												if (Step > 0) then
													if (Index <= Stk[A + 1]) then
														local FlatIdent_542D1 = 0;
														while true do
															if (0 == FlatIdent_542D1) then
																VIP = Inst[3];
																Stk[A + 3] = Index;
																break;
															end
														end
													end
												elseif ((4825 < 4843) and (Index >= Stk[A + 1])) then
													local FlatIdent_6A0CF = 0;
													while true do
														if (FlatIdent_6A0CF == 0) then
															VIP = Inst[3];
															Stk[A + 3] = Index;
															break;
														end
													end
												end
												break;
											end
										end
									end
								elseif (Enum <= 68) then
									Stk[Inst[2]] = Stk[Inst[3]] * Stk[Inst[4]];
								elseif (Enum > 69) then
									local FlatIdent_31ECC = 0;
									local A;
									while true do
										if (FlatIdent_31ECC == 0) then
											A = Inst[2];
											do
												return Stk[A](Unpack(Stk, A + 1, Top));
											end
											break;
										end
									end
								else
									local FlatIdent_2DACE = 0;
									local A;
									while true do
										if (FlatIdent_2DACE == 0) then
											A = Inst[2];
											Stk[A](Unpack(Stk, A + 1, Inst[3]));
											break;
										end
									end
								end
							elseif (Enum <= 72) then
								if (Enum > 71) then
									do
										return Stk[Inst[2]];
									end
								else
									local FlatIdent_2A644 = 0;
									local A;
									local T;
									local B;
									while true do
										if (FlatIdent_2A644 == 1) then
											B = Inst[3];
											for Idx = 1, B do
												T[Idx] = Stk[A + Idx];
											end
											break;
										end
										if (FlatIdent_2A644 == 0) then
											A = Inst[2];
											T = Stk[A];
											FlatIdent_2A644 = 1;
										end
									end
								end
							elseif ((Enum <= 73) or (3877 >= 4537)) then
								local A = Inst[2];
								Stk[A] = Stk[A]();
							elseif (Enum > 74) then
								if (Stk[Inst[2]] > Stk[Inst[4]]) then
									VIP = VIP + 1;
								else
									VIP = VIP + Inst[3];
								end
							else
								Stk[Inst[2]][Stk[Inst[3]]] = Inst[4];
							end
						elseif ((Enum <= 113) or (4315 < 1726)) then
							if ((Enum <= 94) or (3679 < 625)) then
								if ((Enum <= 84) or (4625 < 632)) then
									if ((Enum <= 79) or (83 > 1780)) then
										if (Enum <= 77) then
											if ((546 <= 1077) and (Enum > 76)) then
												if (Stk[Inst[2]] <= Inst[4]) then
													VIP = VIP + 1;
												else
													VIP = Inst[3];
												end
											else
												local A = Inst[2];
												local Results = {Stk[A](Stk[A + 1])};
												local Edx = 0;
												for Idx = A, Inst[4] do
													local FlatIdent_8B272 = 0;
													while true do
														if (0 == FlatIdent_8B272) then
															Edx = Edx + 1;
															Stk[Idx] = Results[Edx];
															break;
														end
													end
												end
											end
										elseif (Enum == 78) then
											local FlatIdent_734D3 = 0;
											local A;
											local Index;
											local Step;
											while true do
												if (FlatIdent_734D3 == 1) then
													Step = Stk[A + 2];
													if ((Step > 0) or (996 > 4301)) then
														if (Index > Stk[A + 1]) then
															VIP = Inst[3];
														else
															Stk[A + 3] = Index;
														end
													elseif (Index < Stk[A + 1]) then
														VIP = Inst[3];
													else
														Stk[A + 3] = Index;
													end
													break;
												end
												if (FlatIdent_734D3 == 0) then
													A = Inst[2];
													Index = Stk[A];
													FlatIdent_734D3 = 1;
												end
											end
										else
											local A = Inst[2];
											local Results = {Stk[A](Unpack(Stk, A + 1, Inst[3]))};
											local Edx = 0;
											for Idx = A, Inst[4] do
												Edx = Edx + 1;
												Stk[Idx] = Results[Edx];
											end
										end
									elseif ((4070 > 687) and (Enum <= 81)) then
										if (Enum > 80) then
											local FlatIdent_3F7F4 = 0;
											local A;
											local Step;
											local Index;
											while true do
												if (FlatIdent_3F7F4 == 1) then
													Index = Stk[A] + Step;
													Stk[A] = Index;
													FlatIdent_3F7F4 = 2;
												end
												if (0 == FlatIdent_3F7F4) then
													A = Inst[2];
													Step = Stk[A + 2];
													FlatIdent_3F7F4 = 1;
												end
												if (2 == FlatIdent_3F7F4) then
													if (Step > 0) then
														if (Index <= Stk[A + 1]) then
															local FlatIdent_92F66 = 0;
															while true do
																if (FlatIdent_92F66 == 0) then
																	VIP = Inst[3];
																	Stk[A + 3] = Index;
																	break;
																end
															end
														end
													elseif ((Index >= Stk[A + 1]) or (656 >= 3330)) then
														local FlatIdent_957A4 = 0;
														while true do
															if (FlatIdent_957A4 == 0) then
																VIP = Inst[3];
																Stk[A + 3] = Index;
																break;
															end
														end
													end
													break;
												end
											end
										else
											Stk[Inst[2]] = Stk[Inst[3]][Inst[4]];
										end
									elseif (Enum <= 82) then
										local FlatIdent_15E91 = 0;
										local A;
										while true do
											if (FlatIdent_15E91 == 0) then
												A = Inst[2];
												Stk[A] = Stk[A](Stk[A + 1]);
												break;
											end
										end
									elseif ((Enum > 83) or (2492 <= 335)) then
										if ((4322 >= 2562) and (Stk[Inst[2]] ~= Inst[4])) then
											VIP = VIP + 1;
										else
											VIP = Inst[3];
										end
									else
										Stk[Inst[2]] = Stk[Inst[3]] / Stk[Inst[4]];
									end
								elseif ((Enum <= 89) or (3637 >= 3770)) then
									if ((Enum <= 86) or (2379 > 4578)) then
										if ((Enum == 85) or (483 > 743)) then
											Stk[Inst[2]][Stk[Inst[3]]] = Stk[Inst[4]];
										elseif (Stk[Inst[2]] <= Stk[Inst[4]]) then
											VIP = VIP + 1;
										else
											VIP = Inst[3];
										end
									elseif (Enum <= 87) then
										local FlatIdent_71EE8 = 0;
										local A;
										while true do
											if (FlatIdent_71EE8 == 0) then
												A = Inst[2];
												Stk[A](Unpack(Stk, A + 1, Top));
												break;
											end
										end
									elseif (Enum == 88) then
										Stk[Inst[2]] = Inst[3] - Stk[Inst[4]];
									elseif ((2454 > 578) and not Stk[Inst[2]]) then
										VIP = VIP + 1;
									else
										VIP = Inst[3];
									end
								elseif (Enum <= 91) then
									if (Enum == 90) then
										local FlatIdent_89917 = 0;
										local A;
										local Results;
										local Limit;
										local Edx;
										while true do
											if (FlatIdent_89917 == 2) then
												for Idx = A, Top do
													local FlatIdent_7517F = 0;
													while true do
														if (0 == FlatIdent_7517F) then
															Edx = Edx + 1;
															Stk[Idx] = Results[Edx];
															break;
														end
													end
												end
												break;
											end
											if (FlatIdent_89917 == 1) then
												Top = (Limit + A) - 1;
												Edx = 0;
												FlatIdent_89917 = 2;
											end
											if (FlatIdent_89917 == 0) then
												A = Inst[2];
												Results, Limit = _R(Stk[A](Stk[A + 1]));
												FlatIdent_89917 = 1;
											end
										end
									else
										local FlatIdent_43BEE = 0;
										local A;
										local Results;
										local Edx;
										while true do
											if (FlatIdent_43BEE == 1) then
												Edx = 0;
												for Idx = A, Inst[4] do
													Edx = Edx + 1;
													Stk[Idx] = Results[Edx];
												end
												break;
											end
											if (0 == FlatIdent_43BEE) then
												A = Inst[2];
												Results = {Stk[A](Unpack(Stk, A + 1, Top))};
												FlatIdent_43BEE = 1;
											end
										end
									end
								elseif (Enum <= 92) then
									Stk[Inst[2]] = Stk[Inst[3]] - Inst[4];
								elseif ((930 < 4458) and (Enum > 93)) then
									local FlatIdent_6C967 = 0;
									local NewProto;
									local NewUvals;
									local Indexes;
									while true do
										if (FlatIdent_6C967 == 0) then
											NewProto = Proto[Inst[3]];
											NewUvals = nil;
											FlatIdent_6C967 = 1;
										end
										if (FlatIdent_6C967 == 1) then
											Indexes = {};
											NewUvals = Setmetatable({}, {[LUAOBFUSACTOR_DECRYPT_STR_0("\61\133\130\57\221\7\162", "\185\98\218\235\87")]=function(_, Key)
												local FlatIdent_360E8 = 0;
												local Val;
												while true do
													if (FlatIdent_360E8 == 0) then
														Val = Indexes[Key];
														return Val[1][Val[2]];
													end
												end
											end,[LUAOBFUSACTOR_DECRYPT_STR_0("\244\3\41\227\201\163\197\56\34\254", "\202\171\92\71\134\190")]=function(_, Key, Value)
												local FlatIdent_7B2D6 = 0;
												local Val;
												while true do
													if (FlatIdent_7B2D6 == 0) then
														Val = Indexes[Key];
														Val[1][Val[2]] = Value;
														break;
													end
												end
											end});
											FlatIdent_6C967 = 2;
										end
										if (2 == FlatIdent_6C967) then
											for Idx = 1, Inst[4] do
												VIP = VIP + 1;
												local Mvm = Instr[VIP];
												if ((662 <= 972) and (Mvm[1] == 2)) then
													Indexes[Idx - 1] = {Stk,Mvm[3]};
												else
													Indexes[Idx - 1] = {Upvalues,Mvm[3]};
												end
												Lupvals[#Lupvals + 1] = Indexes;
											end
											Stk[Inst[2]] = Wrap(NewProto, NewUvals, Env);
											break;
										end
									end
								else
									Upvalues[Inst[3]] = Stk[Inst[2]];
								end
							elseif (Enum <= 103) then
								if ((4370 == 4370) and (Enum <= 98)) then
									if ((Enum <= 96) or (4762 <= 861)) then
										if ((Enum == 95) or (1412 == 4264)) then
											Stk[Inst[2]] = Inst[3];
										else
											local A = Inst[2];
											do
												return Unpack(Stk, A, A + Inst[3]);
											end
										end
									elseif (Enum == 97) then
										do
											return;
										end
									else
										Stk[Inst[2]][Inst[3]] = Inst[4];
									end
								elseif (Enum <= 100) then
									if ((Enum == 99) or (3168 < 2153)) then
										Stk[Inst[2]] = Stk[Inst[3]] + Inst[4];
									elseif (Stk[Inst[2]] or (4976 < 1332)) then
										VIP = VIP + 1;
									else
										VIP = Inst[3];
									end
								elseif ((4628 == 4628) and (Enum <= 101)) then
									local FlatIdent_65194 = 0;
									local A;
									local Results;
									local Limit;
									local Edx;
									while true do
										if (FlatIdent_65194 == 2) then
											for Idx = A, Top do
												local FlatIdent_56F59 = 0;
												while true do
													if (FlatIdent_56F59 == 0) then
														Edx = Edx + 1;
														Stk[Idx] = Results[Edx];
														break;
													end
												end
											end
											break;
										end
										if (FlatIdent_65194 == 0) then
											A = Inst[2];
											Results, Limit = _R(Stk[A](Stk[A + 1]));
											FlatIdent_65194 = 1;
										end
										if (1 == FlatIdent_65194) then
											Top = (Limit + A) - 1;
											Edx = 0;
											FlatIdent_65194 = 2;
										end
									end
								elseif ((Enum > 102) or (54 == 395)) then
									Stk[Inst[2]] = Env[Inst[3]];
								elseif (Stk[Inst[2]] < Inst[4]) then
									VIP = VIP + 1;
								else
									VIP = Inst[3];
								end
							elseif ((82 == 82) and (Enum <= 108)) then
								if ((Enum <= 105) or (581 < 282)) then
									if ((Enum == 104) or (4609 < 2495)) then
										local FlatIdent_45AC8 = 0;
										local A;
										while true do
											if (FlatIdent_45AC8 == 0) then
												A = Inst[2];
												Stk[A](Unpack(Stk, A + 1, Top));
												break;
											end
										end
									else
										Stk[Inst[2]] = Inst[3] * Stk[Inst[4]];
									end
								elseif ((1152 == 1152) and (Enum <= 106)) then
									if ((1896 <= 3422) and (Inst[2] < Stk[Inst[4]])) then
										VIP = Inst[3];
									else
										VIP = VIP + 1;
									end
								elseif (Enum > 107) then
									local A = Inst[2];
									local Cls = {};
									for Idx = 1, #Lupvals do
										local List = Lupvals[Idx];
										for Idz = 0, #List do
											local FlatIdent_3121 = 0;
											local Upv;
											local NStk;
											local DIP;
											while true do
												if (FlatIdent_3121 == 1) then
													DIP = Upv[2];
													if ((NStk == Stk) and (DIP >= A)) then
														local FlatIdent_51C44 = 0;
														while true do
															if (FlatIdent_51C44 == 0) then
																Cls[DIP] = NStk[DIP];
																Upv[1] = Cls;
																break;
															end
														end
													end
													break;
												end
												if (FlatIdent_3121 == 0) then
													Upv = List[Idz];
													NStk = Upv[1];
													FlatIdent_3121 = 1;
												end
											end
										end
									end
								else
									Stk[Inst[2]] = Stk[Inst[3]] % Inst[4];
								end
							elseif ((Enum <= 110) or (990 > 1620)) then
								if (Enum > 109) then
									local A = Inst[2];
									local Results = {Stk[A]()};
									local Limit = Inst[4];
									local Edx = 0;
									for Idx = A, Limit do
										local FlatIdent_92514 = 0;
										while true do
											if (FlatIdent_92514 == 0) then
												Edx = Edx + 1;
												Stk[Idx] = Results[Edx];
												break;
											end
										end
									end
								else
									Stk[Inst[2]] = Stk[Inst[3]] % Stk[Inst[4]];
								end
							elseif ((Enum <= 111) or (877 > 4695)) then
								local FlatIdent_23A2C = 0;
								local A;
								while true do
									if (FlatIdent_23A2C == 0) then
										A = Inst[2];
										Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
										break;
									end
								end
							elseif (Enum == 112) then
								local A = Inst[2];
								local C = Inst[4];
								local CB = A + 2;
								local Result = {Stk[A](Stk[A + 1], Stk[CB])};
								for Idx = 1, C do
									Stk[CB + Idx] = Result[Idx];
								end
								local R = Result[1];
								if ((2691 >= 1851) and R) then
									local FlatIdent_7699F = 0;
									while true do
										if (FlatIdent_7699F == 0) then
											Stk[CB] = R;
											VIP = Inst[3];
											break;
										end
									end
								else
									VIP = VIP + 1;
								end
							else
								Stk[Inst[2]] = Stk[Inst[3]] * Inst[4];
							end
						elseif ((Enum <= 132) or (2985 >= 4856)) then
							if (Enum <= 122) then
								if (Enum <= 117) then
									if ((4276 >= 1195) and (Enum <= 115)) then
										if (Enum > 114) then
											Stk[Inst[2]][Stk[Inst[3]]] = Inst[4];
										else
											local FlatIdent_8B7B0 = 0;
											local A;
											while true do
												if (FlatIdent_8B7B0 == 0) then
													A = Inst[2];
													Top = (A + Varargsz) - 1;
													FlatIdent_8B7B0 = 1;
												end
												if (FlatIdent_8B7B0 == 1) then
													for Idx = A, Top do
														local FlatIdent_1351F = 0;
														local VA;
														while true do
															if (0 == FlatIdent_1351F) then
																VA = Vararg[Idx - A];
																Stk[Idx] = VA;
																break;
															end
														end
													end
													break;
												end
											end
										end
									elseif ((3232 <= 4690) and (Enum == 116)) then
										Stk[Inst[2]] = Upvalues[Inst[3]];
									else
										Stk[Inst[2]] = Inst[3] ~= 0;
									end
								elseif ((Enum <= 119) or (896 >= 3146)) then
									if ((3061 >= 2958) and (Enum == 118)) then
										local FlatIdent_14716 = 0;
										local A;
										local T;
										local Offset;
										while true do
											if (1 == FlatIdent_14716) then
												Offset = (Inst[4] - 1) * 50;
												for Idx = A + 1, Inst[3] do
													T[(Offset + Idx) - A] = Stk[Idx];
												end
												break;
											end
											if (0 == FlatIdent_14716) then
												A = Inst[2];
												T = Stk[A];
												FlatIdent_14716 = 1;
											end
										end
									else
										local FlatIdent_8A9D7 = 0;
										local A;
										local T;
										local B;
										while true do
											if (FlatIdent_8A9D7 == 0) then
												A = Inst[2];
												T = Stk[A];
												FlatIdent_8A9D7 = 1;
											end
											if (FlatIdent_8A9D7 == 1) then
												B = Inst[3];
												for Idx = 1, B do
													T[Idx] = Stk[A + Idx];
												end
												break;
											end
										end
									end
								elseif (Enum <= 120) then
									Stk[Inst[2]][Stk[Inst[3]]] = Stk[Inst[4]];
								elseif ((3187 >= 644) and (Enum > 121)) then
									local A = Inst[2];
									local C = Inst[4];
									local CB = A + 2;
									local Result = {Stk[A](Stk[A + 1], Stk[CB])};
									for Idx = 1, C do
										Stk[CB + Idx] = Result[Idx];
									end
									local R = Result[1];
									if ((644 <= 704) and R) then
										local FlatIdent_22A5C = 0;
										while true do
											if (0 == FlatIdent_22A5C) then
												Stk[CB] = R;
												VIP = Inst[3];
												break;
											end
										end
									else
										VIP = VIP + 1;
									end
								elseif ((958 > 947) and (Stk[Inst[2]] <= Stk[Inst[4]])) then
									VIP = VIP + 1;
								else
									VIP = Inst[3];
								end
							elseif ((4492 >= 2654) and (Enum <= 127)) then
								if (Enum <= 124) then
									if ((3442 >= 1503) and (Enum == 123)) then
										local FlatIdent_52EE1 = 0;
										local A;
										while true do
											if (FlatIdent_52EE1 == 0) then
												A = Inst[2];
												do
													return Stk[A], Stk[A + 1];
												end
												break;
											end
										end
									else
										for Idx = Inst[2], Inst[3] do
											Stk[Idx] = nil;
										end
									end
								elseif (Enum <= 125) then
									local A = Inst[2];
									local Cls = {};
									for Idx = 1, #Lupvals do
										local FlatIdent_2DB3E = 0;
										local List;
										while true do
											if (FlatIdent_2DB3E == 0) then
												List = Lupvals[Idx];
												for Idz = 0, #List do
													local FlatIdent_81F6A = 0;
													local Upv;
													local NStk;
													local DIP;
													while true do
														if (FlatIdent_81F6A == 1) then
															DIP = Upv[2];
															if ((NStk == Stk) and (DIP >= A)) then
																local FlatIdent_3501F = 0;
																while true do
																	if (0 == FlatIdent_3501F) then
																		Cls[DIP] = NStk[DIP];
																		Upv[1] = Cls;
																		break;
																	end
																end
															end
															break;
														end
														if (FlatIdent_81F6A == 0) then
															Upv = List[Idz];
															NStk = Upv[1];
															FlatIdent_81F6A = 1;
														end
													end
												end
												break;
											end
										end
									end
								elseif ((Enum == 126) or (3170 <= 1464)) then
									local FlatIdent_15F29 = 0;
									local A;
									while true do
										if (FlatIdent_15F29 == 0) then
											A = Inst[2];
											do
												return Unpack(Stk, A, Top);
											end
											break;
										end
									end
								else
									Upvalues[Inst[3]] = Stk[Inst[2]];
								end
							elseif ((Enum <= 129) or (4797 == 4388)) then
								if (Enum == 128) then
									Stk[Inst[2]] = #Stk[Inst[3]];
								else
									Stk[Inst[2]] = Inst[3] - Stk[Inst[4]];
								end
							elseif ((551 <= 681) and (Enum <= 130)) then
								local FlatIdent_2C980 = 0;
								local A;
								while true do
									if (FlatIdent_2C980 == 0) then
										A = Inst[2];
										Stk[A](Stk[A + 1]);
										break;
									end
								end
							elseif (Enum > 131) then
								Stk[Inst[2]] = Stk[Inst[3]][Stk[Inst[4]]];
							else
								Stk[Inst[2]] = {};
							end
						elseif ((3277 > 407) and (Enum <= 142)) then
							if ((4695 >= 1415) and (Enum <= 137)) then
								if (Enum <= 134) then
									if ((Enum > 133) or (3212 <= 944)) then
										local FlatIdent_8C3A2 = 0;
										local A;
										local Results;
										local Limit;
										local Edx;
										while true do
											if (FlatIdent_8C3A2 == 0) then
												A = Inst[2];
												Results = {Stk[A]()};
												FlatIdent_8C3A2 = 1;
											end
											if (2 == FlatIdent_8C3A2) then
												for Idx = A, Limit do
													Edx = Edx + 1;
													Stk[Idx] = Results[Edx];
												end
												break;
											end
											if (FlatIdent_8C3A2 == 1) then
												Limit = Inst[4];
												Edx = 0;
												FlatIdent_8C3A2 = 2;
											end
										end
									else
										do
											return Stk[Inst[2]];
										end
									end
								elseif ((Enum <= 135) or (3096 <= 1798)) then
									local FlatIdent_58E6A = 0;
									local A;
									while true do
										if (FlatIdent_58E6A == 0) then
											A = Inst[2];
											Stk[A] = Stk[A]();
											break;
										end
									end
								elseif ((3537 == 3537) and (Enum > 136)) then
									if (Stk[Inst[2]] ~= Inst[4]) then
										VIP = VIP + 1;
									else
										VIP = Inst[3];
									end
								else
									local A = Inst[2];
									do
										return Stk[A](Unpack(Stk, A + 1, Top));
									end
								end
							elseif (Enum <= 139) then
								if ((3837 >= 1570) and (Enum == 138)) then
									if (Stk[Inst[2]] == Inst[4]) then
										VIP = VIP + 1;
									else
										VIP = Inst[3];
									end
								elseif ((Stk[Inst[2]] == Inst[4]) or (2950 == 3812)) then
									VIP = VIP + 1;
								else
									VIP = Inst[3];
								end
							elseif ((4723 >= 2318) and (Enum <= 140)) then
								Stk[Inst[2]] = Stk[Inst[3]] / Inst[4];
							elseif ((Enum > 141) or (2027 > 2852)) then
								Stk[Inst[2]] = Stk[Inst[3]] % Inst[4];
							else
								Stk[Inst[2]][Inst[3]] = Stk[Inst[4]];
							end
						elseif (Enum <= 147) then
							if (Enum <= 144) then
								if (Enum == 143) then
									Stk[Inst[2]] = Stk[Inst[3]];
								else
									Stk[Inst[2]] = Stk[Inst[3]] + Inst[4];
								end
							elseif ((Enum <= 145) or (1136 > 4317)) then
								Stk[Inst[2]] = Wrap(Proto[Inst[3]], nil, Env);
							elseif ((4748 == 4748) and (Enum == 146)) then
								local FlatIdent_5C3A6 = 0;
								local A;
								while true do
									if (0 == FlatIdent_5C3A6) then
										A = Inst[2];
										do
											return Stk[A](Unpack(Stk, A + 1, Inst[3]));
										end
										break;
									end
								end
							else
								local FlatIdent_4D11E = 0;
								local A;
								local Results;
								local Edx;
								while true do
									if (FlatIdent_4D11E == 0) then
										A = Inst[2];
										Results = {Stk[A](Stk[A + 1])};
										FlatIdent_4D11E = 1;
									end
									if (FlatIdent_4D11E == 1) then
										Edx = 0;
										for Idx = A, Inst[4] do
											local FlatIdent_30671 = 0;
											while true do
												if (FlatIdent_30671 == 0) then
													Edx = Edx + 1;
													Stk[Idx] = Results[Edx];
													break;
												end
											end
										end
										break;
									end
								end
							end
						elseif (Enum <= 149) then
							if (Enum > 148) then
								if ((3736 <= 4740) and (Stk[Inst[2]] < Stk[Inst[4]])) then
									VIP = VIP + 1;
								else
									VIP = Inst[3];
								end
							else
								Stk[Inst[2]] = Stk[Inst[3]] + Stk[Inst[4]];
							end
						elseif ((Enum <= 150) or (3390 <= 3060)) then
							if ((Stk[Inst[2]] < Inst[4]) or (999 > 2693)) then
								VIP = VIP + 1;
							else
								VIP = Inst[3];
							end
						elseif ((463 < 601) and (Enum > 151)) then
							local FlatIdent_40FD3 = 0;
							local A;
							while true do
								if (FlatIdent_40FD3 == 0) then
									A = Inst[2];
									Stk[A](Stk[A + 1]);
									break;
								end
							end
						else
							Stk[Inst[2]] = Inst[3] ~= 0;
						end
						VIP = VIP + 1;
						break;
					end
				end
			end
		end;
	end
	return Wrap(Deserialize(), {}, vmenv)(...);
end
return VMCall("LOL!983Q0003093Q00536572766963654964024Q0020CDE340030B3Q00506C61746F53656372657403243Q0035633635303139342D323334382D343137382D623339342D34666264323133653264333603063Q00536563726574030D3Q004D61696E53637269707455524C034D3Q00682Q7470733A2Q2F6769746875622E636F6D2F736466676E662Q302D6D61782F72626C787363726F70742F7261772F726566732F68656164732F6D61696E2F766F78656C73776172732E6C7561030B3Q0053686F77446973636F72640100030A3Q00446973636F726455524C031D3Q00682Q7470733A2Q2F646973636F72642E2Q672F6B542Q354A373234424B030D3Q0053686F77496E7374616772616D030C3Q00496E7374616772616D55524C03213Q00682Q7470733A2Q2F3Q772E696E7374616772616D2E636F6D2F52656E6430692F030B3Q0053686F77596F7574756265030A3Q00596F757475626555524C03383Q00682Q7470733A2Q2F3Q772E796F75747562652E636F6D2F6368612Q6E656C2F5543416C2Q58563148627666375762665841527556746951030B3Q004B657946696C654E616D6503093Q004D796B65792E747874030A3Q004F6C644775694E616D65034Q00030B3Q004D61696E4775694E616D6503073Q004875624E616D6503073Q0052656E64687562030E3Q004875624465736372697074696F6E026Q00F041026Q00F03F023Q00E68BA2D041022Q004024D14DDC41022Q00E0791FB8E641022Q00A074BB36ED41022Q00802D61ABCC41022Q00407C447CD641022Q008054F047E241022Q00A0DA8B63E541023Q0053F500EB41023Q00015B83B241023Q00DFC218C241022Q00C0701F43D541023Q005D97AFDC41022Q00C03FD61BE041022Q00E0D4807BE341022Q00802E7E33E841022Q0020386D93EC41022Q00C0F0C8F7ED41023Q008C3B83AF41023Q00E65006C241022Q00803796F4C641022Q00802A219DD241023Q00772A2CD741022Q00803662BEDD41022Q00402ACA07E341022Q00A0CD3806E541023Q00F96400E641022Q00E0F82FEBE741022Q00607E01DCE841022Q00E028F2B4EA41023Q00448D299B41023Q00672Q29B441022Q00804285DBC341023Q009C900DC741023Q007F1B4BD341022Q00C04403CED441023Q00D59C42D941022Q00C0AE829ADD41022Q00C0255938E041022Q00A090454EE241022Q002014FD57E441022Q0060C94C03E541023Q006E7149E841022Q0060348AEDE841022Q0020035D32EA41022Q0080C420D3EA41022Q00A0B0C681EE41023Q0070A06AB041023Q0016C1A4B941023Q00086C37BE41023Q00A63BA4C341022Q00805A5E58CA41022Q008059068ECC41022Q0080922AB6D341022Q00C09332E7D641022Q00C0FC9B0BDA41022Q0080BBE023DD41022Q00C0DB5829DE41022Q0080020F99E041023Q0041E098E141022Q0040FFDF17E241022Q00609D0D8AE441022Q00E07E34DFE741022Q00401E2FCEE84103013Q005C03013Q002203013Q000803013Q006203013Q000C03013Q006603013Q000A03013Q006E03013Q000D03013Q007203013Q000903013Q007403013Q002F03053Q0070616972732Q033Q006E696C03053Q007461626C6503063Q00737472696E6703063Q006E756D62657203073Q00622Q6F6C65616E03083Q00746F737472696E6703013Q002003013Q005D03013Q007D03013Q002C03013Q007503043Q007472756503053Q0066616C736503043Q006E752Q6C2Q010003013Q003003013Q003103013Q003203013Q003303013Q003403013Q003503013Q003603013Q003703013Q003803013Q003903013Q002D03013Q005B03013Q007B030C3Q00736574636C6970626F617264030B3Q00746F636C6970626F61726403043Q006368617203023Q006F7303043Q0074696D6503043Q006D61746803063Q0072616E646F6D03053Q00666C2Q6F7203073Q0067657468776964028Q00031A3Q00682Q7470733A2Q2F6170692E706C61746F622Q6F73742E636F6D03043Q0067616D65030A3Q004765745365727669636503073Q00506C6179657273030B3Q004C6F63616C506C61796572030C3Q0057616974466F724368696C6403093Q00506C61796572477569030E3Q0046696E6446697273744368696C640059013Q00835Q000F0030623Q000100020030623Q000300040030623Q000500040030623Q000600070030623Q000800090030623Q000A000B0030623Q000C00090030623Q000D000E0030623Q000F00090030623Q001000110030623Q001200130030623Q001400150030623Q001600150030623Q001700180030623Q001900180012330001001A3Q00200100020001001B00063600033Q000100012Q00023Q00013Q00063600040001000100032Q00023Q00014Q00023Q00034Q00023Q00043Q00063600050002000100042Q00023Q00014Q00023Q00034Q00023Q00054Q00023Q00023Q00063600060003000100012Q00023Q00023Q000291000700043Q00063600080005000100022Q00023Q00074Q00023Q00013Q00063600090006000100012Q00023Q00083Q000636000A0007000100042Q00023Q00014Q00023Q00054Q00023Q00084Q00023Q00094Q0083000B00203Q001233000C001C3Q001233000D001D3Q001233000E001E3Q001233000F001F3Q001233001000203Q001233001100213Q001233001200223Q001233001300233Q001233001400243Q001233001500253Q001233001600263Q001233001700273Q001233001800283Q001233001900293Q001233001A002A3Q001233001B002B3Q001233001C002C3Q001233001D002D3Q001233001E002E3Q001233001F002F3Q001233002000303Q001233002100313Q001233002200323Q001233002300333Q001233002400343Q001233002500353Q001233002600363Q001233002700373Q001233002800383Q001233002900393Q001233002A003A3Q001233002B003B3Q001233002C003C3Q001233002D003D3Q001233002E003E3Q001233002F003F3Q001233003000403Q001233003100413Q001233003200423Q001233003300433Q001233003400443Q001233003500453Q001233003600463Q001233003700473Q001233003800483Q001233003900493Q001233003A004A3Q001233003B004B3Q001233003C004C3Q001233003D004D4Q0047000B00320001001233000C004E3Q001233000D004F3Q001233000E00503Q001233000F00513Q001233001000523Q001233001100533Q001233001200543Q001233001300553Q001233001400563Q001233001500573Q001233001600583Q001233001700593Q0012330018005A3Q0012330019005B4Q0076000B00190002000291000C00083Q000291000D00093Q000291000E000A3Q000636000F000B000100012Q00023Q000D3Q0002910010000C3Q0006360011000D000100082Q00023Q000E4Q00023Q00044Q00023Q000A4Q00023Q00084Q00023Q00014Q00023Q00054Q00023Q00064Q00023Q000B3Q0006360012000E000100052Q00023Q000F4Q00023Q00104Q00023Q00114Q00023Q000C4Q00023Q000D4Q000D001300134Q008300143Q00070030620014005C005C0030620014005D005D0030620014005E005F0030620014006000610030620014006200630030620014006400650030620014006600672Q008300153Q0001003062001500680068001267001600694Q008F001700144Q004C00160002001800043C3Q009200012Q00780015001A001900067A001600910001000200043C3Q009100010006360016000F000100012Q00023Q00143Q000291001700103Q00063600180011000100012Q00023Q00133Q00063600190012000100012Q00023Q00163Q000291001A00134Q0083001B3Q000500108D001B006A001700108D001B006B001800108D001B006C001900108D001B006D001A001267001C006F3Q00108D001B006E001C00063600130014000100012Q00023Q001B3Q000636001C0015000100012Q00023Q00134Q000D001D001D3Q000291001E00164Q008F001F001E3Q001233002000703Q001233002100663Q001233002200643Q001233002300624Q0005001F002300022Q008F0020001E3Q001233002100703Q001233002200663Q001233002300643Q001233002400623Q001233002500713Q001233002600723Q001233002700734Q00050020002700022Q008F0021001E3Q0012330022005C3Q001233002300683Q0012330024005D3Q0012330025005F3Q001233002600613Q001233002700633Q001233002800653Q001233002900673Q001233002A00744Q00050021002A00022Q008F0022001E3Q001233002300753Q001233002400763Q001233002500774Q00050022002500022Q008300233Q0003003062002300750078003062002300760009003062002300770079000291002400173Q000291002500183Q000291002600193Q0006360027001A000100012Q00023Q00263Q0006360028001B000100042Q00023Q00254Q00023Q00274Q00023Q00214Q00023Q00153Q0006360029001C000100032Q00023Q00244Q00023Q00204Q00023Q00253Q000636002A001D000100052Q00023Q00244Q00023Q00204Q00023Q00224Q00023Q00254Q00023Q00233Q000636002B001E000100042Q00023Q00244Q00023Q001F4Q00023Q001D4Q00023Q00253Q000636002C001F000100042Q00023Q00244Q00023Q001F4Q00023Q00254Q00023Q001D4Q0083002D3Q001100108D002D005D002800108D002D007A002900108D002D007B002900108D002D007C002900108D002D007D002900108D002D007E002900108D002D007F002900108D002D0080002900108D002D0081002900108D002D0082002900108D002D0083002900108D002D0084002900108D002D0067002A00108D002D0061002A00108D002D0063002A00108D002D0085002B00108D002D0086002C000636001D0020000100022Q00023Q002D4Q00023Q00253Q000636002E0021000100042Q00023Q001D4Q00023Q00244Q00023Q001F4Q00023Q00254Q008F002F001C4Q008F0030002E4Q008F003100124Q0075003200013Q000291003300223Q001267003400873Q000621003400102Q01000100043C3Q00102Q01001267003400883Q000621003400102Q01000100043C3Q00102Q01000291003400233Q0012670035006C3Q0020500035003500890012670036006F3Q0012670037008A3Q00205000370037008B0012670038008C3Q00205000380038008D0012670039008C3Q00205000390039008E001267003A008F3Q000621003A001D2Q01000100043C3Q001D2Q01000291003A00243Q001233003B00153Q001233003C00903Q001233003D00913Q000636003E0025000100022Q00023Q00334Q00023Q003D3Q000636003F0026000100032Q00023Q00354Q00023Q00394Q00023Q00383Q000636004000270001000B2Q00023Q003E4Q00023Q003C4Q00023Q00374Q00023Q00334Q00023Q003D4Q00023Q002F4Q00028Q00023Q00314Q00023Q003A4Q00023Q00304Q00023Q003B3Q000636004100280001000A2Q00023Q003F4Q00023Q00314Q00023Q003A4Q00023Q00324Q00023Q00334Q00023Q003D4Q00023Q00364Q00028Q00023Q002F4Q00023Q00303Q00063600420029000100012Q00027Q0006360043002A000100052Q00028Q00023Q00344Q00023Q00414Q00023Q00424Q00023Q00403Q001267004400923Q002022004400440093001233004600944Q0005004400460002002050004400440095002022004500440096001233004700974Q000500450047000200202200460045009800205000483Q00162Q0005004600480002000604004600562Q013Q00043C3Q00562Q012Q008F004600424Q00400046000100012Q00193Q00014Q008F004600434Q00400046000100012Q00193Q00013Q002B3Q00053Q00028Q00026Q00F03F027Q004003043Q006D61746803053Q00666C2Q6F72021C3Q001233000200013Q001233000300023Q00268B3Q00060001000100043C3Q00060001002654000100180001000100043C3Q0018000100206B00043Q000300206B0005000100032Q000C00060004000500206B0006000600032Q00120007000600032Q000C000200020007001267000700043Q00205000070007000500208C00083Q00032Q00060007000200022Q008F3Q00073Q001267000700043Q00205000070007000500208C0008000100032Q00060007000200022Q008F000100073Q00207100030003000300043C3Q000200012Q002600046Q006D0004000200042Q0085000400024Q00193Q00017Q00013Q00028Q00031E3Q0006040001001500013Q00043C3Q001500012Q002600056Q006D5Q00052Q002600056Q006D0001000100052Q0026000500014Q008F00066Q008F000700014Q00050005000700022Q008F000400053Q0006040002001300013Q00043C3Q001300012Q0026000500024Q008F000600044Q008F000700024Q000B00086Q000300053Q00022Q008F000400054Q0085000400023Q00043C3Q001D00010006043Q001B00013Q00043C3Q001B00012Q002600056Q006D00053Q00052Q0085000500023Q00043C3Q001D0001001233000500014Q0085000500024Q00193Q00017Q00013Q00027Q004003203Q0006040001001700013Q00043C3Q001700012Q002600056Q006D5Q00052Q002600056Q006D0001000100052Q000C00053Q00012Q0026000600014Q008F00076Q008F000800014Q00050006000800022Q002900050005000600208C0004000500010006040002001500013Q00043C3Q001500012Q0026000500024Q008F000600044Q008F000700024Q000B00086Q000300053Q00022Q008F000400054Q0085000400023Q00043C3Q001F00010006043Q001D00013Q00043C3Q001D00012Q002600056Q006D00053Q00052Q0085000500023Q00043C3Q001F00012Q0026000500034Q0085000500024Q00193Q00019Q002Q0001044Q002600016Q0029000100014Q0085000100024Q00193Q00017Q00063Q00028Q0003063Q006C736869667403043Q006D61746803053Q00666C2Q6F72026Q00F041027Q0040020F3Q002666000100070001000100043C3Q00070001001267000200024Q008F00036Q0014000400014Q0092000200044Q007E00025Q001267000200033Q00205000020002000400206B00033Q00050010080004000600012Q000F0003000300042Q0092000200034Q007E00026Q00193Q00017Q00033Q00026Q003F40026Q003FC0028Q00020D3Q000E27000100040001000100043C3Q00040001002666000100060001000200043C3Q00060001001233000200034Q0085000200024Q002600026Q0026000300014Q006D00033Q00032Q008F000400014Q0092000200044Q007E00026Q00193Q00017Q00033Q00028Q00027Q0040026Q00F041020C3Q002666000100070001000100043C3Q000700012Q002600026Q008F00036Q0014000400014Q0092000200044Q007E00025Q0010080002000200012Q001200023Q000200206B0002000200032Q0085000200024Q00193Q00017Q00033Q00026Q002Q40027Q0040026Q00F03F02134Q002600026Q006D5Q000200206B0001000100012Q0026000200014Q008F00035Q0010080004000200010020010004000400032Q00050002000400022Q0026000300024Q008F00046Q008F000500014Q00050003000500022Q0026000400034Q008F000500023Q0010580006000100012Q00050004000600022Q000C0003000300042Q0085000300024Q00193Q00017Q00033Q0003063Q00737472696E6703043Q006773756203013Q002E01083Q001267000100013Q0020500001000100022Q008F00025Q001233000300033Q00029100046Q0092000100044Q007E00016Q00193Q00013Q00013Q00043Q0003063Q00737472696E6703063Q00666F726D617403043Q002530327803043Q0062797465010A3Q001267000100013Q002050000100010002001233000200033Q001267000300013Q0020500003000300042Q008F00046Q0065000300044Q008800016Q007E00016Q00193Q00017Q00053Q00034Q00026Q00F03F026Q00704003063Q00737472696E6703043Q006368617202113Q001233000200013Q001233000300024Q008F000400013Q001233000500023Q00040A0003000F000100206B00073Q0003001267000800043Q0020500008000800052Q008F000900074Q00060008000200022Q008F000900024Q002C0002000800092Q002900083Q000700208C3Q000800030004510003000500012Q0085000200024Q00193Q00017Q00063Q00028Q00026Q000840026Q00F03F026Q00704003063Q00737472696E6703043Q0062797465020F3Q001233000200014Q008F000300013Q002063000400010002001233000500033Q00040A0003000D0001002071000700020004001267000800053Q0020500008000800062Q008F00096Q008F000A00064Q00050008000A00022Q000C0002000700080004510003000500012Q0085000200024Q00193Q00017Q00093Q00026Q002240026Q005040026Q00204003013Q008003063Q00737472696E672Q033Q0072657003014Q0003063Q00612Q73657274028Q00021B3Q00206300020001000100206B0002000200020010580002000200022Q002600035Q001069000400030001001233000500034Q00050003000500022Q008F000100034Q008F00035Q001233000400043Q001267000500053Q002050000500050006001233000600074Q008F000700024Q00050005000700022Q008F000600014Q002C3Q00030006001267000300084Q008000045Q00206B000400040002002654000400170001000900043C3Q001700012Q002800046Q0075000400014Q00820003000200012Q00853Q00024Q00193Q00017Q00103Q00026Q00F03F022Q00C0997982DA41027Q0040022Q00A0D0F56CE741026Q000840023Q00B97937CE41026Q001040022Q0040A7FEA9E441026Q001440022Q00C09F9443D441026Q001840022Q008011AD60E341026Q001C40023Q00ABD983BF41026Q002040022Q00404633F8D641010A3Q0030623Q000100020030623Q000300040030623Q000500060030623Q000700080030623Q0009000A0030623Q000B000C0030623Q000D000E0030623Q000F00102Q00853Q00024Q00193Q00017Q00133Q00026Q00F03F026Q003040026Q001040026Q003140026Q005040026Q002E40026Q001C40026Q003240026Q000840027Q0040026Q003340026Q002440026Q001440026Q001840026Q002040026Q002A40026Q003640026Q002640026Q00394003C04Q008300035Q001233000400013Q001233000500023Q001233000600013Q00040A0004000D00012Q002600086Q008F00095Q002001000A00070001002071000A000A00032Q000C000A0001000A2Q00050008000A00022Q0078000300070008000451000400050001001233000400043Q001233000500053Q001233000600013Q00040A0004003C00010020010008000700064Q0008000300082Q0026000900014Q0026000A00024Q008F000B00083Q001233000C00074Q0005000A000C00022Q0026000B00024Q008F000C00083Q001233000D00084Q0005000B000D00022Q0026000C00034Q008F000D00083Q001233000E00094Q0039000C000E4Q000300093Q0002002001000A0007000A4Q00080003000A002001000A000700024Q000A0003000A2Q000C000A000A0009002001000B000700074Q000B0003000B2Q000C000A000A000B2Q0026000B00014Q0026000C00024Q008F000D00083Q001233000E00044Q0005000C000E00022Q0026000D00024Q008F000E00083Q001233000F000B4Q0005000D000F00022Q0026000E00034Q008F000F00083Q0012330010000C4Q0039000E00104Q0003000B3Q00022Q000C000A000A000B2Q0026000B00044Q006D000A000A000B2Q007800030007000A00045100040011000100205000040002000100205000050002000A00205000060002000900205000070002000300205000080002000D00205000090002000E002050000A00020007002050000B0002000F001233000C00013Q001233000D00053Q001233000E00013Q00040A000C009700012Q0026001000014Q0026001100024Q008F001200043Q0012330013000A4Q00050011001300022Q0026001200024Q008F001300043Q001233001400104Q00050012001400022Q0026001300024Q008F001400043Q001233001500114Q0039001300154Q000300103Q00022Q0026001100014Q0026001200054Q008F001300044Q008F001400054Q00050012001400022Q0026001300054Q008F001400044Q008F001500064Q00050013001500022Q0026001400054Q008F001500054Q008F001600064Q0039001400164Q000300113Q00022Q000C0012001000112Q0026001300044Q006D0012001200132Q0026001300014Q0026001400024Q008F001500083Q0012330016000E4Q00050014001600022Q0026001500024Q008F001600083Q001233001700124Q00050015001700022Q0026001600024Q008F001700083Q001233001800134Q0039001600184Q000300133Q00022Q0026001400014Q0026001500054Q008F001600084Q008F001700094Q00050015001700022Q0026001600054Q0026001700064Q008F001800084Q00060017000200022Q008F0018000A4Q0039001600184Q000300143Q00022Q000C0015000B00132Q000C0015001500142Q0026001600076Q00160016000F2Q000C0015001500164Q00160003000F2Q000C0015001500162Q0026001600044Q006D0015001500162Q008F000B000A4Q008F000A00094Q008F000900084Q000C0016000700152Q0026001700044Q006D0008001600172Q008F000700064Q008F000600054Q008F000500044Q000C0016001500122Q0026001700044Q006D000400160017000451000C00480001002050000C000200012Q000C000C000C00042Q0026000D00044Q006D000C000C000D00108D00020001000C002050000C0002000A2Q000C000C000C00052Q0026000D00044Q006D000C000C000D00108D0002000A000C002050000C000200092Q000C000C000C00062Q0026000D00044Q006D000C000C000D00108D00020009000C002050000C000200032Q000C000C000C00072Q0026000D00044Q006D000C000C000D00108D00020003000C002050000C0002000D2Q000C000C000C00082Q0026000D00044Q006D000C000C000D00108D0002000D000C002050000C0002000E2Q000C000C000C00092Q0026000D00044Q006D000C000C000D00108D0002000E000C002050000C000200072Q000C000C000C000A2Q0026000D00044Q006D000C000C000D00108D00020007000C002050000C0002000F2Q000C000C000C000B2Q0026000D00044Q006D000C000C000D00108D0002000F000C2Q00193Q00017Q00093Q00026Q00F03F026Q005040026Q001040027Q0040026Q000840026Q001440026Q001840026Q001C40026Q00204001374Q002600016Q008F00026Q008000036Q00050001000300022Q008F3Q00014Q0026000100014Q008300026Q0006000100020002001233000200014Q008000035Q001233000400023Q00040A0002001200012Q0026000600024Q008F00076Q008F000800054Q008F000900014Q00450006000900010004510002000C00012Q0026000200034Q0026000300043Q002050000400010001001233000500034Q00050003000500022Q0026000400043Q002050000500010004001233000600034Q00050004000600022Q0026000500043Q002050000600010005001233000700034Q00050005000700022Q0026000600043Q002050000700010003001233000800034Q00050006000800022Q0026000700043Q002050000800010006001233000900034Q00050007000900022Q0026000800043Q002050000900010007001233000A00034Q00050008000A00022Q0026000900043Q002050000A00010008001233000B00034Q00050009000B00022Q0026000A00043Q002050000B00010009001233000C00034Q0005000A000C00022Q002C00030003000A2Q0092000200034Q007E00026Q00193Q00017Q00053Q0003013Q005C03063Q00737472696E6703063Q00666F726D617403053Q00752530347803043Q0062797465010E3Q001233000100014Q002600028Q000200023Q0006210002000B0001000100043C3Q000B0001001267000200023Q002050000200020003001233000300043Q00202200043Q00052Q0065000400054Q000300023Q00022Q002C0001000100022Q0085000100024Q00193Q00017Q00013Q0003043Q006E752Q6C01033Q001233000100014Q0085000100024Q00193Q00017Q00183Q0003053Q00652Q726F7203123Q0063697263756C6172207265666572656E63652Q0103063Q00726177676574026Q00F03F0003043Q006E657874028Q0003053Q00706169727303043Q007479706503063Q006E756D62657203293Q00696E76616C6964207461626C653A206D69786564206F7220696E76616C6964206B6579207479706573031B3Q00696E76616C6964207461626C653A2073706172736520612Q72617903063Q0069706169727303053Q007461626C6503063Q00696E7365727403013Q005B03063Q00636F6E63617403013Q002C03013Q005D03063Q00737472696E6703013Q003A03013Q007B03013Q007D026D4Q008300025Q000621000100050001000100043C3Q000500012Q008300036Q008F000100036Q000300013Q0006040003000B00013Q00043C3Q000B0001001267000300013Q001233000400024Q008200030002000100204A00013Q0003001267000300044Q008F00045Q001233000500054Q000500030005000200268B000300170001000600043C3Q00170001001267000300074Q008F00046Q000600030002000200268B000300460001000600043C3Q00460001001233000300083Q001267000400094Q008F00056Q004C00040002000600043C3Q002500010012670008000A4Q008F000900074Q0006000800020002002654000800240001000B00043C3Q00240001001267000800013Q0012330009000C4Q008200080002000100206300030003000500067A0004001C0001000100043C3Q001C00012Q008000045Q00060E0003002D0001000400043C3Q002D0001001267000400013Q0012330005000D4Q00820004000200010012670004000E4Q008F00056Q004C00040002000600043C3Q003900010012670009000F3Q0020500009000900102Q008F000A00024Q0026000B6Q008F000C00084Q008F000D00014Q0039000B000D4Q005700093Q000100067A000400310001000200043C3Q0031000100204A00013Q0006001233000400113Q0012670005000F3Q0020500005000500122Q008F000600023Q001233000700134Q0005000500070002001233000600144Q002C0004000400062Q0085000400023Q00043C3Q006C0001001267000300094Q008F00046Q004C00030002000500043C3Q006000010012670008000A4Q008F000900064Q0006000800020002002654000800520001001500043C3Q00520001001267000800013Q0012330009000C4Q00820008000200010012670008000F3Q0020500008000800102Q008F000900024Q0026000A6Q008F000B00064Q008F000C00014Q0005000A000C0002001233000B00164Q0026000C6Q008F000D00074Q008F000E00014Q0005000C000E00022Q002C000A000A000C2Q00450008000A000100067A0003004A0001000200043C3Q004A000100204A00013Q0006001233000300173Q0012670004000F3Q0020500004000400122Q008F000500023Q001233000600134Q0005000400060002001233000500184Q002C0003000300052Q0085000300024Q00193Q00017Q00033Q0003013Q002203043Q006773756203093Q005B257A012D1F5C225D01093Q001233000100013Q00202200023Q0002001233000400034Q002600056Q0005000200050002001233000300014Q002C0001000100032Q0085000100024Q00193Q00017Q00093Q0003043Q006D61746803043Q006875676503053Q00652Q726F7203193Q00756E6578706563746564206E756D6265722076616C7565202703083Q00746F737472696E6703013Q002703063Q00737472696E6703063Q00666F726D617403053Q00252E313467011A3Q0006383Q000B00013Q00043C3Q000B0001001267000100013Q0020500001000100022Q0014000100013Q0006103Q00050001000100043C3Q000B0001001267000100013Q0020500001000100020006560001001300013Q00043C3Q00130001001267000100033Q001233000200043Q001267000300054Q008F00046Q0006000300020002001233000400064Q002C0002000200042Q0082000100020001001267000100073Q002050000100010008001233000200094Q008F00036Q0092000100034Q007E00016Q00193Q00017Q00043Q0003043Q007479706503053Q00652Q726F7203113Q00756E65787065637465642074797065202703013Q002702133Q001267000200014Q008F00036Q00060002000200022Q002600038Q0003000300020006040003000C00013Q00043C3Q000C00012Q008F000400034Q008F00056Q008F000600014Q0092000400064Q007E00045Q001267000400023Q001233000500034Q008F000600023Q001233000700044Q002C0005000500072Q00820004000200012Q00193Q00019Q002Q0001054Q002600016Q008F00026Q0092000100024Q007E00016Q00193Q00017Q00043Q00026Q00F03F03063Q0073656C65637403013Q00232Q0100104Q008300015Q001233000200013Q001267000300023Q001233000400034Q000B00056Q000300033Q0002001233000400013Q00040A0002000E0001001267000600024Q008F000700054Q000B00086Q000300063Q000200204A0001000600040004510002000800012Q0085000100024Q00193Q00017Q00023Q00026Q00F03F2Q033Q0073756204114Q008F000400014Q008000055Q001233000600013Q00040A0004000D000100202200083Q00022Q008F000A00074Q008F000B00074Q00050008000B00024Q00080002000800060E0008000C0001000300043C3Q000C00012Q0085000700023Q0004510004000400012Q008000045Q0020630004000400012Q0085000400024Q00193Q00017Q00073Q00026Q00F03F2Q033Q0073756203013Q000A03053Q00652Q726F7203063Q00737472696E6703063Q00666F726D617403143Q002573206174206C696E6520256420636F6C202564031A3Q001233000300013Q001233000400013Q001233000500013Q002001000600010001001233000700013Q00040A00050010000100206300040004000100202200093Q00022Q008F000B00084Q008F000C00084Q00050009000C000200268B0009000F0001000300043C3Q000F0001002063000300030001001233000400013Q000451000500060001001267000500043Q001267000600053Q002050000600060006001233000700074Q008F000800024Q008F000900034Q008F000A00044Q00390006000A4Q005700053Q00012Q00193Q00017Q00123Q0003043Q006D61746803053Q00666C2Q6F72025Q00C05F4003063Q00737472696E6703043Q0063686172025Q00FC9F40026Q005040026Q006840026Q006040024Q00E0FFEF40026Q00B040026Q006C40024Q002QFF3041026Q001041026Q006E4003053Q00652Q726F7203063Q00666F726D6174031E3Q00696E76616C696420756E69636F646520636F6465706F696E74202725782701473Q001267000100013Q00205000010001000200264D3Q000A0001000300043C3Q000A0001001267000200043Q0020500002000200052Q008F00036Q0092000200034Q007E00025Q00043C3Q003F000100264D3Q00170001000600043C3Q00170001001267000200043Q0020500002000200052Q008F000300013Q00208C00043Q00072Q000600030002000200206300030003000800206B00043Q00070020630004000400092Q0092000200044Q007E00025Q00043C3Q003F000100264D3Q00290001000A00043C3Q00290001001267000200043Q0020500002000200052Q008F000300013Q00208C00043Q000B2Q000600030002000200206300030003000C2Q008F000400013Q00206B00053Q000B00208C0005000500072Q000600040002000200206300040004000900206B00053Q00070020630005000500092Q0092000200054Q007E00025Q00043C3Q003F000100264D3Q003F0001000D00043C3Q003F0001001267000200043Q0020500002000200052Q008F000300013Q00208C00043Q000E2Q000600030002000200206300030003000F2Q008F000400013Q00206B00053Q000E00208C00050005000B2Q00060004000200020020630004000400092Q008F000500013Q00206B00063Q000B00208C0006000600072Q000600050002000200206300050005000900206B00063Q00070020630006000600092Q0092000200064Q007E00025Q001267000200103Q001267000300043Q002050000300030011001233000400124Q008F00056Q0039000300054Q005700023Q00012Q00193Q00017Q000B3Q0003083Q00746F6E756D6265722Q033Q00737562026Q00F03F026Q001040026Q003040026Q001C40026Q002440026Q00EB40026Q009040025Q0080EB40026Q00F040011E3Q001267000100013Q00202200023Q0002001233000400033Q001233000500044Q0005000200050002001233000300054Q0005000100030002001267000200013Q00202200033Q0002001233000500063Q001233000600074Q0005000300060002001233000400054Q00050002000400020006040002001900013Q00043C3Q001900012Q002600035Q0020010004000100080020710004000400092Q000C00040004000200200100040004000A00206300040004000B2Q0092000300044Q007E00035Q00043C3Q001D00012Q002600036Q008F000400014Q0092000300044Q007E00036Q00193Q00017Q00103Q00034Q00026Q00F03F03043Q0062797465026Q002Q40031B3Q00636F6E74726F6C2063686172616374657220696E20737472696E67026Q0057402Q033Q0073756203013Q007503053Q006D61746368031B3Q005E5B64445D5B3839614162425D257825785C75257825782578257803093Q005E257825782578257803203Q00696E76616C696420756E69636F64652065736361706520696E20737472696E6703153Q00696E76616C69642065736361706520636861722027030B3Q002720696E20737472696E67026Q00414003213Q00657870656374656420636C6F73696E672071756F746520666F7220737472696E67025E3Q001233000200013Q0020630003000100022Q008F000400034Q008000055Q000656000300580001000500043C3Q0058000100202200053Q00032Q008F000700034Q0005000500070002002666000500110001000400043C3Q001100012Q002600066Q008F00076Q008F000800033Q001233000900054Q004500060009000100043C3Q0056000100268B0005004B0001000600043C3Q004B00012Q008F000600023Q00202200073Q00072Q008F000900043Q002001000A000300022Q00050007000A00022Q002C00020006000700206300030003000200202200063Q00072Q008F000800034Q008F000900034Q000500060009000200268B000600390001000800043C3Q0039000100202200073Q00090012330009000A3Q002063000A000300022Q00050007000A0002000621000700310001000100043C3Q0031000100202200073Q00090012330009000B3Q002063000A000300022Q00050007000A0002000621000700310001000100043C3Q003100012Q002600076Q008F00085Q002001000900030002001233000A000C4Q00050007000A00022Q008F000800024Q0026000900014Q008F000A00074Q00060009000200022Q002C0002000800092Q0080000800074Q000C00030003000800043C3Q004900012Q0026000700026Q000700070006000621000700450001000100043C3Q004500012Q002600076Q008F00085Q002001000900030002001233000A000D4Q008F000B00063Q001233000C000E4Q002C000A000A000C2Q00450007000A00012Q008F000700024Q0026000800036Q0008000800062Q002C00020007000800206300040003000200043C3Q0056000100268B000500560001000F00043C3Q005600012Q008F000600023Q00202200073Q00072Q008F000900043Q002001000A000300022Q00050007000A00022Q002C0002000600072Q008F000600023Q0020630007000300022Q0018000600033Q00206300030003000200043C3Q000300012Q002600056Q008F00066Q008F000700013Q001233000800104Q00450005000800012Q00193Q00017Q00053Q002Q033Q00737562026Q00F03F03083Q00746F6E756D62657203103Q00696E76616C6964206E756D626572202703013Q0027021A4Q002600026Q008F00036Q008F000400014Q0026000500014Q000500020005000200202200033Q00012Q008F000500013Q0020010006000200022Q0005000300060002001267000400034Q008F000500034Q0006000400020002000621000400160001000100043C3Q001600012Q0026000500024Q008F00066Q008F000700013Q001233000800044Q008F000900033Q001233000A00054Q002C00080008000A2Q00450005000800012Q008F000500044Q008F000600024Q0018000500034Q00193Q00017Q00043Q002Q033Q00737562026Q00F03F03113Q00696E76616C6964206C69746572616C202703013Q0027021A4Q002600026Q008F00036Q008F000400014Q0026000500014Q000500020005000200202200033Q00012Q008F000500013Q0020010006000200022Q00050003000600022Q0026000400026Q000400040003000621000400150001000100043C3Q001500012Q0026000400034Q008F00056Q008F000600013Q001233000700034Q008F000800033Q001233000900044Q002C0007000700092Q00450004000700012Q0026000400046Q0004000400032Q008F000500024Q0018000400034Q00193Q00017Q00053Q00026Q00F03F2Q033Q0073756203013Q005D03013Q002C03133Q00657870656374656420275D27206F7220272C2702364Q008300025Q001233000300013Q0020630001000100012Q000D000400044Q002600056Q008F00066Q008F000700014Q0026000800014Q0075000900014Q00050005000900022Q008F000100053Q00202200053Q00022Q008F000700014Q008F000800014Q000500050008000200268B000500130001000300043C3Q0013000100206300010001000100043C3Q003200012Q0026000500024Q008F00066Q008F000700014Q004F0005000700062Q008F000100064Q008F000400054Q00780002000300040020630003000300012Q002600056Q008F00066Q008F000700014Q0026000800014Q0075000900014Q00050005000900022Q008F000100053Q00202200053Q00022Q008F000700014Q008F000800014Q000500050008000200206300010001000100268B0005002A0001000300043C3Q002A000100043C3Q00320001002654000500030001000400043C3Q000300012Q0026000600034Q008F00076Q008F000800013Q001233000900054Q004500060009000100043C3Q000300012Q008F000400024Q008F000500014Q0018000400034Q00193Q00017Q00093Q00026Q00F03F2Q033Q0073756203013Q007D03013Q002203173Q00657870656374656420737472696E6720666F72206B657903013Q003A03163Q00657870656374656420273A27206166746572206B657903013Q002C03133Q00657870656374656420277D27206F7220272C27025E4Q008300025Q0020630001000100012Q000D000300044Q002600056Q008F00066Q008F000700014Q0026000800014Q0075000900014Q00050005000900022Q008F000100053Q00202200053Q00022Q008F000700014Q008F000800014Q000500050008000200268B000500120001000300043C3Q0012000100206300010001000100043C3Q005A000100202200053Q00022Q008F000700014Q008F000800014Q00050005000800020026540005001D0001000400043C3Q001D00012Q0026000500024Q008F00066Q008F000700013Q001233000800054Q00450005000800012Q0026000500034Q008F00066Q008F000700014Q004F0005000700062Q008F000100064Q008F000300054Q002600056Q008F00066Q008F000700014Q0026000800014Q0075000900014Q00050005000900022Q008F000100053Q00202200053Q00022Q008F000700014Q008F000800014Q0005000500080002002654000500350001000600043C3Q003500012Q0026000500024Q008F00066Q008F000700013Q001233000800074Q00450005000800012Q002600056Q008F00065Q0020630007000100012Q0026000800014Q0075000900014Q00050005000900022Q008F000100054Q0026000500034Q008F00066Q008F000700014Q004F0005000700062Q008F000100064Q008F000400054Q00780002000300042Q002600056Q008F00066Q008F000700014Q0026000800014Q0075000900014Q00050005000900022Q008F000100053Q00202200053Q00022Q008F000700014Q008F000800014Q000500050008000200206300010001000100268B000500520001000300043C3Q0052000100043C3Q005A0001002654000500020001000800043C3Q000200012Q0026000600024Q008F00076Q008F000800013Q001233000900094Q004500060009000100043C3Q000200012Q008F000300024Q008F000400014Q0018000300034Q00193Q00017Q00033Q002Q033Q0073756203163Q00756E657870656374656420636861726163746572202703013Q002702163Q00202200023Q00012Q008F000400014Q008F000500014Q00050002000500022Q002600038Q0003000300020006040003000D00013Q00043C3Q000D00012Q008F000400034Q008F00056Q008F000600014Q0092000400064Q007E00046Q0026000400014Q008F00056Q008F000600013Q001233000700024Q008F000800023Q001233000900034Q002C0007000700092Q00450004000700012Q00193Q00017Q00063Q0003043Q007479706503063Q00737472696E6703053Q00652Q726F7203263Q00657870656374656420617267756D656E74206F66207479706520737472696E672C20676F7420026Q00F03F03103Q00747261696C696E67206761726261676501263Q001267000100014Q008F00026Q00060001000200020026540001000C0001000200043C3Q000C0001001267000100033Q001233000200043Q001267000300014Q008F00046Q00060003000200022Q002C0002000200032Q00820001000200012Q002600016Q008F00026Q0026000300014Q008F00045Q001233000500054Q0026000600024Q0075000700014Q0039000300074Q002A00013Q00022Q0026000300014Q008F00046Q008F000500024Q0026000600024Q0075000700014Q00050003000700022Q008F000200034Q008000035Q000656000200240001000300043C3Q002400012Q0026000300034Q008F00046Q008F000500023Q001233000600064Q00450003000600012Q0085000100024Q00193Q00017Q000B3Q0003073Q0072657175657374030C3Q00682Q74705F72657175657374030B3Q0073796E5F7265717565737403043Q00682Q7470031B3Q00482Q5450207265717565737473206E6F742073752Q706F7274656403053Q007063612Q6C03043Q007479706503053Q007461626C6503123Q00436F2Q6E656374696F6E20452Q726F723A2003083Q00746F737472696E6703073Q00556E6B6E6F776E012B3Q001267000100013Q0006210001000E0001000100043C3Q000E0001001267000100023Q0006210001000E0001000100043C3Q000E0001001267000100033Q0006210001000E0001000100043C3Q000E0001001267000100043Q0006040001000E00013Q00043C3Q000E0001001267000100043Q002050000100010001000621000100130001000100043C3Q001300012Q000D000200023Q001233000300054Q0018000200033Q001267000200063Q00063600033Q000100022Q00023Q00014Q00028Q004C0002000200030006040002002100013Q00043C3Q00210001001267000400074Q008F000500034Q000600040002000200268B000400210001000800043C3Q002100012Q0085000300023Q00043C3Q002A00012Q000D000400043Q001233000500093Q0012670006000A3Q00063F000700270001000300043C3Q002700010012330007000B4Q00060006000200022Q002C0005000500062Q0018000400034Q00193Q00013Q00018Q00054Q00268Q0026000100014Q00923Q00014Q007E8Q00193Q00019Q003Q00014Q00193Q00017Q00043Q0003043Q0067616D65030A3Q004765745365727669636503133Q00526278416E616C797469637353657276696365030B3Q00476574436C69656E74496400083Q0012673Q00013Q0020225Q0002001233000200034Q00053Q000200020020225Q00042Q00923Q00014Q007E8Q00193Q00017Q00083Q002Q033Q0055726C03143Q002F7075626C69632F636F2Q6E656374697669747903063Q004D6574686F642Q033Q00474554030A3Q00537461747573436F6465026Q006940025Q00D07A40031A3Q00682Q7470733A2Q2F6170692E706C61746F622Q6F73742E6E657400214Q00268Q008300013Q00022Q0026000200013Q001233000300024Q002C00020002000300108D0001000100020030620001000300042Q004C3Q000200010006043Q001000013Q00043C3Q0010000100205000023Q00050026540002001E0001000600043C3Q001E000100205000023Q00050026540002001E0001000700043C3Q001E0001001233000200084Q007F000200014Q002600026Q008300033Q00022Q0026000400013Q001233000500024Q002C00040004000500108D0003000100040030620003000300042Q004C0002000200030006210002001E0001000100043C3Q001E00012Q007500046Q0085000400024Q0075000200014Q0085000200024Q00193Q00017Q00053Q00034Q00026Q00F03F026Q003040026Q003A40025Q0040584000123Q0012333Q00013Q001233000100023Q001233000200033Q001233000300023Q00040A0001001000012Q008F00056Q002600066Q0026000700014Q0026000800024Q00870008000100020020710008000800042Q00060007000200020020630007000700052Q00060006000200022Q002C3Q000500060004510001000500012Q00853Q00024Q00193Q00017Q00133Q0003303Q0044656C74612F4E6574776F726B20452Q726F7221205573652056504E206F72206368616E6765204578656375746F722E025Q00C082402Q033Q0055726C030D3Q002F7075626C69632F737461727403063Q004D6574686F6403043Q00504F535403043Q00426F647903073Q007365727669636503093Q00536572766963654964030A3Q006964656E74696669657203073Q0048656164657273030C3Q00436F6E74656E742D5479706503103Q00612Q706C69636174696F6E2F6A736F6E030A3Q00537461747573436F6465026Q00694003073Q0073752Q63652Q7303043Q00646174612Q033Q0075726C03123Q0053657276657220556E726561636861626C6500414Q00268Q00873Q000100020006213Q00070001000100043C3Q000700012Q007500015Q001233000200014Q0018000100034Q0026000100013Q0020630001000100022Q0026000200024Q00870002000100020006240001003D0001000200043C3Q003D00012Q0026000100034Q008300023Q00042Q0026000300043Q001233000400044Q002C00030003000400108D0002000300030030620002000500062Q0026000300054Q008300043Q00022Q0026000500063Q00205000050005000900108D0004000800052Q0026000500074Q0026000600084Q0011000600014Q000300053Q000200108D0004000A00052Q000600030002000200108D0002000700032Q008300033Q00010030620003000C000D00108D0002000B00032Q004C0001000200020006040001003800013Q00043C3Q0038000100205000030001000E00268B000300380001000F00043C3Q003800012Q0026000300093Q0020500004000100072Q00060003000200020020500004000300100006040004003800013Q00043C3Q003800010020500004000300110020500004000400122Q007F0004000A4Q0026000400024Q00870004000100022Q007F000400014Q0075000400014Q00260005000A4Q0018000400034Q007500035Q00063F0004003C0001000200043C3Q003C0001001233000400134Q0018000300034Q0075000100014Q00260002000A4Q0018000100034Q00193Q00017Q001C3Q00030A3Q006964656E7469666965722Q033Q006B657903053Q006E6F6E63652Q033Q0055726C030F3Q002F7075626C69632F7265642Q656D2F03093Q0053657276696365496403063Q004D6574686F6403043Q00504F535403043Q00426F647903073Q0048656164657273030C3Q00436F6E74656E742D5479706503103Q00612Q706C69636174696F6E2F6A736F6E030A3Q00537461747573436F6465026Q00694003073Q0073752Q63652Q7303043Q006461746103053Q0076616C696403043Q006861736803043Q007472756503013Q002D030B3Q00506C61746F53656372657403093Q00777269746566696C65030B3Q004B657946696C654E616D6503073Q0053752Q63652Q7303163Q00496E7465677269747920436865636B204661696C656403073Q006D652Q73616765030B3Q00496E76616C6964204B6579030C3Q0053657276657220452Q726F7201644Q002600016Q00870001000100022Q008300023Q00022Q0026000300014Q0026000400024Q0011000400014Q000300033Q000200108D00020001000300108D000200024Q0026000300033Q0006040003000D00013Q00043C3Q000D000100108D0002000300012Q0026000300044Q008300043Q00042Q0026000500053Q001233000600054Q0026000700064Q0026000800073Q0020500008000800062Q00060007000200022Q002C00050005000700108D0004000400050030620004000700082Q0026000500084Q008F000600024Q000600050002000200108D0004000900052Q008300053Q00010030620005000B000C00108D0004000A00052Q004C0003000200040006040003005E00013Q00043C3Q005E000100205000050003000D00268B0005005E0001000E00043C3Q005E00012Q0026000500093Q0020500006000300092Q000600050002000200205000060005000F0006040006005800013Q00043C3Q005800010020500006000500100020500006000600110006040006005800013Q00043C3Q005800012Q0026000600033Q0006040006004D00013Q00043C3Q004D00010020500006000500100020500006000600122Q0026000700013Q001233000800133Q001233000900144Q008F000A00013Q001233000B00144Q0026000C00073Q002050000C000C00152Q002C00080008000C2Q00060007000200020006380006004A0001000700043C3Q004A0001001267000600163Q0006040006004700013Q00043C3Q00470001001267000600164Q0026000700073Q0020500007000700172Q008F00086Q00450006000800012Q0075000600013Q001233000700184Q0018000600034Q007500065Q001233000700194Q0018000600033Q001267000600163Q0006040006005500013Q00043C3Q00550001001267000600164Q0026000700073Q0020500007000700172Q008F00086Q00450006000800012Q0075000600013Q001233000700184Q0018000600034Q007500065Q00205000070005001A0006210007005D0001000100043C3Q005D00010012330007001B4Q0018000600034Q007500055Q00063F000600620001000400043C3Q006200010012330006001C4Q0018000500034Q00193Q00017Q00123Q0003043Q0067616D65030A3Q004765745365727669636503073Q00506C6179657273030B3Q004C6F63616C506C61796572030C3Q0057616974466F724368696C6403093Q00506C61796572477569030E3Q0046696E6446697273744368696C64030A3Q004F6C644775694E616D6503073Q0044657374726F7903043Q007461736B03043Q0077616974029A5Q99B93F03023Q005F4703063Q005365637265742Q01030A3Q006C6F6164737472696E6703073Q00482Q7470476574030D3Q004D61696E53637269707455524C00243Q0012673Q00013Q0020225Q0002001233000200034Q00053Q000200020020505Q000400202200013Q0005001233000300064Q00050001000300020020220002000100072Q002600045Q0020500004000400082Q00050002000400020006040002001700013Q00043C3Q001700012Q002600025Q0020500002000200084Q0002000100020020220002000200092Q00820002000200010012670002000A3Q00205000020002000B0012330003000C4Q00820002000200010012670002000D4Q002600035Q00205000030003000E00204A00020003000F001267000200103Q001267000300013Q0020220003000300112Q002600055Q0020500005000500122Q0039000300054Q000300023Q00022Q00400002000100012Q00193Q00017Q00783Q0003043Q0067616D65030A3Q004765745365727669636503073Q00506C6179657273030B3Q004C6F63616C506C6179657203073Q00436F726547756903053Q007063612Q6C030C3Q0057616974466F724368696C6403093Q00506C61796572477569030E3Q0046696E6446697273744368696C64030E3Q0052656E645F4B657953797374656D03073Q0044657374726F7903083Q00496E7374616E63652Q033Q006E657703093Q005363722Q656E47756903043Q004E616D65030C3Q0052657365744F6E537061776E010003053Q004672616D6503043Q0053697A6503053Q005544696D32028Q00025Q00407540025Q00407A4003083Q00506F736974696F6E026Q00E03F025Q004065C0025Q00406AC003103Q004261636B67726F756E64436F6C6F723303063Q00436F6C6F723303073Q0066726F6D524742026Q002E4003063Q004163746976652Q0103093Q004472612Q6761626C6503083Q005549436F726E6572030C3Q00436F726E657252616469757303043Q005544696D03083Q0055495374726F6B6503093Q00546869636B6E652Q73027Q004003053Q00436F6C6F72026Q004440030A3Q005465787442752Q746F6E026Q003E40026Q00F03F025Q008041C0026Q00244003163Q004261636B67726F756E645472616E73706172656E637903043Q005465787403013Q0058030A3Q0054657874436F6C6F7233025Q00E06F40026Q00494003043Q00466F6E7403043Q00456E756D030A3Q00476F7468616D426F6C6403083Q005465787453697A65026Q00324003063Q005A496E64657803113Q004D6F75736542752Q746F6E31436C69636B03073Q00436F2Q6E65637403093Q00546578744C6162656C03073Q004875624E616D65026Q003440025Q00406540026Q00304002CD5QCCEC3F029A5Q99A93F030E3Q004875624465736372697074696F6E026Q002C40030B3Q00546578745772612Q706564025Q00405A40030B3Q0053686F77446973636F7264026Q33EB3F025Q00804140026Q33B33F03123Q006Q204A4F494E20444953434F5244026Q005640025Q00405940025Q00406E40030A3Q00496D6167654C6162656C029A5Q99B93F026Q0024C003053Q00496D61676503183Q00726278612Q73657469643A2Q2F3138353035373238323031025Q00804640030D3Q0053686F77496E7374616772616D03163Q006Q20464F2Q4C4F5720494E5354414752414D025Q00206C40026Q004840026Q005B4003183Q00726278612Q73657469643A2Q2F3138333Q353836333832030B3Q0053686F77596F757475626503173Q006Q2053554253435249424520594F5554554245031B3Q00726278612Q73657469643A2Q2F383235333239383930313738303403073Q0054657874426F78030F3Q00506C616365686F6C64657254657874030C3Q00456E746572204B65793Q2E034Q00030E3Q00476F7468616D53656D69626F6C64026Q003940029A5Q99D93F025Q0040504003063Q00564552494659026Q005E4002CD5QCCE03F03073Q00474554204B4559030B3Q005374617475734C6162656C025Q00C05C4003143Q0057616974696E6720666F7220696E7075743Q2E025Q00C0624003063Q00476F7468616D026Q002840026Q00644003063Q00697366696C65030B3Q004B657946696C654E616D6503083Q007265616466696C65031D3Q00466F756E64207361766564206B65792C20766572696679696E673Q2E03043Q007461736B03053Q00737061776E00A7022Q0012673Q00013Q0020225Q0002001233000200034Q00053Q000200020020505Q0004001267000100013Q002022000100010002001233000300054Q0005000100030002001267000200063Q00063600033Q000100012Q00023Q00014Q00060002000200020006040002001100013Q00043C3Q0011000100063F000200140001000100043C3Q0014000100202200023Q0007001233000400084Q00050002000400020020220003000200090012330005000A4Q00050003000500020006040003001C00013Q00043C3Q001C000100205000030002000A00202200030003000B2Q00820003000200010012670003000C3Q00205000030003000D0012330004000E4Q008F000500024Q00050003000500020030620003000F000A0030620003001000110012670004000C3Q00205000040004000D001233000500124Q008F000600034Q0005000400060002001267000500143Q00205000050005000D001233000600153Q001233000700163Q001233000800153Q001233000900174Q000500050009000200108D000400130005001267000500143Q00205000050005000D001233000600193Q0012330007001A3Q001233000800193Q0012330009001B4Q000500050009000200108D0004001800050012670005001D3Q00205000050005001E0012330006001F3Q0012330007001F3Q0012330008001F4Q000500050008000200108D0004001C00050030620004002000210030620004002200210012670005000C3Q00205000050005000D001233000600234Q008F000700044Q0005000500070002001267000600253Q00205000060006000D001233000700153Q0012330008001F4Q000500060008000200108D0005002400060012670005000C3Q00205000050005000D001233000600264Q008F000700044Q00050005000700020030620005002700280012670006001D3Q00205000060006001E0012330007002A3Q0012330008002A3Q0012330009002A4Q000500060009000200108D0005002900060012670006000C3Q00205000060006000D0012330007002B4Q008F000800044Q0005000600080002001267000700143Q00205000070007000D001233000800153Q0012330009002C3Q001233000A00153Q001233000B002C4Q00050007000B000200108D000600130007001267000700143Q00205000070007000D0012330008002D3Q0012330009002E3Q001233000A00153Q001233000B002F4Q00050007000B000200108D00060018000700306200060030002D0030620006003100320012670007001D3Q00205000070007001E001233000800343Q001233000900353Q001233000A00354Q00050007000A000200108D000600330007001267000700373Q00205000070007003600205000070007003800108D00060036000700306200060039003A0030620006003B002F00205000070006003C00202200070007003D00063600090001000100012Q00023Q00034Q00450007000900010012670007000C3Q00205000070007000D0012330008003E4Q008F000900044Q0005000700090002001267000800143Q00205000080008000D0012330009002D3Q001233000A00153Q001233000B00153Q001233000C00354Q00050008000C000200108D0007001300082Q002600085Q00205000080008003F00108D0007003100080012670008001D3Q00205000080008001E001233000900403Q001233000A00403Q001233000B00404Q00050008000B000200108D0007001C00080012670008001D3Q00205000080008001E001233000900153Q001233000A00413Q001233000B00344Q00050008000B000200108D000700330008001267000800373Q00205000080008003600205000080008003800108D0007003600080030620007003900420012670008000C3Q00205000080008000D001233000900234Q008F000A00074Q00050008000A0002001267000900253Q00205000090009000D001233000A00153Q001233000B001F4Q00050009000B000200108D0008002400090012670008000C3Q00205000080008000D0012330009003E4Q008F000A00044Q00050008000A0002001267000900143Q00205000090009000D001233000A00433Q001233000B00153Q001233000C00153Q001233000D00354Q00050009000D000200108D000800130009001267000900143Q00205000090009000D001233000A00443Q001233000B00153Q001233000C00153Q001233000D00354Q00050009000D000200108D00080018000900306200080030002D2Q002600095Q00205000090009004500108D0008003100090012670009001D3Q00205000090009001E001233000A00153Q001233000B00413Q001233000C00344Q00050009000C000200108D000800330009001267000900373Q00205000090009003600205000090009003800108D000800360009003062000800390046003062000800470021000291000900023Q001233000A00484Q0026000B5Q002050000B000B0049000604000B00292Q013Q00043C3Q00292Q01001267000B000C3Q002050000B000B000D001233000C002B4Q008F000D00044Q0005000B000D0002001267000C00143Q002050000C000C000D001233000D004A3Q001233000E00153Q001233000F00153Q0012330010004B4Q0005000C0010000200108D000B0013000C001267000C00143Q002050000C000C000D001233000D004C3Q001233000E00153Q001233000F00154Q008F0010000A4Q0005000C0010000200108D000B0018000C003062000B0031004D003062000B00360038003062000B00390046001267000C001D3Q002050000C000C001E001233000D004E3Q001233000E004F3Q001233000F00504Q0005000C000F000200108D000B001C000C001267000C001D3Q002050000C000C000D001233000D002D3Q001233000E002D3Q001233000F002D4Q0005000C000F000200108D000B0033000C001267000C000C3Q002050000C000C000D001233000D00234Q008F000E000B4Q0045000C000E00012Q008F000C00094Q008F000D000B4Q0082000C00020001001267000C000C3Q002050000C000C000D001233000D00514Q008F000E000B4Q0005000C000E0002001267000D00143Q002050000D000D000D001233000E00153Q001233000F00403Q001233001000153Q001233001100404Q0005000D0011000200108D000C0013000D001267000D00143Q002050000D000D000D001233000E00523Q001233000F00153Q001233001000193Q001233001100534Q0005000D0011000200108D000C0018000D003062000C0030002D003062000C00540055002050000D000B003C002022000D000D003D000636000F0003000100032Q00743Q00014Q00748Q00023Q00044Q0045000D000F0001002063000A000A00562Q0026000B5Q002050000B000B0057000604000B007A2Q013Q00043C3Q007A2Q01001267000B000C3Q002050000B000B000D001233000C002B4Q008F000D00044Q0005000B000D0002001267000C00143Q002050000C000C000D001233000D004A3Q001233000E00153Q001233000F00153Q0012330010004B4Q0005000C0010000200108D000B0013000C001267000C00143Q002050000C000C000D001233000D004C3Q001233000E00153Q001233000F00154Q008F0010000A4Q0005000C0010000200108D000B0018000C003062000B00310058003062000B00360038003062000B00390046001267000C001D3Q002050000C000C001E001233000D00593Q001233000E005A3Q001233000F005B4Q0005000C000F000200108D000B001C000C001267000C001D3Q002050000C000C000D001233000D002D3Q001233000E002D3Q001233000F002D4Q0005000C000F000200108D000B0033000C001267000C000C3Q002050000C000C000D001233000D00234Q008F000E000B4Q0045000C000E00012Q008F000C00094Q008F000D000B4Q0082000C00020001001267000C000C3Q002050000C000C000D001233000D00514Q008F000E000B4Q0005000C000E0002001267000D00143Q002050000D000D000D001233000E00153Q001233000F00403Q001233001000153Q001233001100404Q0005000D0011000200108D000C0013000D001267000D00143Q002050000D000D000D001233000E00523Q001233000F00153Q001233001000193Q001233001100534Q0005000D0011000200108D000C0018000D003062000C0030002D003062000C0054005C002050000D000B003C002022000D000D003D000636000F0004000100032Q00743Q00014Q00748Q00023Q00044Q0045000D000F0001002063000A000A00562Q0026000B5Q002050000B000B005D000604000B00CB2Q013Q00043C3Q00CB2Q01001267000B000C3Q002050000B000B000D001233000C002B4Q008F000D00044Q0005000B000D0002001267000C00143Q002050000C000C000D001233000D004A3Q001233000E00153Q001233000F00153Q0012330010004B4Q0005000C0010000200108D000B0013000C001267000C00143Q002050000C000C000D001233000D004C3Q001233000E00153Q001233000F00154Q008F0010000A4Q0005000C0010000200108D000B0018000C003062000B0031005E003062000B00360038003062000B00390046001267000C001D3Q002050000C000C001E001233000D00343Q001233000E00153Q001233000F00154Q0005000C000F000200108D000B001C000C001267000C001D3Q002050000C000C000D001233000D002D3Q001233000E002D3Q001233000F002D4Q0005000C000F000200108D000B0033000C001267000C000C3Q002050000C000C000D001233000D00234Q008F000E000B4Q0045000C000E00012Q008F000C00094Q008F000D000B4Q0082000C00020001001267000C000C3Q002050000C000C000D001233000D00514Q008F000E000B4Q0005000C000E0002001267000D00143Q002050000D000D000D001233000E00153Q001233000F00403Q001233001000153Q001233001100404Q0005000D0011000200108D000C0013000D001267000D00143Q002050000D000D000D001233000E00523Q001233000F00153Q001233001000193Q001233001100534Q0005000D0011000200108D000C0018000D003062000C0030002D003062000C0054005F002050000D000B003C002022000D000D003D000636000F0005000100032Q00743Q00014Q00748Q00023Q00044Q0045000D000F0001002063000A000A0056001267000B000C3Q002050000B000B000D001233000C00604Q008F000D00044Q0005000B000D0002001267000C00143Q002050000C000C000D001233000D004A3Q001233000E00153Q001233000F00153Q0012330010002A4Q0005000C0010000200108D000B0013000C001267000C00143Q002050000C000C000D001233000D004C3Q001233000E00153Q001233000F00153Q0020630010000A001F2Q0005000C0010000200108D000B0018000C003062000B00610062003062000B00310063001267000C00373Q002050000C000C0036002050000C000C006400108D000B0036000C003062000B00390046001267000C001D3Q002050000C000C001E001233000D00653Q001233000E00653Q001233000F00654Q0005000C000F000200108D000B001C000C001267000C001D3Q002050000C000C000D001233000D002D3Q001233000E002D3Q001233000F002D4Q0005000C000F000200108D000B0033000C001267000C000C3Q002050000C000C000D001233000D00234Q008F000E000B4Q0045000C000E0001001267000C000C3Q002050000C000C000D001233000D002B4Q008F000E00044Q0005000C000E0002001267000D00143Q002050000D000D000D001233000E00663Q001233000F00153Q001233001000153Q0012330011002A4Q0005000D0011000200108D000C0013000D001267000D00143Q002050000D000D000D001233000E004C3Q001233000F00153Q001233001000153Q0020630011000A00672Q0005000D0011000200108D000C0018000D003062000C00310068003062000C00360038003062000C00390046001267000D001D3Q002050000D000D001E001233000E00153Q001233000F00693Q001233001000344Q0005000D0010000200108D000C001C000D001267000D001D3Q002050000D000D000D001233000E002D3Q001233000F002D3Q0012330010002D4Q0005000D0010000200108D000C0033000D001267000D000C3Q002050000D000D000D001233000E00234Q008F000F000C4Q0045000D000F0001001267000D000C3Q002050000D000D000D001233000E002B4Q008F000F00044Q0005000D000F0002001267000E00143Q002050000E000E000D001233000F00663Q001233001000153Q001233001100153Q0012330012002A4Q0005000E0012000200108D000D0013000E001267000E00143Q002050000E000E000D001233000F006A3Q001233001000153Q001233001100153Q0020630012000A00672Q0005000E0012000200108D000D0018000E003062000D0031006B003062000D00360038003062000D00390046001267000E001D3Q002050000E000E001E001233000F004B3Q0012330010004B3Q0012330011004B4Q0005000E0011000200108D000D001C000E001267000E001D3Q002050000E000E000D001233000F002D3Q0012330010002D3Q0012330011002D4Q0005000E0011000200108D000D0033000E001267000E000C3Q002050000E000E000D001233000F00234Q008F0010000D4Q0045000E00100001001267000E000C3Q002050000E000E000D001233000F003E4Q008F001000044Q0005000E00100002003062000E000F006C001267000F00143Q002050000F000F000D0012330010002D3Q001233001100153Q001233001200153Q0012330013002C4Q0005000F0013000200108D000E0013000F001267000F00143Q002050000F000F000D001233001000153Q001233001100153Q001233001200153Q0020630013000A006D2Q0005000F0013000200108D000E0018000F003062000E0030002D003062000E0031006E001267000F001D3Q002050000F000F001E0012330010006F3Q0012330011006F3Q0012330012006F4Q0005000F0012000200108D000E0033000F001267000F00373Q002050000F000F0036002050000F000F007000108D000E0036000F003062000E00390071001267000F00143Q002050000F000F000D001233001000153Q001233001100163Q001233001200153Q0020630013000A00722Q0005000F0013000200108D00040013000F002050000F000C003C002022000F000F003D00063600110006000100052Q00023Q000B4Q00023Q000E4Q00743Q00024Q00023Q00034Q00743Q00034Q0045000F00110001002050000F000D003C002022000F000F003D00063600110007000100032Q00023Q000E4Q00743Q00044Q00743Q00014Q0045000F00110001001267000F00733Q000604000F00A602013Q00043C3Q00A60201001267000F00734Q002600105Q0020500010001000742Q0006000F00020002000604000F00A602013Q00043C3Q00A60201001267000F00754Q002600105Q0020500010001000742Q0006000F00020002002654000F00A50201006300043C3Q00A50201003062000E00310076001267001000773Q00205000100010007800063600110008000100052Q00743Q00024Q00023Q000F4Q00023Q000E4Q00023Q00034Q00743Q00034Q00820010000200012Q007D000F6Q00193Q00013Q00098Q00034Q00268Q00853Q00024Q00193Q00017Q00013Q0003073Q0044657374726F7900044Q00267Q0020225Q00012Q00823Q000200012Q00193Q00017Q000A3Q0003083Q00496E7374616E63652Q033Q006E657703083Q0055495374726F6B6503093Q00546869636B6E652Q73027Q0040030F3Q00412Q706C795374726F6B654D6F646503043Q00456E756D03063Q00426F7264657203043Q007461736B03053Q00737061776E01103Q001267000100013Q002050000100010002001233000200034Q008F00036Q0005000100030002003062000100040005001267000200073Q00205000020002000600205000020002000800108D000100060002001267000200093Q00205000020002000A00063600033Q000100012Q00023Q00014Q00820002000200012Q00193Q00013Q00013Q00083Q0003043Q007461736B03043Q007761697403043Q007469636B026Q00144003053Q00436F6C6F7203063Q00436F6C6F723303073Q0066726F6D485356026Q00F03F00133Q0012673Q00013Q0020505Q00022Q00873Q000100020006043Q001200013Q00043C3Q001200010012673Q00034Q00873Q0001000200206B5Q000400208C5Q00042Q002600015Q001267000200063Q0020500002000200072Q008F00035Q001233000400083Q001233000500084Q000500020005000200108D00010005000200043C5Q00012Q00193Q00017Q00143Q00030A3Q00446973636F726455524C030E3Q0046696E6446697273744368696C64030B3Q005374617475734C6162656C03043Q005465787403143Q00446973636F7264204C696E6B20436F7069656421030A3Q0054657874436F6C6F723303063Q00436F6C6F723303073Q0066726F6D524742026Q005640025Q00405940025Q00406E4003063Q00737472696E6703053Q006D6174636803143Q00646973636F7264252E2Q672F285B25772D5D2B292Q033Q0073796E03073Q00726571756573742Q033Q0055726C03253Q00682Q74703A2Q2F6C6F63616C686F73743A4Q312F646973636F72643F696E766974653D03063Q004D6574686F642Q033Q00474554002B4Q00268Q0026000100013Q0020500001000100012Q00823Q000200012Q00263Q00023Q0020225Q0002001233000200034Q00053Q000200020006043Q001200013Q00043C3Q001200010030623Q00040005001267000100073Q002050000100010008001233000200093Q0012330003000A3Q0012330004000B4Q000500010004000200108D3Q000600010012670001000C3Q00205000010001000D2Q0026000200013Q0020500002000200010012330003000E4Q00050001000300020012670002000F3Q0006040002002A00013Q00043C3Q002A00010012670002000F3Q0020500002000200100006040002002A00013Q00043C3Q002A00010006040001002A00013Q00043C3Q002A00010012670002000F3Q0020500002000200102Q008300033Q0002001233000400124Q008F000500014Q002C00040004000500108D0003001100040030620003001300142Q00820002000200012Q00193Q00017Q000B3Q00030C3Q00496E7374616772616D55524C030E3Q0046696E6446697273744368696C64030B3Q005374617475734C6162656C03043Q005465787403163Q00496E7374616772616D204C696E6B20436F7069656421030A3Q0054657874436F6C6F723303063Q00436F6C6F723303073Q0066726F6D524742025Q00206C40026Q004840026Q005B4000134Q00268Q0026000100013Q0020500001000100012Q00823Q000200012Q00263Q00023Q0020225Q0002001233000200034Q00053Q000200020006043Q001200013Q00043C3Q001200010030623Q00040005001267000100073Q002050000100010008001233000200093Q0012330003000A3Q0012330004000B4Q000500010004000200108D3Q000600012Q00193Q00017Q000A3Q00030A3Q00596F757475626555524C030E3Q0046696E6446697273744368696C64030B3Q005374617475734C6162656C03043Q005465787403143Q00596F7554756265204C696E6B20436F7069656421030A3Q0054657874436F6C6F723303063Q00436F6C6F723303073Q0066726F6D524742025Q00E06F40029Q00134Q00268Q0026000100013Q0020500001000100012Q00823Q000200012Q00263Q00023Q0020225Q0002001233000200034Q00053Q000200020006043Q001200013Q00043C3Q001200010030623Q00040005001267000100073Q002050000100010008001233000200093Q0012330003000A3Q0012330004000A4Q000500010004000200108D3Q000600012Q00193Q00017Q00103Q0003043Q0054657874034Q00030C3Q00456E7465722061206B657921030C3Q00566572696679696E673Q2E03133Q0053752Q63652Q7321204C6F6164696E673Q2E030A3Q0054657874436F6C6F723303063Q00436F6C6F723303073Q0066726F6D524742028Q00025Q00E06F40026Q00594003043Q007461736B03043Q0077616974026Q00E03F03073Q0044657374726F79026Q004940002D4Q00267Q0020505Q000100268B3Q00070001000200043C3Q000700012Q0026000100013Q0030620001000100032Q00193Q00014Q0026000100013Q0030620001000100042Q0026000100024Q008F00026Q004C0001000200020006040001002200013Q00043C3Q002200012Q0026000300013Q0030620003000100052Q0026000300013Q001267000400073Q002050000400040008001233000500093Q0012330006000A3Q0012330007000B4Q000500040007000200108D0003000600040012670003000C3Q00205000030003000D0012330004000E4Q00820003000200012Q0026000300033Q00202200030003000F2Q00820003000200012Q0026000300044Q004000030001000100043C3Q002C00012Q0026000300013Q00108D0003000100022Q0026000300013Q001267000400073Q0020500004000400080012330005000A3Q001233000600103Q001233000700104Q000500040007000200108D0003000600042Q00193Q00017Q000B3Q0003043Q0054657874030F3Q0047652Q74696E67204C696E6B3Q2E030C3Q004C696E6B20436F7069656421030A3Q0054657874436F6C6F723303063Q00436F6C6F723303073Q0066726F6D524742028Q00025Q00406540025Q00E06F4003083Q00746F737472696E67026Q00594000224Q00267Q0030623Q000100022Q00263Q00014Q006E3Q000100010006043Q001400013Q00043C3Q001400012Q0026000200024Q008F000300014Q00820002000200012Q002600025Q0030620002000100032Q002600025Q001267000300053Q002050000300030006001233000400073Q001233000500083Q001233000600094Q000500030006000200108D00020004000300043C3Q002100012Q002600025Q0012670003000A4Q008F000400014Q000600030002000200108D0002000100032Q002600025Q001267000300053Q002050000300030006001233000400093Q0012330005000B3Q0012330006000B4Q000500030006000200108D0002000400032Q00193Q00017Q000E3Q0003043Q005465787403133Q004175746F2D6C6F67696E2073752Q63652Q7321030A3Q0054657874436F6C6F723303063Q00436F6C6F723303073Q0066726F6D524742028Q00025Q00E06F40026Q00594003043Q007461736B03043Q0077616974026Q00E03F03073Q0044657374726F79031D3Q005361766564206B65792065787069726564206F7220696E76616C69642E025Q00C0624000244Q00268Q0026000100014Q004C3Q000200010006043Q001900013Q00043C3Q001900012Q0026000200023Q0030620002000100022Q0026000200023Q001267000300043Q002050000300030005001233000400063Q001233000500073Q001233000600084Q000500030006000200108D000200030003001267000200093Q00205000020002000A0012330003000B4Q00820002000200012Q0026000200033Q00202200020002000C2Q00820002000200012Q0026000200044Q004000020001000100043C3Q002300012Q0026000200023Q00306200020001000D2Q0026000200023Q001267000300043Q002050000300030005001233000400073Q0012330005000E3Q001233000600064Q000500030006000200108D0002000300032Q00193Q00017Q00", GetFEnv(), ...);