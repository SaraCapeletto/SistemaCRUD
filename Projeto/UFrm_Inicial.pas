unit UFrm_Inicial;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.XPStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls, Vcl.ActnMenus;

type
  TFrm_Inicial = class(TForm)
    ActionMainMenuBar1: TActionMainMenuBar;
    ActionManager1: TActionManager;
    acCliente: TAction;
    acCidade: TAction;
    acRelatorioCidades: TAction;
    acRelatorioClienteCidade: TAction;
    procedure acRelatorioCidadesExecute(Sender: TObject);
    procedure acClienteExecute(Sender: TObject);
    procedure acCidadeExecute(Sender: TObject);
    procedure acRelatorioClienteCidadeExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Frm_Inicial: TFrm_Inicial;

implementation

{$R *.dfm}

uses URel_Cidades, UFrm_Cidade, UFrm_Cliente, URel_ClienteCidade;

procedure TFrm_Inicial.acCidadeExecute(Sender: TObject);
begin
  TFrm_Cidade.Create(Self);
end;

procedure TFrm_Inicial.acClienteExecute(Sender: TObject);
begin
  TFrm_Cliente.Create(Self);
end;

procedure TFrm_Inicial.acRelatorioCidadesExecute(Sender: TObject);
begin
  TRel_Cidades.Create(Self);
end;

procedure TFrm_Inicial.acRelatorioClienteCidadeExecute(Sender: TObject);
begin
  TRel_ClienteCidade.Create(Self);
end;

end.
