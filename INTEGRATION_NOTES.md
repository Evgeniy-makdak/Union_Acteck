# Интеграция Acteck + CPS — Технические детали

## Текущий статус

Файл `Acteck_CPS_Union.mq5` содержит **каркас** объединения с:
- ✅ Полными настройками CPS фильтра
- ✅ Функциями инициализации CPS
- ✅ Чтением буферов CPS (Signal/Entropy)
- ✅ Проверкой разрешений на вход через CPS
- ✅ Отладочной визуализацией
- ⚠️ Упрощённой логикой торговли (нужно добавить полную логику Acteck)

## Что нужно добавить

### 1. Полная логика формирования зон Acteck

Скопируйте из `Acteck v 1.11.mq5` следующие функции:

```mql5
// Формирование зон консолидации
bool IsConsolidation(const MqlRates &rates[], double &zone_high, double &zone_low)
{
   // ... код из Acteck v 1.11.mq5 (строки ~1429-1447)
}

// Отслеживание зон
void TrackZones(const MqlRates &rates[])
{
   // ... код из Acteck v 1.11.mq5 (строки ~2355-2390)
}

// Сигналы A/B/C
bool CheckSignalA(...) { ... }
bool CheckSignalB(...) { ... }
bool CheckSignalC(...) { ... }
```

### 2. Логика открытия сделок

Замените секцию в `OnTick()` на полную логику Acteck:

```mql5
void OnTick()
{
   if(!TradeEnabled)
      return;
   
   // 1. Read CPS values
   ReadCPSValues();
   
   // 2. Draw CPS debug info
   DrawCPSDebugInfo();
   
   // 3. Get rates
   MqlRates rates[];
   ArraySetAsSeries(rates, true);
   int copied = CopyRates(_Symbol, Timeframe, 0, 600, rates);
   if(copied < 50)
      return;
   
   // 4. Track zones (из Acteck)
   TrackZones(rates);
   
   // 5. Check signals A/B/C (из Acteck)
   int signal_dir = 0;
   if(g_EnableSignalA && CheckSignalA(rates, signal_dir)) { }
   if(g_EnableSignalB && CheckSignalB(rates, signal_dir)) { }
   if(g_EnableSignalC && CheckSignalC(rates, signal_dir)) { }
   
   // 6. Если сигнал есть — проверяем CPS
   if(signal_dir != 0)
   {
      if(CheckEntryFilters(signal_dir))  // CPS проверка
      {
         // 7. Открываем сделку (из Acteck)
         double sl = CalcSL(...);
         double tp = CalcTP(...);
         double lot = CalcLotByRiskPercent(Percent, ...);
         SendDeal(signal_dir, lot, sl, tp, "Acteck+CPS", deal_out);
      }
      else
      {
         Log(StringFormat("Signal %s BLOCKED by CPS (Sig=%.2f Ent=%.2f)",
                          signal_dir > 0 ? "BUY" : "SELL",
                          g_cpsSignal, g_cpsEntropy));
      }
   }
   
   // 8. Управление позициями (из Acteck)
   ManagePositions();
   CheckTimeExits();
   // ...
}
```

### 3. Управление позициями

Скопируйте из `Acteck v 1.11.mq5`:

```mql5
void ManagePositions()
{
   // ... полный код из Acteck (BE, TS, PartialClose, SL/TP)
}

void CheckTimeExits()
{
   // ... код для CloseBeforeWeekend, MaxPositionLifetimeHours
}
```

## Принцип интеграции

**Ключевое место для CPS фильтра:**

```mql5
// В функции CheckEntryFilters() уже реализована проверка CPS:

bool CheckEntryFilters(const int direction)
{
   // Spread check
   int spread = CurrentSpreadPoints();
   if(spread > g_MaxSpread_Eff)
      return false;
   
   // CPS Filter check — ГЛАВНЫЙ ФИЛЬТР
   if(!CPS_AllowEntry(direction))
   {
      Log(StringFormat("Entry BLOCKED by CPS: Signal=%.2f Entropy=%.2f",
                       g_cpsSignal, g_cpsEntropy));
      return false;
   }
   
   return true;
}
```

**Вызывается перед открытием сделки:**

```mql5
if(сигнал_ BUY_активен)
{
   if(CheckEntryFilters(1))  // Проверяем CPS
   {
      SendDeal(1, lot, sl, tp, "Buy", deal_out);
   }
}
```

## Тестирование

1. **Сначала запустите CPS отдельно** — убедитесь, что индикатор работает и показывает Signal/Entropy
2. **Затем запустите Union EA** — проверьте, что отладочная информация CPS отображается
3. **Наблюдайте за логами** — должны быть сообщения:
   - `Entry ALLOWED by CPS: Signal=0.XX Entropy=0.XX`
   - `Entry BLOCKED by CPS: Signal=0.XX Entropy=0.XX`

## Альтернатива: быстрое прототипирование

Если полная интеграция занимает много времени, можно:

1. Оставить текущий каркас
2. Добавить только критическую логику (зоны + сигналы A)
3. Протестировать принцип работы CPS фильтра
4. Затем добавить остальные сигналы (B/C) и управление позициями

## Контакты

По вопросам интеграции: обратитесь к автору (Evgeniy Acteck)

---

*Документ создан 2024-05-28*
