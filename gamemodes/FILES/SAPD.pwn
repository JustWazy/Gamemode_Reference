#define MAX_AMBILVEH 20

new Float:rentVehiclePolisi[][3] =
{
    {1552.0707,-1609.6772,13.3828}
};

new Float:unrentVehiclePolisi[][3] =
{
    {1601.9840,-1620.7383,13.4868}
};


CMD:garpol(playerid)
{
    if(pData[playerid][pFaction] == 1){
    if(!pData[playerid][pOnDuty])
		return ErrorMsg(playerid, "Anda harus Onduty dulu");
    if(!IsPlayerInRangeOfPoint(playerid, 3.0, 1552.0707,-1609.6772,13.3828))
        return ErrorMsg(playerid, "Kamu tidak berada di dekat Garasi Polisi!");

    new str[1024];
    format(str, sizeof(str), "Jenis Kendaraan\n"WHITE_E"HPV1000\n"WHITE_E"Enforcer\n"WHITE_E"Police LS\n"WHITE_E"Police Ranger\n{FFB6C1}> Pilih ini untuk mengambil kendaraan polisi");

    ShowPlayerDialog(playerid, DIALOG_KENDARAAN_POLISI, DIALOG_STYLE_TABLIST_HEADERS, "GARPOL LS", str, "Pakai", "Close");
    return 1;
    }

}
