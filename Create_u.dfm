object frmWOCreate: TfrmWOCreate
  Left = 0
  Top = 0
  Caption = 'Create Workout'
  ClientHeight = 475
  ClientWidth = 758
  Color = clActiveCaption
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object lblPersonal: TLabel
    Left = 425
    Top = 251
    Width = 218
    Height = 18
    Caption = 'Personal Workout Storage'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Stencil'
    Font.Style = []
    ParentFont = False
  end
  object lblWOnew: TLabel
    Left = 495
    Top = 47
    Width = 181
    Height = 18
    Caption = 'Workout Information:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -15
    Font.Name = 'Stencil'
    Font.Style = []
    ParentFont = False
  end
  object btn: TButton
    Left = 48
    Top = 375
    Width = 75
    Height = 25
    Caption = 'Create'
    TabOrder = 0
    OnClick = btnClick
  end
  object DBGrid1: TDBGrid
    Left = 295
    Top = 272
    Width = 442
    Height = 170
    DataSource = frmWorkout.DataSource1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PersonalID'
        Width = 100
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
        Width = 100
        Visible = True
      end>
  end
  object rgType: TRadioGroup
    Left = -2
    Top = 166
    Width = 209
    Height = 203
    Caption = 'Select A Target Area:'
    Items.Strings = (
      'Biceps'
      'Triceps'
      'Forearms'
      'Back'
      'Shoulder'
      'Abs'
      'Qauds'
      'Calfs')
    TabOrder = 2
  end
  object btnBack: TButton
    Left = 8
    Top = 448
    Width = 75
    Height = 25
    Caption = 'Back'
    TabOrder = 3
    OnClick = btnBackClick
  end
  object btnClose: TButton
    Left = 601
    Top = 448
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 4
    OnClick = btnCloseClick
  end
  object pnlCreate: TPanel
    Left = 168
    Top = 8
    Width = 345
    Height = 41
    Caption = 'Create Workout'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Stencil'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
  end
  object rgDiff: TRadioGroup
    Left = -8
    Top = 55
    Width = 185
    Height = 105
    Caption = 'Choose A Difficulty'
    Items.Strings = (
      'Beginner'
      'Intermediate'
      'Expert')
    TabOrder = 6
  end
  object memCreate: TMemo
    Left = 413
    Top = 71
    Width = 308
    Height = 167
    ReadOnly = True
    TabOrder = 7
  end
  object rgDay: TRadioGroup
    Left = 189
    Top = 55
    Width = 188
    Height = 105
    Caption = 'The Amount Of Day To Workout'
    Items.Strings = (
      '2 days a week'
      '3 days a week'
      '5 days a week'
      '7 days a week')
    TabOrder = 8
  end
end
