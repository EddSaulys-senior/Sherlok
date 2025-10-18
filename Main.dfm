object Form1: TForm1
  Left = 0
  Top = 0
  Caption = #1064#1077#1088#1083#1086#1082
  ClientHeight = 384
  ClientWidth = 628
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
    AlignWithMargins = True
    Left = 3
    Top = 10
    Width = 622
    Height = 37
    Margins.Top = 10
    Margins.Bottom = 10
    Align = alTop
    Alignment = taCenter
    Caption = #1055#1086#1080#1089#1082' '#1091#1089#1090#1072#1085#1086#1074#1083#1077#1085#1085#1086#1081' '#1087#1088#1086#1075#1088#1072#1084#1084#1099
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ExplicitWidth = 423
  end
  object Memo1: TMemo
    Left = 0
    Top = 57
    Width = 628
    Height = 286
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 624
    ExplicitHeight = 343
  end
  object Panel1: TPanel
    Left = 0
    Top = 343
    Width = 628
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitTop = 400
    ExplicitWidth = 624
    object btnSearch: TButton
      AlignWithMargins = True
      Left = 392
      Top = 5
      Width = 226
      Height = 31
      Margins.Top = 5
      Margins.Right = 10
      Margins.Bottom = 5
      Align = alRight
      Caption = #1053#1072#1081#1090#1080
      TabOrder = 0
      OnClick = btnSearchClick
    end
    object ComboBox1: TComboBox
      Left = 3
      Top = 9
      Width = 198
      Height = 23
      TabOrder = 1
      Items.Strings = (
        #1051#1080#1095#1085#1099#1077' '#1041#1102#1088#1086
        #1058#1088#1072#1085#1089#1087#1086#1088#1090#1085#1099#1077' '#1041#1102#1088#1086
        #1051#1080#1095#1085#1099#1077' '#1050#1055#1055
        #1058#1088#1072#1085#1089#1087#1086#1088#1090#1085#1099#1077' '#1050#1055#1055)
    end
  end
end
