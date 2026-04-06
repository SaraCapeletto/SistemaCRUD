program Projeto;

uses
  Vcl.Forms,
  UDados in 'UDados.pas' {Dados: TDataModule},
  UFrm_Conexao in 'UFrm_Conexao.pas' {Frm_Conexao},
  URel_Cidades in 'URel_Cidades.pas' {Rel_Cidades},
  UFrm_Inicial in 'UFrm_Inicial.pas' {Frm_Inicial},
  UFrm_Cidade in 'UFrm_Cidade.pas' {Frm_Cidade},
  UFrm_Cliente in 'UFrm_Cliente.pas' {Frm_Cliente},
  UFrm_ConsultaCidade in 'UFrm_ConsultaCidade.pas' {Frm_ConsultaCidade},
  URel_ClienteCidade in 'URel_ClienteCidade.pas' {Rel_ClienteCidade},
  UFrm_ConsultaCliente in 'UFrm_ConsultaCliente.pas' {Frm_ConsultaCliente},
  UFuncoes in 'UFuncoes.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDados, Dados);
  if Conectar then
    Application.CreateForm(TFrm_Inicial, Frm_Inicial);

  Application.Run;
end.
