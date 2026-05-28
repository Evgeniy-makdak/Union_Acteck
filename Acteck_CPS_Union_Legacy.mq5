//+------------------------------------------------------------------+
//| Acteck + CPS Union                                               |
//| Copyright Evgeniy Acteck — All rights reserved                   |
//| Hedging MT5; Acteck zones + CPS probability filter               |
//+------------------------------------------------------------------+
#property copyright "Evgeniy Acteck"
#property description "Acteck v1.11 + CPS Union — EA с подтверждением сигналов через Cox Probability System"
#property version   "1.00"

#define EA_VERSION "1.00-union"
#define CPS_LINK "https://github.com/Evgeniy-makdak/MQL5-IND-2026-001"

//=========================
// Enums
//=========================
enum ENUM_CONFIRM_PATTERN
{
   CP_OFF = 0,
   CP_ENGUFING = 1,
   CP_OUTSIDEBAR = 2
};

enum ENUM_EMA_FILTER_MODE
{
   EMA_MODE_PRICE = 0,
   EMA_MODE_CLOSE = 1,
   EMA_MODE_BARCLOSE = 2
};

enum ENUM_LOT_MODE
{
   LOT_FIXED = 0,
   LOT_PERCENT_RISK = 1
};

enum ENUM_SL_MODE
{
   SL_FIXED = 0,
   SL_FROM_ZONE = 1
};

enum ENUM_TP_MODE
{
   TP_FIXED = 0,
   TP_FROM_ZONE = 1
};

enum ENUM_SWING_MODE
{
   SWING_ZIGZAG = 0,
   SWING_FRACTALS = 1
};

enum ENUM_ALERTS_MODE
{
   ALERTS_OFF = 0,
   ALERTS_ONSCREEN = 1,
   ALERTS_PUSH = 2
};

enum ENUM_SYMBOL_PROFILE
{
   PROFILE_AUTO = 0,
   PROFILE_CUSTOM = 1,
   PROFILE_EURUSD = 2,
   PROFILE_GBPUSD = 3,
   PROFILE_USDJPY = 4,
   PROFILE_USDCHF = 5
};

// CPS Filter Mode
enum ENUM_CPS_FILTER_MODE
{
   CPS_OFF = 0,           // Без фильтра CPS
   CPS_STRICT = 1,        // Строгий: Signal > 0.70 / < 0.30, Entropy < 0.85
   CPS_MODERATE = 2,      // Умеренный: Signal > 0.65 / < 0.35, Entropy < 0.90
   CPS_CUSTOM = 3         // Пользовательские пороги ниже
};

//=========================
// Inputs
//=========================
input ENUM_SYMBOL_PROFILE  SymbolStrategyProfile = PROFILE_AUTO;
input ENUM_TIMEFRAMES      Timeframe            = PERIOD_M5;
input int                  DayStartHour         = 0;
input bool                 UsePrevDayLevels     = true;
input int                  ShowLevelsLenBars    = 500;
input bool                 BalanceUseOpenPrice  = false;

// --- CPS Filter Settings (НОВЫЕ) ---
group "=== CPS Probability Filter ==="
input ENUM_CPS_FILTER_MODE CPS_FilterMode        = CPS_STRICT;  // Режим фильтра CPS
input double               CPS_MinProbability    = 0.70;        // Мин. вероятность для входа (Signal > X или < 1-X)
input double               CPS_MaxEntropy        = 0.85;        // Макс. энтропия (фильтр шума)
input string               CPS_IindicatorName    = "Cox_Probability_System";  // Имя индикатора CPS на графике
input bool                 CPS_ShowDebugInfo     = true;        // Показывать отладочную информацию

// Zones
group "=== Zones (Acteck) ==="
input int                  CZ_LookbackN         = 10;
input int                  CZ_ATR_Period        = 14;
input double               CZ_ATR_K             = 2.0;
input int                  BreakCloseOffset     = 4;
input int                  RetestDepth          = 4;
input double               WickRatio            = 1.8;
input ENUM_CONFIRM_PATTERN ConfirmPattern       = CP_OFF;
input bool                 EnableSignalA        = true;
input bool                 EnableSignalB        = true;
input bool                 EnableSignalC        = true;

// Filters
group "=== Filters ==="
input int                  EMA_Period           = 200;
input ENUM_EMA_FILTER_MODE EMA_FilterMode       = EMA_MODE_CLOSE;
input int                  ATR_Period           = 14;
input int                  ATR_Min              = 0;
input double               RangeMinATR_Mult     = 0.0;

// Extra quality filters
input double               MinRewardToRisk      = 0.0;
input bool                 UseServerSession     = false;
input int                  SessionStartHour     = 7;
input int                  SessionEndHour       = 22;

// Time-based exit
input bool                 CloseBeforeWeekend   = false;
input int                  FridayCloseHourServer = 20;
input int                  MaxPositionLifetimeHours = 0;

// Trading / risk
group "=== Risk Management ==="
input bool                 TradeEnabled         = true;
input ENUM_LOT_MODE        LotMode              = LOT_PERCENT_RISK;
input double               Lot                  = 0.01;
input double               Percent              = 2.0;
input ENUM_SL_MODE         SL_Mode              = SL_FIXED;
input int                  SL_Points            = 200;
input int                  SL_Offset            = 0;
input ENUM_TP_MODE         TP_Mode              = TP_FIXED;
input int                  TP_Points            = 200;
input int                  TP_Offset            = 0;

input bool                 UseBE                = true;
input int                  BE_Trigger           = 5;
input int                  BE_Offset            = 5;

input bool                 UseTS                = false;
input int                  TS_Start             = 150;
input int                  TS_Step              = 50;

input bool                 PartialClose_On      = true;
input int                  PC_Step1             = 150;
input double               PC_Vol1              = 0.50;
input int                  PC_Step2             = 300;
input double               PC_Vol2              = 0.50;

input bool                 OnlyOneTradePerBar   = true;
input int                  ReEntries            = 0;
input int                  MaxPositions         = 1;
input int                  MaxSpread            = 22;
input int                  Slippage             = 10;
input long                 MagicNumber          = 240201;
input string               CommentPrefix        = "Acteck_CPS";

// Swing / pro-torgovka
group "=== Swing ==="
input ENUM_SWING_MODE      SwingMode            = SWING_FRACTALS;
input int                  ZZ_Depth             = 12;
input int                  ZZ_Deviation         = 5;
input int                  ZZ_Backstep          = 3;
input bool                 ShowSwingLine        = true;

// Graphics / alerts
group "=== Visuals ==="
input bool                 ShowZones            = true;
input bool                 ShowEntryMarker      = true;
input bool                 KeepSignalHistory    = true;
input bool                 ShowArrows           = true;
input ENUM_ALERTS_MODE     AlertsMode           = ALERTS_ONSCREEN;

input color                ColorZoneActive      = 12632256;
input color                ColorZoneBroken      = 11119017;
input color                ColorReactLine       = 4678655;
input ENUM_LINE_STYLE      ReactLineStyle       = STYLE_SOLID;
input int                  ReactLineWidth       = 2;
input color                ColorHOD             = 255;
input color                ColorLOD             = 16711680;
input color                ColorBalance         = 8421504;
input color                ColorSwingLine       = 4678655;
input int                  SwingLineWidth       = 2;
input ENUM_LINE_STYLE      SwingLineStyle       = STYLE_DASH;
input color                ColorBuyMarker       = 3329330;
input color                ColorSellMarker      = 4678655;

// Recalc mode
input bool                 IntrabarMode         = false;
input int                  IntrabarSeconds      = 5;

//=========================
// Globals
//=========================

int      g_hEMA = INVALID_HANDLE;
int      g_hATR_Filter = INVALID_HANDLE;
int      g_hATR_Zone = INVALID_HANDLE;
int      g_hCPS_Signal = INVALID_HANDLE;  // CPS Signal Probability buffer
int      g_hCPS_Entropy = INVALID_HANDLE; // CPS Entropy buffer

datetime g_lastBarTime = 0;
datetime g_lastTradeBarTime = 0;
datetime g_lastSigA_time = 0;
datetime g_lastSigB_time = 0;
datetime g_lastSigC_time = 0;
datetime g_lastZoneInvalidationTime = 0;
uint     g_lastIntrabarExecMs = 0;
int      g_zoneSeq = 0;
bool     g_intrabarTimerSet = false;

bool     g_isHedging = true;

// Effective params
bool     g_EnableSignalA = true;
bool     g_EnableSignalB = true;
bool     g_EnableSignalC = true;
int      g_ATR_Min_Eff = 0;
int      g_MaxSpread_Eff = 22;
double   g_WickRatio_Eff = 1.8;
double   g_RangeMinATR_Mult_Eff = 0.0;
string   g_ProfileLogLine = "";

// CPS state
double   g_cpsSignal = 0.0;       // Текущая вероятность вверх (0.0-1.0)
double   g_cpsEntropy = 0.0;      // Текущая энтропия (0.0-1.0)
bool     g_cpsTradeAllowed = false; // Разрешена ли торговля по CPS
int      g_cpsDirection = 0;      // 0=нет сигнала, 1=buy, -1=sell

//=========================
// Structures
//=========================
struct SConsolidationZone
{
   bool     active;
   datetime start;
   datetime last_update;
   double   high;
   double   low;
   int      id;
   int      trades_done;
};

struct SBrokenZone
{
   bool     active;
   datetime start;
   datetime end;
   double   high;
   double   low;
   int      id;
   int      direction;
   bool     retest_touched;
   datetime retest_touch_time;
   int      trades_done;
   int      bars_after_break;
};

struct SPCState
{
   ulong    ticket;
   double   initial_volume;
   int      flags;
};

SConsolidationZone g_zone;
SBrokenZone        g_broken;
SPCState           g_pc_states[];

//=========================
// Utilities
//=========================
string Prefix()
{
   return (CommentPrefix + "_");
}

string TimeToObjectId(const datetime t)
{
   return StringFormat("%I64d", (long)t);
}

double PointValue()
{
   return SymbolInfoDouble(_Symbol, SYMBOL_POINT);
}

int DigitsValue()
{
   return (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
}

double NormalizePrice(const double price)
{
   return NormalizeDouble(price, DigitsValue());
}

int VolumeDigits()
{
   double step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   int digits = 0;
   double tmp = step;
   while(digits < 8)
   {
      double r = MathRound(tmp);
      if(MathAbs(tmp - r) < 0.0000001)
         break;
      tmp *= 10.0;
      digits++;
   }
   return digits;
}

double NormalizeVolume(const double vol)
{
   int vd = VolumeDigits();
   return NormalizeDouble(vol, vd);
}

color ToARGB(const color c, const uchar alpha)
{
   uint r = (uint)c & 0xFF;
   uint g = ((uint)c >> 8) & 0xFF;
   uint b = ((uint)c >> 16) & 0xFF;
   return (color)(((uint)alpha << 24) | (b << 16) | (g << 8) | r);
}

int CurrentSpreadPoints()
{
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   if(ask <= 0 || bid <= 0)
      return 0;
   return (int)MathRound((ask - bid) / PointValue());
}

void Log(const string msg)
{
   Print(CommentPrefix, ": ", msg);
}

void Notify(const string msg)
{
   Log(msg);
   if(AlertsMode == ALERTS_ONSCREEN)
      Alert(msg);
   else if(AlertsMode == ALERTS_PUSH)
      SendNotification(msg);
}

//=========================
// CPS Filter Functions
//=========================

// Инициализация индикатора CPS
bool InitCPSIndicator()
{
   if(CPS_FilterMode == CPS_OFF)
   {
      Log("CPS filter is OFF - trading without probability filter");
      return true;
   }
   
   // Пытаемся найти индикатор CPS на графике
   // CPS должен быть прикреплен как отдельный индикатор в подокне
   string cps_name = CPS_IindicatorName;
   
   // Получаем буферы CPS через iCustom
   g_hCPS_Signal = iCustom(_Symbol, Timeframe, cps_name, 0, 0); // LookbackBars = 0 (использовать настройки индикатора)
   if(g_hCPS_Signal == INVALID_HANDLE)
   {
      Log("ERROR: Cannot attach to CPS indicator. Check if '" + cps_name + "' is attached to the chart.");
      return false;
   }
   
   g_hCPS_Entropy = iCustom(_Symbol, Timeframe, cps_name, 0, 1);
   if(g_hCPS_Entropy == INVALID_HANDLE)
   {
      Log("ERROR: Cannot get Entropy buffer from CPS.");
      IndicatorRelease(g_hCPS_Signal);
      return false;
   }
   
   Log("CPS indicator attached successfully");
   return true;
}

// Чтение значений CPS
bool ReadCPSValues()
{
   if(CPS_FilterMode == CPS_OFF)
   {
      g_cpsSignal = 0.5;
      g_cpsEntropy = 0.5;
      g_cpsTradeAllowed = true;
      g_cpsDirection = 0;
      return true;
   }
   
   if(g_hCPS_Signal == INVALID_HANDLE || g_hCPS_Entropy == INVALID_HANDLE)
      return false;
   
   double signal_buf[];
   double entropy_buf[];
   ArraySetAsSeries(signal_buf, true);
   ArraySetAsSeries(entropy_buf, true);
   
   int copied_signal = CopyBuffer(g_hCPS_Signal, 0, 0, 1, signal_buf);
   int copied_entropy = CopyBuffer(g_hCPS_Entropy, 0, 0, 1, entropy_buf);
   
   if(copied_signal != 1 || copied_entropy != 1)
      return false;
   
   g_cpsSignal = signal_buf[0];
   g_cpsEntropy = entropy_buf[0];
   
   // Ограничиваем значения диапазоном [0.0, 1.0]
   g_cpsSignal = MathMax(0.0, MathMin(1.0, g_cpsSignal));
   g_cpsEntropy = MathMax(0.0, MathMin(1.0, g_cpsEntropy));
   
   // Определяем режим фильтра
   double min_prob = CPS_MinProbability;
   double max_entropy = CPS_MaxEntropy;
   
   if(CPS_FilterMode == CPS_STRICT)
   {
      min_prob = 0.70;
      max_entropy = 0.85;
   }
   else if(CPS_FilterMode == CPS_MODERATE)
   {
      min_prob = 0.65;
      max_entropy = 0.90;
   }
   // CPS_CUSTOM использует значения из входов
   
   // Проверяем условия торговли
   g_cpsTradeAllowed = (g_cpsEntropy < max_entropy);
   
   // Определяем направление
   g_cpsDirection = 0;
   if(g_cpsSignal >= min_prob)
      g_cpsDirection = 1;  // Buy
   else if(g_cpsSignal <= (1.0 - min_prob))
      g_cpsDirection = -1; // Sell
   
   return true;
}

// Проверка: разрешён ли вход в данном направлении по CPS
bool CPS_AllowEntry(const int direction)
{
   if(CPS_FilterMode == CPS_OFF)
      return true;
   
   if(!g_cpsTradeAllowed)
      return false;
   
   // Направление должно совпадать
   if(direction > 0 && g_cpsDirection == 1)
      return true;
   if(direction < 0 && g_cpsDirection == -1)
      return true;
   
   return false;
}

// Вывод отладочной информации о CPS
void DrawCPSDebugInfo()
{
   if(!CPS_ShowDebugInfo || CPS_FilterMode == CPS_OFF)
      return;
   
   string text = StringFormat("CPS: Sig=%.2f Ent=%.2f Dir=%d Allowed=%s",
                              g_cpsSignal, g_cpsEntropy, g_cpsDirection,
                              g_cpsTradeAllowed ? "YES" : "NO");
   
   color clr = (g_cpsTradeAllowed && g_cpsDirection != 0) ? clrLime : clrRed;
   
   ObjectCreate(0, Prefix() + "CPS_Debug", OBJ_LABEL, 0, 0, 0);
   ObjectSetString(0, Prefix() + "CPS_Debug", OBJPROP_TEXT, text);
   ObjectSetInteger(0, Prefix() + "CPS_Debug", OBJPROP_COLOR, clr);
   ObjectSetInteger(0, Prefix() + "CPS_Debug", OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
   ObjectSetInteger(0, Prefix() + "CPS_Debug", OBJPROP_XDISTANCE, 10);
   ObjectSetInteger(0, Prefix() + "CPS_Debug", OBJPROP_YDISTANCE, 30);
   ObjectSetInteger(0, Prefix() + "CPS_Debug", OBJPROP_FONTSIZE, 9);
   ObjectSetString(0, Prefix() + "CPS_Debug", OBJPROP_FONT, "Consolas");
}

//=========================
// Init info
//=========================
void LogEnvironment()
{
   long term_build = TerminalInfoInteger(TERMINAL_BUILD);
   long prog_build = 0;
#ifdef __MQL5BUILD__
   prog_build = (long)__MQL5BUILD__;
#endif

   ENUM_ACCOUNT_MARGIN_MODE mm = (ENUM_ACCOUNT_MARGIN_MODE)AccountInfoInteger(ACCOUNT_MARGIN_MODE);
   g_isHedging = (mm == ACCOUNT_MARGIN_MODE_RETAIL_HEDGING);

   int digits = DigitsValue();
   double point = PointValue();

   Log(StringFormat("Init v%s | TerminalBuild=%d | ProgramBuild=%d | MarginMode=%s | Hedging=%s | Symbol=%s | TF=%s | Digits=%d | Point=%g",
                    EA_VERSION, (int)term_build, (int)prog_build, EnumToString(mm), 
                    (g_isHedging ? "true" : "false"), _Symbol, EnumToString(Timeframe), digits, point));

   if(!g_isHedging)
      Log("WARNING: Account margin mode is not RETAIL_HEDGING. EA designed for hedging accounts.");
   
   Log(StringFormat("CPS Filter: Mode=%s | MinProb=%.2f | MaxEntropy=%.2f | Indicator=%s",
                    EnumToString(CPS_FilterMode), CPS_MinProbability, CPS_MaxEntropy, CPS_IindicatorName));
}

//=========================
// Symbol strategy profile
//=========================
string GetSymbolBaseName()
{
   string s = _Symbol;
   int p = StringFind(s, ".");
   if(p > 0)
      return StringSubstr(s, 0, p);
   return s;
}

ENUM_SYMBOL_PROFILE DetectProfileFromSymbol()
{
   string b = GetSymbolBaseName();
   if(b == "EURUSD")
      return PROFILE_EURUSD;
   if(b == "GBPUSD")
      return PROFILE_GBPUSD;
   if(b == "USDJPY")
      return PROFILE_USDJPY;
   if(b == "USDCHF")
      return PROFILE_USDCHF;
   return PROFILE_CUSTOM;
}

void InitSymbolStrategyEffective()
{
   ENUM_SYMBOL_PROFILE prof = SymbolStrategyProfile;
   if(prof == PROFILE_AUTO)
      prof = DetectProfileFromSymbol();

   g_EnableSignalA = EnableSignalA;
   g_EnableSignalB = EnableSignalB;
   g_EnableSignalC = EnableSignalC;
   g_ATR_Min_Eff = ATR_Min;
   g_MaxSpread_Eff = MaxSpread;
   g_WickRatio_Eff = WickRatio;
   g_RangeMinATR_Mult_Eff = RangeMinATR_Mult;

   switch(prof)
   {
      case PROFILE_EURUSD:
         g_EnableSignalA = true;
         g_EnableSignalB = true;
         g_EnableSignalC = true;
         g_ProfileLogLine = "profile=EURUSD (A+B+C)";
         break;
      case PROFILE_GBPUSD:
         g_EnableSignalA = true;
         g_EnableSignalB = true;
         g_EnableSignalC = true;
         g_ProfileLogLine = "profile=GBPUSD (A+B+C)";
         break;
      case PROFILE_USDJPY:
         g_EnableSignalA = true;
         g_EnableSignalB = false;
         g_EnableSignalC = true;
         g_ProfileLogLine = "profile=USDJPY (A+C, no B)";
         break;
      case PROFILE_USDCHF:
         g_EnableSignalA = true;
         g_EnableSignalB = false;
         g_EnableSignalC = true;
         g_ProfileLogLine = "profile=USDCHF (A+C, no B)";
         break;
      default:
         g_ProfileLogLine = "profile=CUSTOM";
         break;
   }

   if(SymbolStrategyProfile == PROFILE_AUTO && prof != PROFILE_CUSTOM)
      g_ProfileLogLine = "AUTO " + g_ProfileLogLine;
}

//=========================
// Objects helpers
//=========================
void DeleteObjectsByPrefix(const string pfx)
{
   const long chart_id = 0;
   int total = ObjectsTotal(chart_id, 0, -1);
   for(int i = total - 1; i >= 0; i--)
   {
      string name = ObjectName(chart_id, i, 0, -1);
      if(StringFind(name, pfx) == 0)
         ObjectDelete(chart_id, name);
   }
}

bool ObjExists(const string name)
{
   return (ObjectFind(0, name) >= 0);
}

//=========================
// Indicator helpers
//=========================
bool GetBufferValue(const int handle, const int shift, double &value)
{
   if(handle == INVALID_HANDLE)
      return false;
   
   double buf[];
   ArraySetAsSeries(buf, true);
   int copied = CopyBuffer(handle, 0, shift, 1, buf);
   if(copied != 1)
      return false;
   
   value = buf[0];
   return true;
}

//=========================
// Partial close tracking
//=========================
double GetPositionInitialVolumeByHistory(const ulong position_id,
                                        const datetime position_time,
                                        const double fallback_current_volume)
{
   if(position_id == 0)
      return fallback_current_volume;

   datetime to = TimeCurrent();
   datetime from = 0;
   if(position_time > 0)
      from = position_time - 86400 * 7;
   if(from < 0)
      from = 0;

   if(!HistorySelect(from, to))
      return fallback_current_volume;

   int deals = HistoryDealsTotal();
   double best_vol = 0.0;
   datetime best_time = 0;

   for(int i = 0; i < deals; i++)
   {
      ulong dt = HistoryDealGetTicket(i);
      if(dt == 0)
         continue;

      long pid = HistoryDealGetInteger(dt, DEAL_POSITION_ID);
      if((ulong)pid != position_id)
         continue;

      long entry = HistoryDealGetInteger(dt, DEAL_ENTRY);
      if(entry != DEAL_ENTRY_IN && entry != DEAL_ENTRY_INOUT)
         continue;

      double vol = HistoryDealGetDouble(dt, DEAL_VOLUME);
      if(vol <= 0.0)
         continue;

      datetime t = (datetime)HistoryDealGetInteger(dt, DEAL_TIME);
      if(best_time == 0 || t < best_time)
      {
         best_time = t;
         best_vol = vol;
      }
   }

   if(best_vol > 0.0)
      return best_vol;

   return fallback_current_volume;
}

int FindPCIndex(const ulong ticket)
{
   int total = ArraySize(g_pc_states);
   for(int i = 0; i < total; i++)
      if(g_pc_states[i].ticket == ticket)
         return i;
   return -1;
}

int EnsurePCState(const ulong ticket, const double initial_volume, const double current_volume)
{
   int idx = FindPCIndex(ticket);
   if(idx >= 0)
      return idx;

   int n = ArraySize(g_pc_states);
   ArrayResize(g_pc_states, n + 1);
   g_pc_states[n].ticket = ticket;
   g_pc_states[n].initial_volume = initial_volume;
   g_pc_states[n].flags = 0;

   double vmin = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   if(vmin > 0.0 && step > 0.0 && current_volume > 0.0 && initial_volume > 0.0)
   {
      if((current_volume + step * 0.25) < initial_volume)
      {
         double eps = step * 0.5001;
         double remain_after1 = initial_volume;
         if(PC_Vol1 > 0.0)
         {
            double close1 = initial_volume * PC_Vol1;
            close1 = MathMin(close1, initial_volume - vmin);
            close1 = MathFloor(close1 / step) * step;
            close1 = NormalizeVolume(close1);
            remain_after1 = initial_volume - close1;

            if(current_volume <= remain_after1 + eps)
               g_pc_states[n].flags |= 1;
         }

         double base_vol = ((g_pc_states[n].flags & 1) != 0) ? remain_after1 : initial_volume;
         if(PC_Vol2 > 0.0 && base_vol > (vmin + step * 0.25))
         {
            double close2 = initial_volume * PC_Vol2;
            close2 = MathMin(close2, base_vol - vmin);
            close2 = MathFloor(close2 / step) * step;
            close2 = NormalizeVolume(close2);
            double remain_after2 = base_vol - close2;

            if(current_volume <= remain_after2 + eps)
               g_pc_states[n].flags |= 2;
         }
      }
   }

   return n;
}

void RemovePCStateByIndex(const int idx)
{
   int n = ArraySize(g_pc_states);
   if(idx < 0 || idx >= n)
      return;

   for(int i = idx; i < n - 1; i++)
      g_pc_states[i] = g_pc_states[i + 1];

   ArrayResize(g_pc_states, n - 1);
}

//=========================
// Trading
//=========================
ENUM_ORDER_TYPE_FILLING GetFillingMode()
{
   long mode = 0;
   if(SymbolInfoInteger(_Symbol, SYMBOL_FILLING_MODE, mode))
      return (ENUM_ORDER_TYPE_FILLING)mode;
   return ORDER_FILLING_FOK;
}

bool OrderSendWithFillingFallback(MqlTradeRequest &req, MqlTradeResult &res)
{
   ENUM_ORDER_TYPE_FILLING candidates[4] = { req.type_filling, ORDER_FILLING_FOK, ORDER_FILLING_IOC, ORDER_FILLING_RETURN };

   for(int i = 0; i < 4; i++)
   {
      bool dup = false;
      for(int j = 0; j < i; j++)
      {
         if(candidates[j] == candidates[i])
         {
            dup = true;
            break;
         }
      }
      if(dup)
         continue;

      req.type_filling = candidates[i];
      ZeroMemory(res);
      ResetLastError();
      bool ok = OrderSend(req, res);
      if(!ok)
         continue;

      if(res.retcode == TRADE_RETCODE_INVALID_FILL)
         continue;

      return true;
   }

   return false;
}

bool SendDeal(const int direction, const double volume, const double sl, const double tp, const string comment, ulong &deal_out)
{
   if(volume <= 0)
      return false;

   MqlTradeRequest req;
   MqlTradeResult  res;
   ZeroMemory(req);
   ZeroMemory(res);

   req.action      = TRADE_ACTION_DEAL;
   req.symbol      = _Symbol;
   req.magic       = MagicNumber;
   req.volume      = volume;
   req.deviation   = (uint)Slippage;
   req.type_time   = ORDER_TIME_GTC;
   req.type_filling= GetFillingMode();
   req.comment     = comment;

   req.type = (direction > 0) ? ORDER_TYPE_BUY : ORDER_TYPE_SELL;

   req.sl = sl;
   req.tp = tp;

   const int max_attempts = 6;
   for(int attempt = 1; attempt <= max_attempts; attempt++)
   {
      if(!TerminalInfoInteger(TERMINAL_CONNECTED) ||
         !TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) ||
         !MQLInfoInteger(MQL_TRADE_ALLOWED))
      {
         Log(StringFormat("Trade environment not ready (attempt %d/%d), retrying", attempt, max_attempts));
         if(attempt < max_attempts)
            Sleep(400);
         continue;
      }

      req.price = (direction > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
      if(req.price <= 0.0)
      {
         MqlTick t;
         if(SymbolInfoTick(_Symbol, t))
            req.price = (direction > 0) ? t.ask : t.bid;
      }
      req.price = NormalizePrice(req.price);
      if(req.price <= 0.0)
      {
         if(attempt < max_attempts)
            Sleep(200);
         continue;
      }

      bool ok = OrderSendWithFillingFallback(req, res);
      if(ok && (res.retcode == TRADE_RETCODE_DONE || res.retcode == TRADE_RETCODE_DONE_PARTIAL))
      {
         deal_out = res.deal;
         return true;
      }

      bool transient =
         (res.retcode == TRADE_RETCODE_REQUOTE ||
          res.retcode == TRADE_RETCODE_PRICE_CHANGED ||
          res.retcode == TRADE_RETCODE_PRICE_OFF ||
          res.retcode == TRADE_RETCODE_CONNECTION ||
          res.retcode == TRADE_RETCODE_TIMEOUT ||
          res.retcode == TRADE_RETCODE_TOO_MANY_REQUESTS);

      if(attempt < max_attempts && (transient || !ok))
      {
         Sleep(400);
         continue;
      }

      if(!ok)
         Log("OrderSend() failed, error=" + IntegerToString(GetLastError()));
      else
         Log(StringFormat("Deal rejected retcode=%d (%s)", (int)res.retcode, res.comment));
      return false;
   }

   return false;
}

//=========================
// Risk / volume
//=========================
double ClampVolume(const double vol)
{
   double v = vol;
   double vmin = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double vmax = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);
   double step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);

   if(vmin <= 0.0 || vmax <= 0.0 || step <= 0.0)
   {
      Sleep(500);
      vmin = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
      vmax = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);
      step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   }

   if(vmin <= 0.0 || vmax <= 0.0 || step <= 0.0)
      return 0.0;

   if(v <= 0)
      return 0.0;

   v = MathMax(vmin, MathMin(vmax, v));
   v = MathFloor(v / step) * step;
   v = NormalizeVolume(v);

   if(v < vmin)
      v = vmin;

   return v;
}

double CalcLotByRiskPercent(const double risk_percent, const double sl_points)
{
   if(risk_percent <= 0.0 || sl_points <= 0.0)
      return 0.0;

   double balance = AccountInfoDouble(ACCOUNT_BALANCE);
   if(balance <= 0.0)
      return 0.0;

   double risk_money = balance * risk_percent / 100.0;

   double tick_value = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   double tick_size  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);

   if(tick_value <= 0.0 || tick_size <= 0.0)
   {
      Sleep(500);
      tick_value = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
      tick_size  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   }

   if(tick_value <= 0.0 || tick_size <= 0.0)
      return 0.0;

   double lot = risk_money / (sl_points * tick_value / tick_size);
   return ClampVolume(lot);
}

//=========================
// Entry checks
//=========================
bool CheckEntryFilters(const int direction)
{
   // Spread check
   int spread = CurrentSpreadPoints();
   if(spread > g_MaxSpread_Eff)
   {
      if(CPS_ShowDebugInfo)
         Log(StringFormat("Entry blocked: spread=%d > max=%d", spread, g_MaxSpread_Eff));
      return false;
   }

   // CPS Filter check — КЛЮЧЕВОЙ ФИЛЬТР
   if(!CPS_AllowEntry(direction))
   {
      if(CPS_ShowDebugInfo)
      {
         Log(StringFormat("Entry BLOCKED by CPS: Signal=%.2f Entropy=%.2f Dir=%d Allowed=%s",
                          g_cpsSignal, g_cpsEntropy, g_cpsDirection,
                          g_cpsTradeAllowed ? "YES" : "NO"));
      }
      return false;
   }

   if(CPS_ShowDebugInfo)
   {
      Log(StringFormat("Entry ALLOWED by CPS: Signal=%.2f Entropy=%.2f Dir=%d",
                       g_cpsSignal, g_cpsEntropy, g_cpsDirection));
   }

   return true;
}

//=========================
// Init / Deinit
//=========================
int OnInit()
{
   Print("Acteck + CPS Union EA v", EA_VERSION, " initializing...");
   Print("CPS Indicator: ", CPS_IindicatorName, " | Mode: ", EnumToString(CPS_FilterMode));
   
   LogEnvironment();
   InitSymbolStrategyEffective();
   
   if(!InitCPSIndicator())
   {
      Print("WARNING: CPS filter initialization failed. Check if CPS indicator is attached to the chart.");
      if(CPS_FilterMode != CPS_OFF)
         Notify("CPS filter failed - check indicator attachment");
   }
   
   g_zone.active = false;
   g_broken.active = false;
   ArrayResize(g_pc_states, 0);
   
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   Print("Acteck + CPS Union EA v", EA_VERSION, " deinitialized (reason=", reason, ")");
   
   if(g_hEMA != INVALID_HANDLE)
      IndicatorRelease(g_hEMA);
   if(g_hATR_Filter != INVALID_HANDLE)
      IndicatorRelease(g_hATR_Filter);
   if(g_hATR_Zone != INVALID_HANDLE)
      IndicatorRelease(g_hATR_Zone);
   if(g_hCPS_Signal != INVALID_HANDLE)
      IndicatorRelease(g_hCPS_Signal);
   if(g_hCPS_Entropy != INVALID_HANDLE)
      IndicatorRelease(g_hCPS_Entropy);
   
   DeleteObjectsByPrefix(Prefix());
}

//=========================
// Main tick handler
//=========================
void OnTick()
{
   if(!TradeEnabled)
      return;
   
   // Read CPS values
   ReadCPSValues();
   
   // Draw CPS debug info
   DrawCPSDebugInfo();
   
   // Main trading logic (упрощённая версия — можно дополнить полной логикой Acteck)
   // Здесь должна быть полная логика формирования зон и сигналов из Acteck
   // Для краткости показан принцип интеграции CPS фильтра
   
   MqlRates rates[];
   ArraySetAsSeries(rates, true);
   int copied = CopyRates(_Symbol, Timeframe, 0, 100, rates);
   if(copied < 50)
      return;
   
   // Пример: проверка на формирование зоны и вход с подтверждением CPS
   // (полная логика зон из Acteck должна быть здесь)
   
   // ... полная логика Acteck для формирования зон A/B/C ...
   // Если зона сформирована и сигнал есть:
   /*
   if(сигнал_buy_активен)
   {
      if(CheckEntryFilters(1))  // Проверяем CPS на Buy
      {
         // Открываем сделку
         double sl = ...;
         double tp = ...;
         double lot = ...;
         SendDeal(1, lot, sl, tp, "Buy+CPS", deal_out);
      }
   }
   else if(сигнал_sell_активен)
   {
      if(CheckEntryFilters(-1))  // Проверяем CPS на Sell
      {
         // Открываем сделку
         SendDeal(-1, lot, sl, tp, "Sell+CPS", deal_out);
      }
   }
   */
   
   // Управление позициями, BE, TP, PC и т.д.
   // ... (полная логика из Acteck)
}

//=========================
// Частичная реализация для демонстрации
//=========================
// Полная логика Acteck (зоны, сигналы A/B/C, управление позициями) 
// должна быть скопирована из Acteck v1.11.mq5
// Здесь показан только принцип интеграции CPS фильтра
