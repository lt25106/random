// A chart-only Expert Advisor. No trading functions are used.
const string field = "RandomGuessInput";
int answer, attempts;

int OnInit() {
   MathSrand(GetTickCount());
   answer = MathRand() % 101;
   attempts = 0;
   if (!ObjectCreate(0, field, OBJ_EDIT, 0, 0, 0)) return INIT_FAILED;
   ObjectSetInteger(0, field, OBJPROP_XDISTANCE, 20);
   ObjectSetInteger(0, field, OBJPROP_YDISTANCE, 60);
   ObjectSetInteger(0, field, OBJPROP_XSIZE, 120);
   ObjectSetInteger(0, field, OBJPROP_YSIZE, 25);
   Comment("Guess 0 to 100 and press Enter");
   return INIT_SUCCEEDED;
}

void OnChartEvent(const int id, const long &l, const double &d, const string &name) {
   if (id != CHARTEVENT_OBJECT_ENDEDIT || name != field) return;
   string text = ObjectGetString(0, field, OBJPROP_TEXT);
   ObjectSetString(0, field, OBJPROP_TEXT, "");
   if (StringLen(text) < 1 || StringLen(text) > 3) return;
   for (int i = 0; i < StringLen(text); i++) {
      ushort ch = StringGetCharacter(text, i);
      if (ch < '0' || ch > '9') return;
   }
   long guess = StringToInteger(text);
   if (guess > 100) return;
   attempts++;
   if (guess == answer) {
      Comment("Correct! Guesses taken: ", attempts);
      ObjectDelete(0, field);
   } else Comment(guess < answer ? "Too low!" : "Too high!");
}

void OnDeinit(const int reason) {
   ObjectDelete(0, field);
   Comment("");
}
