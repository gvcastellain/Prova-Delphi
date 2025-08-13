unit uMaquina;

interface

uses
  uIMaquina, Classes, System.Generics.Collections;

type

  TMaquina = class(TInterfacedObject, IMaquina)
  public
    function MontarTroco(aTroco: Double): TList<String>;
  end;

implementation

uses uTroco;

function TMaquina.MontarTroco(aTroco: Double): TList<String>;
var
 cedulaAtual : TCedula;
 quantidadeNotas : Integer;
 troco : TTroco;
begin
  Result := TList<String>.Create;

  for cedulaAtual := Low(TCedula) to High(TCedula) do
     begin
       quantidadeNotas := Trunc(aTroco / CValorCedula[cedulaAtual]);

       if quantidadeNotas <> 0 then
          begin
            troco := TTroco.Create(cedulaAtual, quantidadeNotas);
            aTroco := aTroco - (quantidadeNotas * CValorCedula[cedulaAtual]);
            Result.Add(troco.ToString);
          end;
     end;
end;

end.

