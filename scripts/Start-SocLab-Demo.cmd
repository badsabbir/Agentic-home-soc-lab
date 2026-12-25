@echo off
rem Final demo recording: start the lab with a title and the AI warmed up (docs/09-final-demo.md).
rem At READY, press Enter: this window closes and everything opens - SOC Console, Splunk, IRIS, Caldera, Discord (the lab server) and the SSH terminals.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Start-SocLab.ps1" -Demo
