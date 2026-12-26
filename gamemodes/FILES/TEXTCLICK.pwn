public OnPlayerClickDynamicTextdraw(playerid, PlayerText:playertextid)
{
	if(playertextid == T_SKCK[playerid])
	{
		InfoMsg(playerid, "/showskck");
        for(new i = 0; i < 42; i++)
		{
			PlayerTextDrawShow(playerid, RadialDokumenMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialEXTDkmen[playerid]);
		PlayerTextDrawShow(playerid, T_BPJS[playerid]);
		PlayerTextDrawShow(playerid, L_BPJS[playerid]);
		PlayerTextDrawShow(playerid, T_SKCK[playerid]);
		PlayerTextDrawShow(playerid, L_SKCK[playerid]);
		PlayerTextDrawShow(playerid, T_SKS[playerid]);
		PlayerTextDrawShow(playerid, L_SKS[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == L_SKCK[playerid])
	{
		InfoMsg(playerid, "/showskck");
        for(new i = 0; i < 42; i++)
		{
			PlayerTextDrawShow(playerid, RadialDokumenMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialEXTDkmen[playerid]);
		PlayerTextDrawShow(playerid, T_BPJS[playerid]);
		PlayerTextDrawShow(playerid, L_BPJS[playerid]);
		PlayerTextDrawShow(playerid, T_SKCK[playerid]);
		PlayerTextDrawShow(playerid, L_SKCK[playerid]);
		PlayerTextDrawShow(playerid, T_SKS[playerid]);
		PlayerTextDrawShow(playerid, L_SKS[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == T_BPJS[playerid])
	{
		InfoMsg(playerid, "Fitur Masih Dalam Pengembangan");
        for(new i = 0; i < 42; i++)
		{
			PlayerTextDrawShow(playerid, RadialDokumenMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialEXTDkmen[playerid]);
		PlayerTextDrawShow(playerid, T_BPJS[playerid]);
		PlayerTextDrawShow(playerid, L_BPJS[playerid]);
		PlayerTextDrawShow(playerid, T_SKCK[playerid]);
		PlayerTextDrawShow(playerid, L_SKCK[playerid]);
		PlayerTextDrawShow(playerid, T_SKS[playerid]);
		PlayerTextDrawShow(playerid, L_SKS[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == L_BPJS[playerid])
	{
		InfoMsg(playerid, "Fitur Masih Dalam Pengembangan");
        for(new i = 0; i < 42; i++)
		{
			PlayerTextDrawShow(playerid, RadialDokumenMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialEXTDkmen[playerid]);
		PlayerTextDrawShow(playerid, T_BPJS[playerid]);
		PlayerTextDrawShow(playerid, L_BPJS[playerid]);
		PlayerTextDrawShow(playerid, T_SKCK[playerid]);
		PlayerTextDrawShow(playerid, L_SKCK[playerid]);
		PlayerTextDrawShow(playerid, T_SKS[playerid]);
		PlayerTextDrawShow(playerid, L_SKS[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == T_SKS[playerid])
	{
		InfoMsg(playerid, "Fitur Masih Dalam Pengembangan");
        for(new i = 0; i < 42; i++)
		{
			PlayerTextDrawShow(playerid, RadialDokumenMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialEXTDkmen[playerid]);
		PlayerTextDrawShow(playerid, T_BPJS[playerid]);
		PlayerTextDrawShow(playerid, L_BPJS[playerid]);
		PlayerTextDrawShow(playerid, T_SKCK[playerid]);
		PlayerTextDrawShow(playerid, L_SKCK[playerid]);
		PlayerTextDrawShow(playerid, T_SKS[playerid]);
		PlayerTextDrawShow(playerid, L_SKS[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == L_SKS[playerid])
	{
		InfoMsg(playerid, "Fitur Masih Dalam Pengembangan");
        for(new i = 0; i < 42; i++)
		{
			PlayerTextDrawShow(playerid, RadialDokumenMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialEXTDkmen[playerid]);
		PlayerTextDrawShow(playerid, T_BPJS[playerid]);
		PlayerTextDrawShow(playerid, L_BPJS[playerid]);
		PlayerTextDrawShow(playerid, T_SKCK[playerid]);
		PlayerTextDrawShow(playerid, L_SKCK[playerid]);
		PlayerTextDrawShow(playerid, T_SKS[playerid]);
		PlayerTextDrawShow(playerid, L_SKS[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == L_KTP[playerid])
	{
		Servers(playerid, "ketik "YELLOW_E"/hideidcard "WHITE_E" untuk menyembunyikan ktp");
		new strings[256];
		// KTP PlayerName
		format(strings, sizeof(strings), "%s", pData[playerid][pName]);
		PlayerTextDrawSetString(playerid, KTP_PlayerName[playerid], strings);
		// KTP Lahir
		format(strings, sizeof(strings), "%s", pData[playerid][pAge]);
		PlayerTextDrawSetString(playerid, KTP_Date[playerid], strings);
		// KTP Tinggi
		format(strings, sizeof(strings), "%s CM", pData[playerid][pTinggi]);
		PlayerTextDrawSetString(playerid, KTP_Tinggi[playerid], strings);
		// Set Expired IDCARD
		format(strings, sizeof(strings), "%s", ReturnTimelapse(gettime(), pData[playerid][pIDCardTime]));
		PlayerTextDrawSetString(playerid, KTP_Time[playerid], strings);

		for(new ktp; ktp < 22; ktp++)
		{
			PlayerTextDrawShow(playerid, Liberal_KTP[playerid][ktp]);
		}
		PlayerTextDrawShow(playerid, KTP_PlayerName[playerid]);
		PlayerTextDrawShow(playerid, KTP_Date[playerid]);
		PlayerTextDrawShow(playerid, KTP_Tinggi[playerid]);
		PlayerTextDrawShow(playerid, KTP_Time[playerid]);
        for(new i = 0; i < 24; i++)
		{
			PlayerTextDrawShow(playerid, RadialCardMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialEXITCard[playerid]);
		PlayerTextDrawShow(playerid, L_KTP[playerid]);
		PlayerTextDrawShow(playerid, T_KTP[playerid]);
		PlayerTextDrawShow(playerid, L_SIM[playerid]);
		PlayerTextDrawShow(playerid, T_SIM[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == R_Lights[playerid])
	{
		Servers(playerid, "gunakan "YELLOW_E"/cursor "WHITE_E" Jika Mengalami Bug Cursor");
		new vehicleid = GetPlayerVehicleID(playerid);
		if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
		{	
			if(!IsEngineVehicle(vehicleid))
				return ErrorMsg(playerid, "Kamu tidak berada didalam kendaraan.");
			
			switch(GetLightStatus(vehicleid))
			{
				case false:
				{
					SwitchVehicleLight(vehicleid, true);
				}
				case true:
				{
					SwitchVehicleLight(vehicleid, false);
				}
			}
		}
		else return ErrorMsg(playerid, "Anda harus mengendarai kendaraan!");
        for(new i = 0; i < 38; i++)
		{
			PlayerTextDrawShow(playerid, RadialVehMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialVEXTMenu[playerid]);
		PlayerTextDrawShow(playerid, R_Lockveh[playerid]);
		PlayerTextDrawShow(playerid, R_Lights[playerid]);
		PlayerTextDrawShow(playerid, R_Trunk[playerid]);
		PlayerTextDrawShow(playerid, R_Hood[playerid]);
		PlayerTextDrawShow(playerid, R_Bagasi[playerid]);
		PlayerTextDrawShow(playerid, R_Senjata[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == R_Trunk[playerid])
	{
		Servers(playerid, "gunakan "YELLOW_E"/cursor "WHITE_E" Jika Mengalami Bug Cursor");
	  	new vehicleid = GetNearestVehicleToPlayer(playerid, 3.5, false);

	   	if(vehicleid == INVALID_VEHICLE_ID)
	   		return Error(playerid, "Kamu tidak berada didekat Kendaraan apapun.");

	   	switch (GetTrunkStatus(vehicleid))
	   	{
	   		case false:
	   		{
	   			SwitchVehicleBoot(vehicleid, true);
	   			SuccesMsg(playerid, "Vehicle Bagasi ~g~OPEN");
	   		}
	   		case true:
	   		{
	   			SwitchVehicleBoot(vehicleid, false);
	   			SuccesMsg(playerid, "Vehicle Bagasi ~g~OPEN");
	   		}
	   	}
        for(new i = 0; i < 38; i++)
		{
			PlayerTextDrawShow(playerid, RadialVehMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialVEXTMenu[playerid]);
		PlayerTextDrawShow(playerid, R_Lockveh[playerid]);
		PlayerTextDrawShow(playerid, R_Lights[playerid]);
		PlayerTextDrawShow(playerid, R_Trunk[playerid]);
		PlayerTextDrawShow(playerid, R_Hood[playerid]);
		PlayerTextDrawShow(playerid, R_Bagasi[playerid]);
		PlayerTextDrawShow(playerid, R_Senjata[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == R_Hood[playerid])
	{
		Servers(playerid, "gunakan "YELLOW_E"/cursor "WHITE_E" Jika Mengalami Bug Cursor");
	    new vehicleid = GetNearestVehicleToPlayer(playerid, 3.5, false);

	    if(vehicleid == INVALID_VEHICLE_ID)
	       	return Error(playerid, "Kamu tidak berada didekat Kendaraan apapun.");

	    new Float:x, Float:y, Float:z;
	    GetPlayerPos(playerid, x, y, z);
	    switch (GetHoodStatus(vehicleid))
	    {
	     	case false:
	      	{
	      		SwitchVehicleBonnet(vehicleid, true);
	       		SuccesMsg(playerid, "Vehicle Hood ~g~OPEN");
	       	}
	       	case true:
	       	{
	       		SwitchVehicleBonnet(vehicleid, false);
	       		SuccesMsg(playerid, "Vehicle Hood ~r~CLOSED");
	       	}
	    }
        for(new i = 0; i < 38; i++)
		{
			PlayerTextDrawShow(playerid, RadialVehMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialVEXTMenu[playerid]);
		PlayerTextDrawShow(playerid, R_Lockveh[playerid]);
		PlayerTextDrawShow(playerid, R_Lights[playerid]);
		PlayerTextDrawShow(playerid, R_Trunk[playerid]);
		PlayerTextDrawShow(playerid, R_Hood[playerid]);
		PlayerTextDrawShow(playerid, R_Bagasi[playerid]);
		PlayerTextDrawShow(playerid, R_Senjata[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == R_Lockveh[playerid])
	{
		Servers(playerid, "gunakan "YELLOW_E"/cursor "WHITE_E" Jika Mengalami Bug Cursor");
		static
			carid = -1;

		if((carid = Vehicle_Nearest(playerid)) != -1)
		{
			if(Vehicle_IsOwner(playerid, carid))
			{
	    		if(!pvData[carid][cLocked])
	    		{
	    			pvData[carid][cLocked] = 1;

					new Float:X, Float:Y, Float:Z;
					SuccesMsg(playerid, "Kendaraan anda telah Dikunci");
					GetPlayerPos(playerid, X, Y, Z);
					SwitchVehicleDoors(pvData[carid][cVeh], true);
				}
				else
				{
					pvData[carid][cLocked] = 0;
					new Float:X, Float:Y, Float:Z;
					SuccesMsg(playerid, "Kendaraan anda telah Dibuka");
					GetPlayerPos(playerid, X, Y, Z);
					SwitchVehicleDoors(pvData[carid][cVeh], false);
				}
			}
		}
		else Error(playerid, "Kamu tidak berada didekat Kendaraan apapun yang ingin anda kunci.");
        for(new i = 0; i < 38; i++)
		{
			PlayerTextDrawShow(playerid, RadialVehMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialVEXTMenu[playerid]);
		PlayerTextDrawShow(playerid, R_Lockveh[playerid]);
		PlayerTextDrawShow(playerid, R_Lights[playerid]);
		PlayerTextDrawShow(playerid, R_Trunk[playerid]);
		PlayerTextDrawShow(playerid, R_Hood[playerid]);
		PlayerTextDrawShow(playerid, R_Bagasi[playerid]);
		PlayerTextDrawShow(playerid, R_Senjata[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == R_Bagasi[playerid])
	{
		Servers(playerid, "gunakan "YELLOW_E"/cursor "WHITE_E" Jika Mengalami Bug Cursor");
		static
	   	carid = -1;

		if(IsPlayerInAnyVehicle(playerid)) 
			return Error(playerid, "Anda harus keluar dari kendaraan");

		new x = GetNearestVehicleToPlayer(playerid, 3.5, false);

		if(!GetTrunkStatus(x) && !IsABike(x)) return Error(playerid,"Buka bagasi terlebih dahulu");

		if((carid = Vehicle_Nearest(playerid)) != -1)
		{
			if(IsAVehicleStorage(x))
			{
				if(Vehicle_IsOwner(playerid, carid) || pData[playerid][pFaction] == 1)
				{
					foreach(new i: PVehicles)
					if(x == pvData[i][cVeh])
					{
						new vehid = pvData[i][cVeh];

						if(pvData[vehid][LoadedStorage] == false)
						{
							new cQuery[600];

							mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `vstorage` WHERE `owner`='%d'", pvData[i][cID]);
							mysql_tquery(g_SQL, cQuery, "CheckVehicleStorageStatus", "iii", playerid, vehid, i);
						}
						else
						{
							new cQuery[600];

							mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `vstorage` WHERE `owner`='%d'", pvData[i][cID]);
							mysql_tquery(g_SQL, cQuery, "CheckVehicleStorageStatus", "iii", playerid, vehid, i);
						}

						ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 0, 1);
					}
				}
				else Error(playerid, "Kendaraan ini bukan milik anda!");
			}	
			else Error(playerid, "Kendaraan tidak mempunyai penyimpanan/ bagasi!");
		}
		else Error(playerid, "Kamu tidak berada didekat Kendaraan apapun.");
        for(new i = 0; i < 38; i++)
		{
			PlayerTextDrawHide(playerid, RadialVehMenu[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialVEXTMenu[playerid]);
		PlayerTextDrawHide(playerid, R_Lockveh[playerid]);
		PlayerTextDrawHide(playerid, R_Lights[playerid]);
		PlayerTextDrawHide(playerid, R_Trunk[playerid]);
		PlayerTextDrawHide(playerid, R_Hood[playerid]);
		PlayerTextDrawHide(playerid, R_Bagasi[playerid]);
		PlayerTextDrawHide(playerid, R_Senjata[playerid]);
		CancelSelectTextDraw(playerid);
	}
	if(playertextid == RadialVEXTMenu[playerid])
	{
        for(new i = 0; i < 38; i++)
		{
			PlayerTextDrawHide(playerid, RadialVehMenu[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialVEXTMenu[playerid]);
		PlayerTextDrawHide(playerid, R_Lockveh[playerid]);
		PlayerTextDrawHide(playerid, R_Lights[playerid]);
		PlayerTextDrawHide(playerid, R_Trunk[playerid]);
		PlayerTextDrawHide(playerid, R_Hood[playerid]);
		PlayerTextDrawHide(playerid, R_Bagasi[playerid]);
		PlayerTextDrawHide(playerid, R_Senjata[playerid]);
	    for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawShow(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialPhone[playerid]);
		PlayerTextDrawShow(playerid, RadialInv[playerid]);
		PlayerTextDrawShow(playerid, RadialCard[playerid]);
		PlayerTextDrawShow(playerid, RadialVehicle[playerid]);
		PlayerTextDrawShow(playerid, RadialClothes[playerid]);
		PlayerTextDrawShow(playerid, RadialDokumen[playerid]);
		PlayerTextDrawShow(playerid, RadialBills[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialBEXT[playerid])
	{
        for(new i = 0; i < 22; i++)
		{
			PlayerTextDrawHide(playerid, RadialBajuMenu[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialBEXT[playerid]);
		PlayerTextDrawHide(playerid, RadialHelmet[playerid]);
		PlayerTextDrawHide(playerid, RadialKacamta[playerid]);
		PlayerTextDrawHide(playerid, RadialKoper[playerid]);
		PlayerTextDrawHide(playerid, RadialJam[playerid]);
	    for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawShow(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialPhone[playerid]);
		PlayerTextDrawShow(playerid, RadialInv[playerid]);
		PlayerTextDrawShow(playerid, RadialCard[playerid]);
		PlayerTextDrawShow(playerid, RadialVehicle[playerid]);
		PlayerTextDrawShow(playerid, RadialClothes[playerid]);
		PlayerTextDrawShow(playerid, RadialDokumen[playerid]);
		PlayerTextDrawShow(playerid, RadialBills[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialKoper[playerid])
	{
		if(IsPlayerInAnyVehicle(playerid)) return Error(playerid, "This command can only be used on foot, exit your vehicle!");
		if(pData[playerid][IsLoggedIn] == false) return Error(playerid, "You must be logged in to attach objects to your character!");
		new string[350];
		if(pToys[playerid][0][toy_model] == 0)
		{
		    strcat(string, ""dot"Slot 1\n");
		}
		else strcat(string, ""dot"Slot 1 "RED_E"(Used)\n");

		if(pToys[playerid][1][toy_model] == 0)
		{
		    strcat(string, ""dot"Slot 2\n");
		}
		else strcat(string, ""dot"Slot 2 "RED_E"(Used)\n");

		if(pToys[playerid][2][toy_model] == 0)
		{
		    strcat(string, ""dot"Slot 3\n");
		}
		else strcat(string, ""dot"Slot 3 "RED_E"(Used)\n");

		if(pToys[playerid][3][toy_model] == 0)
		{
		    strcat(string, ""dot"Slot 4\n");
		}
		else strcat(string, ""dot"Slot 4 "RED_E"(Used)\n");
		
		strcat(string, ""dot""RED_E"Reset Toys");


		ShowPlayerDialog(playerid, DIALOG_TOY, DIALOG_STYLE_LIST, "{3399FF}Liberal Origins {FFFFFF} - Aksesoris", string, "Select", "Cancel"); 
		SetCameraBehindPlayer(playerid);
        for(new i = 0; i < 22; i++)
		{
			PlayerTextDrawHide(playerid, RadialBajuMenu[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialBEXT[playerid]);
		PlayerTextDrawHide(playerid, RadialHelmet[playerid]);
		PlayerTextDrawHide(playerid, RadialKacamta[playerid]);
		PlayerTextDrawHide(playerid, RadialKoper[playerid]);
		PlayerTextDrawHide(playerid, RadialJam[playerid]);
		CancelSelectTextDraw(playerid);
	}
	if(playertextid == RadialKacamta[playerid])
	{
		InfoMsg(playerid, "Fitur Masih Dalam Pengembangan");
	    for(new i = 0; i < 22; i++)
		{
			PlayerTextDrawShow(playerid, RadialBajuMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialBEXT[playerid]);
		PlayerTextDrawShow(playerid, RadialHelmet[playerid]);
		PlayerTextDrawShow(playerid, RadialKacamta[playerid]);
		PlayerTextDrawShow(playerid, RadialKoper[playerid]);
		PlayerTextDrawShow(playerid, RadialJam[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialKoper[playerid])
	{
		InfoMsg(playerid, "Fitur Masih Dalam Pengembangan");
	    for(new i = 0; i < 22; i++)
		{
			PlayerTextDrawShow(playerid, RadialBajuMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialBEXT[playerid]);
		PlayerTextDrawShow(playerid, RadialHelmet[playerid]);
		PlayerTextDrawShow(playerid, RadialKacamta[playerid]);
		PlayerTextDrawShow(playerid, RadialKoper[playerid]);
		PlayerTextDrawShow(playerid, RadialJam[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialJam[playerid])
	{
		InfoMsg(playerid, "Fitur Masih Dalam Pengembangan");
	    for(new i = 0; i < 22; i++)
		{
			PlayerTextDrawShow(playerid, RadialBajuMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialBEXT[playerid]);
		PlayerTextDrawShow(playerid, RadialHelmet[playerid]);
		PlayerTextDrawShow(playerid, RadialKacamta[playerid]);
		PlayerTextDrawShow(playerid, RadialKoper[playerid]);
		PlayerTextDrawShow(playerid, RadialJam[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialVehicle[playerid])
	{
	    for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawHide(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialPhone[playerid]);
		PlayerTextDrawHide(playerid, RadialInv[playerid]);
		PlayerTextDrawHide(playerid, RadialCard[playerid]);
		PlayerTextDrawHide(playerid, RadialVehicle[playerid]);
		PlayerTextDrawHide(playerid, RadialClothes[playerid]);
		PlayerTextDrawHide(playerid, RadialDokumen[playerid]);
		PlayerTextDrawHide(playerid, RadialBills[playerid]);
        for(new i = 0; i < 38; i++)
		{
			PlayerTextDrawShow(playerid, RadialVehMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialVEXTMenu[playerid]);
		PlayerTextDrawShow(playerid, R_Lockveh[playerid]);
		PlayerTextDrawShow(playerid, R_Lights[playerid]);
		PlayerTextDrawShow(playerid, R_Trunk[playerid]);
		PlayerTextDrawShow(playerid, R_Hood[playerid]);
		PlayerTextDrawShow(playerid, R_Bagasi[playerid]);
		PlayerTextDrawShow(playerid, R_Senjata[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialEXTDkmen[playerid])
	{
        for(new i = 0; i < 42; i++)
		{
			PlayerTextDrawHide(playerid, RadialDokumenMenu[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialEXTDkmen[playerid]);
		PlayerTextDrawHide(playerid, T_BPJS[playerid]);
		PlayerTextDrawHide(playerid, L_BPJS[playerid]);
		PlayerTextDrawHide(playerid, T_SKCK[playerid]);
		PlayerTextDrawHide(playerid, L_SKCK[playerid]);
		PlayerTextDrawHide(playerid, T_SKS[playerid]);
		PlayerTextDrawHide(playerid, L_SKS[playerid]);
	    for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawShow(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialPhone[playerid]);
		PlayerTextDrawShow(playerid, RadialInv[playerid]);
		PlayerTextDrawShow(playerid, RadialCard[playerid]);
		PlayerTextDrawShow(playerid, RadialVehicle[playerid]);
		PlayerTextDrawShow(playerid, RadialClothes[playerid]);
		PlayerTextDrawShow(playerid, RadialDokumen[playerid]);
		PlayerTextDrawShow(playerid, RadialBills[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialEXITCard[playerid])
	{
	    for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawShow(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialPhone[playerid]);
		PlayerTextDrawShow(playerid, RadialInv[playerid]);
		PlayerTextDrawShow(playerid, RadialCard[playerid]);
		PlayerTextDrawShow(playerid, RadialVehicle[playerid]);
		PlayerTextDrawShow(playerid, RadialClothes[playerid]);
		PlayerTextDrawShow(playerid, RadialDokumen[playerid]);
		PlayerTextDrawShow(playerid, RadialBills[playerid]);
        for(new i = 0; i < 24; i++)
		{
			PlayerTextDrawHide(playerid, RadialCardMenu[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialEXITCard[playerid]);
		PlayerTextDrawHide(playerid, L_KTP[playerid]);
		PlayerTextDrawHide(playerid, T_KTP[playerid]);
		PlayerTextDrawHide(playerid, L_SIM[playerid]);
		PlayerTextDrawHide(playerid, T_SIM[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialHelmet[playerid])
	{
		if(pData[playerid][pHelmet] <= 0)
			return Error(playerid, "Anda tidak memiliki helmet!");

		switch(pData[playerid][pHelmetOn])
	    {
	        case 0:
	        {
	            SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s mengeluarkan helm dan memakainya.", ReturnName(playerid));
	            ApplyAnimation(playerid, "goggles", "goggles_put_on", 4.0, 0, 0, 0, 0, 0, 1);
	            pData[playerid][pHelmetOn] = 1;
				GivePlayerHelmet(playerid);
	        }
	        case 1:
	        {
	            pData[playerid][pHelmetOn] = 0;
	            SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s melepas helm mereka dan menyimpannya.", ReturnName(playerid));
	            ApplyAnimation(playerid, "goggles", "goggles_put_on", 4.0, 0, 0, 0, 0, 0, 1);
				RemovePlayerAttachedObject(playerid, 9);
	        }
	    }
	    for(new i = 0; i < 22; i++)
		{
			PlayerTextDrawShow(playerid, RadialBajuMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialBEXT[playerid]);
		PlayerTextDrawShow(playerid, RadialHelmet[playerid]);
		PlayerTextDrawShow(playerid, RadialKacamta[playerid]);
		PlayerTextDrawShow(playerid, RadialKoper[playerid]);
		PlayerTextDrawShow(playerid, RadialJam[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialClothes[playerid])
	{
        for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawHide(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialPhone[playerid]);
		PlayerTextDrawHide(playerid, RadialInv[playerid]);
		PlayerTextDrawHide(playerid, RadialCard[playerid]);
		PlayerTextDrawHide(playerid, RadialVehicle[playerid]);
		PlayerTextDrawHide(playerid, RadialClothes[playerid]);
		PlayerTextDrawHide(playerid, RadialDokumen[playerid]);
		PlayerTextDrawHide(playerid, RadialBills[playerid]);
        for(new i = 0; i < 22; i++)
		{
			PlayerTextDrawShow(playerid, RadialBajuMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialBEXT[playerid]);
		PlayerTextDrawShow(playerid, RadialHelmet[playerid]);
		PlayerTextDrawShow(playerid, RadialKacamta[playerid]);
		PlayerTextDrawShow(playerid, RadialKoper[playerid]);
		PlayerTextDrawShow(playerid, RadialJam[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialCard[playerid])
	{
        for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawHide(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialPhone[playerid]);
		PlayerTextDrawHide(playerid, RadialInv[playerid]);
		PlayerTextDrawHide(playerid, RadialCard[playerid]);
		PlayerTextDrawHide(playerid, RadialVehicle[playerid]);
		PlayerTextDrawHide(playerid, RadialClothes[playerid]);
		PlayerTextDrawHide(playerid, RadialDokumen[playerid]);
		PlayerTextDrawHide(playerid, RadialBills[playerid]);
        for(new i = 0; i < 24; i++)
		{
			PlayerTextDrawShow(playerid, RadialCardMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialEXITCard[playerid]);
		PlayerTextDrawShow(playerid, L_KTP[playerid]);
		PlayerTextDrawShow(playerid, T_KTP[playerid]);
		PlayerTextDrawShow(playerid, L_SIM[playerid]);
		PlayerTextDrawShow(playerid, T_SIM[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialDokumen[playerid])
	{
	    for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawHide(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialPhone[playerid]);
		PlayerTextDrawHide(playerid, RadialInv[playerid]);
		PlayerTextDrawHide(playerid, RadialCard[playerid]);
		PlayerTextDrawHide(playerid, RadialVehicle[playerid]);
		PlayerTextDrawHide(playerid, RadialClothes[playerid]);
		PlayerTextDrawHide(playerid, RadialDokumen[playerid]);
		PlayerTextDrawHide(playerid, RadialBills[playerid]);
        for(new i = 0; i < 42; i++)
		{
			PlayerTextDrawShow(playerid, RadialDokumenMenu[playerid][i]);
		}
		PlayerTextDrawShow(playerid, RadialEXTDkmen[playerid]);
		PlayerTextDrawShow(playerid, T_BPJS[playerid]);
		PlayerTextDrawShow(playerid, L_BPJS[playerid]);
		PlayerTextDrawShow(playerid, T_SKCK[playerid]);
		PlayerTextDrawShow(playerid, L_SKCK[playerid]);
		PlayerTextDrawShow(playerid, T_SKS[playerid]);
		PlayerTextDrawShow(playerid, L_SKS[playerid]);
		SelectTextDraw(playerid, COLOR_BLUE);
	}
	if(playertextid == RadialInv[playerid])
	{
		Inventory_Show(playerid);	
        for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawHide(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialPhone[playerid]);
		PlayerTextDrawHide(playerid, RadialInv[playerid]);
		PlayerTextDrawHide(playerid, RadialCard[playerid]);
		PlayerTextDrawHide(playerid, RadialVehicle[playerid]);
		PlayerTextDrawHide(playerid, RadialClothes[playerid]);
		PlayerTextDrawHide(playerid, RadialDokumen[playerid]);
		PlayerTextDrawHide(playerid, RadialBills[playerid]);
	}	
	if(playertextid == Liberadial[playerid][1])
	{
        for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawHide(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialPhone[playerid]);
		PlayerTextDrawHide(playerid, RadialInv[playerid]);
		PlayerTextDrawHide(playerid, RadialCard[playerid]);
		PlayerTextDrawHide(playerid, RadialVehicle[playerid]);
		PlayerTextDrawHide(playerid, RadialClothes[playerid]);
		PlayerTextDrawHide(playerid, RadialDokumen[playerid]);
		PlayerTextDrawHide(playerid, RadialBills[playerid]);
		CancelSelectTextDraw(playerid);
	}	
	if(playertextid == RadialBills[playerid])
	{
	    new header[256], count = 0;
	    new bool:status = false;
	    format(header, sizeof(header), "No.\tNama Bill\tJumlah\n");
	    foreach(new i: tagihan)
	    {
	        if(i != -1)
	        {
	            if(bilData[i][bilTarget] == pData[playerid][pID])
	            {
	                format(header, sizeof(header), "%s%d.\t%s\t{00ff00}%s\n", header, count, bilData[i][bilName], FormatMoney(bilData[i][bilammount]));
	                count++;
	                status = true;
	            }
	        }
	    }
	    if(status)
	    {
	        ShowPlayerDialog(playerid, DIALOG_PAYBILL, DIALOG_STYLE_TABLIST_HEADERS, "My invoice", header, "OK", "Exit");
	    }
	    else
	    {
	        Error(playerid, "Kamu tidak punya tagihan");
	    }
        for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawHide(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialPhone[playerid]);
		PlayerTextDrawHide(playerid, RadialInv[playerid]);
		PlayerTextDrawHide(playerid, RadialCard[playerid]);
		PlayerTextDrawHide(playerid, RadialVehicle[playerid]);
		PlayerTextDrawHide(playerid, RadialClothes[playerid]);
		PlayerTextDrawHide(playerid, RadialDokumen[playerid]);
		PlayerTextDrawHide(playerid, RadialBills[playerid]);
		CancelSelectTextDraw(playerid);
	}
	if(playertextid == RadialPhone[playerid])
	{
		if(pData[playerid][pPhone] == 0) return ErrorMsg(playerid, "Anda tidak memiliki ponsel");
		if(pData[playerid][pProgress] == 1) return ErrorMsg(playerid, "Anda masih memiliki activity progress!");
        for(new i = 0; i < 21; i++)
		{
			TextDrawShowForPlayer(playerid, PhoneTD[i]);
		}
		TextDrawShowForPlayer(playerid, FINGERPRINT);
		TextDrawShowForPlayer(playerid, TANGGAL);
		TextDrawShowForPlayer(playerid, JAMLOCKSCREEN);
		new day, month, year;
	 	getdate(year,month,day);
		new string[256];
		format(string, sizeof string, "%02d %s %02d", day, GetMonthName(month), year);
		TextDrawSetString(TANGGAL, string);
		SelectTextDraw(playerid, COLOR_BLUE);
		PlayerPlaySound(playerid, 3600, 0,0,0);
        for(new i = 0; i < 40; i++)
		{
			PlayerTextDrawHide(playerid, Liberadial[playerid][i]);
		}
		PlayerTextDrawHide(playerid, RadialPhone[playerid]);
		PlayerTextDrawHide(playerid, RadialInv[playerid]);
		PlayerTextDrawHide(playerid, RadialCard[playerid]);
		PlayerTextDrawHide(playerid, RadialVehicle[playerid]);
		PlayerTextDrawHide(playerid, RadialClothes[playerid]);
		PlayerTextDrawHide(playerid, RadialDokumen[playerid]);
		PlayerTextDrawHide(playerid, RadialBills[playerid]);
	}
	//KONTAK DI HP
	if(playertextid == DAFTARKONTAK[playerid])
	{
	    ShowContacts(playerid);
	}
	if(playertextid == TWEET[playerid])
	{
		new string[555];
		format(string, sizeof(string), "Post Twitter\nUbah Twitter({0099ff}%s{ffffff})", pData[playerid][pTwittername]);
		ShowPlayerDialog(playerid, DIALOG_TWITTER, DIALOG_STYLE_LIST, "{004BFF}Liberal Origins - {FFFFFF}Twitter", string, "Pilih", "Tutup");
	}
    //FUEL SYSTEM DENTOT
    if(playertextid == PomTD[playerid][7])
    {
       	for(new i = 0; i < 26; i++)
		{
			PlayerTextDrawHide(playerid, PomTD[playerid][i]);
		}
		CancelSelectTextDraw(playerid);
		InfoMsg(playerid, "Terima kasih telah mengisi bahan bakar disini ><");
		KillTimer(pData[playerid][pFillTime]);
		pData[playerid][pInputFuel] = 0;
		pData[playerid][pFillStatus] = 0;
		pData[playerid][pFillPrice] = 0;
		pData[playerid][pFill] = -1;
	}
	if(playertextid == PomTD[playerid][6])
   	{
   	    if(pData[playerid][pInputFuel] == 0) return ErrorMsg(playerid, "Anda belum menginput jumlah yang akan ditarik");
   	    new gsid = pData[playerid][pFill];
   	    new vehicleid = GetPlayerVehicleID(playerid), sisa;
    	if(pData[playerid][pInputFuel] > GetVehicleFuel(vehicleid))
		return ErrorMsg(playerid, "Bahan bakar kendaraan tidak bisa lebih dari 100 liter.");
  		pData[playerid][pFillPrice] += pData[playerid][pInputFuel];
    	GStation_Refresh(gsid);
     	GivePlayerMoneyEx(playerid, -pData[playerid][pInputFuel]);
      	new fuels = GetVehicleFuel(vehicleid);
		SetVehicleFuel(vehicleid, fuels+pData[playerid][pInputFuel]);
  		gsData[pData[playerid][pFill]][gsStock] -= pData[playerid][pInputFuel];
	}
	if(playertextid == PomTD[playerid][18])
   	{
   	    ShowPlayerDialog(playerid, DIALOG_INPUTFUEL, DIALOG_STYLE_INPUT, "{004BFF}Liberal Origins - {FFFFFF}Gas Station", "Mohon masukan jumlah bensin yang ingin di isi:", "Input", "Batal");
	}
	//ATM SYSTEM
	if(playertextid == AtmTD[playerid][7])
	{
	    for(new i = 0; i < 76; i++)
		{
			PlayerTextDrawHide(playerid, AtmTD[playerid][i]);
		}
		CancelSelectTextDraw(playerid);
		pData[playerid][pInputMoney] = 0;
	}
	if(playertextid == AtmTD[playerid][43])//input tf
	{
	    ShowPlayerDialog(playerid, DIALOG_BANKREKENING, DIALOG_STYLE_INPUT, "{004BFF}Liberal Origins - {FFFFFF}Transfer", "Mohon masukan jumlah uang yang ingin di transfer:", "Input", "Batal");
	}
	if(playertextid == AtmTD[playerid][53])//tombol input withdepo
	{
	    ShowPlayerDialog(playerid, DIALOG_WITHDEPO, DIALOG_STYLE_INPUT, "{004BFF}Liberal Origins - {FFFFFF}FLEECA", "Mohon masukan jumlah uang yang ingin di input:", "Input", "Batal");
	}
	if(playertextid == AtmTD[playerid][58])//withdraw
	{
	    if(pData[playerid][pInputMoney] == 0) return ErrorMsg(playerid, "Anda belum menginput jumlah yang akan ditarik");
	    if(pData[playerid][pInputMoney] > pData[playerid][pBankMoney]) return ErrorMsg(playerid, "Anda tidak memiliki uang sebanyak itu di bank.");
		if(pData[playerid][pInputMoney] < 1) return ErrorMsg(playerid, "Angka yang anda masukan tidak valid!");
	    new query[128], lstr[512];
		pData[playerid][pBankMoney] = (pData[playerid][pBankMoney] - pData[playerid][pInputMoney]);
		GivePlayerMoneyEx(playerid, pData[playerid][pInputMoney]);
		mysql_format(g_SQL, query, sizeof(query), "UPDATE players SET bmoney=%d,money=%d WHERE reg_id=%d", pData[playerid][pBankMoney], pData[playerid][pMoney], pData[playerid][pID]);
		mysql_tquery(g_SQL, query);
		format(lstr, sizeof(lstr), "Anda berhasil menarik uang sejumlah %s dari rekening anda.", FormatMoney(pData[playerid][pInputMoney]));
		SuccesMsg(playerid, lstr);
		new AtmInfo[500];
		format(AtmInfo,1000,"%s", FormatMoney(pData[playerid][pBankMoney]));
	 	PlayerTextDrawSetString(playerid, AtmTD[playerid][32], AtmInfo);
   		format(AtmInfo,1000,"%s", FormatMoney(pData[playerid][pMoney]));
   		PlayerTextDrawSetString(playerid, AtmTD[playerid][31], AtmInfo);
	}
	if(playertextid == AtmTD[playerid][62])//deposit
	{
	    if(pData[playerid][pInputMoney] == 0) return ErrorMsg(playerid, "Anda belum menginput jumlah yang akan disimpan");
	    if(pData[playerid][pInputMoney] > pData[playerid][pMoney]) return ErrorMsg(playerid, "Anda tidak memiliki uang sebanyak itu di dompet.");
		if(pData[playerid][pInputMoney] < 1) return ErrorMsg(playerid, "Angka yang anda masukan tidak valid!");
	    new query[128], lstr[512];
		pData[playerid][pBankMoney] = (pData[playerid][pBankMoney] + pData[playerid][pInputMoney]);
		GivePlayerMoneyEx(playerid, -pData[playerid][pInputMoney]);
		mysql_format(g_SQL, query, sizeof(query), "UPDATE players SET bmoney=%d,money=%d WHERE reg_id=%d", pData[playerid][pBankMoney], pData[playerid][pMoney], pData[playerid][pID]);
		mysql_tquery(g_SQL, query);
		format(lstr, sizeof(lstr), "Anda berhasil menyimpan uang sejumlah %s kedalam rekening anda.", FormatMoney(pData[playerid][pInputMoney]));
		SuccesMsg(playerid, lstr);
		new AtmInfo[500];
		format(AtmInfo,1000,"%s", FormatMoney(pData[playerid][pBankMoney]));
	 	PlayerTextDrawSetString(playerid, AtmTD[playerid][32], AtmInfo);
   		format(AtmInfo,1000,"%s", FormatMoney(pData[playerid][pMoney]));
   		PlayerTextDrawSetString(playerid, AtmTD[playerid][31], AtmInfo);
	}
	//PHONE SYSTEM
	if(playertextid == TRANSFER[playerid])
	{
		ShowPlayerDialog(playerid, DIALOG_BANKREKENING, DIALOG_STYLE_INPUT, "{004BFF}Liberal Origins - {FFFFFF}Transfer", "Mohon masukan jumlah uang yang ingin di transfer:", "Transfer", "Batal");
	}
	if(playertextid == GPAY[playerid])
	{
		ShowPlayerDialog(playerid, DIALOG_GOPAY, DIALOG_STYLE_INPUT, "GoJek App - GoPay", "Masukan jumlah uang yang ingin anda bayar", "Input", "Kembali");
	}
	if(playertextid == GTOPUP[playerid])
	{
	    ShowPlayerDialog(playerid, DIALOG_GOTOPUP, DIALOG_STYLE_INPUT, "GoJek App - TopUp", "Masukan jumlah gopay yang ingin anda topup", "Input", "Kembali");
	}
	if(playertextid == GRIDE[playerid])
	{
	    ShowPlayerDialog(playerid, DIALOG_GOJEK, DIALOG_STYLE_INPUT, "GoJek App - Pesan GoJek", "Hai, kamu akan memesan GoJek. Mau kemana hari ini?", "Pesan", "Kembali");
	}
	if(playertextid == GCAR[playerid])
	{
	    ShowPlayerDialog(playerid, DIALOG_GOCAR, DIALOG_STYLE_INPUT, "GoJek App - Pesan GoCar", "Hai, kamu akan memesan GoCar. Mau kemana hari ini?", "Pesan", "Kembali");
	}
	if(playertextid == GFOOD[playerid])
	{
	    ShowPlayerDialog(playerid, DIALOG_GOFOOD, DIALOG_STYLE_INPUT, "GoJek App - Pesan GoFood", "Hai, kamu akan memesan GoFood. Mau makan apa hari ini?", "Pesan", "Kembali");
	}
	if(playertextid == PLAYSTOREAPP[playerid][15])
	{
	    if(PlayerInfo[playerid][pProgress] == 1) return ErrorMsg(playerid,"Sabar Blok, lu masih ada progress");
	    if(PlayerInfo[playerid][pInstallMap] == 1) return ErrorMsg(playerid,"Lu udah punya google map blok!");
		ShowProgressbar(playerid, "Menginstall Spotify..", 10);
		SetTimerEx("DownloadSpotify", 10000, false, "d", playerid);
	}
	if(playertextid == PLAYSTOREAPP[playerid][16])
	{
	    if(PlayerInfo[playerid][pProgress] == 1) return ErrorMsg(playerid,"Sabar Blok, lu masih ada progress");
	    if(PlayerInfo[playerid][pInstallTweet] == 1) return ErrorMsg(playerid,"Lu udah punya twitter blok!");
		ShowProgressbar(playerid, "Menginstall Twitter..", 10);
		SetTimerEx("DownloadTweet", 10000, false, "d", playerid);
	}
	if(playertextid == PLAYSTOREAPP[playerid][17])
	{
	    if(PlayerInfo[playerid][pProgress] == 1) return ErrorMsg(playerid,"Sabar Blok, lu masih ada progress");
	    if(PlayerInfo[playerid][pInstallBank] == 1) return ErrorMsg(playerid,"Lu udah punya mbanking blok!");
		ShowProgressbar(playerid, "Menginstall Mbanking..", 10);
		SetTimerEx("DownloadBank", 10000, false, "d", playerid);
	}
	if(playertextid == PLAYSTOREAPP[playerid][18])
	{
	    if(PlayerInfo[playerid][pProgress] == 1) return ErrorMsg(playerid,"Sabar Blok, lu masih ada progress");
	    if(PlayerInfo[playerid][pInstallDweb] == 1) return ErrorMsg(playerid,"Lu udah punya darkweb blok!");
		ShowProgressbar(playerid, "Menginstall DarkWeb..", 10);
		SetTimerEx("DownloadDarkWeb", 10000, false, "d", playerid);
	}
	if(playertextid == PLAYSTOREAPP[playerid][19])
	{
	    if(PlayerInfo[playerid][pProgress] == 1) return ErrorMsg(playerid,"Sabar Blok, lu masih ada progress");
	    if(PlayerInfo[playerid][pInstallGojek] == 1) return ErrorMsg(playerid,"Lu udah punya Gojek blok!");
		ShowProgressbar(playerid, "Menginstall Gojek..", 10);
		SetTimerEx("DownloadGojek", 10000, false, "d", playerid);
	}
	//Taruh di OnPlayerClickTextDraw
	for(new i = 0; i < MAX_INVENTORY; i++)
	{
		if(playertextid == MODELTD[playerid][i])
		{
			if(InventoryData[playerid][i][invExists])
			{
			    MenuStore_UnselectRow(playerid);
				MenuStore_SelectRow(playerid, i);
			    new name[48];
            	strunpack(name, InventoryData[playerid][pData[playerid][pSelectItem]][invItem]);
			}
		}
	}
	if(playertextid == INVINFO[playerid][2])
	{
		new id = pData[playerid][pSelectItem];

		if(id == -1)
		{
		    ErrorMsg(playerid,"[Inventory] Tidak Ada Barang Di Slot Tersebut");
		}
		else
		{
		    if(pData[playerid][pProgress] == 1) return ErrorMsg(playerid, "Anda masih memiliki activity progress!");
			new string[64];
		    strunpack(string, InventoryData[playerid][id][invItem]);

		    if(!PlayerHasItem(playerid, string))
		    {
		   		ErrorMsg(playerid,"[Inventory] Kamu Tidak Memiliki Barang Tersebut");
                Inventory_Show(playerid);
			}
			else
			{
				CallLocalFunction("OnPlayerUseItem", "dds", playerid, id, string);
			}
		}
	}
	else if(playertextid == INVINFO[playerid][5])
	{
		Inventory_Close(playerid);
	}
	else if(playertextid == INVINFO[playerid][4])
	{
		InfoMsg(playerid, "Fitur ini sedang dalam pengembangan");
	}
	else if(playertextid == INVINFO[playerid][3])
	{
		new id = pData[playerid][pSelectItem], str[500], count = 0;
		if(id == -1)
		{
			ErrorMsg(playerid,"[Inventory] Pilih Barang Terlebih Dahulu");
		}
		else
		{
		    if (pData[playerid][pGiveAmount] < 1)
				return ErrorMsg(playerid,"[Inventory] Masukan Jumlah Terlebih Dahulu");

            foreach(new i : Player) if(IsPlayerConnected(i) && NearPlayer(playerid, i, 5) && i != playerid)
			{
				format(str, sizeof(str), "Kantong - %s (%d)\n", pData[i][pName], i);
				SetPlayerListitemValue(playerid, count++, i);
			}
			if(!count) ErrorMsg(playerid, "Tidak ada player lain didekat mu!");
			else ShowPlayerDialog(playerid, DIALOG_GIVE, DIALOG_STYLE_LIST, "{004BFF}Liberal Origins - {FFFFFF}Inventory", str, "Pilih", "Tutup");
		}
	}
	else if(playertextid == INVINFO[playerid][1])
	{
		ShowPlayerDialog(playerid, DIALOG_AMOUNT, DIALOG_STYLE_INPUT, "Inventory - Jumlah", "Masukan Jumlah:", "Berikan", "Batal");
	}
    if(playertextid == IDCard[playerid][25])
    {
        for(new txd; txd < 26; txd++)
        {
            PlayerTextDrawHide(playerid, IDCard[playerid][txd]);
            CancelSelectTextDraw(playerid);
        }           
    }
    if(playertextid == LICCard[playerid][11])
    {
        for(new txd; txd < 26; txd++)
        {
            PlayerTextDrawHide(playerid, LICCard[playerid][txd]);
            CancelSelectTextDraw(playerid);
        }           
    }
    //===============================================================//
    return 1;
}

