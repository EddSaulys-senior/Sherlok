unit Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, System.IOUtils, Vcl.ExtCtrls;

type
  TSearchPreset = record
    FileName: string;
    Caption: string;
  end;

  TForm1 = class(TForm)
    Label1: TLabel;
    Memo1: TMemo;
    Panel1: TPanel;
    btnSearch: TButton;
    ComboBox1: TComboBox;
    procedure btnSearchClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

function GetSearchPresets: TArray<TSearchPreset>;
begin
  SetLength(Result, 4);
  Result[0].FileName := 'PersonalPass.exe';
  Result[0].Caption := 'Поиск Личных БП';

  Result[1].FileName := 'passTransport.exe';
  Result[1].Caption := 'Поиск Транспорт БП';

  Result[2].FileName := 'PersKPP.exe';
  Result[2].Caption := 'Поиск Личных КПП';

  Result[3].FileName := 'TransportKPP.exe';
  Result[3].Caption := 'Поиск Транспорт КПП';
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  Preset: TSearchPreset;
begin
  ComboBox1.Items.Clear;
  for Preset in GetSearchPresets do
    ComboBox1.Items.Add(Preset.Caption);
  ComboBox1.Text := 'Введите имя файла...';
end;

procedure TForm1.btnSearchClick(Sender: TObject);
var
  FileName: string;
  Caption: string;
  Presets: TArray<TSearchPreset>;
  Drives: TArray<string>;
  Drive: string;
  Files: TArray<string>;
  AFile: string;
  StartTime: TDateTime;
begin
  FileName := '';
  Caption := '';

  if ComboBox1.ItemIndex >= 0 then
  begin
    Presets := GetSearchPresets;
    if (ComboBox1.ItemIndex < Length(Presets)) then
    begin
      FileName := Presets[ComboBox1.ItemIndex].FileName;
      Caption := Presets[ComboBox1.ItemIndex].Caption;
    end;
  end
  else
  begin
    FileName := Trim(ComboBox1.Text);
    if FileName = '' then
    begin
      ShowMessage('Введите имя файла для поиска.');
      Exit;
    end;
    Caption := 'Поиск: ' + FileName;
  end;

  // ✅ Инициализируем ДО BeginUpdate и try
  StartTime := Now;

  btnSearch.Caption := Caption;
  Memo1.Lines.BeginUpdate;
  try
    Memo1.Clear;
    Memo1.Lines.Add(Caption + sLineBreak);

    Drives := TDirectory.GetLogicalDrives;
    for Drive in Drives do
    begin
      if not TDirectory.Exists(Drive) then
        Continue;

      try
        Files := TDirectory.GetFiles(Drive, FileName, TSearchOption.soAllDirectories);
        for AFile in Files do
          Memo1.Lines.Add(AFile);
      except
        // Игнорируем ошибки доступа
      end;
    end;

    if Memo1.Lines.Count <= 1 then
      Memo1.Lines.Add('Файл "' + FileName + '" не найден.');
  finally
    Memo1.Lines.Add(sLineBreak + 'Поиск завершён за: ' + FormatDateTime('hh:nn:ss.zzz', Now - StartTime));
    Memo1.Lines.EndUpdate;
  end;
end;

end.
