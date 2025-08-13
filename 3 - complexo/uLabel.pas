unit uLabel;

interface

uses
  uComponente;

type

  TLabel = class(TComponente)
  protected
    procedure Redimensionar(prLargura, prAltura: Integer; prLarguraPai: Integer = 0; prAlturaPai: Integer = 0); override;
  end;

implementation

procedure TLabel.Redimensionar(prLargura, prAltura: Integer; prLarguraPai: Integer = 0; prAlturaPai: Integer = 0);
begin

end;

end.

