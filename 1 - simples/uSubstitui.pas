unit uSubstitui;

interface

uses
  uISubstitui;

type

  TSubstitui = class(TInterfacedObject, ISubstitui)
  public
    function Substituir(aStr, aVelho, aNovo: String): String;
  end;

implementation

function TSubstitui.Substituir(aStr, aVelho, aNovo: String): String;
var
 j, i : Integer;
 deveSubstituir : Boolean;
begin
  Result := '';

  if aStr = aVelho then
     Exit(aNovo);

  if aVelho = '' then
     Exit(aStr);

  i := 1;
  while i <= Length(aStr) do
     begin
       deveSubstituir := True;

       for j := 1 to Length(aVelho) do
          begin
            if (Length(aStr) < i + j - 1) or (aStr[i + j - 1] <> aVelho[j]) then
               begin
                 deveSubstituir := False;
                 break;
               end;
          end;

       if deveSubstituir then
          begin
            for j := 1 to Length(aNovo) do
               begin
                 Result := Result + aNovo[j];
               end;

            i := i + Length(aVelho);
            Continue;
          end;

       Result := Result + aStr[i];
       Inc(i);
     end;
end;
  
end.

