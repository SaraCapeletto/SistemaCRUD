unit UDados;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.Phys.ODBCBase, Data.Win.ADODB,
  Datasnap.DBClient, Datasnap.Provider, Data.DBXMSSQL, Data.SqlExpr;

type
  TDados = class(TDataModule)
    dsProvider: TDataSetProvider;
    FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink;
    SQLConexao: TFDConnection;
    Query: TFDQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function LerSQL(SQL: String): Olevariant;
  end;

var
  Dados: TDados;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDados }

procedure TDados.DataModuleCreate(Sender: TObject);
begin
  //SQLConexao.Close;
end;

function TDados.LerSQL(SQL: String): Olevariant;
begin
  Query.Close;
  Query.SQL.Add(SQL);
  Query.Open;

  Result := dsProvider.Data;
  Query.Close;
end;

end.
