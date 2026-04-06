unit UFrm_Conexao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, RLReport;

type
  TFrm_Conexao = class(TForm)
    Label1: TLabel;
    EdServidor: TEdit;
    Label2: TLabel;
    EdBanco: TEdit;
    BtnIniciar: TButton;
    BtnSair: TButton;
    Label3: TLabel;
    EdUsuario: TEdit;
    Label4: TLabel;
    EdSenha: TEdit;
    Label5: TLabel;
    procedure BtnIniciarClick(Sender: TObject);
    procedure BtnSairClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    function AcessaBanco: Boolean;
  public
    { Public declarations }
    BancoConectado: Boolean;
  end;

var
  Frm_Conexao: TFrm_Conexao;

function Conectar: Boolean;

implementation

{$R *.dfm}

uses UDados;

function TFrm_Conexao.AcessaBanco: Boolean;
begin
  Result := False;
  Dados.SQLConexao.Connected := False;

  Dados.SQLConexao.Params.Clear;
  Dados.SQLConexao.Params.Values['driverID'] := 'MSSQL';
  Dados.SQLConexao.Params.Values['database'] := EdBanco.Text;
  Dados.SQLConexao.Params.Values['server']   := EdServidor.Text;

  Dados.SQLConexao.Params.Values['user_name'] := EdUsuario.Text;
  Dados.SQLConexao.Params.Values['password']  := EdSenha.Text;

  Dados.SQLConexao.Params.Values['trustservercertificate'] :=  'Yes';
  Dados.SQLConexao.Params.Values['ODBCAdvanced'] := 'TrustServerCertificate=yes';

 { Dados.SQLConexao.ConnectionString := 'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security Info=False;'
                                     + 'Initial Catalog=' + EdBanco.Text + ';'
                                     + 'Data Source=' + EdServidor.Text + ';';}

  try
    Dados.SQLConexao.Connected := True;
  except
    on E : Exception do
    begin
      MessageDlg('Erro ao conectar ao banco de dados: ' + e.Message,mtError,[mbOk],0);
      Abort;
    end;

  end;

  Result := True;
end;

procedure TFrm_Conexao.BtnIniciarClick(Sender: TObject);
begin
  if Trim(EdServidor.Text) = '' then
  begin
    MessageDlg('É necessário preencher o nome do servidor.',mtError,[mbOk],0);
    EdServidor.SetFocus;
    Abort;
  end;

  if Trim(EdBanco.Text) = '' then
  begin
    MessageDlg('É necessário preencher o nome do banco de dados.',mtError,[mbOk],0);
    EdBanco.SetFocus;
    Abort;
  end;

  if AcessaBanco then
  begin
    BancoConectado := True;
    Close;
  end;
end;

procedure TFrm_Conexao.BtnSairClick(Sender: TObject);
begin
  BancoConectado := False;
  Close;
end;

procedure TFrm_Conexao.FormCreate(Sender: TObject);
begin
  BancoConectado := False;
end;

function Conectar: Boolean;
begin
  with TFrm_Conexao.Create(Application) do
  begin
    try
      ShowModal;
      Result := BancoConectado;
    finally
      Free;
    end;
  end;
end;

end.
