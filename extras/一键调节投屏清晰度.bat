@echo off
chcp 65001 >nul 2>&1
setlocal
title NAC Cluster Clarity v2 (pw/ph 800x480)
cd /d "%~dp0"
echo.
echo  ============================================================
echo   NAC 06 Cluster Clarity v2  -  pw/ph one-click
echo   Default: pw=800 ph=480 (smaller text, more map)
echo   Old profile removed. This is the current build (v2).
echo   Connect this PC to the head unit WiFi first, then run.
echo  ============================================================
echo.
set "PY="
py -3 -c "import sys" >nul 2>&1 && set "PY=py -3"
if not defined PY python -c "import sys" >nul 2>&1 && set "PY=python"
if not defined PY python3 -c "import sys" >nul 2>&1 && set "PY=python3"
if not defined PY (
  echo  [ERROR] Python 3 not found.
  echo  Install from https://www.python.org/downloads/
  echo  IMPORTANT: tick "Add Python to PATH" when installing.
  echo.
  pause
  exit /b 1
)
set "B64F=%TEMP%\nac_cluster_cfg.b64"
set "PYF=%TEMP%\nac_cluster_cfg.py"
> "%B64F%" echo(IyEvdXNyL2Jpbi9lbnYgcHl0aG9uMwojIC0qLSBjb2Rpbmc6IHV0Zi04IC0qLQoiIiIKTkFDIDA2
>> "%B64F%" echo(IENhclBsYXkg5Luq6KGo5oqV5bGPIC0g6auY57qn5Y+C5pWw5LiA6ZSu5ZCv55SoL+WFs+mXreW3
>> "%B64F%" echo(peWFtwoKU1NIIOi/nuS4iui9puacuu+8jOWGmS/liKAgL29wdC9uYWMtY2x1c3Rlci1tYXAvY29u
>> "%B64F%" echo(ZmlnLmxvY2Fs77yMCuiuqeOAjHcvaCDotoXph4fmoLfpq5jmuIXjgI3lkozjgIxDQVJQTEFZX1VS
>> "%B64F%" echo(TCDovazlkJHljaHniYfjgI3nlJ/mlYjjgIIKCuS+nei1lu+8mlB5dGhvbiAzIOagh+WHhuW6k++8
>> "%B64F%" echo(m+iLpeijheS6hiBwYXJhbWlrbyDkvJrkvJjlhYjnlKjvvIzlkKbliJnnlKjns7vnu58gc3No44CC
>> "%B64F%" echo(CiIiIgppbXBvcnQgc3lzCmltcG9ydCBzaHV0aWwKaW1wb3J0IHN1YnByb2Nlc3MKCgpkZWYgZGV0
>> "%B64F%" echo(ZWN0X2dhdGV3YXkoKToKICAgICIiIuWwveWKm+aJvuWHuum7mOiupOe9keWFs++8iOi/nuS4iui9
>> "%B64F%" echo(puacuueDreeCueWQjuS4gOiIrOWwseaYr+i9puacuu+8ieOAgiIiIgogICAgY2FuZGlkYXRlcyA9
>> "%B64F%" echo(IFtdCiAgICB0cnk6CiAgICAgICAgd2l0aCBvcGVuKCIvcHJvYy9uZXQvcm91dGUiLCAiciIpIGFz
>> "%B64F%" echo(IGY6CiAgICAgICAgICAgIGZvciBsaW5lIGluIGYucmVhZGxpbmVzKClbMTpdOgogICAgICAgICAg
>> "%B64F%" echo(ICAgICAgcCA9IGxpbmUuc3BsaXQoKQogICAgICAgICAgICAgICAgaWYgbGVuKHApID49IDMgYW5k
>> "%B64F%" echo(IHBbMV0gPT0gIjAwMDAwMDAwIjoKICAgICAgICAgICAgICAgICAgICBndyA9IHBbMl0KICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICBjYW5kaWRhdGVzLmFwcGVuZCgiLiIuam9pbihzdHIoaW50KGd3W2k6aSAr
>> "%B64F%" echo(IDJdLCAxNikpIGZvciBpIGluICg2LCA0LCAyLCAwKSkpCiAgICBleGNlcHQgRXhjZXB0aW9uOgog
>> "%B64F%" echo(ICAgICAgIHBhc3MKICAgIHRyeToKICAgICAgICBvdXQgPSBzdWJwcm9jZXNzLmNoZWNrX291dHB1
>> "%B64F%" echo(dChbInJvdXRlIiwgInByaW50IiwgIjAuMC4wLjAiXSwgdGV4dD1UcnVlLCBzdGRlcnI9c3VicHJv
>> "%B64F%" echo(Y2Vzcy5ERVZOVUxMKQogICAgICAgIGZvciBsaW5lIGluIG91dC5zcGxpdGxpbmVzKCk6CiAgICAg
>> "%B64F%" echo(ICAgICAgIGlmICIwLjAuMC4wIiBpbiBsaW5lOgogICAgICAgICAgICAgICAgY29scyA9IGxpbmUu
>> "%B64F%" echo(c3BsaXQoKQogICAgICAgICAgICAgICAgaWYgbGVuKGNvbHMpID49IDM6CiAgICAgICAgICAgICAg
>> "%B64F%" echo(ICAgICAgY2FuZGlkYXRlcy5hcHBlbmQoY29sc1syXSkKICAgIGV4Y2VwdCBFeGNlcHRpb246CiAg
>> "%B64F%" echo(ICAgICAgcGFzcwogICAgc2VlbiwgcmVzID0gc2V0KCksIFtdCiAgICBmb3IgYyBpbiBjYW5kaWRh
>> "%B64F%" echo(dGVzOgogICAgICAgIGlmIGMgYW5kIGMgbm90IGluIHNlZW4gYW5kIGMgIT0gIjAuMC4wLjAiOgog
>> "%B64F%" echo(ICAgICAgICAgICBzZWVuLmFkZChjKQogICAgICAgICAgICByZXMuYXBwZW5kKGMpCiAgICByZXR1
>> "%B64F%" echo(cm4gcmVzCgoKY2xhc3MgUmVtb3RlOgogICAgIiIiU1NIIGV4ZWN1dG9yOiBwYXJhbWlrbyBmaXJz
>> "%B64F%" echo(dCwgc3lzdGVtIHNzaCBmYWxsYmFjay4gU2NyaXB0cyBnbyB2aWEgc3RkaW4uIiIiCgogICAgZGVm
>> "%B64F%" echo(IF9faW5pdF9fKHNlbGYsIGhvc3QsIHVzZXI9InJvb3QiLCBwb3J0PTIyLCBwYXNzd29yZD1Ob25l
>> "%B64F%" echo(KToKICAgICAgICBzZWxmLmhvc3QsIHNlbGYudXNlciwgc2VsZi5wb3J0LCBzZWxmLnBhc3N3b3Jk
>> "%B64F%" echo(ID0gaG9zdCwgdXNlciwgcG9ydCwgcGFzc3dvcmQKICAgICAgICBzZWxmLmNsaSA9IE5vbmUKICAg
>> "%B64F%" echo(ICAgICBzZWxmLnRyID0gTm9uZQogICAgICAgIHRyeToKICAgICAgICAgICAgaW1wb3J0IHBhcmFt
>> "%B64F%" echo(aWtvCiAgICAgICAgICAgIHNlbGYucG0gPSBwYXJhbWlrbwogICAgICAgICAgICBzZWxmLm1vZGUg
>> "%B64F%" echo(PSAicGFyYW1pa28iCiAgICAgICAgZXhjZXB0IEV4Y2VwdGlvbjoKICAgICAgICAgICAgc2VsZi5w
>> "%B64F%" echo(bSA9IE5vbmUKICAgICAgICAgICAgc2VsZi5tb2RlID0gInNzaCIKCiAgICBkZWYgX3NzaF9iYXNl
>> "%B64F%" echo(KHNlbGYpOgogICAgICAgIHJldHVybiBbInNzaCIsICItVCIsICItcCIsIHN0cihzZWxmLnBvcnQp
>> "%B64F%" echo(LCAiLW8iLCAiQmF0Y2hNb2RlPXllcyIsCiAgICAgICAgICAgICAgICAiLW8iLCAiU3RyaWN0SG9z
>> "%B64F%" echo(dEtleUNoZWNraW5nPWFjY2VwdC1uZXciLCAiLW8iLCAiQ29ubmVjdFRpbWVvdXQ9MTAiLAogICAg
>> "%B64F%" echo(ICAgICAgICAgICAgIiVzQCVzIiAlIChzZWxmLnVzZXIsIHNlbGYuaG9zdCldCgogICAgZGVmIG9w
>> "%B64F%" echo(ZW4oc2VsZik6CiAgICAgICAgaWYgc2VsZi5tb2RlID09ICJwYXJhbWlrbyI6CiAgICAgICAgICAg
>> "%B64F%" echo(IHBtID0gc2VsZi5wbQogICAgICAgICAgICBjID0gcG0uU1NIQ2xpZW50KCkKICAgICAgICAgICAg
>> "%B64F%" echo(Yy5zZXRfbWlzc2luZ19ob3N0X2tleV9wb2xpY3kocG0uQXV0b0FkZFBvbGljeSgpKQogICAgICAg
>> "%B64F%" echo(ICAgICBrdyA9IGRpY3QoaG9zdG5hbWU9c2VsZi5ob3N0LCBwb3J0PXNlbGYucG9ydCwgdXNlcm5h
>> "%B64F%" echo(bWU9c2VsZi51c2VyLAogICAgICAgICAgICAgICAgICAgICAgdGltZW91dD0xMCwgYmFubmVyX3Rp
>> "%B64F%" echo(bWVvdXQ9MTAsIGF1dGhfdGltZW91dD0xMCkKICAgICAgICAgICAgdHJ5OgogICAgICAgICAgICAg
>> "%B64F%" echo(ICAgaWYgc2VsZi5wYXNzd29yZCBpcyBub3QgTm9uZToKICAgICAgICAgICAgICAgICAgICBjLmNv
>> "%B64F%" echo(bm5lY3QoKiprdywgcGFzc3dvcmQ9c2VsZi5wYXNzd29yZCwgYWxsb3dfYWdlbnQ9RmFsc2UsIGxv
>> "%B64F%" echo(b2tfZm9yX2tleXM9RmFsc2UpCiAgICAgICAgICAgICAgICAgICAgc2VsZi5jbGksIHNlbGYudHIg
>> "%B64F%" echo(PSBjLCBjLmdldF90cmFuc3BvcnQoKQogICAgICAgICAgICAgICAgICAgIHJldHVybgogICAgICAg
>> "%B64F%" echo(ICAgICAgICAgdHJ5OgogICAgICAgICAgICAgICAgICAgIGMuY29ubmVjdCgqKmt3LCBwYXNzd29y
>> "%B64F%" echo(ZD1Ob25lLCBhbGxvd19hZ2VudD1GYWxzZSwgbG9va19mb3Jfa2V5cz1GYWxzZSkKICAgICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICBzZWxmLmNsaSwgc2VsZi50ciA9IGMsIGMuZ2V0X3RyYW5zcG9ydCgpCiAgICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICAgcmV0dXJuCiAgICAgICAgICAgICAgICBleGNlcHQgcG0uU1NIRXhjZXB0
>> "%B64F%" echo(aW9uOgogICAgICAgICAgICAgICAgICAgIHRyID0gYy5nZXRfdHJhbnNwb3J0KCkKICAgICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICBpZiB0ciBpcyBub3QgTm9uZSBhbmQgdHIuaXNfYWN0aXZlKCk6CiAgICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICAgIHRyeToKICAgICAgICAgICAgICAgICAgICAgICAgICAgIHRyLmF1dGhf
>> "%B64F%" echo(bm9uZShzZWxmLnVzZXIpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICBpZiB0ci5pc19hdXRo
>> "%B64F%" echo(ZW50aWNhdGVkKCk6CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2VsZi5jbGksIHNl
>> "%B64F%" echo(bGYudHIgPSBjLCB0cgogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybgogICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICAgICAgICBleGNlcHQgRXhjZXB0aW9uOgogICAgICAgICAgICAgICAgICAg
>> "%B64F%" echo(ICAgICAgICAgcGFzcwogICAgICAgICAgICAgICAgICAgICAgICB0cnk6CiAgICAgICAgICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICB0ci5hdXRoX3Bhc3N3b3JkKHNlbGYudXNlciwgIiIpCiAgICAgICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICAgICBpZiB0ci5pc19hdXRoZW50aWNhdGVkKCk6CiAgICAgICAgICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICAgICAgc2VsZi5jbGksIHNlbGYudHIgPSBjLCB0cgogICAgICAgICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICAgICAgIHJldHVybgogICAgICAgICAgICAgICAgICAgICAgICBleGNlcHQg
>> "%B64F%" echo(RXhjZXB0aW9uOgogICAgICAgICAgICAgICAgICAgICAgICAgICAgcGFzcwogICAgICAgICAgICAg
>> "%B64F%" echo(ICAgICAgIHJhaXNlIFJ1bnRpbWVFcnJvcigiU1NIIGF1dGggZmFpbGVkIChuZWl0aGVyIG5vbmUg
>> "%B64F%" echo(bm9yIGVtcHR5IHBhc3N3b3JkIHdvcmtlZCkuICIKICAgICAgICAgICAgICAgICAgICAgICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICAgIlRyeSBlbnRlcmluZyBhIHBhc3N3b3JkLiIpCiAgICAgICAgICAgIGV4Y2Vw
>> "%B64F%" echo(dCBFeGNlcHRpb246CiAgICAgICAgICAgICAgICBjLmNsb3NlKCkKICAgICAgICAgICAgICAgIHJh
>> "%B64F%" echo(aXNlCiAgICAgICAgZWxzZToKICAgICAgICAgICAgaWYgc2h1dGlsLndoaWNoKCJzc2giKSBpcyBO
>> "%B64F%" echo(b25lOgogICAgICAgICAgICAgICAgcmFpc2UgUnVudGltZUVycm9yKCJObyBTU0ggc3VwcG9ydCBm
>> "%B64F%" echo(b3VuZC4gSW5zdGFsbCBwYXJhbWlrbzogcGlwIGluc3RhbGwgcGFyYW1pa28iKQogICAgICAgICAg
>> "%B64F%" echo(ICBjbWQgPSBzZWxmLl9zc2hfYmFzZSgpICsgWyJ0cnVlIl0KICAgICAgICAgICAgciA9IHN1YnBy
>> "%B64F%" echo(b2Nlc3MucnVuKGNtZCwgc3RkaW49c3VicHJvY2Vzcy5ERVZOVUxMLCBjYXB0dXJlX291dHB1dD1U
>> "%B64F%" echo(cnVlKQogICAgICAgICAgICBpZiByLnJldHVybmNvZGUgIT0gMDoKICAgICAgICAgICAgICAgIGVy
>> "%B64F%" echo(ciA9IHIuc3RkZXJyLmRlY29kZSgidXRmLTgiLCAicmVwbGFjZSIpLnN0cmlwKCkKICAgICAgICAg
>> "%B64F%" echo(ICAgICAgIHJhaXNlIFJ1bnRpbWVFcnJvcigic3lzdGVtIHNzaCBmYWlsZWQ6ICVzIChpbnN0YWxs
>> "%B64F%" echo(IHBhcmFtaWtvIG9yIHNldCB1cCBrZXkvbm9uZSBhdXRoKSIgJSBlcnIpCgogICAgZGVmIHJ1bihz
>> "%B64F%" echo(ZWxmLCBzY3JpcHQpOgogICAgICAgIGlmIHNlbGYubW9kZSA9PSAicGFyYW1pa28iOgogICAgICAg
>> "%B64F%" echo(ICAgICBjaCA9IHNlbGYudHIub3Blbl9zZXNzaW9uKHRpbWVvdXQ9MzApCiAgICAgICAgICAgIGNo
>> "%B64F%" echo(LnNldHRpbWVvdXQoMzApCiAgICAgICAgICAgIGNoLmV4ZWNfY29tbWFuZCgic2ggLXMiKQogICAg
>> "%B64F%" echo(ICAgICAgICBjaC5zZW5kYWxsKHNjcmlwdC5lbmNvZGUoInV0Zi04IikpCiAgICAgICAgICAgIGNo
>> "%B64F%" echo(LnNodXRkb3duX3dyaXRlKCkKICAgICAgICAgICAgb3V0LCBlcnIgPSBbXSwgW10KICAgICAgICAg
>> "%B64F%" echo(ICAgd2hpbGUgVHJ1ZToKICAgICAgICAgICAgICAgIGlmIGNoLnJlY3ZfcmVhZHkoKToKICAgICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICBvdXQuYXBwZW5kKGNoLnJlY3YoNjU1MzYpKQogICAgICAgICAgICAgICAg
>> "%B64F%" echo(aWYgY2gucmVjdl9zdGRlcnJfcmVhZHkoKToKICAgICAgICAgICAgICAgICAgICBlcnIuYXBwZW5k
>> "%B64F%" echo(KGNoLnJlY3Zfc3RkZXJyKDY1NTM2KSkKICAgICAgICAgICAgICAgIGlmIChjaC5lb2ZfcmVjZWl2
>> "%B64F%" echo(ZWQgYW5kIGNoLmV4aXRfc3RhdHVzX3JlYWR5KCkKICAgICAgICAgICAgICAgICAgICAgICAgYW5k
>> "%B64F%" echo(IG5vdCBjaC5yZWN2X3JlYWR5KCkgYW5kIG5vdCBjaC5yZWN2X3N0ZGVycl9yZWFkeSgpKToKICAg
>> "%B64F%" echo(ICAgICAgICAgICAgICAgICBicmVhawogICAgICAgICAgICByYyA9IGNoLnJlY3ZfZXhpdF9zdGF0
>> "%B64F%" echo(dXMoKQogICAgICAgICAgICBjaC5jbG9zZSgpCiAgICAgICAgICAgIHJldHVybiByYywgYiIiLmpv
>> "%B64F%" echo(aW4ob3V0KS5kZWNvZGUoInV0Zi04IiwgInJlcGxhY2UiKSwgYiIiLmpvaW4oZXJyKS5kZWNvZGUo
>> "%B64F%" echo(InV0Zi04IiwgInJlcGxhY2UiKQogICAgICAgIGVsc2U6CiAgICAgICAgICAgIGNtZCA9IHNlbGYu
>> "%B64F%" echo(X3NzaF9iYXNlKCkgKyBbInNoIC1zIl0KICAgICAgICAgICAgciA9IHN1YnByb2Nlc3MucnVuKGNt
>> "%B64F%" echo(ZCwgaW5wdXQ9c2NyaXB0LmVuY29kZSgidXRmLTgiKSwgY2FwdHVyZV9vdXRwdXQ9VHJ1ZSkKICAg
>> "%B64F%" echo(ICAgICAgICAgcmV0dXJuIHIucmV0dXJuY29kZSwgci5zdGRvdXQuZGVjb2RlKCJ1dGYtOCIsICJy
>> "%B64F%" echo(ZXBsYWNlIiksIHIuc3RkZXJyLmRlY29kZSgidXRmLTgiLCAicmVwbGFjZSIpCgogICAgZGVmIGNs
>> "%B64F%" echo(b3NlKHNlbGYpOgogICAgICAgIGlmIHNlbGYuY2xpOgogICAgICAgICAgICB0cnk6CiAgICAgICAg
>> "%B64F%" echo(ICAgICAgICBzZWxmLmNsaS5jbG9zZSgpCiAgICAgICAgICAgIGV4Y2VwdCBFeGNlcHRpb246CiAg
>> "%B64F%" echo(ICAgICAgICAgICAgICBwYXNzCgoKIyBwdy9waCA9IHBoeXNpY2FsIHNpemUgaW4gbW0gdG9sZCB0
>> "%B64F%" echo(byB0aGUgaVBob25lLiBMQVJHRVIgLT4gbG93ZXIgUFBJIC0+CiMgc21hbGxlciBVSSB0ZXh0IC0+
>> "%B64F%" echo(IE1PUkUgY29udGVudCBmaXRzIG9uIHNjcmVlbi4gVGhlIHVzZXIgd2FudHMgc21hbGwgdGV4dAoj
>> "%B64F%" echo(IGFuZCB0aGUgbW9zdCBtYXAsIHNvIGdvIEJJR0dFUiB0aGFuIHRoZSAzMTAvMTg2IGRlZmF1bHQu
>> "%B64F%" echo(ClBST0ZJTEVTID0gewogICAgIjEiOiAoIjgwMCIsICI0ODAiLCAiTU9SRSBDT05URU5UIC0gc21h
>> "%B64F%" echo(bGxlciB0ZXh0LCBtb3JlIG1hcCIpLAogICAgIjIiOiAoIjk2MCIsICI1NzYiLCAiRVZFTiBNT1JF
>> "%B64F%" echo(IC0gc21hbGwgdGV4dCwgbG90cyBvZiBtYXAiKSwKICAgICIzIjogKCIxMDgwIiwgIjY0OCIsICJN
>> "%B64F%" echo(QVggQ09OVEVOVCAtIHNtYWxsZXN0IHRleHQsIG1vc3QgbWFwIiksCn0KCgpkZWYgY2hlY2tfdmVy
>> "%B64F%" echo(c2lvbl9zY3JpcHQoKToKICAgIHJldHVybiAoCiAgICAgICAgJ2VjaG8gIj09PSAwNiBjb21wb25l
>> "%B64F%" echo(bnQgY29tcGF0aWJpbGl0eSA9PT0iXG4nCiAgICAgICAgJ2lmIGdyZXAgLXEgIkNBUlBMQVlfUFci
>> "%B64F%" echo(IC9vcHQvbmFjLWNsdXN0ZXItbWFwL2NsdXN0ZXItcnVuLnNoIDI+L2Rldi9udWxsOyB0aGVuXG4n
>> "%B64F%" echo(CiAgICAgICAgJyAgZWNobyAiW09LXSB0aGlzIDA2IGJ1aWxkIHN1cHBvcnRzIHB3L3BoICh3b3Jr
>> "%B64F%" echo(cyBvbiAxMzowOSBiZWRyb2NrIHRvbykiXG4nCiAgICAgICAgJ2Vsc2VcbicKICAgICAgICAnICBl
>> "%B64F%" echo(Y2hvICJbV0FSTl0gdGhpcyAwNiBidWlsZCBtYXkgTk9UIHN1cHBvcnQgcHcvcGggcGFyYW1ldGVy
>> "%B64F%" echo(cy4iXG4nCiAgICAgICAgJ2ZpXG4nCiAgICApCgoKZGVmIGFwcGx5X3NjcmlwdChjaG9pY2UpOgog
>> "%B64F%" echo(ICAgcHcsIHBoLCBfID0gUFJPRklMRVNbY2hvaWNlXQogICAgYm9keSA9ICdDQVJQTEFZX1BXPSVz
>> "%B64F%" echo(XG5DQVJQTEFZX1BIPSVzXG4nICUgKHB3LCBwaCkKICAgIHJldHVybiAoCiAgICAgICAgJ3NldCAt
>> "%B64F%" echo(ZVxuJwogICAgICAgICsgY2hlY2tfdmVyc2lvbl9zY3JpcHQoKSArCiAgICAgICAgJ21vdW50IC1v
>> "%B64F%" echo(IHJlbW91bnQscncgL29wdFxuJwogICAgICAgICJjYXQgPiAvb3B0L25hYy1jbHVzdGVyLW1hcC9j
>> "%B64F%" echo(b25maWcubG9jYWwgPDwnTkFDRU9GJ1xuIgogICAgICAgICsgYm9keSArCiAgICAgICAgJ05BQ0VP
>> "%B64F%" echo(RlxuJwogICAgICAgICdzaCAvb3B0L25hYy1jbHVzdGVyLW1hcC9jbHVzdGVyLXJ1bi5zaCBpbml0
>> "%B64F%" echo(LWNwIC9vcHQvbmFjLWNsdXN0ZXItbWFwXG4nCiAgICAgICAgJ2VjaG8gIj09PSBjb25maWcubG9j
>> "%B64F%" echo(YWwgd3JpdHRlbiA9PT0iXG4nCiAgICAgICAgJ2NhdCAvb3B0L25hYy1jbHVzdGVyLW1hcC9jb25m
>> "%B64F%" echo(aWcubG9jYWxcbicKICAgICAgICAnZWNobyAiPT09IGVmZmVjdGl2ZSAvdG1wL25hY3UwNi1jcGFs
>> "%B64F%" echo(dCA9PT0iXG4nCiAgICAgICAgJ2NhdCAvdG1wL25hY3UwNi1jcGFsdCAyPi9kZXYvbnVsbCB8fCBl
>> "%B64F%" echo(Y2hvICIobm90IGdlbmVyYXRlZCAtIHJlY29ubmVjdCBDYXJQbGF5KSJcbicKICAgICkKCgpkZWYg
>> "%B64F%" echo(dmlld19zY3JpcHQoKToKICAgIHJldHVybiBjaGVja192ZXJzaW9uX3NjcmlwdCgpICsgKAogICAg
>> "%B64F%" echo(ICAgICdlY2hvICI9PT0gY29uZmlnLmxvY2FsID09PSJcbicKICAgICAgICAnY2F0IC9vcHQvbmFj
>> "%B64F%" echo(LWNsdXN0ZXItbWFwL2NvbmZpZy5sb2NhbCAyPi9kZXYvbnVsbCB8fCBlY2hvICIoYWJzZW50IC0g
>> "%B64F%" echo(cnVubmluZyBkZWZhdWx0cykiXG4nCiAgICAgICAgJ2VjaG8gIj09PSBlZmZlY3RpdmUgL3RtcC9u
>> "%B64F%" echo(YWN1MDYtY3BhbHQgPT09IlxuJwogICAgICAgICdjYXQgL3RtcC9uYWN1MDYtY3BhbHQgMj4vZGV2
>> "%B64F%" echo(L251bGwgfHwgZWNobyAiKGFic2VudCkiXG4nCiAgICApCgoKZGVmIHJlc2V0X3NjcmlwdCgpOgog
>> "%B64F%" echo(ICAgcmV0dXJuICgKICAgICAgICAnc2V0IC1lXG4nCiAgICAgICAgJ21vdW50IC1vIHJlbW91bnQs
>> "%B64F%" echo(cncgL29wdFxuJwogICAgICAgICdybSAtZiAvb3B0L25hYy1jbHVzdGVyLW1hcC9jb25maWcubG9j
>> "%B64F%" echo(YWxcbicKICAgICAgICAnc2ggL29wdC9uYWMtY2x1c3Rlci1tYXAvY2x1c3Rlci1ydW4uc2ggaW5p
>> "%B64F%" echo(dC1jcCAvb3B0L25hYy1jbHVzdGVyLW1hcFxuJwogICAgICAgICdlY2hvICJjb25maWcubG9jYWwg
>> "%B64F%" echo(cmVtb3ZlZCwgYmFjayB0byBkZWZhdWx0cy4iXG4nCiAgICAgICAgJ2VjaG8gIj09PSBlZmZlY3Rp
>> "%B64F%" echo(dmUgL3RtcC9uYWN1MDYtY3BhbHQgPT09IlxuJwogICAgICAgICdjYXQgL3RtcC9uYWN1MDYtY3Bh
>> "%B64F%" echo(bHQgMj4vZGV2L251bGwgfHwgZWNobyAiKG5vdCBnZW5lcmF0ZWQgLSByZWNvbm5lY3QgQ2FyUGxh
>> "%B64F%" echo(eSkiXG4nCiAgICApCgoKQlVJTERfVEFHID0gInYyLTIwMjYtMTItMjIgKGRlZmF1bHQgcHc9ODAw
>> "%B64F%" echo(IHBoPTQ4MCkiCgoKZGVmIG1haW4oKToKICAgIHByaW50KCI9IiAqIDYyKQogICAgcHJpbnQoIiBO
>> "%B64F%" echo(QUMgMDYgQ2x1c3RlciBDbGFyaXR5IC0gcHcvcGggb25lLWNsaWNrICBbJXNdIiAlIEJVSUxEX1RB
>> "%B64F%" echo(RykKICAgIHByaW50KCI9IiAqIDYyKQogICAgcHJpbnQoIiBCZWZvcmUgcnVubmluZzogY29ubmVj
>> "%B64F%" echo(dCB0aGlzIFBDIHRvIHRoZSBoZWFkIHVuaXQgV2lGaS4iKQogICAgcHJpbnQoKQogICAgcHJpbnQo
>> "%B64F%" echo(IiBDaG9vc2UgY29udGVudCBwcm9maWxlIChwdy9waCA9IHBoeXNpY2FsIHNpemUgaW4gbW07IikK
>> "%B64F%" echo(ICAgIHByaW50KCIgQklHR0VSID0gbG93ZXIgUFBJID0gc21hbGxlciB0ZXh0ID0gTU9SRSBtYXAg
>> "%B64F%" echo(c2hvd24pOiIpCiAgICBwcmludCgiICAgMSAgTU9SRSAgICAgIHB3PTgwMCBwaD00ODAgIChzbWFs
>> "%B64F%" echo(bGVyIHRleHQsIG1vcmUgbWFwKSAgPC0tIGRlZmF1bHQiKQogICAgcHJpbnQoIiAgIDIgIEVWRU4g
>> "%B64F%" echo(TU9SRSBwdz05NjAgcGg9NTc2ICAoc21hbGwgdGV4dCwgbG90cyBvZiBtYXApIikKICAgIHByaW50
>> "%B64F%" echo(KCIgICAzICBNQVggICAgICAgcHc9MTA4MCBwaD02NDggKHNtYWxsZXN0IHRleHQsIG1vc3QgbWFw
>> "%B64F%" echo(KSIpCiAgICBwcmludCgiICAgNCAgVmlldyBjdXJyZW50IGNvbmZpZyIpCiAgICBwcmludCgiICAg
>> "%B64F%" echo(NSAgRGlzYWJsZSAmIHJlc2V0IChkZWxldGUgY29uZmlnLmxvY2FsLCBiYWNrIHRvIGRlZmF1bHRz
>> "%B64F%" echo(KSIpCiAgICBwcmludCgpCiAgICB0cnk6CiAgICAgICAgY2hvaWNlID0gaW5wdXQoIiBFbnRlciAx
>> "%B64F%" echo(LTUgKEVudGVyPTEpOiAiKS5zdHJpcCgpIG9yICIxIgogICAgZXhjZXB0IEVPRkVycm9yOgogICAg
>> "%B64F%" echo(ICAgIGNob2ljZSA9ICIxIgogICAgaWYgY2hvaWNlIG5vdCBpbiAoIjEiLCAiMiIsICIzIiwgIjQi
>> "%B64F%" echo(LCAiNSIpOgogICAgICAgIHByaW50KCIgWyFdIEludmFsaWQgY2hvaWNlIikKICAgICAgICBzeXMu
>> "%B64F%" echo(ZXhpdCgxKQoKICAgIGhvc3RzID0gZGV0ZWN0X2dhdGV3YXkoKQogICAgZGVmYXVsdCA9IGhvc3Rz
>> "%B64F%" echo(WzBdIGlmIGhvc3RzIGVsc2UgIiIKICAgIHRyeToKICAgICAgICBpbnAgPSBpbnB1dCgiIEhlYWQg
>> "%B64F%" echo(dW5pdCBJUCAoYXV0by1kZXRlY3RlZCBhZnRlciBjb25uZWN0aW5nIGhvdHNwb3QsIEVudGVyIHRv
>> "%B64F%" echo(IGNvbmZpcm0pICVzOiAiCiAgICAgICAgICAgICAgICAgICAgJSAoIlslc10iICUgZGVmYXVsdCBp
>> "%B64F%" echo(ZiBkZWZhdWx0IGVsc2UgIiIpKS5zdHJpcCgpCiAgICBleGNlcHQgRU9GRXJyb3I6CiAgICAgICAg
>> "%B64F%" echo(aW5wID0gIiIKICAgIGhvc3QgPSBpbnAgb3IgZGVmYXVsdAogICAgaWYgbm90IGhvc3Q6CiAgICAg
>> "%B64F%" echo(ICAgcHJpbnQoIiBbIV0gTm8gSVAgZGV0ZWN0ZWQuIEVudGVyIGl0IG1hbnVhbGx5IChlLmcuIDE5
>> "%B64F%" echo(Mi4xNjguNDMuMSkiKQogICAgICAgIHN5cy5leGl0KDEpCgogICAgdHJ5OgogICAgICAgIHB3ID0g
>> "%B64F%" echo(aW5wdXQoIiBTU0ggcGFzc3dvcmQgKG9wZW4tbXktbmFjIGlzIHBhc3N3b3JkbGVzcywgRW50ZXIg
>> "%B64F%" echo(dG8gc2tpcCk6ICIpLnN0cmlwKCkgb3IgTm9uZQogICAgZXhjZXB0IEVPRkVycm9yOgogICAgICAg
>> "%B64F%" echo(IHB3ID0gTm9uZQoKICAgIHByaW50KCkKICAgIHByaW50KCJbKl0gQ29ubmVjdGluZyB0byAlcyAu
>> "%B64F%" echo(Li4iICUgaG9zdCkKICAgIHIgPSBSZW1vdGUoaG9zdCwgcGFzc3dvcmQ9cHcpCiAgICB0cnk6CiAg
>> "%B64F%" echo(ICAgICAgci5vcGVuKCkKICAgIGV4Y2VwdCBFeGNlcHRpb24gYXMgZToKICAgICAgICBwcmludCgi
>> "%B64F%" echo(WyFdIENvbm5lY3QgZmFpbGVkOiAlcyIgJSBlKQogICAgICAgIHN5cy5leGl0KDIpCgogICAgdHJ5
>> "%B64F%" echo(OgogICAgICAgIGlmIGNob2ljZSBpbiAoIjEiLCAiMiIsICIzIik6CiAgICAgICAgICAgIHNjcmlw
>> "%B64F%" echo(dCA9IGFwcGx5X3NjcmlwdChjaG9pY2UpCiAgICAgICAgZWxpZiBjaG9pY2UgPT0gIjQiOgogICAg
>> "%B64F%" echo(ICAgICAgICBzY3JpcHQgPSB2aWV3X3NjcmlwdCgpCiAgICAgICAgZWxzZToKICAgICAgICAgICAg
>> "%B64F%" echo(c2NyaXB0ID0gcmVzZXRfc2NyaXB0KCkKICAgICAgICByYywgb3V0LCBlcnIgPSByLnJ1bihzY3Jp
>> "%B64F%" echo(cHQpCiAgICAgICAgaWYgb3V0LnN0cmlwKCk6CiAgICAgICAgICAgIHByaW50KG91dC5yc3RyaXAo
>> "%B64F%" echo(KSkKICAgICAgICBpZiBlcnIuc3RyaXAoKToKICAgICAgICAgICAgcHJpbnQoIltzdGRlcnJdICIg
>> "%B64F%" echo(KyBlcnIucnN0cmlwKCkpCiAgICAgICAgcHJpbnQoKQogICAgICAgIGlmIHJjID09IDA6CiAgICAg
>> "%B64F%" echo(ICAgICAgIGlmIGNob2ljZSBpbiAoIjEiLCAiMiIsICIzIik6CiAgICAgICAgICAgICAgICBwcmlu
>> "%B64F%" echo(dCgiW09LXSBXcml0dGVuIHByb2ZpbGUgJXMgKCVzKS4iICUgKGNob2ljZSwgUFJPRklMRVNbY2hv
>> "%B64F%" echo(aWNlXVsyXSkpCiAgICAgICAgICAgICAgICBwcmludCgiW09LXSBOb3cgdW5wbHVnL3JlcGx1ZyBp
>> "%B64F%" echo(UGhvbmUgKHJlY29ubmVjdCBDYXJQbGF5KSB0byBhcHBseSAtIG5vIHJlYm9vdCBuZWVkZWQuIikK
>> "%B64F%" echo(ICAgICAgICAgICAgZWxpZiBjaG9pY2UgPT0gIjUiOgogICAgICAgICAgICAgICAgcHJpbnQoIltP
>> "%B64F%" echo(S10gUmVzZXQgdG8gZGVmYXVsdHMuIFVucGx1Zy9yZXBsdWcgaVBob25lIHRvIGFwcGx5LiIpCiAg
>> "%B64F%" echo(ICAgICAgICAgIGVsc2U6CiAgICAgICAgICAgICAgICBwcmludCgiW09LXSBBYm92ZSBpcyB0aGUg
>> "%B64F%" echo(Y3VycmVudCBjb25maWcuIikKICAgICAgICBlbHNlOgogICAgICAgICAgICBwcmludCgiWyFdIENv
>> "%B64F%" echo(bW1hbmQgcmV0dXJuZWQgJWQuIFNjcmVlbnNob3QgdGhlIG91dHB1dCBhYm92ZSBhbmQgc2VuZCBp
>> "%B64F%" echo(dCB0byBtZS4iICUgcmMpCiAgICBmaW5hbGx5OgogICAgICAgIHIuY2xvc2UoKQoKCmlmIF9fbmFt
>> "%B64F%" echo(ZV9fID09ICJfX21haW5fXyI6CiAgICBtYWluKCkK
powershell -NoProfile -ExecutionPolicy Bypass -Command "$b=[IO.File]::ReadAllText('%B64F%') -replace '\s',''; [IO.File]::WriteAllBytes('%PYF%',[Convert]::FromBase64String($b))"
if not exist "%PYF%" (
  echo  [ERROR] decode failed.
  pause
  exit /b 1
)
echo  Using Python: %PY%
echo.
%PY% "%PYF%" %*
echo.
del "%B64F%" >nul 2>&1
del "%PYF%" >nul 2>&1
echo  ============================================================
echo   Done. Press any key to close.
echo  ============================================================
echo.
pause
