unit uComponente;

interface

type

  TComponente = class;

  TComponenteArray = array of TComponente;

  TComponente = class
  private
    FX: Integer;
    FY: Integer;
    FAltura: Integer;
    FLargura: Integer;
    FComponentes: TComponenteArray;
  public
    property Componentes : TComponenteArray read FComponentes;
    property X: Integer read FX write FX;
    property Y: Integer read FY write FX;
    property Largura: Integer read FLargura write FLargura;
    property Altura: Integer read FAltura write FAltura;

    procedure Redimensionar(prLargura, prAltura: Integer; prLarguraPai: Integer = 0; prAlturaPai: Integer = 0); virtual; abstract;
    procedure AdicionaComponente(aComponente: TComponente); virtual;
    procedure RemoveComponente(aComponente: TComponente); virtual;
    constructor Create(prX : Integer; prY : Integer; prAltura : Integer; prLargura : Integer);
  end;

implementation

procedure TComponente.AdicionaComponente(aComponente: TComponente);
begin
  if ClassName = 'TFrame' then
     begin
       SetLength(FComponentes, Length(FComponentes) + 1);
       FComponentes[High(FComponentes)] := aComponente;
     end;
end;

constructor TComponente.Create(prX, prY, prAltura, prLargura: Integer);
begin
  FX := prX;
  FY := prY;
  FAltura := prAltura;
  FLargura := prLargura
end;

procedure TComponente.RemoveComponente(aComponente: TComponente);
var
 i : Integer;
begin
  if ClassName = 'TFrame' then
     begin
       for i := 0 to Length(Componentes) - 1 do
          begin
            if Componentes[i] = aComponente then
               begin
                 FComponentes[i]:= FComponentes[High(FComponentes)];
                 SetLength(FComponentes, Length(FComponentes)-1);
                 break;
               end;
          end;
     end;
end;
  
end.

