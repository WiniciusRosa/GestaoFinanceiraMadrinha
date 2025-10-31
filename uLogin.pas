unit uLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Imaging.pngimage, uDataModule, ncGDIPlusClasses;

  type
    TF_Login = class(TForm)
      pnlMain: TPanel;
      pnlLeft: TPanel;
      imgLogo: TImage;
      lblWelcome: TLabel;
      lblSubtitle: TLabel;
      pnlRight: TPanel;
      lblLoginTitle: TLabel;
      lblLoginSubtitle: TLabel;
      pnlUsuario: TPanel;
      lblUsuario: TLabel;
      edtUsuario: TEdit;
      pnlLinhaUsuario: TPanel;
      pnlSenha: TPanel;
      lblSenha: TLabel;
      edtSenha: TEdit;
      pnlLinhaSenha: TPanel;
      pnlOpcoes: TPanel;
      chkLembrar: TCheckBox;
      pnlBtnLogin: TPanel;
      lblBtnLogin: TLabel;
      lblVersion: TLabel;
    procedure btnLoginClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtUsuarioEnter(Sender: TObject);
    procedure edtUsuarioExit(Sender: TObject);
    procedure edtSenhaEnter(Sender: TObject);
    procedure edtSenhaExit(Sender: TObject);
    procedure btnLoginMouseEnter(Sender: TObject);
    procedure btnLoginMouseLeave(Sender: TObject);
    procedure lblEsqueciSenhaClick(Sender: TObject);
    procedure FormPaint(Sender: TObject);
  private
    { Private declarations }
    procedure AplicarEstiloModerno;
    procedure DestacarLinha(Panel: TPanel; Destacar: Boolean);
    procedure AplicarEstiloProfissional;
  public
    { Public declarations }
  end;

var
  F_Login: TF_Login;

implementation

uses uPrincipal;

{$R *.dfm}

procedure TF_Login.AplicarEstiloProfissional;
begin
  // Aplicar estilo profissional moderno
  Color := clWhite;
  pnlMain.Color := clWhite;
  pnlLeft.Color := 15131110; // Azul moderno
  pnlRight.Color := clWhite;
end;

procedure TF_Login.AplicarEstiloModerno;
begin
  // Estilo do botão Login profissional
  pnlBtnLogin.Color := 15131110; // Azul escuro
  lblBtnLogin.Font.Color := clWhite;
  lblBtnLogin.Font.Style := [fsBold];
  pnlBtnLogin.Cursor := crHandPoint;
  lblBtnLogin.Cursor := crHandPoint;
  
  // Configurar placeholders
  edtUsuario.Font.Color := 15131110; // Azul escuro
  edtSenha.Font.Color := 15131110;   // Azul escuro
  
  // Configurar checkbox
  chkLembrar.Font.Color := 15131110; // Azul escuro
  chkLembrar.Cursor := crHandPoint;
  chkLembrar.Checked := False;
  
  // Configurar campos de entrada
  edtUsuario.Color := 15790320; // Cinza claro
  edtSenha.Color := 15790320;   // Cinza claro
end;

procedure TF_Login.DestacarLinha(Panel: TPanel; Destacar: Boolean);
begin
  if Destacar then
  begin
    Panel.Height := 3;
    Panel.Color := 15131110; // Azul escuro mais forte
  end
  else
  begin
    Panel.Height := 2;
    Panel.Color := 15131110; // Azul escuro
  end;
end;

procedure TF_Login.btnLoginClick(Sender: TObject);
var
  Usuario, Senha: string;
begin
  Usuario := Trim(edtUsuario.Text);
  Senha := Trim(edtSenha.Text);

  // Verificar se são placeholders
  if (Usuario = 'Digite seu usuario') or (Usuario = '') then
  begin
    ShowMessage('Por favor, digite seu usuario!');
    edtUsuario.SetFocus;
    Exit;
  end;

  if (Senha = 'Digite sua senha') or (Senha = '') then
  begin
    ShowMessage('Por favor, digite sua senha!');
    edtSenha.SetFocus;
    Exit;
  end;

  try
    dmPrincipal.qryUsuarios.Close;
    dmPrincipal.qryUsuarios.SQL.Text := 'SELECT * FROM usuarios WHERE login = :user AND senha_hash = :senha';
    dmPrincipal.qryUsuarios.Params.ParamByName('user').Value := Usuario;
    dmPrincipal.qryUsuarios.Params.ParamByName('senha').Value := Senha;
    dmPrincipal.qryUsuarios.Open;
    
    if not dmPrincipal.qryUsuarios.IsEmpty then
    begin
      //ShowMessage('Login realizado com sucesso!');
      F_Principal := TF_Principal.Create(Self);
      F_Principal.Show;
      Self.Hide;
    end
    else
    begin
      ShowMessage('Usuario ou senha invalidos!');
      edtSenha.Clear;
      edtSenha.Text := 'Digite sua senha';
      edtUsuario.SetFocus;
    end;
  except
    on E: Exception do
    begin
      ShowMessage('Erro ao conectar com o banco de dados: ' + E.Message);
    end;
  end;
end;

procedure TF_Login.FormShow(Sender: TObject);
begin
  edtUsuario.SetFocus;

  if DebugHook = 1 then
   begin
    edtUsuario.Text := 'admin';
    edtSenha.Text := '1';
   end;


end;

procedure TF_Login.FormCreate(Sender: TObject);
begin
  AplicarEstiloModerno;
end;

procedure TF_Login.edtUsuarioEnter(Sender: TObject);
begin
  if edtUsuario.Text = 'Digite seu usuario' then
  begin
    edtUsuario.Text := '';
    edtUsuario.Font.Color := $006AA5E6; // Azul escuro
  end;
  DestacarLinha(pnlLinhaUsuario, True);
end;

procedure TF_Login.edtUsuarioExit(Sender: TObject);
begin
  if Trim(edtUsuario.Text) = '' then
  begin
    edtUsuario.Text := 'Digite seu usuario';
    edtUsuario.Font.Color := 8421504; // Cinza
  end;
  DestacarLinha(pnlLinhaUsuario, False);
end;

procedure TF_Login.edtSenhaEnter(Sender: TObject);
begin
  if edtSenha.Text = 'Digite sua senha' then
  begin
    edtSenha.Text := '';
    edtSenha.Font.Color := $006AA5E6; // Azul escuro
  end;
  DestacarLinha(pnlLinhaSenha, True);
end;

procedure TF_Login.edtSenhaExit(Sender: TObject);
begin
  if Trim(edtSenha.Text) = '' then
  begin
    edtSenha.Text := 'Digite sua senha';
    edtSenha.Font.Color := 8421504; // Cinza
  end;
  DestacarLinha(pnlLinhaSenha, False);
end;

procedure TF_Login.btnLoginMouseEnter(Sender: TObject);
begin
  lblBtnLogin.Font.Style := [fsBold, fsUnderline];
  pnlBtnLogin.Color := $006AA5E6; // Azul mais escuro para hover
end;

procedure TF_Login.btnLoginMouseLeave(Sender: TObject);
begin
  lblBtnLogin.Font.Style := [fsBold];
  pnlBtnLogin.Color := $009AD0E6; // Azul escuro original
end;

procedure TF_Login.lblEsqueciSenhaClick(Sender: TObject);
begin
  ShowMessage('Funcionalidade em desenvolvimento!');
end;

procedure TF_Login.FormPaint(Sender: TObject);
begin
  AplicarEstiloProfissional;
end;

end.