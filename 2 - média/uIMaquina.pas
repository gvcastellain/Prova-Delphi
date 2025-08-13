unit uIMaquina;

interface

uses
  Classes, System.Generics.Collections;

type

  IMaquina = interface
    function MontarTroco(aTroco: Double): TList<String>;
  end;

implementation

end.

