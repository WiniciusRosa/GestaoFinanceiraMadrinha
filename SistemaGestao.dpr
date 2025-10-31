program SistemaGestao;

uses
  Vcl.Forms,
  uLogin in 'uLogin.pas' {F_Login},
  uPrincipal in 'uPrincipal.pas' {F_Principal},
  uDataModule in 'uDataModule.pas' {dmPrincipal: TDataModule},
  uClasses in 'uClasses.pas',
  uClientes in 'uClientes.pas' {frmClientes},
  uServicos in 'uServicos.pas' {frmServicos},
  uFuncionarios in 'uFuncionarios.pas' {frmFuncionarios},
  uFinanceiro in 'uFinanceiro.pas' {frmFinanceiro};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmPrincipal, dmPrincipal);
  Application.CreateForm(TF_Login, F_Login);
  Application.Run;
end.