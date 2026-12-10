Unicode true
!include "MUI2.nsh"
!include "LogicLib.nsh"
!include "x64.nsh"

!define UninstallKey "Software\Microsoft\Windows\CurrentVersion\Uninstall\ConsisTerm"

Name "consisTerm ${VERSION}"
OutFile "${INSTALLER}"
InstallDir "$LOCALAPPDATA\Programs\consisTerm"
InstallDirRegKey HKCU "${UninstallKey}" "InstallLocation"
RequestExecutionLevel user
SetCompressor /SOLID zlib

!define MUI_ICON "${__FILEDIR__}\..\..\assets\icon.ico"
!define MUI_UNICON "${__FILEDIR__}\..\..\assets\icon.ico"
!define MUI_WELCOMEFINISHPAGE_BITMAP "${__FILEDIR__}\wizard-sidebar.bmp"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_RIGHT
!define MUI_HEADERIMAGE_BITMAP "${__FILEDIR__}\wizard-header.bmp"

!define MUI_WELCOMEPAGE_TITLE "$(WelcomeTitle)"
!define MUI_WELCOMEPAGE_TEXT "$(WelcomeText)"
!define MUI_PAGE_CUSTOMFUNCTION_SHOW StyleWelcomePage
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_TITLE "$(FinishTitle)"
!define MUI_FINISHPAGE_TEXT "$(FinishText)"
!define MUI_PAGE_CUSTOMFUNCTION_SHOW StyleFinishPage
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "PortugueseBR"
!insertmacro MUI_LANGUAGE "English"

Function StyleWelcomePage
  SetCtlColors $mui.WelcomePage "" "0D152B"
  SetCtlColors $mui.WelcomePage.Title "7CE4FF" "0D152B"
  SetCtlColors $mui.WelcomePage.Text "E1E9FA" "0D152B"
FunctionEnd

Function StyleFinishPage
  SetCtlColors $mui.FinishPage "" "0D152B"
  SetCtlColors $mui.FinishPage.Title "C8B5FF" "0D152B"
  SetCtlColors $mui.FinishPage.Text "E1E9FA" "0D152B"
FunctionEnd

Function .onInit
  ${IfNot} ${RunningX64}
    MessageBox MB_OK|MB_ICONSTOP "$(RequiresX64)" /SD IDOK
    SetErrorLevel 1
    Quit
  ${EndIf}
FunctionEnd

LangString WelcomeTitle ${LANG_PORTUGUESEBR} "Instalar consisTerm"
LangString WelcomeTitle ${LANG_ENGLISH} "Install consisTerm"
LangString FinishTitle ${LANG_PORTUGUESEBR} "consisTerm instalado"
LangString FinishTitle ${LANG_ENGLISH} "consisTerm is installed"
LangString FinishText ${LANG_PORTUGUESEBR} "Para começar, abra o menu Iniciar e procure por consisTerm."
LangString FinishText ${LANG_ENGLISH} "To get started, open the Start menu and search for consisTerm."

LangString WelcomeText ${LANG_PORTUGUESEBR} "O consisTerm será instalado para sua conta do Windows.$\r$\n$\r$\nNa próxima etapa, você pode escolher a pasta de destino. O instalador também cria um atalho no menu Iniciar."
LangString WelcomeText ${LANG_ENGLISH} "consisTerm will be installed for your Windows account.$\r$\n$\r$\nOn the next page, you can choose the destination folder. Setup also adds a Start menu shortcut."

LangString RequiresX64 ${LANG_PORTUGUESEBR} "O consisTerm requer Windows de 64 bits."
LangString RequiresX64 ${LANG_ENGLISH} "consisTerm requires 64-bit Windows."
LangString CloseApp ${LANG_PORTUGUESEBR} "Feche o consisTerm antes de desinstalar."
LangString CloseApp ${LANG_ENGLISH} "Close consisTerm before uninstalling."

Section "consisTerm"
  SetOutPath "$INSTDIR"
  File /oname=consisterm.exe "${APP_EXE}"
  File "${APP_LICENSE}"
  WriteUninstaller "$INSTDIR\Uninstall.exe"

  CreateDirectory "$SMPROGRAMS\consisTerm"
  CreateShortcut "$SMPROGRAMS\consisTerm\consisTerm.lnk" "$INSTDIR\consisterm.exe"

  WriteRegStr HKCU "${UninstallKey}" "DisplayName" "consisTerm"
  WriteRegStr HKCU "${UninstallKey}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${UninstallKey}" "DisplayIcon" "$INSTDIR\consisterm.exe"
  WriteRegStr HKCU "${UninstallKey}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${UninstallKey}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegStr HKCU "${UninstallKey}" "QuietUninstallString" '"$INSTDIR\Uninstall.exe" /S'
  WriteRegDWORD HKCU "${UninstallKey}" "NoModify" 1
  WriteRegDWORD HKCU "${UninstallKey}" "NoRepair" 1
SectionEnd

Section "Uninstall"
  ClearErrors
  Delete "$INSTDIR\consisterm.exe"
  ${If} ${Errors}
    MessageBox MB_OK|MB_ICONSTOP "$(CloseApp)" /SD IDOK
    SetErrorLevel 1
    Abort
  ${EndIf}
  Delete "$INSTDIR\LICENSE"
  Delete "$SMPROGRAMS\consisTerm\consisTerm.lnk"
  RMDir "$SMPROGRAMS\consisTerm"
  DeleteRegKey HKCU "${UninstallKey}"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
SectionEnd
