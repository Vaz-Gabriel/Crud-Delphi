object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'CRUD Delphi'
  ClientHeight = 520
  ClientWidth = 720
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object Label1: TLabel
    Left = 24
    Top = 24
    Width = 33
    Height = 15
    Caption = 'Nome'
  end
  object Label2: TLabel
    Left = 24
    Top = 72
    Width = 29
    Height = 15
    Caption = 'Idade'
  end
  object Label3: TLabel
    Left = 24
    Top = 120
    Width = 29
    Height = 15
    Caption = 'Email'
  end
  object Label4: TLabel
    Left = 24
    Top = 168
    Width = 45
    Height = 15
    Caption = 'Telefone'
  end
  object Label5: TLabel
    Left = 24
    Top = 216
    Width = 24
    Height = 15
    Caption = 'Sexo'
  end
  object edtNome: TEdit
    Left = 24
    Top = 40
    Width = 250
    Height = 23
    TabOrder = 0
  end
  object edtIdade: TEdit
    Left = 24
    Top = 93
    Width = 80
    Height = 23
    NumbersOnly = True
    TabOrder = 1
  end
  object edtEmail: TEdit
    Left = 24
    Top = 136
    Width = 250
    Height = 23
    TabOrder = 2
  end
  object edtTelefone: TEdit
    Left = 24
    Top = 184
    Width = 150
    Height = 23
    TabOrder = 3
  end
  object cbSexo: TComboBox
    Left = 24
    Top = 232
    Width = 150
    Height = 23
    Style = csDropDownList
    TabOrder = 4
    Items.Strings = (
      'Masculino'
      'Feminino'
      'Outro')
  end
  object btnSalvar: TButton
    Left = 24
    Top = 280
    Width = 100
    Height = 30
    Caption = 'Salvar'
    TabOrder = 5
    OnClick = btnSalvarClick
  end
  object btnExcluir: TButton
    Left = 140
    Top = 280
    Width = 100
    Height = 30
    Caption = 'Excluir'
    TabOrder = 6
    OnClick = btnExcluirClick
  end
  object DBGrid1: TDBGrid
    Left = 292
    Top = 24
    Width = 400
    Height = 400
    DataSource = DataSource1
    TabOrder = 7
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'id'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nome'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'email'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'telefone'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'sexo'
        Visible = True
      end>
  end
  object qryExec: TFDQuery
    Connection = FDConnection1
    Left = 120
    Top = 376
  end
  object DataSource1: TDataSource
    DataSet = qryLista
    Left = 160
    Top = 376
  end
  object qryLista: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      
        'SELECT id, CAST(nome AS VARCHAR(255))as nome, CAST(email AS VARC' +
        'HAR(255))as email, CAST(telefone AS VARCHAR(255))as telefone, se' +
        'xo FROM pessoas1')
    Left = 80
    Top = 376
    object qryListaid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryListanome: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'nome'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 32767
    end
    object qryListaemail: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'email'
      Origin = 'email'
      ProviderFlags = []
      ReadOnly = True
      Size = 32767
    end
    object qryListatelefone: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone'
      Origin = 'telefone'
      ProviderFlags = []
      ReadOnly = True
      Size = 32767
    end
    object qryListasexo: TIntegerField
      FieldName = 'sexo'
      Origin = 'sexo'
    end
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      
        'Database=C:\DelphiProjetos\CrudDelphi\CrudDelphiProfissional_Del' +
        'phi12\db\dados.db'
      'DriverID=SQLite')
    LoginPrompt = False
    Left = 40
    Top = 376
  end
end
