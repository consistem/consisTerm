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

!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "PortugueseBR"
!insertmacro MUI_LANGUAGE "English"

Function .onInit
  ${IfNot} ${RunningX64}
    MessageBox MB_OK|MB_ICONSTOP "$(RequiresX64)" /SD IDOK
    SetErrorLevel 1
    Quit
  ${EndIf}
FunctionEnd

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
