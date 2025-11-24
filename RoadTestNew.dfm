object FormRoadTest: TFormRoadTest
  Left = 1115
  Top = 117
  BorderStyle = bsSingle
  Caption = #1058#1077#1083#1077#1084#1077#1090#1088#1080#1103
  ClientHeight = 519
  ClientWidth = 784
  Color = clBtnFace
  Constraints.MaxHeight = 1050
  Constraints.MaxWidth = 1680
  Constraints.MinHeight = 480
  Constraints.MinWidth = 640
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  DesignSize = (
    784
    519)
  PixelsPerInch = 96
  TextHeight = 13
  object Chart1: TChart
    Left = 3
    Top = 1
    Width = 622
    Height = 512
    AllowPanning = pmHorizontal
    BackWall.Brush.Color = clWhite
    BackWall.Color = clWhite
    BottomWall.Brush.Color = clWhite
    MarginBottom = 2
    MarginLeft = 0
    MarginRight = 2
    MarginTop = 2
    Title.Text.Strings = (
      'TChart')
    Title.Visible = False
    BackColor = clWhite
    BottomAxis.Automatic = False
    BottomAxis.AutomaticMaximum = False
    BottomAxis.AutomaticMinimum = False
    BottomAxis.Maximum = 20.000000000000000000
    BottomAxis.MinorGrid.Style = psDash
    LeftAxis.Automatic = False
    LeftAxis.AutomaticMaximum = False
    LeftAxis.AutomaticMinimum = False
    LeftAxis.ExactDateTime = False
    LeftAxis.Increment = 50.000000000000000000
    LeftAxis.LabelsMultiLine = True
    LeftAxis.Maximum = 260.000000000000000000
    LeftAxis.MinorGrid.Color = clSilver
    LeftAxis.MinorGrid.Style = psDashDotDot
    LeftAxis.MinorGrid.SmallDots = True
    LeftAxis.MinorGrid.Visible = True
    LeftAxis.MinorTicks.Style = psDash
    Legend.ColorWidth = 10
    Legend.ShadowSize = 1
    Legend.TopPos = 4
    Legend.Visible = False
    RightAxis.Visible = False
    TopAxis.Visible = False
    View3D = False
    Align = alCustom
    TabOrder = 0
    Anchors = [akLeft, akTop, akRight, akBottom]
    Constraints.MaxHeight = 1030
    Constraints.MaxWidth = 1660
    Constraints.MinHeight = 438
    Constraints.MinWidth = 470
    OnMouseMove = Chart1MouseMove
    object Series1: TFastLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      SeriesColor = clRed
      LinePen.Color = clRed
      XValues.DateTime = False
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
    end
    object Series2: TFastLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      SeriesColor = clGray
      LinePen.Color = clGray
      XValues.DateTime = False
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
    end
    object Series3: TFastLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      SeriesColor = clOlive
      LinePen.Color = clOlive
      XValues.DateTime = False
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
    end
    object Series4: TFastLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      SeriesColor = clBlack
      XValues.DateTime = False
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
    end
    object Series5: TFastLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      SeriesColor = clBlue
      LinePen.Color = clBlue
      XValues.DateTime = False
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
    end
    object Series6: TFastLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      SeriesColor = 16512
      LinePen.Color = 16512
      XValues.DateTime = False
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
    end
    object Series7: TFastLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      SeriesColor = 8421440
      LinePen.Color = 8421440
      XValues.DateTime = False
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
    end
    object Series8: TFastLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      SeriesColor = clFuchsia
      LinePen.Color = clFuchsia
      XValues.DateTime = False
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
    end
    object Series9: TFastLineSeries
      Marks.ArrowLength = 8
      Marks.Visible = False
      SeriesColor = clAqua
      LinePen.Color = clAqua
      XValues.DateTime = False
      XValues.Name = 'X'
      XValues.Multiplier = 1.000000000000000000
      XValues.Order = loAscending
      YValues.DateTime = False
      YValues.Name = 'Y'
      YValues.Multiplier = 1.000000000000000000
      YValues.Order = loNone
    end
  end
  object btnStop: TBitBtn
    Left = 711
    Top = 200
    Width = 67
    Height = 25
    Anchors = [akTop, akRight]
    Caption = #1057#1090#1086#1087
    TabOrder = 1
    OnClick = btnStopClick
  end
  object btnStart: TBitBtn
    Left = 639
    Top = 200
    Width = 67
    Height = 25
    Anchors = [akTop, akRight]
    Caption = #1057#1090#1072#1088#1090
    Enabled = False
    TabOrder = 2
    OnClick = btnStartClick
  end
  object btnSave: TBitBtn
    Left = 639
    Top = 240
    Width = 65
    Height = 25
    Anchors = [akTop, akRight]
    Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
    Enabled = False
    TabOrder = 3
    OnClick = btnSaveClick
  end
  object btnQuit: TBitBtn
    Left = 639
    Top = 280
    Width = 65
    Height = 25
    Anchors = [akTop, akRight]
    Caption = #1042#1099#1093#1086#1076
    TabOrder = 4
    OnClick = btnQuitClick
  end
  object GroupBox1: TGroupBox
    Left = 631
    Top = 1
    Width = 148
    Height = 193
    Align = alCustom
    Anchors = [akTop, akRight]
    Color = clBtnFace
    ParentColor = False
    TabOrder = 5
    object LabelTime: TLabel
      Left = 3
      Top = 171
      Width = 49
      Height = 13
      Caption = 'LabelTime'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 21
      Top = 28
      Width = 27
      Height = 13
      Caption = #1044#1044' 1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 21
      Top = 60
      Width = 27
      Height = 13
      Caption = #1044#1044' 2'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 21
      Top = 76
      Width = 48
      Height = 13
      Caption = #1057#1082#1086#1088#1086#1089#1090#1100
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 4210816
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 21
      Top = 140
      Width = 95
      Height = 13
      Caption = #1047#1072#1076#1072#1085#1085#1099#1081' '#1091#1088#1086#1074#1077#1085#1100
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label2: TLabel
      Left = 20
      Top = 13
      Width = 46
      Height = 13
      Caption = #1044#1072#1090#1095#1080#1082' 1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 20
      Top = 45
      Width = 46
      Height = 13
      Caption = #1044#1072#1090#1095#1080#1082' 2'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 4227200
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 21
      Top = 92
      Width = 25
      Height = 13
      Caption = #1055#1044#1059
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clTeal
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 21
      Top = 108
      Width = 113
      Height = 13
      Caption = #1041#1069#1050': EV = Off, AV = Off'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clFuchsia
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chb4: TCheckBox
      Left = 3
      Top = 27
      Width = 17
      Height = 17
      TabOrder = 0
      OnClick = chb1Click
    end
    object chb5: TCheckBox
      Left = 3
      Top = 59
      Width = 17
      Height = 17
      TabOrder = 1
      OnClick = chb1Click
    end
    object chb6: TCheckBox
      Left = 3
      Top = 75
      Width = 17
      Height = 17
      TabOrder = 2
      OnClick = chb1Click
    end
    object chb1: TCheckBox
      Left = 3
      Top = 139
      Width = 17
      Height = 17
      TabOrder = 3
      Visible = False
      OnClick = chb1Click
    end
    object chb2: TCheckBox
      Left = 3
      Top = 11
      Width = 17
      Height = 17
      TabOrder = 4
      OnClick = chb1Click
    end
    object chb3: TCheckBox
      Left = 3
      Top = 43
      Width = 17
      Height = 17
      TabOrder = 5
      OnClick = chb1Click
    end
    object chb7: TCheckBox
      Left = 3
      Top = 91
      Width = 17
      Height = 17
      TabOrder = 6
      OnClick = chb1Click
    end
    object chb8: TCheckBox
      Left = 3
      Top = 107
      Width = 17
      Height = 17
      TabOrder = 7
      OnClick = chb1Click
    end
  end
  object btnLoad: TBitBtn
    Left = 711
    Top = 240
    Width = 65
    Height = 25
    Anchors = [akTop, akRight]
    Caption = #1048#1079' '#1092#1072#1081#1083#1072'...'
    TabOrder = 6
    OnClick = btnLoadClick
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 200
    OnTimer = Timer1Timer
    Left = 504
    Top = 32
  end
  object SaveDialog1: TSaveDialog
    Left = 568
    Top = 32
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = 'isp'
    Filter = 'isp|*.isp'
    Left = 536
    Top = 32
  end
end
