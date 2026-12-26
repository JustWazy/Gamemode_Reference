#include <YSI\y_hooks>
new Text:PROGRESSBAR[6];
new LoadingPlayerBar[MAX_PLAYERS];
new TimerLoading[MAX_PLAYERS];
new ProgressTimer[MAX_PLAYERS][128];
HideProgressBar(playerid)
{
	TextDrawHideForPlayer(playerid, PROGRESSBAR[0]);
	TextDrawHideForPlayer(playerid, PROGRESSBAR[1]);
	TextDrawHideForPlayer(playerid, PROGRESSBAR[2]);
	TextDrawHideForPlayer(playerid, PROGRESSBAR[3]);
	TextDrawHideForPlayer(playerid, PROGRESSBAR[4]);
	TextDrawHideForPlayer(playerid, PROGRESSBAR[5]);
	return 1;
}
/* Create TD */
CreateProgress()
{
	PROGRESSBAR[0] = TextDrawCreate(210.000, 374.000, "LD_SPAC:white");
	TextDrawTextSize(PROGRESSBAR[0], 3.000, 28.000);
	TextDrawAlignment(PROGRESSBAR[0], 1);
	TextDrawColor(PROGRESSBAR[0], -1);
	TextDrawSetShadow(PROGRESSBAR[0], 0);
	TextDrawSetOutline(PROGRESSBAR[0], 0);
	TextDrawBackgroundColor(PROGRESSBAR[0], 255);
	TextDrawFont(PROGRESSBAR[0], 4);
	TextDrawSetProportional(PROGRESSBAR[0], 1);

	PROGRESSBAR[1] = TextDrawCreate(210.000, 377.000, "LD_SPAC:white");
	TextDrawTextSize(PROGRESSBAR[1], 106.000, -3.000);
	TextDrawAlignment(PROGRESSBAR[1], 1);
	TextDrawColor(PROGRESSBAR[1], -1);
	TextDrawSetShadow(PROGRESSBAR[1], 0);
	TextDrawSetOutline(PROGRESSBAR[1], 0);
	TextDrawBackgroundColor(PROGRESSBAR[1], 255);
	TextDrawFont(PROGRESSBAR[1], 4);
	TextDrawSetProportional(PROGRESSBAR[1], 1);

	PROGRESSBAR[2] = TextDrawCreate(210.000, 402.000, "LD_SPAC:white");
	TextDrawTextSize(PROGRESSBAR[2], 106.000, -3.000);
	TextDrawAlignment(PROGRESSBAR[2], 1);
	TextDrawColor(PROGRESSBAR[2], -1);
	TextDrawSetShadow(PROGRESSBAR[2], 0);
	TextDrawSetOutline(PROGRESSBAR[2], 0);
	TextDrawBackgroundColor(PROGRESSBAR[2], 255);
	TextDrawFont(PROGRESSBAR[2], 4);
	TextDrawSetProportional(PROGRESSBAR[2], 1);

	PROGRESSBAR[3] = TextDrawCreate(313.000, 374.000, "LD_SPAC:white");
	TextDrawTextSize(PROGRESSBAR[3], 3.000, 28.000);
	TextDrawAlignment(PROGRESSBAR[3], 1);
	TextDrawColor(PROGRESSBAR[3], -1);
	TextDrawSetShadow(PROGRESSBAR[3], 0);
	TextDrawSetOutline(PROGRESSBAR[3], 0);
	TextDrawBackgroundColor(PROGRESSBAR[3], 255);
	TextDrawFont(PROGRESSBAR[3], 4);
	TextDrawSetProportional(PROGRESSBAR[3], 1);

	PROGRESSBAR[4] = TextDrawCreate(213.000, 377.000, "LD_SPAC:white");
	TextDrawTextSize(PROGRESSBAR[4], 100.000, 22.000);
	TextDrawAlignment(PROGRESSBAR[4], 1);
	TextDrawColor(PROGRESSBAR[4], 1687547391);
	TextDrawSetShadow(PROGRESSBAR[4], 0);
	TextDrawSetOutline(PROGRESSBAR[4], 0);
	TextDrawBackgroundColor(PROGRESSBAR[4], 255);
	TextDrawFont(PROGRESSBAR[4], 4);
	TextDrawSetProportional(PROGRESSBAR[4], 1);

	PROGRESSBAR[5] = TextDrawCreate(265.000, 381.000, "memasak nasi goreng..");
	TextDrawLetterSize(PROGRESSBAR[5], 0.170, 1.199);
	TextDrawAlignment(PROGRESSBAR[5], 2);
	TextDrawColor(PROGRESSBAR[5], 255);
	TextDrawSetShadow(PROGRESSBAR[5], 1);
	TextDrawSetOutline(PROGRESSBAR[5], 0);
	TextDrawBackgroundColor(PROGRESSBAR[5], -1);
	TextDrawFont(PROGRESSBAR[5], 1);
	TextDrawSetProportional(PROGRESSBAR[5], 1);
	return 1;
}
/* Func */
ShowProgressbar(playerid, text[] = "", Times)
{
	LoadingPlayerBar[playerid] = 0;
	pData[playerid][pProgress] = 1;
	new Float:Value = LoadingPlayerBar[playerid]*100/101;
	new Timer = Times*1000/100;
	TextDrawTextSize(PROGRESSBAR[4], Value, 22.0);
	TextDrawSetString(PROGRESSBAR[5], text);
	TextDrawShowForPlayer(playerid, PROGRESSBAR[0]);
	TextDrawShowForPlayer(playerid, PROGRESSBAR[1]);
	TextDrawShowForPlayer(playerid, PROGRESSBAR[2]);
	TextDrawShowForPlayer(playerid, PROGRESSBAR[3]);
	TextDrawShowForPlayer(playerid, PROGRESSBAR[4]);
	TextDrawShowForPlayer(playerid, PROGRESSBAR[5]);
	TogglePlayerControllable(playerid, 0);
	TimerLoading[playerid] = SetTimerEx("UpdtLoading", Timer, true, "d", playerid);
	return 1;
}

stock UpdateLoading(playerid)
{
	new Float:Value = LoadingPlayerBar[playerid]*100/101;
	TextDrawTextSize(PROGRESSBAR[4], Value, 22.0);
	TextDrawShowForPlayer(playerid, PROGRESSBAR[4]);
	return 1;
}

forward UpdtLoading(playerid);
public UpdtLoading(playerid)
{
	LoadingPlayerBar[playerid] += 1;
	UpdateLoading(playerid);
	if(LoadingPlayerBar[playerid] >= 100)
	{
		KillTimer(TimerLoading[playerid]);
		LoadingPlayerBar[playerid] = 0;
		pData[playerid][pProgress] = 0;
		HideProgressBar(playerid);
		SetTimerEx(ProgressTimer[playerid], 500, false, "d", playerid);
		TogglePlayerControllable(playerid, 1);
	}
	return 1;
}
CMD:testprog(playerid, params[])
{
	ShowProgressbar(playerid, "Test aja", 3);
	return 1;
}
