forward Player_ViewUpdates(playerid);
public Player_ViewUpdates(playerid)
{
	if(cache_num_rows())
	{
		new
			UpdateSystem, UpdateBy[24], text[128], status, sstatus[128], dateadded[30], string[500] // the reason this is huge is because there might be a lot of updates so it should be bigger, you can change this any time you want.
		;

		format(string, sizeof(string), "Ini adalah daftar pembaruan server baru pada revisi terakhir:\n\n");
		for(new i = 0; i < cache_num_rows(); i ++)
		{
			cache_get_value_name_int(i, "UpdateSystem", UpdateSystem);
			cache_get_value_name(i, "UpdateBy", UpdateBy);
			cache_get_value_name(i, "Text", text);
			cache_get_value_name_int(i, "Status", status);
			cache_get_value_name(i, "DateAdded", dateadded);

			switch(status)
			{
				case 1: sstatus = "Penambahan";
				case 2: sstatus = "Perubahan";
				case 3: sstatus = "Perbaikan";
				case 4: sstatus = "Penghapusan";
			}

			format(string, sizeof(string), "%s[%d] %s - %s [%s] %s\n", string, UpdateSystem, sstatus, text, UpdateBy, dateadded);
		}
		ShowPlayerDialog(playerid, DIALOG_UPDATES, DIALOG_STYLE_MSGBOX, "{3399FF} Liberal Origins{FFFFFF} - Changelogs", string, "Tutup", "");
	}
	else
	{
		ShowPlayerDialog(playerid, DIALOG_UPDATES, DIALOG_STYLE_MSGBOX, "{3399FF} Liberal Origins{FFFFFF} - Changelogs", "Saat ini tidak ada pembaruan pada "BLUE_E"Liberal Origins.", "Tutup", "");
	}
	return 1;
}

forward OnPlayerDeleteUpdate(playerid, UpdateSystem);
public OnPlayerDeleteUpdate(playerid, UpdateSystem)
{
	if(cache_num_rows())
	{
		new
			string[128], query[128]
		;

		format(string, sizeof(string), "Anda telah berhasil menghapus UpdateSystem %d dari Database.", UpdateSystem);
		SendClientMessage(playerid, -1, string);

		mysql_format(g_SQL, query, sizeof(query), "DELETE FROM `updates` WHERE `UpdateSystem` = '%i'", UpdateSystem);
		mysql_query(g_SQL, query);
	}
	else
	{
		SendClientMessage(playerid, -1, "UpdateSystem itu tidak ditemukan di Database.");
	}
	return 1;
}

forward OnPlayerAddUpdate(playerid, status, text[]);
public OnPlayerAddUpdate(playerid, status, text[])
{
	new
		UpdateSystem = cache_insert_id(), string[128], sstring[100]
	;

	switch(status)
	{
		case 1: sstring = "Penambahan";
		case 2: sstring = "Perubahan";
		case 3: sstring = "Perbaikan";
		case 4: sstring = "Penghapusan";
	}

	format(string, sizeof(string), "Anda telah berhasil melakukan pembaruan baru - [ID: %d] - [Teks: %s] - [Status: %s]", UpdateSystem, text, sstring);
	SendClientMessage(playerid, -1, string);
	return 1;
}

UpdateNameSystem(playerid)
{
	new playerName[MAX_PLAYERS];
	GetPlayerName(playerid, playerName, sizeof(playerName));
	return playerName;
}

UpdateDate()
{
	new sendString[90], MonthStr[40], month, day, year;
	
	getdate(year, month, day);
	switch(month)
	{
	    case 1:  MonthStr = "January";
	    case 2:  MonthStr = "February";
	    case 3:  MonthStr = "March";
	    case 4:  MonthStr = "April";
	    case 5:  MonthStr = "May";
	    case 6:  MonthStr = "June";
	    case 7:  MonthStr = "July";
	    case 8:  MonthStr = "August";
	    case 9:  MonthStr = "September";
	    case 10: MonthStr = "October";
	    case 11: MonthStr = "November";
	    case 12: MonthStr = "December";
	}
	
	format(sendString, 90, "%s %d, %d %02d:%02d:%02d", MonthStr, day, year);
	return sendString;
}
