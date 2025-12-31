unit UnitPrincipal;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, Vcl.Forms, Vcl.StdCtrls,
  Vcl.Controls, Vcl.Grids, Vcl.DBGrids, Data.DB, Vcl.Dialogs,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet,
  FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef,
  FireDAC.UI.Intf,
  FireDAC.VCLUI.Wait,
  FireDAC.Stan.Def,
  FireDAC.Stan.Async,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    edtNome: TEdit;
    edtIdade: TEdit;
    edtEmail: TEdit;
    edtTelefone: TEdit;
    cbSexo: TComboBox;
    btnSalvar: TButton;
    btnExcluir: TButton;
    DBGrid1: TDBGrid;
    qryExec: TFDQuery;
    DataSource1: TDataSource;
    qryLista: TFDQuery;
    FDConnection1: TFDConnection;
    qryListaid: TIntegerField;
    qryListanome: TWideStringField;
    qryListaemail: TWideStringField;
    qryListatelefone: TWideStringField;
    qryListasexo: TIntegerField;
    procedure FormCreate(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    procedure ListarDados;
    function ValidarCampos: Boolean;
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
begin
  FDConnection1.Params.DriverID := 'SQLite';
  FDConnection1.Params.Database :=
    IncludeTrailingPathDelimiter(
      ExtractFilePath(ParamStr(0))
    ) + 'db\dados.db';

  FDConnection1.Connected := True;

  qryLista.Open;
end;

procedure TForm1.ListarDados;
begin
  qryLista.Close;
  qryLista.Open;
end;

function TForm1.ValidarCampos: Boolean;
begin
  Result := False;

  if Trim(edtNome.Text) = '' then
  begin
    ShowMessage('Informe o nome.');
    edtNome.SetFocus;
    Exit;
  end;

  if Trim(edtIdade.Text) = '' then
  begin
    ShowMessage('Informe a idade.');
    edtIdade.SetFocus;
    Exit;
  end;

  if cbSexo.ItemIndex = -1 then
  begin
    ShowMessage('Selecione o sexo.');
    cbSexo.SetFocus;
    Exit;
  end;

  Result := True;
end;

procedure TForm1.btnSalvarClick(Sender: TObject);
begin
  if not ValidarCampos then
    Exit;

  qryExec.SQL.Clear;
  qryExec.SQL.Add(
    'INSERT INTO pessoas1 (nome, idade, email, telefone, sexo) ' +
    'VALUES (:n, :i, :e, :t, :s)'
  );

  qryExec.ParamByName('n').AsString := edtNome.Text;
  qryExec.ParamByName('i').AsInteger := StrToIntDef(edtIdade.Text, 0);
  qryExec.ParamByName('e').AsString := edtEmail.Text;
  qryExec.ParamByName('t').AsString := edtTelefone.Text;
  qryExec.ParamByName('s').AsString := cbSexo.Text;

  qryExec.ExecSQL;
  ListarDados;

  edtNome.Clear;
  edtIdade.Clear;
  edtEmail.Clear;
  edtTelefone.Clear;
  cbSexo.ItemIndex := -1;
end;

procedure TForm1.btnExcluirClick(Sender: TObject);
begin
  if qryLista.IsEmpty then Exit;

  if MessageDlg('Deseja excluir o registro selecionado?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    qryExec.SQL.Text := 'DELETE FROM pessoas1 WHERE id = :id';
    qryExec.ParamByName('id').AsInteger := qryLista.FieldByName('id').AsInteger;
    qryExec.ExecSQL;
    ListarDados;
  end;
end;

end.
