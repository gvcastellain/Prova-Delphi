unit uBotao;

interface

uses
  uComponente;

type

  TBotao = class(TComponente)
  protected
    procedure Redimensionar(prLargura, prAltura: Integer; prLarguraPai: Integer = 0; prAlturaPai: Integer = 0); override;
  end;

implementation

{ TBotao }

procedure TBotao.Redimensionar(prLargura, prAltura: Integer; prLarguraPai: Integer = 0; prAlturaPai: Integer = 0);
begin
  Largura := Round(Largura * prLargura / prLarguraPai);
end;

end.

