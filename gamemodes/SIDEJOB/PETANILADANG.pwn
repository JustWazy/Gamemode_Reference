CMD:mulai(playerid, params[])
{
		if(IsPlayerInRangeOfPoint(playerid, 5, -1093.1405,-1614.1300,76.3671))
		{
			if(PlayerInfo[playerid][pGender] == 1)
			SetPlayerSkin(playerid, 158);
			else SetPlayerSkin(playerid, 157);
			DutyGanjos[playerid] = 1;
			SetPlayerCheckpoint(playerid, -1088.1015,-1614.3225,76.3671, 5.0);
			SendClientMessage(playerid,COLOR_YELLOW, "Mulai Bekerja Sebagai Petani Ladang");
		}
		return 1;
}
CMD:selesai(playerid, params[])
{
    if(IsPlayerInRangeOfPoint(playerid, 5, -1093.1405,-1614.1300,76.3671))
	{
    if(DutyGanjos[playerid] != 1) return SCM(playerid, COLOR_GREY, "Anda Tidak Bekerja Petani Ganja");
    SetPlayerSkin(playerid,pData[playerid][pSkin]);
    SendClientMessage(playerid,-1,"{ffff00}Anda Menyelesaikan Pekerjaan");
    DisablePlayerCheckpoint(playerid);
    DutyGanjos[playerid] = 0;
    CPGanjos[playerid] = 0;
    BibitGanjos[playerid] = 0;
    PanenGanjos[playerid] = 0;
	}
	return 1;
}
CMD:rpbibit(playerid, params[])
{
	new merp[125], dorp[125], playername[MAX_PLAYER_NAME +1];
	GetPlayerName(playerid, playername, sizeof(playername));
    format(merp, sizeof(merp), "* %s Menanam bibit ganja dengan bantuan kedua tangan", playername);
   	format(dorp, sizeof(dorp), "Selesai ((%s))", playername);
 	return 1;
}
CMD:ambilbibit(playerid, params[])
{
    if(IsPlayerInRangeOfPoint(playerid, 5, -1088.1015,-1614.3225,76.3671))
	{
    if(DutyGanjos[playerid] != 1) return SCM(playerid, COLOR_GREY, "Anda Tidak Bekerja Petani Ganja");
    if(BibitGanjos[playerid] == 1) return SCM(playerid, COLOR_GREY, "Anda Sudah Membawa Bibit Ganjos");
    BibitGanjos[playerid] = 1;
    CPGanjos[playerid] = 1;
   	SetPlayerAttachedObject(playerid, 5, 11745, 2,-0.499000,-0.208000,0.046999,114.800003,80.700042,-43.300064,0.666000,0.957000,0.828999);
    SetPlayerCheckpoint(playerid, -1073.1682,-1624.3367,76.3671, 1);
    SendClientMessage(playerid,COLOR_YELLOW, "Pergi Ke Tanda Merah Dipeta");
	}
	return 1;
}
CMD:taruhganjos(playerid, params[])
{
    if(IsPlayerInRangeOfPoint(playerid, 5, -1116.1982,-1637.4880,76.3671))
	{
    if(DutyGanjos[playerid] != 1) return SCM(playerid, COLOR_GREY, "Anda Tidak Bekerja Petani Ganja");
    if(PanenGanjos[playerid] == 0) return SCM(playerid, COLOR_GREY, "Anda Tidak Membawa Hasil Panen");
    RemovePlayerAttachedObject(playerid, 5);
    DisablePlayerCheckpoint(playerid);
    BibitGanjos[playerid] = 0;
    PanenGanjos[playerid] = 0;
    SetPlayerCheckpoint(playerid, -1088.1015,-1614.3225,76.3671, 3);
    GivePlayerMoney(playerid, 10000);
    GameTextForPlayer(playerid, "~g~+Rp.10.000", 5000, 1);
    SendClientMessage(playerid,COLOR_YELLOW, "Silahkan Ke Tanda Merah Untuk Melanjutkan Pekerjaan");
	}
	return 1;
}
