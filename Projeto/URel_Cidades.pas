unit URel_Cidades;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Datasnap.DBClient,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, RLReport, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TRel_Cidades = class(TForm)
    Panel1: TPanel;
    rgOrdenacao: TRadioGroup;
    btnGerar: TBitBtn;
    btnSair: TBitBtn;
    sCidades: TDataSource;
    Relatorio: TRLReport;
    RLBand1: TRLBand;
    RLLabel1: TRLLabel;
    RLSystemInfo1: TRLSystemInfo;
    RLBand2: TRLBand;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
    RLLabel6: TRLLabel;
    RLBand3: TRLBand;
    RLDBText1: TRLDBText;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText4: TRLDBText;
    RLDBText5: TRLDBText;
    RLBand4: TRLBand;
    RLDBResult1: TRLDBResult;
    Cidades: TFDQuery;
    CidadesCODIGO: TFDAutoIncField;
    CidadesNOME: TStringField;
    CidadesESTADO: TStringField;
    CidadesCEPINICIAL: TStringField;
    CidadesCEPFINAL: TStringField;
    procedure btnGerarClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
  private
    { Private declarations }
    procedure MontaSQL;
  public
    { Public declarations }
  end;

var
  Rel_Cidades: TRel_Cidades;

implementation

{$R *.dfm}

uses UDados;

procedure TRel_Cidades.btnGerarClick(Sender: TObject);
begin
  MontaSQL;
  Relatorio.PreviewModal;
end;

procedure TRel_Cidades.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TRel_Cidades.MontaSQL;
var SQL: String;
begin
  SQL := ' select codigo, nome, estado, cepinicial, cepfinal'
       + ' from CIDADES';

  Cidades.Close;
  Cidades.SQL.Text := SQL;
  Cidades.Open;

  if Cidades.IsEmpty then
  begin
    MessageDlg('Não existem dados para o relatório.', mtInformation, [mbOk], 0);
    Abort;
  end;

  case rgOrdenacao.ItemIndex of
    0: Cidades.IndexFieldNames := 'codigo';
    1: Cidades.IndexFieldNames := 'nome';
    2: Cidades.IndexFieldNames := 'estado;nome';
  end;
end;

end.
