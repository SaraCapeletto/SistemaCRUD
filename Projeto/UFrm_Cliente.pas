unit UFrm_Cliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB, Vcl.Mask, Vcl.DBCtrls, UFrm_ConsultaCidade,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrm_Cliente = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    pnCabecalho: TPanel;
    btnNovo: TBitBtn;
    btnEditar: TBitBtn;
    btnGravar: TBitBtn;
    btnExcluir: TBitBtn;
    btnCancelar: TBitBtn;
    btnBuscar: TBitBtn;
    sClientes: TDataSource;
    DBEdit1: TDBEdit;
    dbCPFCNPJ: TDBEdit;
    Label4: TLabel;
    dbFone: TDBEdit;
    Label5: TLabel;
    dbEmail: TDBEdit;
    Label6: TLabel;
    dbEndereco: TDBEdit;
    Label7: TLabel;
    dbBairro: TDBEdit;
    Label8: TLabel;
    dbComplemento: TDBEdit;
    dbNome: TDBEdit;
    Label9: TLabel;
    dbCidade: TDBEdit;
    btnBuscarCidade: TBitBtn;
    Label10: TLabel;
    dbCEP: TDBEdit;
    btnRemoverCidade: TBitBtn;
    Cliente: TFDQuery;
    ClienteCODIGO: TFDAutoIncField;
    ClienteNOME: TStringField;
    ClienteCPFCNPJ: TStringField;
    ClienteFONE: TStringField;
    ClienteENDERECO: TStringField;
    ClienteBAIRRO: TStringField;
    ClienteCOMPLEMENTO: TStringField;
    ClienteCEP: TStringField;
    ClienteEMAIL: TStringField;
    ClienteCODCIDADE: TIntegerField;
    ClienteCIDADE: TStringField;
    procedure btnBuscarCidadeClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure dbCEPExit(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
    procedure btnRemoverCidadeClick(Sender: TObject);
  private
    { Private declarations }
    rCidade: TRetornoConsultaCidade;
    procedure ValidaCEP;
    procedure BuscaCliente(Codigo: Integer);
  public
    { Public declarations }
  end;

var
  Frm_Cliente: TFrm_Cliente;

implementation

{$R *.dfm}

uses UFrm_ConsultaCliente, UFuncoes;

procedure TFrm_Cliente.btnNovoClick(Sender: TObject);
begin
  Cliente.Close;
  Cliente.Open;
  Cliente.Append;

  dbNome.SetFocus;
end;

procedure TFrm_Cliente.btnRemoverCidadeClick(Sender: TObject);
begin
  if not Cliente.IsEmpty then
  begin
    if not (Cliente.State in [dsInsert, dsEdit]) then
      Cliente.Edit;

    ClienteCODCIDADE.Clear;
    ClienteCIDADE.Clear;
    ClienteCEP.Clear;

    dbCEP.Enabled := False;
  end;
end;

procedure TFrm_Cliente.btnEditarClick(Sender: TObject);
begin
  if not Cliente.IsEmpty then
    Cliente.Edit;
end;

procedure TFrm_Cliente.btnGravarClick(Sender: TObject);
var QueryAux: TFDQuery;
begin
  if Cliente.State in [dsInsert, dsEdit] then
  begin
    if ClienteNOME.AsString = '' then
    begin
      MessageDlg('É necessário preencher o nome.',mtError,[mbOk],0);
      dbNome.SetFocus;
      Abort;
    end;

    try
      if Cliente.ApplyUpdates(0) = 0 then
      begin
        Cliente.CommitUpdates;
        Cliente.Connection.Commit;

        MessageDlg('Registro gravado com sucesso.',mtInformation,[mbOk],0);
      end
      else
      begin
        Cliente.Connection.Rollback;
        MessageDlg('Erro ao gravar o registro.',mtError,[mbOk],0);
        Cliente.Close;
      end;
    except
      Cliente.Connection.Rollback;
      MessageDlg('Erro ao gravar o registro.',mtError,[mbOk],0);
      Cliente.Close;
    end;
  end;
end;

procedure TFrm_Cliente.btnCancelarClick(Sender: TObject);
begin
  Cliente.Cancel;
  Cliente.Close;
end;

procedure TFrm_Cliente.btnBuscarClick(Sender: TObject);
var Codigo: Integer;
begin
  Codigo := RetornoConsultaCliente;

  if Codigo > 0 then
    BuscaCliente(Codigo)
  else
    Cliente.Close;
end;

procedure TFrm_Cliente.btnExcluirClick(Sender: TObject);
begin
  if not Cliente.IsEmpty then
    if MessageDlg('Deseja realmente excluir o registro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
         Cliente.Delete;
        if Cliente.ApplyUpdates(0) = 0 then
        begin
          Cliente.CommitUpdates;
          Cliente.Connection.Commit;
        end
        else
        begin
          Cliente.Connection.Rollback;
        end;
        Cliente.Close;
      except
        Cliente.Connection.Rollback;
        Cliente.Close;
      end;
    end;
end;

procedure TFrm_Cliente.btnBuscarCidadeClick(Sender: TObject);
begin
  if not Cliente.IsEmpty then
  begin
    if not (Cliente.State in [dsInsert, dsEdit]) then
      Cliente.Edit;

    rCidade := RetornoConsultaCidade;

    if rCidade.Codigo > 0 then
    begin
      ClienteCODCIDADE.AsInteger := rCidade.Codigo;
      ClienteCIDADE.AsString     := rCidade.Nome;

      dbCEP.Enabled := True;
    end
    else
    begin
       ClienteCODCIDADE.Clear;
       ClienteCIDADE.Clear;
       ClienteCEP.Clear;

       dbCEP.Enabled := False;
    end;
  end;
end;

procedure TFrm_Cliente.BuscaCliente(Codigo: Integer);
var SQL: String;
begin
  SQL := ' SELECT C.CODIGO, C.NOME, C.CPFCNPJ, C.FONE, C.ENDERECO, C.BAIRRO, C.COMPLEMENTO,'
       + ' C.CEP, C.EMAIL, C.CODCIDADE, CI.NOME CIDADE'
       + ' FROM CLIENTES c'
       + ' LEFT JOIN CIDADES CI ON (CI.CODIGO = C.CODCIDADE)'
       + ' WHERE C.CODIGO = ' + IntToStr(Codigo);

  Cliente.Close;
  Cliente.SQL.Text := SQL;
  Cliente.Open;

  if ClienteCODCIDADE.AsInteger > 0 then
    dbCEP.Enabled := True;
end;

procedure TFrm_Cliente.dbCEPExit(Sender: TObject);
begin
  if ClienteCEP.AsString <> '' then
    ValidaCEP;
end;

procedure TFrm_Cliente.ValidaCEP;
var CepIn, CepFn, Cep: Integer;
begin
  if (rCidade.CEPInicial <> '') and (rCidade.CEPFinal <> '') then
  begin
    CepIn := StrToInt(RetornaNumero(rCidade.CEPInicial));
    CepFn := StrToInt(RetornaNumero(rCidade.CEPFinal));

    Cep :=  StrToInt(RetornaNumero(ClienteCEP.AsString));

    if (Cep < CepIn) or (Cep > CepFn) then
    begin
      MessageDlg('CEP inválido. O CEP informado deve estar dentro do intervalo da cidade.',mtError,[mbOk],0);
      dbCep.SetFocus;
      Abort;
    end;
  end;
end;

end.
