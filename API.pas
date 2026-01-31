unit API;

interface

uses
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  Vcl.StdCtrls,Vcl.Dialogs, System.Net.HttpClient, System.Net.URLClient,
  System.JSON, System.Net.HttpClientComponent, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    edtPais: TEdit;
    lblPais: TLabel;
    btnConsultar: TButton;
    edtNomeOficial: TEdit;
    edtCapital: TEdit;
    edtRegiao: TEdit;
    edtPopulacao: TEdit;
    edtMoeda: TEdit;
    NetHTTPClient1: TNetHTTPClient;
    lblTitulo: TLabel;
    pnlBusca: TPanel;
    grpInformacoes: TGroupBox;
    lblNome: TLabel;
    lblCapital: TLabel;
    lblMoeda: TLabel;
    lblPopulacao: TLabel;
    lblRegiao: TLabel;
    pnlTitulo: TPanel;
    procedure btnConsultarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.btnConsultarClick(Sender: TObject);
var
  Response: IHTTPResponse;
  JsonArray: TJSONArray;
  JsonObj, NameObj, CurrenciesObj, CurrencyObj: TJSONObject;
  Url, Pais, MoedaNome: string;
begin
  // Validação
  Pais := Trim(edtPais.Text);
  if Pais = '' then
  begin
    ShowMessage('Informe o nome do país.');
    Exit;
  end;

  // Montando URL
  Url := 'https://restcountries.com/v3.1/name/' + Pais;

  try
    // Requisição GET
    Response := NetHTTPClient1.Get(Url);

    if Response.StatusCode <> 200 then
      raise Exception.Create('País não encontrado.');

    // Converte resposta em JSON
    JsonArray := TJSONObject.ParseJSONValue(
      Response.ContentAsString
    ) as TJSONArray;

    if JsonArray.Count = 0 then
      raise Exception.Create('Nenhuma informação encontrada.');

    JsonObj := JsonArray.Items[0] as TJSONObject;

    // Nome oficial
    NameObj := JsonObj.GetValue('name') as TJSONObject;
    edtNomeOficial.Text := NameObj.GetValue('official').Value;

    // Capital
    edtCapital.Text :=
      JsonObj.GetValue('capital').AsType<TJSONArray>.Items[0].Value;

    // Região
    edtRegiao.Text := JsonObj.GetValue('region').Value;

    // População
    edtPopulacao.Text :=
  FormatFloat('#,##0',
    StrToFloat(JsonObj.GetValue('population').Value)
  );

    // Moeda (primeira encontrada)
    CurrenciesObj := JsonObj.GetValue('currencies') as TJSONObject;
    CurrencyObj := CurrenciesObj.Pairs[0].JsonValue as TJSONObject;
    MoedaNome := CurrencyObj.GetValue('name').Value;
    edtMoeda.Text := MoedaNome;

  except
    on E: Exception do
      ShowMessage('Erro ao consultar país: ' + E.Message);
  end;
end;
end.
