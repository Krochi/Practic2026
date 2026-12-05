unit WebModuleUnit1;

interface

uses
  System.SysUtils, System.Classes, Web.HTTPApp,
  FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TWebModule1 = class(TWebModule)
    procedure WebModule1DefaultHandlerAction(Sender: TObject;
      Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
  end;

var
  WebModuleClass: TComponentClass = TWebModule1;

implementation

{%CLASSGROUP 'System.Classes.TPersistent'}

{$R *.dfm}

procedure TWebModule1.WebModule1DefaultHandlerAction(Sender: TObject;
  Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
var
  Conn: TFDConnection;
  Query: TFDQuery;
  HTML: TStringBuilder;
begin
  HTML := TStringBuilder.Create;
  try
    HTML.Append('<html><head><meta charset="utf-8"><title>Библиотека</title></head><body>');
    HTML.Append('<h1>Библиотека</h1>');
    HTML.Append('<p>WEB-приложение Delphi + IIS + SQL Server</p>');

    Conn := TFDConnection.Create(nil);
    Query := TFDQuery.Create(nil);
    try
      try
        Conn.Params.Add('DriverID=MSSQL');
        Conn.Params.Add('Server=localhost');
        Conn.Params.Add('Database=LibraryDB');
        Conn.Params.Add('User_Name=sa');
        Conn.Params.Add('Password=14082018');
        Conn.Params.Add('ODBCAdvanced=TrustServerCertificate=yes');
        Conn.LoginPrompt := False;

        Query.Connection := Conn;
        Query.SQL.Text := 'SELECT Id, Title, Author, YearPublish FROM Books';
        Query.Open;

        HTML.Append('<h2>Список книг</h2>');
        HTML.Append('<table border="1" cellpadding="5">');
        HTML.Append('<tr><th>ID</th><th>Название</th><th>Автор</th><th>Год</th></tr>');

        while not Query.Eof do
        begin
          HTML.Append('<tr>');
          HTML.Append('<td>' + Query.FieldByName('Id').AsString + '</td>');
          HTML.Append('<td>' + Query.FieldByName('Title').AsString + '</td>');
          HTML.Append('<td>' + Query.FieldByName('Author').AsString + '</td>');
          HTML.Append('<td>' + Query.FieldByName('YearPublish').AsString + '</td>');
          HTML.Append('</tr>');
          Query.Next;
        end;
        HTML.Append('</table>');

      except
        on E: Exception do
          HTML.Append('<p style="color:red;">Ошибка БД: ' + E.Message + '</p>');
      end;
    finally
      Query.Free;
      Conn.Free;
    end;

    HTML.Append('</body></html>');
    Response.ContentType := 'text/html; charset=utf-8';
    Response.Content := HTML.ToString;
    Handled := True;
  finally
    HTML.Free;
  end;
end;

end.
