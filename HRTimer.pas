Unit HRTimer;
{Var
HRT : THRTimer
HRT := THRTimer.Create;
HRT.StartTimer;  —брос таймера в ноль
HRT.ReadTimer;   ¬озвращает отсчитанное врем€ в миллисекундах
начина€ со времени старта
HRT.Free;}
interface
Uses Windows;
Type
THRTimer = Class(TObject)
  Constructor Create;
   Function StartTimer : Boolean;
   Function ReadTimer : Double;
 private
   StartTime : Double;
   ClockRate : Double;
 public
   Exists    : Boolean;
End;
implementation
Constructor THRTimer.Create;
{ ѕолучаем точное системное врем€ и сохран€ем его дл€ дальнейшего       }
{ использовани€.                                                        }
Var
   QW : TLargeInteger;
BEGIN
    Inherited Create;
    Exists := QueryPerformanceFrequency(QW);
    ClockRate := LARGE_INTEGER(QW).QuadPart;
END;

Function THRTimer.StartTimer : Boolean;
{ ѕолучаем точное системное врем€ и сохран€ем его дл€ дальнейшего       }
{ использовани€.                                                        }
Var
   QW : TLargeInteger;
BEGIN
   Result := QueryPerformanceCounter(QW);
   StartTime := LARGE_INTEGER(QW).QuadPart;
END;

Function THRTimer.ReadTimer : Double;
Var
   ET : TLargeInteger;
BEGIN
   QueryPerformanceCounter(ET);
   Result := 1000000.0*( LARGE_INTEGER(ET).QuadPart - StartTime)/ClockRate;
END;
end.