program Project2;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  Data.DB,
  Data.Win.ADODB,
  Winapi.ActiveX;

var
  ADOConnection: TADOConnection;
  ADOQuery: TADOQuery;
begin
  try
    CoInitialize(nil);

    try
      ADOConnection := TADOConnection.Create(nil);
      ADOQuery := TADOQuery.Create(nil);

      try
        ADOConnection.ConnectionString :=
          'Provider=SQLOLEDB.1;' +
          'Integrated Security=SSPI;' +
          'Initial Catalog=EmployeesDB;' +
          'Data Source=localhost';

        WriteLn('Подключение к базе данных...');
        ADOConnection.Connected := True;
        WriteLn('Подключено успешно!');
        WriteLn;

        ADOQuery.Connection := ADOConnection;
        ADOQuery.SQL.Text := 'SELECT * FROM Employees';
        ADOQuery.Open;

        WriteLn('=== СПИСОК СОТРУДНИКОВ ===');
        WriteLn;

        while not ADOQuery.Eof do
        begin
          WriteLn('ID: ' + ADOQuery.FieldByName('id_employee').AsString);
          WriteLn('ФИО: ' + ADOQuery.FieldByName('full_name').AsString);
          WriteLn('Должность: ' + ADOQuery.FieldByName('position').AsString);
          WriteLn('Отдел: ' + ADOQuery.FieldByName('department').AsString);
          WriteLn('Телефон: ' + ADOQuery.FieldByName('phone').AsString);
          WriteLn('Email: ' + ADOQuery.FieldByName('email').AsString);
          WriteLn('---------------------------');
          ADOQuery.Next;
        end;

        WriteLn;
        WriteLn('Нажмите Enter для выхода...');
        ReadLn;

      finally
        ADOQuery.Free;
        ADOConnection.Free;
      end;

    finally
      CoUninitialize;
    end;

  except
    on E: Exception do
    begin
      WriteLn('ОШИБКА: ' + E.Message);
      WriteLn;
      WriteLn('Нажмите Enter для выхода...');
      ReadLn;
    end;
  end;
end.
