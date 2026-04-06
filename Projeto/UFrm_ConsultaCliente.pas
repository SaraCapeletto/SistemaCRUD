unit UFrm_ConsultaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrm_ConsultaCliente = class(TForm)
    DBGrid1: TDBGrid;
    Clientes2: TADOQuery;
    sClientes: TDataSource;
    Clientes2CODIGO: TIntegerField;
    Clientes2NOME: TStringField;
    Clientes2CPFCNPJ: TStringField;
    Clientes2FONE: TStringField;
    Clientes2ENDERECO: TStringField;
    Clientes2BAIRRO: TStringField;
    Clientes2CEP: TStringField;
    Clientes2CIDADE: TStringField;
    Clientes2ESTADO: TStringField;
    Clientes: TFDQuery;
    ClientesCODIGO: TFDAutoIncField;
    ClientesNOME: TStringField;
    ClientesCPFCNPJ: TStringField;
    ClientesFONE: TStringField;
    ClientesENDERECO: TStringField;
    ClientesBAIRRO: TStringField;
    ClientesCEP: TStringField;
    ClientesCIDADE: TStringField;
    ClientesESTADO: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
    CodigoCliente: Integer;
    procedure BuscaClientes;
  public
    { Public declarations }
  end;

var
  Frm_ConsultaCliente: TFrm_ConsultaCliente;

function RetornoConsultaCliente: Integer;

implementation

{$R *.dfm}

uses UDados;

{ TFrm_ConsultaCliente }

function RetornoConsultaCliente: Integer;
begin
  with TFrm_ConsultaCliente.Create(Application) do
  begin
    try
      ShowModal;
      Result := CodigoCliente;
    finally
      Free;
    end;
  end;
end;

procedure TFrm_ConsultaCliente.BuscaClientes;
var SQL: String;
begin
  try
    SQL := ' SELECT C.CODIGO, C.NOME, C.CPFCNPJ, C.FONE, C.ENDERECO, C.BAIRRO, C.CEP, CI.NOME CIDADE, CI.ESTADO'
         + ' FROM CLIENTES c'
         + ' LEFT JOIN CIDADES CI ON (CI.CODIGO = C.CODCIDADE)';

    Clientes.Close;
    Clientes.SQL.Text := SQL;
    Clientes.Open;
  except
    MessageDlg('Erro ao consultar clientes.',mtError,[mbOk],0);
    Close;
  end;
end;

procedure TFrm_ConsultaCliente.DBGrid1DblClick(Sender: TObject);
begin
  if Clientes.RecordCount > 0 then
    CodigoCliente := ClientesCODIGO.AsInteger
  else
    CodigoCliente := 0;

  Close;
end;

procedure TFrm_ConsultaCliente.FormCreate(Sender: TObject);
begin
  CodigoCliente := 0;
  BuscaClientes;
end;

end.
