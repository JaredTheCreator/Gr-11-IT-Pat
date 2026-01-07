object frmPersonal: TfrmPersonal
  Left = 0
  Top = 0
  Caption = 'Personal'
  ClientHeight = 285
  ClientWidth = 511
  Color = clCream
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object DBPersonal: TDBGrid
    Left = 24
    Top = 16
    Width = 449
    Height = 185
    DataSource = Pdata
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PersonalID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Type'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Difficulty'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Plan'
        Width = 150
        Visible = True
      end>
  end
  object btnBack: TButton
    Left = 0
    Top = 256
    Width = 75
    Height = 25
    Caption = 'Back'
    TabOrder = 1
    OnClick = btnBackClick
  end
  object btnClose: TButton
    Left = 436
    Top = 256
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 2
    OnClick = btnCloseClick
  end
  object PConnect: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=C:\Users\jared\OneD' +
      'rive\Documents\Delpi\gr11\PAT\Pat v11\Jared Veldtsman\FIT4LIVING' +
      '\Win32\Debug\Databases\dbLibrary.mdb;Mode=Read;Persist Security ' +
      'Info=False'
    LoginPrompt = False
    Mode = cmRead
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 136
    Top = 224
  end
  object Ptable: TADOTable
    Active = True
    Connection = PConnect
    CursorType = ctStatic
    TableName = 'tblPersonal'
    Left = 232
    Top = 224
  end
  object Pdata: TDataSource
    DataSet = Ptable
    Left = 328
    Top = 232
  end
end
