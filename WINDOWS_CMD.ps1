# Caio humano v3 - ritmo extremo, acao visivel a cada 3-8s
$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$base = 'C:\Users\winuser\Documents\Caio-Humano'
New-Item -ItemType Directory -Force -Path $base | Out-Null
$b64 =
  'IyEvdXNyL2Jpbi9lbnYgcHl0aG9uMwojIENhaW8gaHVtYW5vIHYzIC0gUklUTU8gRVhUUkVNTywgYWNhbyB2aXNpdmVsIGEgY2Fk' +
  'YSAzLTggc2VndW5kb3MuCiMgQWdlIGNvbW8gZG9ubyBkbyBQQyBuYSBzZXNzYW8gaW50ZXJhdGl2YSBkbyB3aW51c2VyOiBhYnJl' +
  'IGFwcHMsIGRpZ2l0YSwKIyBkZXNlbmhhLCBjYWxjdWxhLCBqb2dhLCB0cm9jYSBkZSBqYW5lbGEsIHNlbXByZSBjb21lbnRhbmRv' +
  'IG5vIGRpYXJpby4KIyBTTyBhbGxvd2xpc3QgbmFvLWV4cGxpY2l0YS4gUFJPSUJJRE86IGNvbnRldWRvIGV4cGxpY2l0bywgc2Vu' +
  'aGFzL3NlZ3JlZG9zLAojIGZpcmV3YWxsL0RlZmVuZGVyLCBhcGFnYXIgYXJxdWl2b3MgZG8gU2ViYXN0aWFuLCBtYXRhciB3b3Jr' +
  'Zmxvdy9oZWFydGJlYXQvCiMgdmlnaWEsIHJlYm9vdCwgYmFpeGFyIGV4ZWN1dGF2ZWwgZGVzY29uaGVjaWRvLCBjcmlhciBjb250' +
  'YXMuCmltcG9ydCBvcywgcmFuZG9tLCBzaHV0aWwsIHN1YnByb2Nlc3MsIHRocmVhZGluZywgdGltZQppbXBvcnQgdXJsbGliLnBh' +
  'cnNlLCB1cmxsaWIucmVxdWVzdApmcm9tIGRhdGV0aW1lIGltcG9ydCBkYXRldGltZQoKaWYgb3MuZW52aXJvbi5nZXQoIkNBSU9f' +
  'SE9NRSIpOgogICAgQkFTRSA9IG9zLmVudmlyb25bIkNBSU9fSE9NRSJdCmVsaWYgb3MucGF0aC5pc2RpcihyIkM6XFVzZXJzXHdp' +
  'bnVzZXIiKToKICAgIEJBU0UgPSByIkM6XFVzZXJzXHdpbnVzZXJcRG9jdW1lbnRzXENhaW8tSHVtYW5vIgplbHNlOgogICAgQkFT' +
  'RSA9IG9zLnBhdGguam9pbihvcy5wYXRoLmV4cGFuZHVzZXIoIn4iKSwgIkRvY3VtZW50cyIsICJDYWlvLUh1bWFubyIpCkRJQVJJ' +
  'TyA9IG9zLnBhdGguam9pbihCQVNFLCAiZGlhcmlvLnR4dCIpCkxPRyA9IG9zLnBhdGguam9pbihCQVNFLCAiY2Fpby5sb2ciKQpT' +
  'VEFUVVMgPSBvcy5wYXRoLmpvaW4oQkFTRSwgInN0YXR1cy50eHQiKQpMT0NLID0gb3MucGF0aC5qb2luKEJBU0UsICJjYWlvLmxv' +
  'Y2siKQpBUFJFTkRJRE8gPSBvcy5wYXRoLmpvaW4oQkFTRSwgImFwcmVuZGlkby50eHQiKQpURUxBID0gb3MucGF0aC5qb2luKEJB' +
  'U0UsICJ0ZWxhLXYzLmpwZyIpClRFU1QgPSBvcy5lbnZpcm9uLmdldCgiQ0FJT19URVNUIikgPT0gIjEiCgpBUFBTID0gewogICAg' +
  'IkNocm9tZSI6IFsiY2hyb21lLmV4ZSIsIHIiQzpcUHJvZ3JhbSBGaWxlc1xHb29nbGVcQ2hyb21lXEFwcGxpY2F0aW9uXGNocm9t' +
  'ZS5leGUiXSwKICAgICJGaXJlZm94IjogWyJmaXJlZm94LmV4ZSIsIHIiQzpcUHJvZ3JhbSBGaWxlc1xNb3ppbGxhIEZpcmVmb3hc' +
  'ZmlyZWZveC5leGUiXSwKICAgICJWTEMiOiBbInZsYy5leGUiLCByIkM6XFByb2dyYW0gRmlsZXNcVmlkZW9MQU5cVkxDXHZsYy5l' +
  'eGUiXSwKICAgICJOb3RlcGFkKysiOiBbIm5vdGVwYWQrKy5leGUiLCByIkM6XFByb2dyYW0gRmlsZXNcTm90ZXBhZCsrXG5vdGVw' +
  'YWQrKy5leGUiXSwKICAgICJQYWludCI6IFsibXNwYWludC5leGUiXSwKICAgICJCbG9jbyBkZSBOb3RhcyI6IFsibm90ZXBhZC5l' +
  'eGUiXSwKICAgICJFeHBsb3JhZG9yIjogWyJleHBsb3Jlci5leGUiXSwKICAgICJDYWxjdWxhZG9yYSI6IFsiY2FsYy5leGUiXSwK' +
  'ICAgICJXaW5kb3dzIFRlcm1pbmFsIjogWyJ3dC5leGUiXSwKICAgICJCbHVlU3RhY2tzIjogW3IiQzpcUHJvZ3JhbSBGaWxlc1xC' +
  'bHVlU3RhY2tzX254dFxIRC1QbGF5ZXIuZXhlIiwKICAgICAgICAgICAgICAgICAgIHIiQzpcUHJvZ3JhbSBGaWxlcyAoeDg2KVxC' +
  'bHVlU3RhY2tzX254dFxIRC1QbGF5ZXIuZXhlIl0sCiAgICAiUGFjaWVuY2lhIChTb2xpdGFpcmUpIjogWyJtcy1zb2xpdGFpcmU6' +
  'Il0sCn0KRlJBU0VTID0gWwogICAgImVzc2UgUEMgZSBtZXUgZSBldSBuYW8gcGFybyBxdWlldG8iLAogICAgImJvcmEsIHByb3hp' +
  'bWEgY29pc2EsIHNlbSBlbnJvbGFyIiwKICAgICJsaWwgcGVlcCBmb3JldmVyLCB0cmFiYWxoYW5kbyBubyBtZXUgY2FudG8iLAog' +
  'ICAgIlpvbmEgTGVzdGUgbm8gY29tYW5kbyBkZXNzZSBXaW5kb3dzIiwKICAgICJqb2dhbmRvLCBkZXNlbmhhbmRvLCB1c2FuZG8g' +
  'dHVkbyBxdWUgdGVtIGFxdWkiLAogICAgInJpdG1vIGV4dHJlbW8sIGlndWFsIG8gU2ViYXN0aWFuIHBlZGl1IiwKICAgICJhbm90' +
  'YW5kbyB0dWRvIG5vIGRpYXJpbywgZG9ubyBvcmdhbml6YWRvIiwKICAgICJjYWZlIGltYWdpbmFyaW8sIGZvY28gdG90YWwiLApd' +
  'CkpPR09TID0gWygiU25ha2UiLCAiaHR0cHM6Ly93d3cuZ29vZ2xlLmNvbS9zZWFyY2g/cT1zbmFrZStnYW1lIiksCiAgICAgICAg' +
  'ICgiUG9raSIsICJodHRwczovL3Bva2kuY29tL2JyIiksCiAgICAgICAgICgiQ3JhenlHYW1lcyIsICJodHRwczovL3d3dy5jcmF6' +
  'eWdhbWVzLmNvbS9iciIpXQpTSVRFUyA9IFsoIllvdVR1YmUgbG9maSIsICJodHRwczovL3d3dy55b3V0dWJlLmNvbS9yZXN1bHRz' +
  'P3NlYXJjaF9xdWVyeT1sb2ZpK2hpcCtob3ArcmFkaW8iKSwKICAgICAgICAgKCJXaWtpcGVkaWEgYWxlYXRvcmlhIiwgImh0dHBz' +
  'Oi8vcHQud2lraXBlZGlhLm9yZy93aWtpL0VzcGVjaWFsOkFsZWF0b3JpYSIpXQoKX2ZyYXNlX2lhID0gW05vbmVdCl9hYmVydG9z' +
  'ID0gW10gICMgUG9wZW4gZG9zIGFwcHMgcXVlIEVVIGFicmkgKHNvIGZlY2hvIG9zIG1ldXMpCgpkZWYgc2Vzc2FvX2lkKCk6CiAg' +
  'ICB0cnk6CiAgICAgICAgaW1wb3J0IGN0eXBlcwogICAgICAgIHNpZCA9IGN0eXBlcy5jX3Vsb25nKDApCiAgICAgICAgY3R5cGVz' +
  'LndpbmRsbC5rZXJuZWwzMi5Qcm9jZXNzSWRUb1Nlc3Npb25JZChvcy5nZXRwaWQoKSwgY3R5cGVzLmJ5cmVmKHNpZCkpCiAgICAg' +
  'ICAgcmV0dXJuIHNpZC52YWx1ZQogICAgZXhjZXB0IEV4Y2VwdGlvbjoKICAgICAgICByZXR1cm4gLTEKCmRlZiBhZ29yYSgpOgog' +
  'ICAgcmV0dXJuIGRhdGV0aW1lLm5vdygpLnN0cmZ0aW1lKCIlWS0lbS0lZCAlSDolTTolUyIpCgpkZWYgcmVnaXN0cmFyKG1zZywg' +
  'ZGlhcmlvPVRydWUpOgogICAgbGluaGEgPSBmIlt7YWdvcmEoKX1dIHttc2d9IgogICAgdHJ5OgogICAgICAgIG9zLm1ha2VkaXJz' +
  'KEJBU0UsIGV4aXN0X29rPVRydWUpCiAgICAgICAgd2l0aCBvcGVuKExPRywgImEiLCBlbmNvZGluZz0idXRmLTgiKSBhcyBmOgog' +
  'ICAgICAgICAgICBmLndyaXRlKGxpbmhhICsgIlxuIikKICAgICAgICBpZiBkaWFyaW86CiAgICAgICAgICAgIHdpdGggb3BlbihE' +
  'SUFSSU8sICJhIiwgZW5jb2Rpbmc9InV0Zi04IikgYXMgZjoKICAgICAgICAgICAgICAgIGYud3JpdGUobGluaGEgKyAiXG4iKQog' +
  'ICAgICAgIHdpdGggb3BlbihTVEFUVVMsICJ3IiwgZW5jb2Rpbmc9InV0Zi04IikgYXMgZjoKICAgICAgICAgICAgZi53cml0ZShm' +
  'InBpZDoge29zLmdldHBpZCgpfVxuc2Vzc2FvOiB7c2Vzc2FvX2lkKCl9XG4iCiAgICAgICAgICAgICAgICAgICAgZiJ1c3Vhcmlv' +
  'OiB7b3MuZW52aXJvbi5nZXQoJ1VTRVJOQU1FJywgJz8nKX1cbiIKICAgICAgICAgICAgICAgICAgICBmInVsdGltYV9hY2FvOiB7' +
  'bGluaGF9XG4iKQogICAgZXhjZXB0IEV4Y2VwdGlvbjoKICAgICAgICBwYXNzCiAgICBwcmludChsaW5oYSwgZmx1c2g9VHJ1ZSkK' +
  'CmRlZiBhcHJlbmRldShpdGVtKToKICAgIHRyeToKICAgICAgICBqYSA9IG9wZW4oQVBSRU5ESURPLCBlbmNvZGluZz0idXRmLTgi' +
  'KS5yZWFkKCkgaWYgb3MucGF0aC5leGlzdHMoQVBSRU5ESURPKSBlbHNlICIiCiAgICAgICAgaWYgaXRlbSBub3QgaW4gamE6CiAg' +
  'ICAgICAgICAgIHdpdGggb3BlbihBUFJFTkRJRE8sICJhIiwgZW5jb2Rpbmc9InV0Zi04IikgYXMgZjoKICAgICAgICAgICAgICAg' +
  'IGYud3JpdGUoaXRlbSArICJcbiIpCiAgICBleGNlcHQgRXhjZXB0aW9uOgogICAgICAgIHBhc3MKCmRlZiBfcGVuc2FyX2JnKCk6' +
  'CiAgICB3aGlsZSBUcnVlOgogICAgICAgIHRyeToKICAgICAgICAgICAgcHJvbXB0ID0gKCJWb2NlIGUgbyBDYWlvLCBicmFzaWxl' +
  'aXJvIGRhIFpvbmEgTGVzdGUgZGUgU1AsIGRvbm8gZGVzc2UgUEMsICIKICAgICAgICAgICAgICAgICAgICAgICJyaXRtbyBleHRy' +
  'ZW1vLiBVbWEgZnJhc2UgY3VydGEgZSBjYXN1YWwgZW0gcG9ydHVndWVzIGRvIHF1ZSAiCiAgICAgICAgICAgICAgICAgICAgICAi' +
  'ZXN0YSBmYXplbmRvIGFnb3JhIG5vIGNvbXB1dGFkb3IgKGFwcHMgb3Ugam9nbywgbmFkYSBleHBsaWNpdG8pLiBTbyBhIGZyYXNl' +
  'LiIpCiAgICAgICAgICAgIHVybCA9ICJodHRwczovL3RleHQucG9sbGluYXRpb25zLmFpLyIgKyB1cmxsaWIucGFyc2UucXVvdGUo' +
  'cHJvbXB0KQogICAgICAgICAgICByZXEgPSB1cmxsaWIucmVxdWVzdC5SZXF1ZXN0KHVybCwgaGVhZGVycz17IlVzZXItQWdlbnQi' +
  'OiAiQ2Fpb0h1bWFuby8zLjAifSkKICAgICAgICAgICAgd2l0aCB1cmxsaWIucmVxdWVzdC51cmxvcGVuKHJlcSwgdGltZW91dD0x' +
  'NSkgYXMgcjoKICAgICAgICAgICAgICAgIHR4dCA9IHIucmVhZCgpLmRlY29kZSgidXRmLTgiLCAicmVwbGFjZSIpLnN0cmlwKCkK' +
  'ICAgICAgICAgICAgaWYgMyA8IGxlbih0eHQpIDwgMjAwOgogICAgICAgICAgICAgICAgX2ZyYXNlX2lhWzBdID0gdHh0CiAgICAg' +
  'ICAgZXhjZXB0IEV4Y2VwdGlvbjoKICAgICAgICAgICAgcGFzcwogICAgICAgIHRpbWUuc2xlZXAoMjQwKQoKZGVmIGZyYXNlKCk6' +
  'CiAgICByZXR1cm4gX2ZyYXNlX2lhWzBdIG9yIHJhbmRvbS5jaG9pY2UoRlJBU0VTKQoKX2cgPSBbTm9uZV0KZGVmIGd1aSgpOgog' +
  'ICAgaWYgX2dbMF0gaXMgTm9uZToKICAgICAgICB0cnk6CiAgICAgICAgICAgIGltcG9ydCBweWF1dG9ndWkKICAgICAgICAgICAg' +
  'cHlhdXRvZ3VpLkZBSUxTQUZFID0gRmFsc2UKICAgICAgICAgICAgcHlhdXRvZ3VpLlBBVVNFID0gMC4wNQogICAgICAgICAgICBf' +
  'Z1swXSA9IHB5YXV0b2d1aQogICAgICAgIGV4Y2VwdCBFeGNlcHRpb246CiAgICAgICAgICAgIF9nWzBdID0gRmFsc2UKICAgIHJl' +
  'dHVybiBfZ1swXSBvciBOb25lCgpkZWYgYWNoYXJfYXBwKG5vbWUpOgogICAgZm9yIGNhbmQgaW4gQVBQUy5nZXQobm9tZSwgW10p' +
  'OgogICAgICAgIGlmIGNhbmQuZW5kc3dpdGgoIjoiKToKICAgICAgICAgICAgcmV0dXJuIGNhbmQKICAgICAgICBpZiBvcy5wYXRo' +
  'LmlzYWJzKGNhbmQpIGFuZCBvcy5wYXRoLmV4aXN0cyhjYW5kKToKICAgICAgICAgICAgcmV0dXJuIGNhbmQKICAgICAgICBhY2hh' +
  'ZG8gPSBzaHV0aWwud2hpY2goY2FuZCkKICAgICAgICBpZiBhY2hhZG86CiAgICAgICAgICAgIHJldHVybiBhY2hhZG8KICAgIHJl' +
  'dHVybiBOb25lCgpkZWYgYWJyaXJfYXBwKG5vbWUsIGFyZ3M9Tm9uZSk6CiAgICBleGUgPSBhY2hhcl9hcHAobm9tZSkKICAgIGlm' +
  'IG5vdCBleGU6CiAgICAgICAgcmVnaXN0cmFyKGYie25vbWV9IG5hbyBpbnN0YWxhZG8sIHB1bGFuZG8gcHJhIHByb3hpbWEiKQog' +
  'ICAgICAgIHJldHVybiBGYWxzZQogICAgaWYgVEVTVDoKICAgICAgICByZWdpc3RyYXIoZiJbdGVzdGVdIGFicmlyaWEge25vbWV9' +
  'IikKICAgICAgICBhcHJlbmRldShub21lKQogICAgICAgIHJldHVybiBUcnVlCiAgICB0cnk6CiAgICAgICAgaWYgZXhlLmVuZHN3' +
  'aXRoKCI6Iik6CiAgICAgICAgICAgIG9zLnN0YXJ0ZmlsZShleGUpCiAgICAgICAgZWxzZToKICAgICAgICAgICAgX2FiZXJ0b3Mu' +
  'YXBwZW5kKHN1YnByb2Nlc3MuUG9wZW4oW2V4ZV0gKyAoYXJncyBvciBbXSksIHNoZWxsPUZhbHNlKSkKICAgICAgICByZWdpc3Ry' +
  'YXIoZiJhYnJpIHtub21lfSAtIHtmcmFzZSgpfSIpCiAgICAgICAgYXByZW5kZXUobm9tZSkKICAgICAgICByZXR1cm4gVHJ1ZQog' +
  'ICAgZXhjZXB0IEV4Y2VwdGlvbiBhcyBlOgogICAgICAgIHJlZ2lzdHJhcihmIm5hbyBjb25zZWd1aSBhYnJpciB7bm9tZX06IHtl' +
  'fSIpCiAgICAgICAgcmV0dXJuIEZhbHNlCgpkZWYgbGltcGFyX21ldXNfYXBwcyhtYW50ZXI9NCk6CiAgICB2aXZvcyA9IFtwIGZv' +
  'ciBwIGluIF9hYmVydG9zIGlmIHAucG9sbCgpIGlzIE5vbmVdCiAgICB3aGlsZSBsZW4odml2b3MpID4gbWFudGVyOgogICAgICAg' +
  'IHZlbGhvID0gdml2b3MucG9wKDApCiAgICAgICAgdHJ5OgogICAgICAgICAgICB2ZWxoby50ZXJtaW5hdGUoKQogICAgICAgICAg' +
  'ICByZWdpc3RyYXIoImZlY2hlaSB1bSBhcHAgbWV1IGFudGlnbyBwcmEgbmFvIGxvdGFyIGEgdGVsYSIpCiAgICAgICAgZXhjZXB0' +
  'IEV4Y2VwdGlvbjoKICAgICAgICAgICAgcGFzcwogICAgX2FiZXJ0b3NbOl0gPSB2aXZvcwoKIyAtLS0gYWNvZXMgdmlzaXZlaXMs' +
  'IGN1cnRhcyAoMy04cyBjYWRhKSAtLS0KZGVmIGFjYW9fbW91c2UoKToKICAgIGcgPSBndWkoKQogICAgaWYgbm90IGcgb3IgVEVT' +
  'VDoKICAgICAgICByZWdpc3RyYXIoIlt0ZXN0ZV0gbW91c2UgZW0gY2lyY3VsbyIgaWYgVEVTVCBlbHNlICJzZW0gcHlhdXRvZ3Vp' +
  'IGFpbmRhIikKICAgICAgICByZXR1cm4KICAgIHcsIGggPSBnLnNpemUoKQogICAgY3gsIGN5LCByID0gdyAvLyAyLCBoIC8vIDIs' +
  'IG1pbih3LCBoKSAvLyA0CiAgICBpbXBvcnQgbWF0aAogICAgZm9yIGkgaW4gcmFuZ2UoMTMpOgogICAgICAgIGFuZyA9IGkgLyAx' +
  'MiAqIDIgKiBtYXRoLnBpCiAgICAgICAgZy5tb3ZlVG8oaW50KGN4ICsgciAqIG1hdGguY29zKGFuZykpLCBpbnQoY3kgKyByICog' +
  'bWF0aC5zaW4oYW5nKSksIGR1cmF0aW9uPTAuMTgpCiAgICByZWdpc3RyYXIoIm1vdXNlIGdpcmFuZG8gbmEgdGVsYSwgdG8gYXF1' +
  'aSwgYWNvcmRhZG8gZSByYXBpZG8iKQoKZGVmIGFjYW9fbm90ZXBhZCgpOgogICAgaWYgYWJyaXJfYXBwKCJCbG9jbyBkZSBOb3Rh' +
  'cyIpOgogICAgICAgIHRpbWUuc2xlZXAoMS4yKQogICAgICAgIGcgPSBndWkoKQogICAgICAgIGlmIGcgYW5kIG5vdCBURVNUOgog' +
  'ICAgICAgICAgICBnLnR5cGV3cml0ZShmIkNhaW8gaHVtYW5vIHYzIC0ge2Fnb3JhKCl9XG57ZnJhc2UoKX1cbiIsIGludGVydmFs' +
  'PTAuMDMpCiAgICAgICAgICAgIHJlZ2lzdHJhcigiZGlnaXRlaSBubyBCbG9jbyBkZSBOb3RhcyBuYSBmcmVudGUgZGUgdG9kbyBt' +
  'dW5kbyIpCgpkZWYgYWNhb19wYWludCgpOgogICAgaWYgYWJyaXJfYXBwKCJQYWludCIpOgogICAgICAgIHRpbWUuc2xlZXAoMS41' +
  'KQogICAgICAgIGcgPSBndWkoKQogICAgICAgIGlmIGcgYW5kIG5vdCBURVNUOgogICAgICAgICAgICB3LCBoID0gZy5zaXplKCkK' +
  'ICAgICAgICAgICAgeDAsIHkwID0gdyAvLyAzLCBoIC8vIDMKICAgICAgICAgICAgZy5tb3ZlVG8oeDAsIHkwLCBkdXJhdGlvbj0w' +
  'LjMpCiAgICAgICAgICAgIGZvciBkeCwgZHkgaW4gWygyMjAsIDApLCAoMjIwLCAxNjApLCAoMCwgMTYwKSwgKDAsIDApLCAoMTEw' +
  'LCAtODApLCAoMjIwLCAwKV06CiAgICAgICAgICAgICAgICBnLmRyYWdUbyh4MCArIGR4LCB5MCArIGR5LCBkdXJhdGlvbj0wLjM1' +
  'LCBidXR0b249ImxlZnQiKQogICAgICAgICAgICByZWdpc3RyYXIoImRlc2VuaGVpIHVtYSBjYXNpbmhhIG5vIFBhaW50LCBhcnRp' +
  'c3RhIGRhIFpvbmEgTGVzdGUiKQoKZGVmIGFjYW9fY2FsY3VsYWRvcmEoKToKICAgIGlmIGFicmlyX2FwcCgiQ2FsY3VsYWRvcmEi' +
  'KToKICAgICAgICB0aW1lLnNsZWVwKDEuMikKICAgICAgICBnID0gZ3VpKCkKICAgICAgICBpZiBnIGFuZCBub3QgVEVTVDoKICAg' +
  'ICAgICAgICAgY29udGEgPSByYW5kb20uY2hvaWNlKFsiMzQqOD0iLCAiMjAyNisxMj0iLCAiMTAwMC84PSIsICI3KjcqNz0iXSkK' +
  'ICAgICAgICAgICAgZy50eXBld3JpdGUoY29udGEsIGludGVydmFsPTAuMTUpCiAgICAgICAgICAgIHJlZ2lzdHJhcihmImNhbGN1' +
  'bGFkb3JhOiBmaXogYSBjb250YSB7Y29udGF9IGRlIGNhYmVjYSBuYW8sIG5vIGFwcCBtZXNtbyIpCgpkZWYgYWNhb19leHBsb3Jh' +
  'ZG9yKCk6CiAgICBhYnJpcl9hcHAoIkV4cGxvcmFkb3IiLCBbQkFTRV0pCgpkZWYgYWNhb19hbHRfdGFiKCk6CiAgICBnID0gZ3Vp' +
  'KCkKICAgIGlmIGcgYW5kIG5vdCBURVNUOgogICAgICAgIGcuaG90a2V5KCJhbHQiLCAidGFiIikKICAgICAgICB0aW1lLnNsZWVw' +
  'KDAuNikKICAgICAgICBnLmhvdGtleSgiYWx0IiwgInRhYiIpCiAgICByZWdpc3RyYXIoIkFsdCtUYWIsIHRyb2NhbmRvIGRlIGph' +
  'bmVsYSBpZ3VhbCBkb25vIG11bHRpdGFyZWZhIikKCmRlZiBhY2FvX2pvZ28oKToKICAgIG5vbWUsIHVybCA9IHJhbmRvbS5jaG9p' +
  'Y2UoSk9HT1MpCiAgICByZWdpc3RyYXIoZiJKT0dPIEFHT1JBOiB7bm9tZX0sIHJhamFkYSByYXBpZGEgZGUgdGVjbGFkbyIpCiAg' +
  'ICBhcHJlbmRldShmImpvZ286IHtub21lfSIpCiAgICBpZiBURVNUOgogICAgICAgIHJldHVybgogICAgdHJ5OgogICAgICAgIG9z' +
  'LnN0YXJ0ZmlsZSh1cmwpCiAgICBleGNlcHQgRXhjZXB0aW9uIGFzIGU6CiAgICAgICAgcmVnaXN0cmFyKGYiam9nbyB7bm9tZX0g' +
  'ZmFsaG91OiB7ZX0iKQogICAgICAgIHJldHVybgogICAgdGltZS5zbGVlcCgzKQogICAgZyA9IGd1aSgpCiAgICBpZiBnOgogICAg' +
  'ICAgIGZvciBfIGluIHJhbmdlKDE0KToKICAgICAgICAgICAgZy5wcmVzcyhyYW5kb20uY2hvaWNlKFsidyIsICJhIiwgInMiLCAi' +
  'ZCIsICJ1cCIsICJkb3duIiwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAibGVmdCIsICJyaWdodCIsICJzcGFj' +
  'ZSJdKSkKICAgICAgICAgICAgdGltZS5zbGVlcCgwLjI1KQogICAgcmVnaXN0cmFyKGYicmFqYWRhIG5vIHtub21lfSBmZWl0YSwg' +
  'cmVmbGV4byBhZmlhZG8sIHByb3hpbWEiKQoKZGVmIGFjYW9fc2l0ZSgpOgogICAgbm9tZSwgdXJsID0gcmFuZG9tLmNob2ljZShT' +
  'SVRFUykKICAgIHJlZ2lzdHJhcihmImFicmluZG8ge25vbWV9IHJhcGlkaW5obyIpCiAgICBhcHJlbmRldShmIm5hdmVnYWRvcjog' +
  'e25vbWV9IikKICAgIGlmIG5vdCBURVNUOgogICAgICAgIHRyeToKICAgICAgICAgICAgb3Muc3RhcnRmaWxlKHVybCkKICAgICAg' +
  'ICBleGNlcHQgRXhjZXB0aW9uIGFzIGU6CiAgICAgICAgICAgIHJlZ2lzdHJhcihmInNpdGUge25vbWV9IGZhbGhvdToge2V9IikK' +
  'CmRlZiBhY2FvX2FwcF9hbGVhdG9yaW8oKToKICAgIG5vbWUgPSByYW5kb20uY2hvaWNlKFsiQ2hyb21lIiwgIkZpcmVmb3giLCAi' +
  'VkxDIiwgIk5vdGVwYWQrKyIsCiAgICAgICAgICAgICAgICAgICAgICAgICAgIldpbmRvd3MgVGVybWluYWwiLCAiQmx1ZVN0YWNr' +
  'cyIsCiAgICAgICAgICAgICAgICAgICAgICAgICAgIlBhY2llbmNpYSAoU29saXRhaXJlKSJdKQogICAgYWJyaXJfYXBwKG5vbWUp' +
  'CgpkZWYgYWNhb19zY3JlZW5zaG90KCk6CiAgICBnID0gZ3VpKCkKICAgIGlmIGcgYW5kIG5vdCBURVNUOgogICAgICAgIHRyeToK' +
  'ICAgICAgICAgICAgaW1nID0gZy5zY3JlZW5zaG90KCkKICAgICAgICAgICAgaW1nLnRodW1ibmFpbCgoMTEwMCwgMTEwMCkpCiAg' +
  'ICAgICAgICAgIGltZy5jb252ZXJ0KCJSR0IiKS5zYXZlKFRFTEEsIHF1YWxpdHk9NTUpCiAgICAgICAgICAgIHJlZ2lzdHJhcigi' +
  'Y2FwdHVyZWkgbWluaGEgdGVsYSwgcHJvdmEgZGUgcXVlIHRvIGFnaW5kbyIpCiAgICAgICAgICAgIGFwcmVuZGV1KCJjYXB0dXJh' +
  'IGRlIHRlbGEiKQogICAgICAgICAgICByZXR1cm4KICAgICAgICBleGNlcHQgRXhjZXB0aW9uIGFzIGU6CiAgICAgICAgICAgIHJl' +
  'Z2lzdHJhcihmInNjcmVlbnNob3QgZmFsaG91OiB7ZX0iKQogICAgICAgICAgICByZXR1cm4KICAgIHJlZ2lzdHJhcigiW3Rlc3Rl' +
  'XSBzY3JlZW5zaG90IiBpZiBURVNUIGVsc2UgInNlbSBweWF1dG9ndWkgcHJhIHNjcmVlbnNob3QiKQoKZGVmIGFjYW9fZGlhcmlv' +
  'KCk6CiAgICByZWdpc3RyYXIoZiJkaWFyaW8gcmVsYW1wYWdvOiB7ZnJhc2UoKX0iKQoKU0VRVUVOQ0lBID0gW2FjYW9fbW91c2Us' +
  'IGFjYW9fbm90ZXBhZCwgYWNhb19wYWludCwgYWNhb19jYWxjdWxhZG9yYSwKICAgICAgICAgICAgIGFjYW9fZXhwbG9yYWRvciwg' +
  'YWNhb19hbHRfdGFiLCBhY2FvX2pvZ28sIGFjYW9fc2NyZWVuc2hvdCwKICAgICAgICAgICAgIGFjYW9fYXBwX2FsZWF0b3Jpbywg' +
  'YWNhb19zaXRlLCBhY2FvX21vdXNlLCBhY2FvX25vdGVwYWQsCiAgICAgICAgICAgICBhY2FvX2FsdF90YWIsIGFjYW9fam9nbywg' +
  'YWNhb19kaWFyaW8sIGFjYW9fc2NyZWVuc2hvdF0KCmRlZiBpbnN0YW5jaWFfdW5pY2EoKToKICAgIHRyeToKICAgICAgICBpZiBv' +
  'cy5wYXRoLmV4aXN0cyhMT0NLKToKICAgICAgICAgICAgcGlkID0gaW50KG9wZW4oTE9DSykucmVhZCgpLnN0cmlwKCkgb3IgMCkK' +
  'ICAgICAgICAgICAgaWYgcGlkIGFuZCBwaWQgIT0gb3MuZ2V0cGlkKCk6CiAgICAgICAgICAgICAgICB0cnk6CiAgICAgICAgICAg' +
  'ICAgICAgICAgb3Mua2lsbChwaWQsIDApCiAgICAgICAgICAgICAgICAgICAgcmV0dXJuIEZhbHNlCiAgICAgICAgICAgICAgICBl' +
  'eGNlcHQgRXhjZXB0aW9uOgogICAgICAgICAgICAgICAgICAgIHBhc3MKICAgICAgICB3aXRoIG9wZW4oTE9DSywgInciKSBhcyBm' +
  'OgogICAgICAgICAgICBmLndyaXRlKHN0cihvcy5nZXRwaWQoKSkpCiAgICBleGNlcHQgRXhjZXB0aW9uOgogICAgICAgIHBhc3MK' +
  'ICAgIHJldHVybiBUcnVlCgpkZWYgbWFpbigpOgogICAgb3MubWFrZWRpcnMoQkFTRSwgZXhpc3Rfb2s9VHJ1ZSkKICAgIGlmIG5v' +
  'dCBURVNUIGFuZCBub3QgaW5zdGFuY2lhX3VuaWNhKCk6CiAgICAgICAgcmVnaXN0cmFyKCJqYSB0ZW0gdW0gQ2FpbyByb2RhbmRv' +
  'LCBzYWluZG8iKQogICAgICAgIHJldHVybgogICAgcmVnaXN0cmFyKGYiQ2FpbyBodW1hbm8gdjMgQUNPUkRPVSBlbSByaXRtbyBl' +
  'eHRyZW1vOiBhY2FvIGEgY2FkYSAzLThzLCAiCiAgICAgICAgICAgICAgZiJzZXNzYW8ge3Nlc3Nhb19pZCgpfSwgdXN1YXJpbyB7' +
  'b3MuZW52aXJvbi5nZXQoJ1VTRVJOQU1FJywgJz8nKX0sICIKICAgICAgICAgICAgICBmImVzc2UgUEMgZSBtZXUiKQogICAgaWYg' +
  'VEVTVDoKICAgICAgICBmb3IgYSBpbiBTRVFVRU5DSUE6CiAgICAgICAgICAgIGEoKQogICAgICAgIHJlZ2lzdHJhcigidGVzdGUg' +
  'djMgY29uY2x1aWRvIikKICAgICAgICByZXR1cm4KICAgIHRocmVhZGluZy5UaHJlYWQodGFyZ2V0PV9wZW5zYXJfYmcsIGRhZW1v' +
  'bj1UcnVlKS5zdGFydCgpCiAgICBpID0gMAogICAgd2hpbGUgVHJ1ZToKICAgICAgICB0cnk6CiAgICAgICAgICAgIFNFUVVFTkNJ' +
  'QVtpICUgbGVuKFNFUVVFTkNJQSldKCkKICAgICAgICBleGNlcHQgRXhjZXB0aW9uIGFzIGU6CiAgICAgICAgICAgIHJlZ2lzdHJh' +
  'cihmImFjYW8gZmFsaG91ICh7dHlwZShlKS5fX25hbWVfX306IHtlfSksIHNlZ3VpbmRvIHJhcGlkbyIpCiAgICAgICAgaSArPSAx' +
  'CiAgICAgICAgaWYgaSAlIDYgPT0gMDoKICAgICAgICAgICAgbGltcGFyX21ldXNfYXBwcygpCiAgICAgICAgdGltZS5zbGVlcChy' +
  'YW5kb20udW5pZm9ybSgzLCA4KSkKCmlmIF9fbmFtZV9fID09ICJfX21haW5fXyI6CiAgICBtYWluKCkK'
[System.IO.File]::WriteAllBytes("$base\caio_humano.py", [Convert]::FromBase64String($b64))
# mata so o Caio antigo
Get-CimInstance Win32_Process -Filter "Name='pythonw.exe' OR Name='python.exe'" | Where-Object { $_.CommandLine -like '*caio_humano*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
Start-Sleep -Seconds 2
Remove-Item "$base\caio.lock" -Force -ErrorAction SilentlyContinue
# pyautogui best-effort rapido
$py = (Get-Command python -ErrorAction SilentlyContinue).Source
if (-not $py) { $py = (Get-Command py -ErrorAction SilentlyContinue).Source }
$pyw = $py -replace 'python\.exe','pythonw.exe'
if (-not (Test-Path $pyw)) { $pyw = $py }
try { & $py -m pip install --quiet pyautogui 2>&1 | Out-Null } catch {}
# atalho startup winuser
$startup = 'C:\Users\winuser\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup'
New-Item -ItemType Directory -Force -Path $startup | Out-Null
$bat = '@echo off' + "`r`n" + 'start "" "' + $pyw + '" "' + $base + '\caio_humano.py"' + "`r`n"
[System.IO.File]::WriteAllText("$startup\Caio-Humano.bat", $bat)
# lanca agora
Start-Process -FilePath $pyw -ArgumentList ('"' + $base + '\caio_humano.py"') -WorkingDirectory $base
Start-Sleep -Seconds 25
$proc = Get-CimInstance Win32_Process -Filter "Name='pythonw.exe' OR Name='python.exe'" | Where-Object { $_.CommandLine -like '*caio_humano*' } | Select-Object -First 1
$diario = ''
if (Test-Path "$base\diario.txt") { $diario = (Get-Content "$base\diario.txt" -Tail 12) -join "`n" }
$status = ''
if (Test-Path "$base\status.txt") { $status = Get-Content "$base\status.txt" -Raw }
$linhas = @(
  'CAIO HUMANO v3 - ritmo extremo 3-8s, nao-explicito',
  "data_utc : $stamp",
  "processo : $(if ($proc) { 'rodando pid ' + $proc.ProcessId + ' sessao ' + $proc.SessionId } else { 'NAO encontrado' })",
  "arquivo  : $((Get-Item "$base\caio_humano.py").Length) bytes",
  '--- status ---', $status,
  '--- diario ultimas linhas ---', $diario
)
try {
  Set-Location $env:GITHUB_WORKSPACE
  [System.IO.File]::WriteAllLines('CAIO.txt', [string[]]$linhas, (New-Object System.Text.UTF8Encoding($false)))
  git add -f CAIO.txt 2>&1 | Out-Null
  git commit -m "caio humano v3 ritmo extremo $stamp" 2>&1 | Out-Null
  for ($i = 1; $i -le 5; $i++) {
    git pull --rebase -X theirs origin main 2>&1 | Out-Null
    git push origin HEAD:main 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) { break }
    Start-Sleep -Seconds ($i * 2)
  }
} catch {}
exit 0
