unit uFrame;

interface

uses
  uComponente;

type

  TFrame = class(TComponente)
  public
   procedure Redimensionar(prLargura, prAltura: Integer; prLarguraPai: Integer = 0; prAlturaPai: Integer = 0); override;
  end;

implementation

{ TFrame }

procedure TFrame.Redimensionar(prLargura, prAltura: Integer; prLarguraPai: Integer = 0; prAlturaPai: Integer = 0);
var
 i : Integer;
begin
  for i := 0 to Length(Componentes) - 1 do
     begin
       Componentes[i].Redimensionar(prAltura, prLargura, Altura, Largura);
       Componentes[i].X := Round(Componentes[i].X * prLargura / Largura);
       Componentes[i].Y := Round(Componentes[i].Y * prAltura / Altura);
     end;

  prLargura := Largura;
  prAltura := prAltura;
end;

{ TFrame }

end.

