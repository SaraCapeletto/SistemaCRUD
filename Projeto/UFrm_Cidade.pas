unit UFrm_Cidade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.Mask,
  Vcl.ExtCtrls, Vcl.Buttons, Data.DB, Data.Win.ADODB, Datasnap.DBClient,
  Datasnap.Provider, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrm_Cidade = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    pnCabecalho: TPanel;
    btnNovo: TBitBtn;
    btnEditar: TBitBtn;
    btnGravar: TBitBtn;
    btnExcluir: TBitBtn;
    btnCancelar: TBitBtn;
    btnBuscar: TBitBtn;
    dbCodigo: TDBEdit;
    dbCidade: TDBEdit;
    cbEstado: TDBComboBox;
    dbCEPInicial: TDBEdit;
    dbCEPFinal: TDBEdit;
    sConexao: TDataSource;
    Cidade: TFDQuery;
    Cidadecodigo: TFDAutoIncField;
    Cidadenome: TStringField;
    Cidadeestado: TStringField;
    Cidadecepinicial: TStringField;
    Cidadecepfinal: TStringField;
    procedure btnBuscarClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
  private
    { Private declarations }
    procedure BuscaCidade(Codigo: Integer);
    procedure ValidaCEP(Texto: String; Obj: TObject);
  public
    { Public declarations }
  end;

var
  Frm_Cidade: TFrm_Cidade;

implementation

{$R *.dfm}

uses UFrm_ConsultaCidade, UFuncoes;

procedure TFrm_Cidade.btnNovoClick(Sender: TObject);
begin
  Cidade.Close;
  Cidade.Open;
  Cidade.Append;

  dbCidade.SetFocus;
end;

procedure TFrm_Cidade.btnEditarClick(Sender: TObject);
begin
  if not Cidade.IsEmpty then
    Cidade.Edit;
end;

procedure TFrm_Cidade.btnGravarClick(Sender: TObject);
begin
  if Cidade.State in [dsInsert, dsEdit] then
  begin
    if CidadeNOME.AsString = '' then
    begin
      MessageDlg('É necessário preencher a cidade.',mtError,[mbOk],0);
      dbCidade.SetFocus;
      Abort;
    end;

    {if CidadeESTADO.AsString = '' then
    begin
      MessageDlg('É necessário preencher o estado.',mtError,[mbOk],0);
      cbEstado.SetFocus;
      Abort;
    end;}

    if (CidadeCEPINICIAL.AsString = '') and (CidadeCEPFINAL.AsString <> '') then
    begin
      MessageDlg('É necessário preencher o início da faixa de CEP.',mtError,[mbOk],0);
      dbCEPInicial.SetFocus;
      Abort;
    end;

    if (CidadeCEPFINAL.AsString = '') and (CidadeCEPINICIAL.AsString <> '') then
    begin
      MessageDlg('É necessário preencher o final da faixa de CEP.',mtError,[mbOk],0);
      dbCEPFinal.SetFocus;
      Abort;
    end;

    if (CidadeCEPINICIAL.AsString <> '') then
      ValidaCEP(CidadeCEPINICIAL.AsString, dbCEPInicial);

    if (CidadeCEPFINAL.AsString <> '') then
      ValidaCEP(CidadeCEPFINAL.AsString, dbCEPFinal);

    try
      Cidade.Post;
      if Cidade.ApplyUpdates(0) = 0 then
      begin
        Cidade.CommitUpdates;
        Cidade.Connection.Commit;

        MessageDlg('Registro gravado com sucesso.',mtInformation,[mbOk],0);
      end
      else
      begin
        Cidade.Connection.Rollback;
        MessageDlg('Erro ao gravar o registro.',mtError,[mbOk],0);
        Cidade.Close;
      end;
    except
      Cidade.Connection.Rollback;
      MessageDlg('Erro ao gravar o registro.',mtError,[mbOk],0);
      Cidade.Close;
    end;
  end;
end;

procedure TFrm_Cidade.btnCancelarClick(Sender: TObject);
begin
  Cidade.Cancel;
  Cidade.Close;
end;

procedure TFrm_Cidade.btnBuscarClick(Sender: TObject);
var rCidade: TRetornoConsultaCidade;
begin
  rCidade := RetornoConsultaCidade;

  if rCidade.Codigo > 0 then
    BuscaCidade(rCidade.Codigo)
  else
    Cidade.Close;
end;

procedure TFrm_Cidade.btnExcluirClick(Sender: TObject);
begin
  if not Cidade.IsEmpty then
    if MessageDlg('Deseja realmente excluir o registro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        Cidade.Delete;
        if Cidade.ApplyUpdates(0) = 0 then
        begin
          Cidade.CommitUpdates;
          Cidade.Connection.Commit;
        end
        else
        begin
          Cidade.Connection.Rollback;
        end;

         Cidade.Close;
      except
        Cidade.Connection.Rollback;
         Cidade.Close;
      end;
    end;
end;

procedure TFrm_Cidade.BuscaCidade(Codigo: Integer);
var SQL: String;
begin
  SQL := 'select * from CIDADES where codigo = ' + IntToStr(Codigo);

  Cidade.Close;
  Cidade.SQL.Text := SQL;
  Cidade.Open;
end;

procedure TFrm_Cidade.ValidaCEP(Texto: String; Obj: TObject);
begin
  if Length(RetornaNumero(Texto)) < 7 then
  begin
    MessageDlg('CEP inválido.',mtError,[mbOk],0);
    TDBEdit(Obj).SetFocus;
    Abort;
  end;
end;

end.
