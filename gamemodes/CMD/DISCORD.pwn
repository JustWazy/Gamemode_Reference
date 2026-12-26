forward DCC_DM(str[]);
public DCC_DM(str[])
{
    new DCC_Channel:PM;
	PM = DCC_GetCreatedPrivateChannel();
	DCC_SendChannelMessage(PM, str);
	return 1;
}

forward DCC_DM_EMBED(str[], pin, id[]);
public DCC_DM_EMBED(str[], pin, id[])
{
    new DCC_Channel:PM, query[200];
	PM = DCC_GetCreatedPrivateChannel();

	new DCC_Embed:embed = DCC_CreateEmbed(.title="Liberal Roleplay", .image_url="https://cdn.discordapp.com/attachments/1105893909369999451/1137558608083681300/Dance.gif.gif");
	new str1[100], str2[100];

	format(str1, sizeof str1, "```\nHalo!\nUCP kamu berhasil terverifikasi,\nGunakan PIN dibawah ini untuk login ke Game```");
	DCC_SetEmbedDescription(embed, str1);
	format(str1, sizeof str1, "UCP");
	format(str2, sizeof str2, "\n```%s```", str);
	DCC_AddEmbedField(embed, str1, str2, bool:1);
	format(str1, sizeof str1, "PIN");
	format(str2, sizeof str2, "\n```%d```", pin);
	DCC_AddEmbedField(embed, str1, str2, bool:1);

	DCC_SendChannelEmbedMessage(PM, embed);

	mysql_format(g_SQL, query, sizeof query, "INSERT INTO `playerucp` (`ucp`, `verifycode`, `DiscordID`) VALUES ('%e', '%d', '%e')", str, pin, id);
	mysql_tquery(g_SQL, query);
	return 1;
}

forward CheckDiscordUCP(DiscordID[], Nama_UCP[]);
public CheckDiscordUCP(DiscordID[], Nama_UCP[])
{
	new rows = cache_num_rows();
	new DCC_Role: WARGA, DCC_Guild: guild, DCC_User: user, dc[100];
	new verifycode = RandomEx(111111, 988888);
	if(rows > 0)
	{
		return SendDiscordMessage(7, "```\n[INFO]: Nama UCP account tersebut sudah terdaftar```");
	}
	else 
	{
		new ns[32];
		guild = DCC_FindGuildById("1119913698060926996");
		WARGA = DCC_FindRoleById("1119913698086101019");
		user = DCC_FindUserById(DiscordID);
		format(ns, sizeof(ns), "WARGA | %s ", Nama_UCP);
		DCC_SetGuildMemberNickname(guild, user, ns);
		DCC_AddGuildMemberRole(guild, user, WARGA);

		format(dc, sizeof(dc),  "```\n[UCP]: %s is now Verified.```", Nama_UCP);
		SendDiscordMessage(7, dc);
		DCC_CreatePrivateChannel(user, "DCC_DM_EMBED", "sds", Nama_UCP, verifycode, DiscordID);
	}
	return 1;
}

forward CheckDiscordID(DiscordID[], Nama_UCP[]);
public CheckDiscordID(DiscordID[], Nama_UCP[])
{
	new rows = cache_num_rows(), ucp[20], dc[100];
	if(rows > 0)
	{
		cache_get_value_name(0, "ucp", ucp);

		format(dc, sizeof(dc),  "```\n[INFO]: Kamu sudah mendaftar UCP sebelumnya dengan nama %s```", ucp);
		return SendDiscordMessage(7, dc);
	}
	else 
	{
		new characterQuery[178];
		mysql_format(g_SQL, characterQuery, sizeof(characterQuery), "SELECT * FROM `playerucp` WHERE `ucp` = '%s'", Nama_UCP);
		mysql_tquery(g_SQL, characterQuery, "CheckDiscordUCP", "ss", DiscordID, Nama_UCP);
	}
	return 1;
}

DCMD:reffucp(user, channel, params[])
{
	new id[21];
    if(channel != DCC_FindChannelById("1119913699721879732"))
		return 1;
    if(isnull(params))
		return DCC_SendChannelMessage(channel, "```\n[USAGE]: !reffucp ucp name```");

	if(!ByKazujiTakahashi(params))
	{
		new DCC_Embed:Sintiaa, stri[2800];
		Sintiaa = DCC_CreateEmbed("ERROR");
		format(stri, 280, "Masukkan Nama Karaktermu! Contoh (KazujiTakahashi)!",params);
		DCC_SetEmbedColor(Sintiaa, 0xe40000);
		DCC_SetEmbedThumbnail(Sintiaa, "https://cdn.discordapp.com/attachments/1105893909369999451/1137558608083681300/Dance.gif.gif");
		DCC_SetEmbedDescription(Sintiaa, stri);
		DCC_SendChannelEmbedMessage(channel, Sintiaa);
		return 1;
	}

	DCC_GetUserId(user, id, sizeof id);
	new uname[33];
	DCC_GetUserName(user, uname);

	DCC_SendChannelMessage(channel, "Perintah berhasil disubmit, mohon tunggu hasil pemeriksaan dari kami!");
	new zQuery[256];
	mysql_format(g_SQL, zQuery, sizeof(zQuery), "SELECT * FROM `playerucp` WHERE `discordID` = '%e' LIMIT 1", id);
	new Cache:ex = mysql_query(g_SQL, zQuery, true);
	new count = cache_num_rows();
	if(count > 0)
	{
		new str[256];
		format(str, sizeof(str), "```:x: Hai %s, anda sudah pernah mendaftar dan tidak bisa lagi mengambil Karcis.Silahkan ke channel <#1095732559897444394> untuk refund role dan di cek oleh staff!```", uname);
		DCC_SendChannelMessage(channel, str);
	}
	else
	{
    	new characterQuery[178];
		mysql_format(g_SQL, characterQuery, sizeof(characterQuery), "SELECT * FROM `playerucp` WHERE `DiscordID` = '%s'", id);
		mysql_tquery(g_SQL, characterQuery, "CheckDiscordID", "ss", id, params);
		DCC_SendChannelMessage(channel, "```Ucp anda berhasil diverifikasi,silahkan cek pm dari Liberal Bot!```");
	}
    cache_delete(ex);
	return 1;
}

DCMD:online(user, channel, params[])
{
    new id[21];
    if(channel != DCC_FindChannelById("1103712323924938773"))
		return 1;
	new DCC_Embed:msgEmbed, msgField[256];
	format(msgField, sizeof(msgField), " Player Online Di Kota Liberal: %s", number_format(Iter_Count(Player)));
	msgEmbed = DCC_CreateEmbed("", msgField, "", "", 0x00ffff, "Kota Liberal | #KembaliMenjadiLebihBaikR", "", "", "");
	DCC_SendChannelEmbedMessage(channel, msgEmbed);
	return 1;
}
DCMD:register(user, channel, params[])
{
	new id[21];
    if(channel != DCC_FindChannelById("1103712323924938773"))
		return 1;
    if(isnull(params)) 
		return DCC_SendChannelMessage(channel, "```\n[USAGE]: !register [Nama Ucp]```");

	if(!ByKazujiTakahashi(params))
	{
		new DCC_Embed:Sintiaa, stri[2800];
		Sintiaa = DCC_CreateEmbed("ERROR");
		format(stri, 280, "Masukkan Nama Karaktermu! Contoh (KazujiTakahashi)!",params);
		DCC_SetEmbedColor(Sintiaa, 0xe40000);
		DCC_SetEmbedThumbnail(Sintiaa, "https://cdn.discordapp.com/attachments/1105893909369999451/1137558608083681300/Dance.gif.gif");
		DCC_SetEmbedDescription(Sintiaa, stri);
		DCC_SendChannelEmbedMessage(channel, Sintiaa);
		return 1;
	}
	
	DCC_GetUserId(user, id, sizeof id);
	new uname[33];
	DCC_GetUserName(user, uname);

	new zQuery[256];
	mysql_format(g_SQL, zQuery, sizeof(zQuery), "SELECT * FROM `playerucp` WHERE `discordID` = '%e' LIMIT 1", id);
	new Cache:ex = mysql_query(g_SQL, zQuery, true);
	new count = cache_num_rows();
	if(count > 0)
	{
		new str[256];
		format(str, sizeof(str), "<a:emoji_35:1106797201549697084> Hai %s, Anda sudah pernah mendaftar dan tidak bisa lagi mengambil karcis", uname);
		DCC_SendChannelMessage(channel, str);
	}
	else
	{
    	new characterQuery[178];
		mysql_format(g_SQL, characterQuery, sizeof(characterQuery), "SELECT * FROM `playerucp` WHERE `DiscordID` = '%s'", id);
		mysql_tquery(g_SQL, characterQuery, "CheckDiscordID", "ss", id, params);
		DCC_SendChannelMessage(channel, "<a:emoji_34:1106796247467163749> Ucp anda berhasil diverifikasi, silahkan cek message dari Liberal Bot.");
	}
    cache_delete(ex);
	return 1;
}
DCMD:pengumuman(user, channel, params[])
{
    if(channel != DCC_FindChannelById("1119913699138871317"))
		return 1;

	new DCC_Channel:Info;
   	Info = DCC_FindChannelById("1128488473188380703");
	if(isnull(params)) return DCC_SendChannelMessage(channel, "```PAKAI : !pengumuman [Text]```");

    new str[5000];
	format(str, sizeof(str), "%s", params);
	DCC_SendChannelMessage(Info, str);
	DCC_SendChannelMessage(channel, "```Pengumuman anda berhasil dikirimkan oleh ~Bot Official!```");
	return 1;
}


DCMD:admins(user, channel, params[])
{
	new count = 0, line3[1200];
	foreach(new i:Player)
	{
		if(pData[i][pAdmin] > 0 || pData[i][pHelper] > 0)
		{
			format(line3, sizeof(line3), "%s\n%s(%s)\n", line3, pData[i][pName], pData[i][pAdminname], GetStaffRank(i));
			count++;
		}
	}
	if(count > 0)
	{
		new DCC_Embed:msgEmbed, msgField[256];
		format(msgField, sizeof(msgField), "```%s```", line3);
		msgEmbed = DCC_CreateEmbed("", "", "", "", 0x00ffff, "Admin online list", "", "", "");
		DCC_AddEmbedField(msgEmbed, "Admin Online In Liberal", msgField);
		DCC_SendChannelEmbedMessage(channel, msgEmbed);
	}
	else return DCC_SendChannelMessage(channel, "Tidak ada administrator di kota!");
	return 1;
}

DCMD:pesan(user, channel, params[])
{
    if(channel != DCC_FindChannelById("1119913699138871317"))
		return 1;
	new string[256];

	if(isnull(params)) return DCC_SendChannelMessage(channel, "/pesan [text]");
	format(string, sizeof(string), "{ffffff}[Discord] : %s ", params);
	SendClientMessageToAll(COLOR_YELLOW, string);
	DCC_SendChannelMessage(channel, "```Pesan anda berhasil dikirim ke dalam kota oleh Liberal Bot!```");
	return 1;
}

DCMD:ip(user, channel, params[])
{
    new DCC_Embed:msgEmbed, msgField[256];
	format(msgField, sizeof(msgField), "172.104.160.6:7777 IP ADDRESS");
	msgEmbed = DCC_CreateEmbed("", msgField, "", "", 0x00ffff, "Kota Liberal | #MoreThanACommunity", "", "", "");
	DCC_SendChannelEmbedMessage(channel, msgEmbed);
	return 1;
}

DCMD:players(user, channel, params[])
{
	foreach(new i : Player)
	{
		new DCC_Embed:embed = DCC_CreateEmbed(.title = "Liberal City");
		new str1[100], str2[100], name[MAX_PLAYER_NAME+1];
		GetPlayerName(i, name, sizeof(name));

		format(str1, sizeof str1, "**NAME SERVER**");
		format(str2, sizeof str2, "\nLiberal Roleplay");
		DCC_AddEmbedField(embed, str1, str2, false);
		format(str1, sizeof str1, "**WEBSITE**");
		format(str2, sizeof str2, "\nhttps://discord.io/KazujiCommunity");
		DCC_AddEmbedField(embed, str1, str2, false);
		format(str1, sizeof str1, "**PLAYERS**");
		format(str2, sizeof str2, "\n%d Online", pemainic);
		DCC_AddEmbedField(embed, str1, str2, false);
		format(str1, sizeof str1, "**GAMEMODE**");
		format(str2, sizeof str2, "\nTEAM Liberal RP");
		DCC_AddEmbedField(embed, str1, str2, false);
		format(str1, sizeof str1, "__[ID]\tName\tLevel\tPing__\n");
		format(str2, sizeof str2, "%i\t%s\t%i\t%i\n", i, name, GetPlayerScore(i), GetPlayerPing(i));
		DCC_AddEmbedField(embed, str1, str2, false);

		DCC_SendChannelEmbedMessage(channel, embed);
		return 1;
	}
	return 1;
}

DCMD:id(use, channel, params[])
{
	new otherid;
	new str[356];
	if(sscanf(params, "u", otherid))
	{
	    DCC_SendChannelMessage(channel, "USAGE: !id [Name Ic]");
 		return 1;
 	}
	//Servers(playerid, "Name: %s(ID: %d) | UCP Name: %s | Level: %d", pData[otherid][pName], otherid, pData[otherid][pUCP], pData[otherid][pLevel]);
	format(str, sizeof(str), "%sName: %s(ID: %d) | UCP Name: %s | Level: %d\n", str, pData[otherid][pName], otherid, pData[otherid][pUCP], pData[otherid][pLevel]);
	//format(str,sizeof(str),"Name: %s(ID: %d) | UCP Name: %s | Level: %d", pData[otherid][pName], otherid, pData[otherid][pUCP], pData[otherid][pLevel]);
	DCC_SendChannelMessage(channel, str);
	return 1;
}

DCMD:ann(user, channel, params[])
{
	if(channel != DCC_FindChannelById("1064790119233626162"))
		return 1;

	if(isnull(params)) return DCC_SendChannelMessage(channel, "```!ann [text]```");

	new str[512];
	format(str, sizeof(str), "~w~%s", params);
	GameTextForAll(str, 7000, 3);

	new msgAnn[256];
	format(msgAnn, sizeof(msgAnn), "`[LIBERAL-BOT]: '%s' Berhasil ditampilkan`", params);
	DCC_SendChannelMessage(channel, msgAnn);
	return 1;
}


DCMD:ojail(user, channel, params[])
{
    if(channel != DCC_FindChannelById("1095732534962298993"))
		return 1;
	new player[24], datez, tmp[50], PlayerName[MAX_PLAYER_NAME];
	if(sscanf(params, "s[24]ds[50]", player, datez, tmp))
		return DCC_SendChannelMessage(channel, "`USAGE: !ojail <name> <time in minutes)> <reason>`");

	if(strlen(tmp) > 50) return DCC_SendChannelMessage(channel, "`[LiberalBOT]: Reason must be shorter than 50 characters.`");
	if(datez < 1 || datez > 60) return DCC_SendChannelMessage(channel, "`[LiberalBOT]: Jail time must remain between 1 and 60 minutes`");

	foreach(new ii : Player)
	{
		GetPlayerName(ii, PlayerName, MAX_PLAYER_NAME);

	    if(strfind(PlayerName, player, true) != -1)
		{
			DCC_SendChannelMessage(channel, "`[LiberalBOT]: Player tersebut online, lu gabisa gunain ini goblok.`");
	  		return 1;
	  	}
	}
	new query[512];
	mysql_format(g_SQL, query, sizeof(query), "SELECT reg_id FROM players WHERE username='%e'", player);
	mysql_tquery(g_SQL, query, "OJailPlayerDiscord", "ssi", player, tmp, datez);
	return 1;
}

function OJailPlayerDiscord(adminid, NameToJail[], jailReason[], jailTime, channel)
{
	if(cache_num_rows() < 1)
	{
		return Error(adminid, "Account {ffff00}'%s' "WHITE_E"does not exist.", NameToJail);
	}
	else
	{
	    new RegID, JailMinutes = jailTime * 60;
		cache_get_value_index_int(0, 0, RegID);
		SendClientMessageToAllEx(COLOR_RED, "Server: {ffff00}Admin %s telah menjail(offline) player %s selama %d menit. [Reason: %s]", pData[adminid][pAdminname], NameToJail, jailTime, jailReason);
		new str[150];
		format(str,sizeof(str),"Admin: %s memberi %s jail(offline) selama %d menit. Alasan: %s!", GetRPName(adminid), NameToJail, jailTime, jailReason);
		LogServer("Admin", str);
		new query[512];
		mysql_format(g_SQL, query, sizeof(query), "UPDATE players SET jail=%d WHERE reg_id=%d", JailMinutes, RegID);
		mysql_tquery(g_SQL, query);
	}
	return 1;
}
