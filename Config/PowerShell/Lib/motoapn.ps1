<# Modo Compatibilidad #>
$batContent = @'
@echo ################################################################
@echo # ACTIVANDO AJUSTES DE APN DE MOTOROLA
@echo ################################################################
adb shell pm disable-user --user 0 com.sprint.zone
adb shell pm disable-user --user 0 com.sprint.w.installer
adb shell pm disable-user --user 0 com.motorola.android.cbs.sprint.dynamic
adb shell pm disable-user --user 0 com.sprint.ce.updater
adb shell pm disable-user --user 0 com.sprint.ms.smf.services
adb shell pm disable-user --user 0 com.coremobility.app.vnotes
adb shell pm disable-user --user 0 com.sprint.extension
adb shell pm disable-user --user 0 com.audible.application
adb shell pm disable-user --user 0 com.cequint.ecid
adb shell pm disable-user --user 0 com.htc.htcsprintservice
adb shell pm disable-user --user 0 com.sprint.fng
adb shell pm disable-user --user 0 com.sprint.w.prefact
adb shell pm disable-user --user 0 com.redbend.vdmc
adb shell pm disable-user --user 0 com.sprint.w.installer
adb shell pm disable-user --user 0 com.sprint.ms.cdm
adb shell pm disable-user --user 0 com.motorola.omadm.sprint
adb shell pm disable-user --user 0 com.sprint.ps.convert
adb shell pm disable-user --user 0 com.motorola.sprintwfc
adb shell pm disable-user --user 0 com.android.sdm.plugins.sprintdm
adb shell pm disable-user --user 0 com.motorola.sprintroaming
adb shell pm disable-user --user 0 com.motorola.sprint.setupext
adb shell pm disable-user --user 0 com.sprint.psdg.sw
adb shell pm disable-user --user 0 com.android.sprint.hiddenmenuapp
adb shell pm disable-user --user 0 com.sprint.ecid
'@
$tmp = "$env:TEMP\ps_alias_motoapn.bat"
$batContent | Out-File $tmp -Encoding ascii -Force
cmd.exe /c $tmp $args
Remove-Item $tmp -ErrorAction SilentlyContinue
