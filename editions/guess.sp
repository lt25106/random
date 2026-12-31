#include <sourcemod>
int answer[MAXPLAYERS + 1];
int tries[MAXPLAYERS + 1];

public void OnPluginStart() {
    RegConsoleCmd("sm_guess", Guess);
}

public void OnClientPutInServer(int client) {
    tries[client] = 0;
}

public Action Guess(int client, int args) {
    if (client == 0 || args != 1) return Plugin_Handled;
    char buf[16];
    GetCmdArg(1, buf, sizeof(buf));
    int n;
    if (StringToIntEx(buf, n) != strlen(buf) || n < 0 || n > 100)
        return Plugin_Handled;
    if (tries[client] == 0) answer[client] = GetRandomInt(0, 100);
    tries[client]++;
    if (n == answer[client]) {
        ReplyToCommand(client, "Correct! Guesses taken: %d", tries[client]);
        tries[client] = 0;
    } else if (n < answer[client]) ReplyToCommand(client, "Too low!");
    else ReplyToCommand(client, "Too high!");
    return Plugin_Handled;
}
