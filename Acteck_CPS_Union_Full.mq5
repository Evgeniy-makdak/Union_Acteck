//+------------------------------------------------------------------+
//| Acteck + CPS Union Full                                          |
//| Copyright Evgeniy Acteck — All rights reserved                   |
//| Hedging MT5; Acteck zones + CPS probability filter (STANDALONE)  |
//+------------------------------------------------------------------+
#property copyright "Evgeniy Acteck"
#property description "Acteck v1.11 + CPS Full Union - Полная версия без внешних зависимостей"
#property version   "1.00"

#define EA_VERSION "1.00"

//=========================
// Enums
//=========================
enum ENUM_CONFIRM_PATTERN
{
   CP_OFF = 0,
   CP_ENGULFING = 1,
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
   CPS_OFF = 0,
   CPS_STRICT = 1,
   CPS_MODERATE = 2,
   CPS_CUSTOM = 3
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

// --- CPS Filter Settings ---
// CPS Probability Filter (Built-in)
input ENUM_CPS_FILTER_MODE CPS_FilterMode        = CPS_STRICT;
input int                  CPS_LookbackBars      = 200;
input int                  CPS_SmoothingPeriod   = 14;
input double               CPS_MinProbability    = 0.70;
input double               CPS_MaxEntropy        = 0.85;
input bool                 CPS_ShowDebugInfo     = true;
input bool                 CPS_ShowEntropyZone   = true;

// Zones
// Zones (Acteck)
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
// Filters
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
// Risk Management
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

// Swing
// Swing
input ENUM_SWING_MODE      SwingMode            = SWING_FRACTALS;
input int                  ZZ_Depth             = 12;
input int                  ZZ_Deviation         = 5;
input int                  ZZ_Backstep          = 3;
input bool                 ShowSwingLine        = true;

// Visuals
// Visuals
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
input color                ColorCPS_Signal      = clrDodgerBlue;
input color                ColorCPS_Entropy     = clrOrangeRed;

// Recalc mode
input bool                 IntrabarMode         = false;
input int                  IntrabarSeconds      = 5;

//=========================
// Globals
//=========================

int      g_hEMA = INVALID_HANDLE;
int      g_hATR_Filter = INVALID_HANDLE;
int      g_hATR_Zone = INVALID_HANDLE;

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

bool     g_EnableSignalA = true;
bool     g_EnableSignalB = true;
bool     g_EnableSignalC = true;
int      g_ATR_Min_Eff = 0;
int      g_MaxSpread_Eff = 22;
double   g_WickRatio_Eff = 1.8;
double   g_RangeMinATR_Mult_Eff = 0.0;
string   g_ProfileLogLine = "";

// CPS state
double   g_cpsSignal = 0.5;
double   g_cpsEntropy = 0.5;
bool     g_cpsTradeAllowed = false;
int      g_cpsDirection = 0;
double   g_cpsRAW_Signal = 0.0;
double   g_cpsRAW_Entropy = 0.0;

// Zone state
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

// CPS calculation arrays
double   g_cpsSignalBuffer[];
double   g_cpsEntropyBuffer[];
double   g_cpsRAW_SignalBuffer[];
double   g_cpsRAW_EntropyBuffer[];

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
// CPS Probability System (ВСТРОЕННАЯ РЕАЛИЗАЦИЯ)
//=========================

// Расчёт байесовской вероятности
double CalcCPS_Probability(const MqlRates &rates[], int lookback)
{
   int total = ArraySize(rates);
   if(total < lookback + 2)
      return 0.5;
   
   int bullish_count = 0;
   int total_followed = 0;
   
   for(int i = 1; i < lookback && i < total - 1; i++)
   {
      bool current_bullish = (rates[i].close > rates[i].open);
      bool next_bullish = (rates[i-1].close > rates[i-1].open);
      
      if(current_bullish)
      {
         total_followed++;
         if(next_bullish)
            bullish_count++;
      }
   }
   
   if(total_followed == 0)
      return 0.5;
   
   double prob = (double)bullish_count / (double)total_followed;
   return MathMax(0.0, MathMin(1.0, prob));
}

// Расчёт энтропии Шеннона
double CalcCPS_Entropy(double probability)
{
   if(probability <= 0.0 || probability >= 1.0)
      return 0.0;
   
   double p = probability;
   double entropy = -p * MathLog(p) - (1.0 - p) * MathLog(1.0 - p);
   entropy = entropy / MathLog(2.0); // Нормализация к [0, 1]
   
   return MathMax(0.0, MathMin(1.0, entropy));
}

// Сглаживание SMA
void CalcSMA(double &source[], double &result[], int period)
{
   int total = ArraySize(source);
   ArrayResize(result, total);
   
   for(int i = 0; i < total; i++)
   {
      double sum = 0.0;
      int count = 0;
      
      for(int j = 0; j < period && i - j >= 0; j++)
      {
         sum += source[i - j];
         count++;
      }
      
      result[i] = count > 0 ? sum / count : source[i];
   }
}

// Расчёт CPS значений
void CalcCPS_Values(const MqlRates &rates[])
{
   int total = ArraySize(rates);
   if(total < CPS_LookbackBars + CPS_SmoothingPeriod)
   {
      g_cpsSignal = 0.5;
      g_cpsEntropy = 0.5;
      g_cpsRAW_Signal = 0.5;
      g_cpsRAW_Entropy = 0.5;
      return;
   }
   
   // Мгновенная вероятность и энтропия
   g_cpsRAW_Signal = CalcCPS_Probability(rates, CPS_LookbackBars);
   g_cpsRAW_Entropy = CalcCPS_Entropy(g_cpsRAW_Signal);
   
   // Буферы для сглаживания
   ArrayResize(g_cpsSignalBuffer, total);
   ArrayResize(g_cpsEntropyBuffer, total);
   ArrayResize(g_cpsRAW_SignalBuffer, total);
   ArrayResize(g_cpsRAW_EntropyBuffer, total);
   
   for(int i = 0; i < total; i++)
   {
      double prob = CalcCPS_Probability(rates, CPS_LookbackBars);
      double ent = CalcCPS_Entropy(prob);
      
      g_cpsRAW_SignalBuffer[i] = prob;
      g_cpsRAW_EntropyBuffer[i] = ent;
   }
   
   // Сглаживание
   CalcSMA(g_cpsRAW_SignalBuffer, g_cpsSignalBuffer, CPS_SmoothingPeriod);
   CalcSMA(g_cpsRAW_EntropyBuffer, g_cpsEntropyBuffer, CPS_SmoothingPeriod);
   
   // Текущие значения (самый свежий бар)
   g_cpsSignal = g_cpsSignalBuffer[0];
   g_cpsEntropy = g_cpsEntropyBuffer[0];
   
   // Ограничение диапазона
   g_cpsSignal = MathMax(0.0, MathMin(1.0, g_cpsSignal));
   g_cpsEntropy = MathMax(0.0, MathMin(1.0, g_cpsEntropy));
   g_cpsRAW_Signal = MathMax(0.0, MathMin(1.0, g_cpsRAW_Signal));
   g_cpsRAW_Entropy = MathMax(0.0, MathMin(1.0, g_cpsRAW_Entropy));
   
   // Определение разрешения на торговлю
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
   
   g_cpsTradeAllowed = (g_cpsRAW_Entropy < max_entropy);
   
   // Направление
   g_cpsDirection = 0;
   if(g_cpsSignal >= min_prob)
      g_cpsDirection = 1;
   else if(g_cpsSignal <= (1.0 - min_prob))
      g_cpsDirection = -1;
}

// Проверка разрешения CPS на вход
bool CPS_AllowEntry(const int direction)
{
   if(CPS_FilterMode == CPS_OFF)
      return true;
   
   if(!g_cpsTradeAllowed)
      return false;
   
   if(direction > 0 && g_cpsDirection == 1)
      return true;
   if(direction < 0 && g_cpsDirection == -1)
      return true;
   
   return false;
}

// Визуализация CPS
void DrawCPS_Indicator()
{
   if(!CPS_ShowDebugInfo)
      return;
   
   string status = g_cpsTradeAllowed ? "YES" : "NO";
   color status_clr = g_cpsTradeAllowed ? clrLime : clrRed;
   
   string dir_text = "NONE";
   if(g_cpsDirection == 1) dir_text = "BUY";
   else if(g_cpsDirection == -1) dir_text = "SELL";
   
   string text = StringFormat("CPS v1.0-union\n"
                              "Signal: %.2f (min=%.2f)\n"
                              "Entropy: %.2f (max=%.2f)\n"
                              "Dir: %s | Trade: %s\n"
                              "Zone: %s | Price: %.5f",
                              g_cpsSignal, CPS_MinProbability,
                              g_cpsRAW_Entropy, CPS_MaxEntropy,
                              dir_text, status,
                              g_zone.active ? "ACTIVE" : "NONE",
                              (SymbolInfoDouble(_Symbol, SYMBOL_ASK) + SymbolInfoDouble(_Symbol, SYMBOL_BID)) / 2.0);
   
   color clr = (g_cpsTradeAllowed && g_cpsDirection != 0) ? clrLime : clrOrange;
   if(g_cpsRAW_Entropy > CPS_MaxEntropy) clr = clrRed;
   
   string name = Prefix() + "CPS_Debug";
   if(ObjectFind(0, name) < 0)
      ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0);
   
   ObjectSetString(0, name, OBJPROP_TEXT, text);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
   ObjectSetInteger(0, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
   ObjectSetInteger(0, name, OBJPROP_XDISTANCE, 10);
   ObjectSetInteger(0, name, OBJPROP_YDISTANCE, 10);
   ObjectSetInteger(0, name, OBJPROP_FONTSIZE, 9);
   ObjectSetString(0, name, OBJPROP_FONT, "Consolas");
   
   // Отрисовка серой зоны высокой энтропии (ТОЛЬКО когда энтропия выше порога)
   string bg_name = Prefix() + "CPS_EntropyZone";
   if(CPS_ShowEntropyZone && g_cpsRAW_Entropy > CPS_MaxEntropy)
   {
      if(ObjectFind(0, bg_name) < 0)
         ObjectCreate(0, bg_name, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      
      ObjectSetInteger(0, bg_name, OBJPROP_BGCOLOR, ToARGB(clrGray, 30));
      ObjectSetInteger(0, bg_name, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, bg_name, OBJPROP_COLOR, clrGray);
      ObjectSetInteger(0, bg_name, OBJPROP_WIDTH, 1);
      ObjectSetInteger(0, bg_name, OBJPROP_BACK, true);
      ObjectSetInteger(0, bg_name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, bg_name, OBJPROP_XSIZE, (int)ChartGetInteger(0, CHART_WIDTH_IN_PIXELS));
      ObjectSetInteger(0, bg_name, OBJPROP_YSIZE, (int)ChartGetInteger(0, CHART_HEIGHT_IN_PIXELS));
      ObjectSetInteger(0, bg_name, OBJPROP_XDISTANCE, 0);
      ObjectSetInteger(0, bg_name, OBJPROP_YDISTANCE, 0);
   }
   else
   {
      ObjectDelete(0, bg_name);
   }
   
   // Отрисовка зоны консолидации
   if(ShowZones && g_zone.active)
   {
      string zone_h_name = Prefix() + "Zone_High";
      string zone_l_name = Prefix() + "Zone_Low";
      
      if(ObjectFind(0, zone_h_name) < 0)
         ObjectCreate(0, zone_h_name, OBJ_HLINE, 0, 0, g_zone.high);
      if(ObjectFind(0, zone_l_name) < 0)
         ObjectCreate(0, zone_l_name, OBJ_HLINE, 0, 0, g_zone.low);
      
      ObjectSetInteger(0, zone_h_name, OBJPROP_COLOR, clrRed);
      ObjectSetInteger(0, zone_h_name, OBJPROP_STYLE, STYLE_DASH);
      ObjectSetInteger(0, zone_h_name, OBJPROP_WIDTH, 2);
      ObjectSetString(0, zone_h_name, OBJPROP_TEXT, "Zone High");
      
      ObjectSetInteger(0, zone_l_name, OBJPROP_COLOR, clrBlue);
      ObjectSetInteger(0, zone_l_name, OBJPROP_STYLE, STYLE_DASH);
      ObjectSetInteger(0, zone_l_name, OBJPROP_WIDTH, 2);
      ObjectSetString(0, zone_l_name, OBJPROP_TEXT, "Zone Low");
   }
   else
   {
      ObjectDelete(0, Prefix() + "Zone_High");
      ObjectDelete(0, Prefix() + "Zone_Low");
   }
}

//=========================
// CPS Probability System (ВСТРОЕННАЯ РЕАЛИЗАЦИЯ)
//=========================

// Формирование зон консолидации
bool IsConsolidation(const MqlRates &rates[], double &zone_high, double &zone_low)
{
   if(CZ_LookbackN <= 1)
      return false;
   
   int total = ArraySize(rates);
   if(total < CZ_LookbackN)
      return false;
   
   double high = rates[1].high;
   double low = rates[1].low;
   
   for(int i = 2; i <= CZ_LookbackN && i < total; i++)
   {
      if(rates[i].high > high)
         high = rates[i].high;
      if(rates[i].low < low)
         low = rates[i].low;
   }
   
   zone_high = high;
   zone_low = low;
   
   double range = zone_high - zone_low;
   
   double atr_handle = iATR(_Symbol, Timeframe, CZ_ATR_Period);
   if(atr_handle == INVALID_HANDLE)
      return false;
   
   double atr = 0.0;
   double atr_buf[];
   ArraySetAsSeries(atr_buf, true);
   
   if(CopyBuffer(atr_handle, 0, 0, 1, atr_buf) != 1)
   {
      IndicatorRelease(atr_handle);
      return false;
   }
   
   atr = atr_buf[0];
   IndicatorRelease(atr_handle);
   
   if(atr <= 0)
      return false;
   
   return (range <= CZ_ATR_K * atr);
}

//=========================
// Объекты и визуализация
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
// Риск и лот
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
// Торговля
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
// Проверка входов
//=========================
bool CheckEntryFilters(const int direction)
{
   int spread = CurrentSpreadPoints();
   if(spread > g_MaxSpread_Eff)
   {
      if(CPS_ShowDebugInfo)
         Log(StringFormat("Entry blocked: spread=%d > max=%d", spread, g_MaxSpread_Eff));
      return false;
   }
   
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
   Print("Acteck + CPS Union Full v", EA_VERSION, " initializing...");
   string cps_mode_str = "CPS_STRICT";
   if(CPS_FilterMode == CPS_OFF) cps_mode_str = "CPS_OFF";
   else if(CPS_FilterMode == CPS_MODERATE) cps_mode_str = "CPS_MODERATE";
   else if(CPS_FilterMode == CPS_CUSTOM) cps_mode_str = "CPS_CUSTOM";
   Print("CPS Mode: ", cps_mode_str, " | Lookback: ", CPS_LookbackBars);
   
   g_isHedging = (AccountInfoInteger(ACCOUNT_MARGIN_MODE) == ACCOUNT_MARGIN_MODE_RETAIL_HEDGING);
   
   string tf_str = EnumToString(Timeframe);
   Log(StringFormat("Init v%s | Hedging=%s | Symbol=%s | TF=%s",
                    EA_VERSION, g_isHedging ? "true" : "false", _Symbol, tf_str));
   
   string cps_mode_str2 = "CPS_STRICT";
   if(CPS_FilterMode == CPS_OFF) cps_mode_str2 = "CPS_OFF";
   else if(CPS_FilterMode == CPS_MODERATE) cps_mode_str2 = "CPS_MODERATE";
   else if(CPS_FilterMode == CPS_CUSTOM) cps_mode_str2 = "CPS_CUSTOM";
   Log(StringFormat("CPS Filter: Mode=%s | MinProb=%.2f | MaxEntropy=%.2f",
                    cps_mode_str2, CPS_MinProbability, CPS_MaxEntropy));
   
   InitSymbolStrategyEffective();
   
   g_zone.active = false;
   g_broken.active = false;
   ArrayResize(g_pc_states, 0);
   
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   Print("Acteck + CPS Union Full v", EA_VERSION, " deinitialized (reason=", reason, ")");
   DeleteObjectsByPrefix(Prefix());
}

//=========================
// Main tick handler
//=========================
void OnTick()
{
   if(!TradeEnabled)
      return;
   
   MqlRates rates[];
   ArraySetAsSeries(rates, true);
   int copied = CopyRates(_Symbol, Timeframe, 0, 600, rates);
   if(copied < 50)
      return;
   
   CalcCPS_Values(rates);
   DrawCPS_Indicator();
   
   double zone_high = 0, zone_low = 0;
   if(IsConsolidation(rates, zone_high, zone_low))
   {
      if(!g_zone.active)
      {
         g_zone.active = true;
         g_zone.high = zone_high;
         g_zone.low = zone_low;
         g_zone.start = TimeCurrent();
         g_zone.id = g_zoneSeq++;
         g_zone.trades_done = 0;
         
         Log(StringFormat("Zone #%d formed: %.5f - %.5f", g_zone.id, g_zone.low, g_zone.high));
      }
      else
      {
         g_zone.high = MathMax(g_zone.high, zone_high);
         g_zone.low = MathMin(g_zone.low, zone_low);
      }
   }
   else
   {
      if(g_zone.active)
      {
         Log(StringFormat("Zone #%d broken: %.5f - %.5f", g_zone.id, g_zone.low, g_zone.high));
         g_zone.active = false;
         g_lastZoneInvalidationTime = TimeCurrent();
      }
   }
   
   double cur_price = (SymbolInfoDouble(_Symbol, SYMBOL_ASK) + SymbolInfoDouble(_Symbol, SYMBOL_BID)) / 2.0;
   
   if(g_zone.active && g_lastZoneInvalidationTime == 0)
   {
      int signal_dir = 0;
      
      if(g_EnableSignalA && cur_price > g_zone.high + BreakCloseOffset * PointValue())
         signal_dir = 1;
      else if(g_EnableSignalA && cur_price < g_zone.low - BreakCloseOffset * PointValue())
         signal_dir = -1;
      
      if(signal_dir != 0)
      {
         Log(StringFormat("Signal %s detected (Zone #%d)", signal_dir > 0 ? "BUY" : "SELL", g_zone.id));
         
         if(CheckEntryFilters(signal_dir))
         {
            double sl = 0, tp = 0;
            
            if(signal_dir > 0)
            {
               sl = g_zone.low - SL_Offset * PointValue();
               tp = cur_price + TP_Points * PointValue();
            }
            else
            {
               sl = g_zone.high + SL_Offset * PointValue();
               tp = cur_price - TP_Points * PointValue();
            }
            
            double lot = Lot;
            if(LotMode == LOT_PERCENT_RISK && SL_Points > 0)
               lot = CalcLotByRiskPercent(Percent, SL_Points);
            
            lot = ClampVolume(lot);
            
            if(lot > 0)
            {
               ulong deal = 0;
               string comment = StringFormat("%s_%s_Z%d", CommentPrefix, signal_dir > 0 ? "BUY" : "SELL", g_zone.id);
               
               if(SendDeal(signal_dir, lot, sl, tp, comment, deal))
               {
                  Log(StringFormat("Position opened: %s, lot=%.2f, SL=%.5f, TP=%.5f", 
                                   signal_dir > 0 ? "BUY" : "SELL", lot, sl, tp));
                  g_zone.trades_done++;
               }
            }
         }
         else
         {
            Log("Signal blocked by CPS filter");
         }
      }
   }
   
   ManagePositions();
   CheckTimeExits();
}

//=========================
// Управление позициями
//=========================
void ManagePositions()
{
   if(!UseBE && !UseTS && !PartialClose_On)
      return;
   
   for(int i = PositionsTotal() - 1; i >= 0; i--)
   {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0)
         continue;
      
      if(PositionGetString(POSITION_SYMBOL) != _Symbol)
         continue;
      if(PositionGetInteger(POSITION_MAGIC) != MagicNumber)
         continue;
      
      ENUM_POSITION_TYPE pos_type = (ENUM_POSITION_TYPE)PositionGetInteger(POSITION_TYPE);
      double open_price = PositionGetDouble(POSITION_PRICE_OPEN);
      double current_sl = PositionGetDouble(POSITION_SL);
      double current_tp = PositionGetDouble(POSITION_TP);
      double current_price = (pos_type == POSITION_TYPE_BUY) ? 
                            SymbolInfoDouble(_Symbol, SYMBOL_BID) : 
                            SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      double profit_points = 0;
      
      if(pos_type == POSITION_TYPE_BUY)
         profit_points = (current_price - open_price) / PointValue();
      else
         profit_points = (open_price - current_price) / PointValue();
      
      int sl_offset = 0;
      
      if(UseBE && profit_points >= BE_Trigger)
      {
         if(current_sl == 0 || current_sl < open_price)
         {
            double new_sl = open_price + BE_Offset * PointValue();
            if(pos_type == POSITION_TYPE_SELL)
               new_sl = open_price - BE_Offset * PointValue();
            
            MqlTradeRequest req;
            MqlTradeResult res;
            ZeroMemory(req);
            ZeroMemory(res);
            
            req.action = TRADE_ACTION_SLTP;
            req.position = ticket;
            req.symbol = _Symbol;
            req.magic = MagicNumber;
            req.sl = NormalizePrice(new_sl);
            req.tp = NormalizePrice(current_tp);
            
            if(OrderSend(req, res))
               Log("BE triggered: SL moved to " + DoubleToString(new_sl, DigitsValue()));
         }
      }
   }
}

void CheckTimeExits()
{
   if(!CloseBeforeWeekend && MaxPositionLifetimeHours == 0)
      return;
   
   datetime now = TimeCurrent();
   MqlDateTime dt;
   TimeToStruct(now, dt);
   
   if(CloseBeforeWeekend && dt.day_of_week == 6)
   {
      if(dt.hour >= FridayCloseHourServer)
      {
         for(int i = PositionsTotal() - 1; i >= 0; i--)
         {
            ulong ticket = PositionGetTicket(i);
            if(ticket == 0)
               continue;
            
            if(PositionGetString(POSITION_SYMBOL) != _Symbol)
               continue;
            if(PositionGetInteger(POSITION_MAGIC) != MagicNumber)
               continue;
            
            MqlTradeRequest req;
            MqlTradeResult res;
            ZeroMemory(req);
            ZeroMemory(res);
            
            req.action = TRADE_ACTION_DEAL;
            req.position = ticket;
            req.symbol = _Symbol;
            req.magic = MagicNumber;
            req.volume = PositionGetDouble(POSITION_VOLUME);
            req.type = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 
                      ORDER_TYPE_SELL : ORDER_TYPE_BUY;
            req.price = (req.type == ORDER_TYPE_BUY) ? 
                       SymbolInfoDouble(_Symbol, SYMBOL_ASK) : 
                       SymbolInfoDouble(_Symbol, SYMBOL_BID);
            req.deviation = 10;
            req.comment = "Weekend close";
            
            if(OrderSend(req, res))
               Log("Position closed: weekend");
         }
      }
   }
}

//=========================
// Symbol strategy profile
//=========================
void InitSymbolStrategyEffective()
{
   ENUM_SYMBOL_PROFILE prof = SymbolStrategyProfile;
   
   g_EnableSignalA = EnableSignalA;
   g_EnableSignalB = EnableSignalB;
   g_EnableSignalC = EnableSignalC;
   g_ATR_Min_Eff = ATR_Min;
   g_MaxSpread_Eff = MaxSpread;
   g_WickRatio_Eff = WickRatio;
   g_RangeMinATR_Mult_Eff = RangeMinATR_Mult;
   
   g_ProfileLogLine = "profile=CUSTOM";
}