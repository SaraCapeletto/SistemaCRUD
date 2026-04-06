unit URel_ClienteCidade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Datasnap.Provider, Data.DB, Datasnap.DBClient, Data.Win.ADODB,
  RLXLSFilter, RLFilters, RLPDFFilter, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TRel_ClienteCidade = class(TForm)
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
    RLBand4: TRLBand;
    RLDBResult1: TRLDBResult;
    Panel1: TPanel;
    btnGerar: TBitBtn;
    btnSair: TBitBtn;
    GroupBox1: TGroupBox;
    EdEstado: TEdit;
    Label3: TLabel;
    Label2: TLabel;
    EdCidade: TEdit;
    Label1: TLabel;
    EdCliente: TEdit;
    RLGroup1: TRLGroup;
    RLBand5: TRLBand;
    RLLabel7: TRLLabel;
    RLDBText6: TRLDBText;
    sClientes: TDataSource;
    RLGroup2: TRLGroup;
    RLBand6: TRLBand;
    RLLabel8: TRLLabel;
    RLDBText7: TRLDBText;
    RLBand3: TRLBand;
    RLDBText1: TRLDBText;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText4: TRLDBText;
    RLDBText5: TRLDBText;
    sbExcel: TSpeedButton;
    SpeedButton1: TSpeedButton;
    RLPDFFilter1: TRLPDFFilter;
    RLXLSFilter1: TRLXLSFilter;
    SaveDialog1: TSaveDialog;
    Clientes: TFDQuery;
    ClientesNOME: TStringField;
    ClientesCPFCNPJ: TStringField;
    ClientesFONE: TStringField;
    ClientesCEP: TStringField;
    ClientesCODCIDADE: TIntegerField;
    ClientesCIDADE: TStringField;
    ClientesESTADO: TStringField;
    procedure btnGerarClick(Sender: TObject);
    procedure RLDBText6BeforePrint(Sender: TObject; var AText: string;
      var PrintIt: Boolean);
    procedure RLDBText7BeforePrint(Sender: TObject; var AText: string;
      var PrintIt: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure sbExcelClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
    procedure MontaSQL;
  public
    { Public declarations }
  end;

var
  Rel_ClienteCidade: TRel_ClienteCidade;

implementation

{$R *.dfm}

uses UDados, FileCtrl;

procedure TRel_ClienteCidade.btnGerarClick(Sender: TObject);
begin
  MontaSQL;
  Relatorio.PreviewModal;
end;

procedure TRel_ClienteCidade.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TRel_ClienteCidade.MontaSQL;
var SQL, WhereAnd: String;
begin
  SQL := ' select c.nome, c.cpfcnpj, c.fone, c.cep, c.codcidade, ci.nome cidade, ci.estado'
       + ' from CLIENTES c'
       + ' inner join CIDADES ci on (ci.codigo = c.codcidade)';

  WhereAnd := ' where ';

  if EdCliente.Text <> '' then
  begin
    SQL := SQL + WhereAnd + ' c.codigo = ' + EdCliente.Text;
    WhereAnd := ' and ';
  end;

  if EdCidade.Text <> '' then
  begin
    SQL := SQL + WhereAnd + ' ci.codigo = ' + EdCidade.Text;
    WhereAnd := ' and ';
  end;

  if EdEstado.Text <> '' then
  begin
    SQL := SQL + WhereAnd + ' ci.estado = ''' + EdEstado.Text + '''';
    WhereAnd := ' and ';
  end;

  SQL := sQL + ' order by ci.estado, ci.nome, c.codcidade';

  Clientes.Close;
  Clientes.SQL.Text := SQL;
  Clientes.Open;

  if Clientes.IsEmpty then
  begin
    MessageDlg('Não existem dados para o relatório.', mtInformation, [mbOk], 0);
    Abort;
  end;
end;

procedure TRel_ClienteCidade.RLDBText6BeforePrint(Sender: TObject;
  var AText: string; var PrintIt: Boolean);
begin
  if AText = '' then
    AText := 'SEM ESTADO';
end;

procedure TRel_ClienteCidade.RLDBText7BeforePrint(Sender: TObject;
  var AText: string; var PrintIt: Boolean);
begin
  if AText = '' then
    AText := 'SEM CIDADE';
end;

procedure TRel_ClienteCidade.sbExcelClick(Sender: TObject);
var Caminho: String;
begin
  {$RangeChecks OFF}
  SaveDialog1.Filter     := '*.xls';
  SaveDialog1.DefaultExt := '*.xls';
  SaveDialog1.FileName := 'Relatorio de Clientes por cidade.xls';

  if SaveDialog1.Execute then
  begin
    MontaSQL;
    Relatorio.Prepare;
    Relatorio.SaveToFile(SaveDialog1.FileName);
  end;
  {$RangeChecks ON}
end;

procedure TRel_ClienteCidade.SpeedButton1Click(Sender: TObject);
begin
  SaveDialog1.Filter := '*.pdf';
  SaveDialog1.FileName := 'Relatorio de Clientes por cidade.pdf';

  if SaveDialog1.Execute then
  begin
    MontaSQL;
    Relatorio.SaveToFile(SaveDialog1.FileName);
  end;
end;

end.
