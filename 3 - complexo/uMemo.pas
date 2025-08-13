unit uMemo;

interface

uses
  uComponente;

type

  TMemo = class(TComponente)
  protected
    procedure Redimensionar(prLargura, prAltura: Integer; prLarguraPai: Integer = 0; prAlturaPai: Integer = 0); override;
  end;

implementation

procedure TMemo.Redimensionar(prLargura, prAltura: Integer; prLarguraPai: Integer = 0; prAlturaPai: Integer = 0);
begin
  Largura := Round(Largura * prLargura / prLarguraPai);
  Altura := Round(Altura * prAltura / prAlturaPai);
end;

end.

