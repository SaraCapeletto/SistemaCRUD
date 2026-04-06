unit UFuncoes;

interface

function RetornaNumero(Numero: String): String;

implementation

function RetornaNumero(Numero: String): String;
var X: Integer;
begin
  Result := '';
  for x := 1 to Length(Numero) do
  begin
    if Numero[x] in ['0' .. '9'] then
      Result := Result + Numero[x];
  end;
end;

end.
