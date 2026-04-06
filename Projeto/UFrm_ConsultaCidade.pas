unit UFrm_ConsultaCidade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Datasnap.DBClient, Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TRetornoConsultaCidade = record
    Codigo: Integer;
    Nome: String;
    CEPInicial: String;
    CEPFinal: String;
  end;

type
  TFrm_ConsultaCidade = class(TForm)
    DBGrid1: TDBGrid;
    sCidades: TDataSource;
    Cidades2: TADOQuery;
    Cidades2CODIGO: TIntegerField;
    Cidades2NOME: TStringField;
    Cidades2ESTADO: TStringField;
    Cidades2CEPINICIAL: TStringField;
    Cidades2CEPFINAL: TStringField;
    Cidades: TFDQuery;
    CidadesCODIGO: TFDAutoIncField;
    CidadesNOME: TStringField;
    CidadesESTADO: TStringField;
    CidadesCEPINICIAL: TStringField;
    CidadesCEPFINAL: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
    procedure BuscaCidades;
  public
    { Public declarations }
    rConsultaCidade: TRetornoConsultaCidade;
  end;

var
  Frm_ConsultaCidade: TFrm_ConsultaCidade;

function RetornoConsultaCidade: TRetornoConsultaCidade;

implementation

{$R *.dfm}

uses UDados;

{ TFrm_ConsultaCidade }

function RetornoConsultaCidade: TRetornoConsultaCidade;
begin
  with TFrm_ConsultaCidade.Create(Application) do
  begin
    try
      ShowModal;
      Result := rConsultaCidade;
    finally
      Free;
    end;
  end;
end;

procedure TFrm_ConsultaCidade.BuscaCidades;
begin
  try
    Cidades.Close;
    Cidades.SQL.Text := 'select * from CIDADES';
    Cidades.Open;
  except
    MessageDlg('Erro ao consultar cidades.',mtError,[mbOk],0);
    Close;
  end;
end;

procedure TFrm_ConsultaCidade.DBGrid1DblClick(Sender: TObject);
begin
  if Cidades.RecordCount > 0 then
  begin
    rConsultaCidade.Codigo     := CidadesCODIGO.AsInteger;
    rConsultaCidade.Nome       := CidadesNOME.AsString;
    rConsultaCidade.CEPInicial := CidadesCEPINICIAL.AsString;
    rConsultaCidade.CEPFinal   := CidadesCEPFINAL.AsString;
  end
  else
  begin
    Finalize(rConsultaCidade);
  end;

  FreeAndNil(Cidades);
  Close;
end;

procedure TFrm_ConsultaCidade.FormCreate(Sender: TObject);
begin
  rConsultaCidade.Codigo := 0;
  rConsultaCidade.Nome   := '';

  BuscaCidades;
end;

end.
