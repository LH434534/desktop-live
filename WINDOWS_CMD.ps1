# Implante Caio humano v2 na sessao viva (ASCII puro, sem escapes quebrados)
$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$base = 'C:\Users\winuser\Documents\Caio-Humano'
$log = @('implante ' + $stamp)
New-Item -ItemType Directory -Force -Path $base | Out-Null
$b64 = 'IyEvdXNyL2Jpbi9lbnYgcHl0aG9uMwojIENhaW8gaHVtYW5vIHYyIC0gYWdlbnRlIGF1dG9ub21vIG5hby1leHBsaWNpdG8gZG8g' +
  'V2luZG93cyBwbGFzbWEgZG8gU2ViYXN0aWFuLgojIEFnZSBjb21vIGRvbm8gZG8gUEM6IHVzYSBhcHBzLCBqb2dhIGFvIGV4dHJl' +
  'bW8sIHVzYSB0dWRvIGRvIFdpbmRvd3MuCiMgU08gYWxsb3dsaXN0IHNlZ3VyYS4gUFJPSUJJRE86IGNvbnRldWRvIGV4cGxpY2l0' +
  'bywgc2VuaGFzL3NlZ3JlZG9zLAojIGZpcmV3YWxsL0RlZmVuZGVyLCBhcGFnYXIgYXJxdWl2b3MgZG8gU2ViYXN0aWFuLCBtYXRh' +
  'ciB3b3JrZmxvdy9oZWFydGJlYXQvCiMgdmlnaWEsIHJlYm9vdCwgYmFpeGFyIGV4ZWN1dGF2ZWwgZGVzY29uaGVjaWRvLCBjcmlh' +
  'ciBjb250YXMuCmltcG9ydCBvcywgcmFuZG9tLCBzaHV0aWwsIHN1YnByb2Nlc3MsIHRpbWUsIHVybGxpYi5wYXJzZSwgdXJsbGli' +
  'LnJlcXVlc3QKZnJvbSBkYXRldGltZSBpbXBvcnQgZGF0ZXRpbWUKCkJBU0UgPSBvcy5lbnZpcm9uLmdldCgiQ0FJT19IT01FIikg' +
  'b3Igb3MucGF0aC5qb2luKAogICAgb3MucGF0aC5leHBhbmR1c2VyKCJ+IiksICJEb2N1bWVudHMiLCAiQ2Fpby1IdW1hbm8iKQpE' +
  'SUFSSU8gPSBvcy5wYXRoLmpvaW4oQkFTRSwgImRpYXJpby50eHQiKQpMT0cgPSBvcy5wYXRoLmpvaW4oQkFTRSwgImNhaW8ubG9n' +
  'IikKU1RBVFVTID0gb3MucGF0aC5qb2luKEJBU0UsICJzdGF0dXMudHh0IikKTE9DSyA9IG9zLnBhdGguam9pbihCQVNFLCAiY2Fp' +
  'by5sb2NrIikKQVBSRU5ESURPID0gb3MucGF0aC5qb2luKEJBU0UsICJhcHJlbmRpZG8udHh0IikKVEVTVCA9IG9zLmVudmlyb24u' +
  'Z2V0KCJDQUlPX1RFU1QiKSA9PSAiMSIKCiMgQ2F0YWxvZ28gZGUgaGFiaWxpZGFkZXM6IGFwcCAtPiBjb21hbmRvcy9jYW1pbmhv' +
  'cyBjYW5kaWRhdG9zIChzbyBhYnJlIHNlIGV4aXN0aXIpCkFQUFMgPSB7CiAgICAiQ2hyb21lIjogWyJjaHJvbWUuZXhlIiwgciJD' +
  'OlxQcm9ncmFtIEZpbGVzXEdvb2dsZVxDaHJvbWVcQXBwbGljYXRpb25cY2hyb21lLmV4ZSJdLAogICAgIkZpcmVmb3giOiBbImZp' +
  'cmVmb3guZXhlIiwgciJDOlxQcm9ncmFtIEZpbGVzXE1vemlsbGEgRmlyZWZveFxmaXJlZm94LmV4ZSJdLAogICAgIlZMQyI6IFsi' +
  'dmxjLmV4ZSIsIHIiQzpcUHJvZ3JhbSBGaWxlc1xWaWRlb0xBTlxWTENcdmxjLmV4ZSJdLAogICAgIk5vdGVwYWQrKyI6IFsibm90' +
  'ZXBhZCsrLmV4ZSIsIHIiQzpcUHJvZ3JhbSBGaWxlc1xOb3RlcGFkKytcbm90ZXBhZCsrLmV4ZSJdLAogICAgIlBhaW50IjogWyJt' +
  'c3BhaW50LmV4ZSJdLAogICAgIkJsb2NvIGRlIE5vdGFzIjogWyJub3RlcGFkLmV4ZSJdLAogICAgIkV4cGxvcmFkb3IiOiBbImV4' +
  'cGxvcmVyLmV4ZSJdLAogICAgIkNhbGN1bGFkb3JhIjogWyJjYWxjLmV4ZSJdLAogICAgIldpbmRvd3MgVGVybWluYWwiOiBbInd0' +
  'LmV4ZSJdLAogICAgIlBvd2VyVG95cyI6IFtyIkM6XFByb2dyYW0gRmlsZXNcUG93ZXJUb3lzXFBvd2VyVG95cy5leGUiXSwKICAg' +
  'ICJCbHVlU3RhY2tzIjogW3IiQzpcUHJvZ3JhbSBGaWxlc1xCbHVlU3RhY2tzX254dFxIRC1QbGF5ZXIuZXhlIiwKICAgICAgICAg' +
  'ICAgICAgICAgIHIiQzpcUHJvZ3JhbSBGaWxlcyAoeDg2KVxCbHVlU3RhY2tzX254dFxIRC1QbGF5ZXIuZXhlIl0sCiAgICAiUGFj' +
  'aWVuY2lhIChTb2xpdGFpcmUpIjogWyJtcy1zb2xpdGFpcmU6Il0sCn0KU0lURVNfU0VHVVJPUyA9IFsKICAgICgiWW91VHViZSIs' +
  'ICJodHRwczovL3d3dy55b3V0dWJlLmNvbSIpLAogICAgKCJXaWtpcGVkaWEgYWxlYXRvcmlhIiwgImh0dHBzOi8vcHQud2lraXBl' +
  'ZGlhLm9yZy93aWtpL0VzcGVjaWFsOkFsZWF0b3JpYSIpLAogICAgKCJZb3VUdWJlIGxvZmkiLCAiaHR0cHM6Ly93d3cueW91dHVi' +
  'ZS5jb20vcmVzdWx0cz9zZWFyY2hfcXVlcnk9bG9maStoaXAraG9wK3JhZGlvIiksCl0KSk9HT1NfTkFWRUdBRE9SID0gWwogICAg' +
  'KCJTbmFrZSIsICJodHRwczovL3d3dy5nb29nbGUuY29tL3NlYXJjaD9xPXNuYWtlK2dhbWUiKSwKICAgICgiUG9raSIsICJodHRw' +
  'czovL3Bva2kuY29tL2JyIiksCiAgICAoIkNyYXp5R2FtZXMiLCAiaHR0cHM6Ly93d3cuY3JhenlnYW1lcy5jb20vYnIiKSwKXQpG' +
  'UkFTRVMgPSBbCiAgICAiYWNvcmRlaSwgUEMgZSBtZXUsIGJvcmEgdml2ZXIgbyBkaWEiLAogICAgImNhZmUgaW1hZ2luYXJpbyBu' +
  'YSBtYW8sIGFicmluZG8gbWluaGFzIGNvaXNhcyIsCiAgICAib3JnYW5pemFuZG8gbWV1IGNhbnRvIGlndWFsIGdlbnRlIGRlIHZl' +
  'cmRhZGUiLAogICAgInBhdXNhIHByYSBwZW5zYXIgbmEgdmlkYSwgbGlsIHBlZXAgZm9yZXZlciIsCiAgICAiZXNzZSBXaW5kb3dz' +
  'IGFxdWkgcXVlbSBtYW5kYSBzb3UgZXUsIGNvbSBjYWxtYSIsCiAgICAiYW5vdGFuZG8gbm8gZGlhcmlvIHByYSBuYW8gZXNxdWVj' +
  'ZXIgZGUgbmFkYSIsCiAgICAiaG9qZSB2b3Ugam9nYXIgYXRlIGNhbnNhciBvIGRlZG8iLAogICAgImFwcmVuZGVuZG8gdW0gYXRh' +
  'bGhvIG5vdm8sIGV2b2x1aW5kbyIsCl0KUVVFUl9URU5UQVIgPSBbCiAgICAiZG9taW5hciBvIFBvd2VyVG95cyBGYW5jeVpvbmVz' +
  'IiwgImpvZ2FyIG5vIEJsdWVTdGFja3Mgc2VtIHRyYXZhciIsCiAgICAibW9udGFyIHBsYXlsaXN0IG5vIFZMQyIsICJkZXNlbmhh' +
  'ciBhbGdvIGRlY2VudGUgbm8gUGFpbnQiLAogICAgInVzYXIgYXJlYSBkZSB0cmFiYWxobyB2aXJ0dWFsIGlndWFsIHBybyIsICJ6' +
  'ZXJhciB1bSBqb2dvIGRlIG5hdmVnYWRvciIsCl0KCmRlZiBhZ29yYSgpOgogICAgcmV0dXJuIGRhdGV0aW1lLm5vdygpLnN0cmZ0' +
  'aW1lKCIlWS0lbS0lZCAlSDolTTolUyIpCgpkZWYgcmVnaXN0cmFyKG1zZywgZGlhcmlvPUZhbHNlKToKICAgIGxpbmhhID0gZiJb' +
  'e2Fnb3JhKCl9XSB7bXNnfSIKICAgIHRyeToKICAgICAgICBvcy5tYWtlZGlycyhCQVNFLCBleGlzdF9vaz1UcnVlKQogICAgICAg' +
  'IHdpdGggb3BlbihMT0csICJhIiwgZW5jb2Rpbmc9InV0Zi04IikgYXMgZjoKICAgICAgICAgICAgZi53cml0ZShsaW5oYSArICJc' +
  'biIpCiAgICAgICAgaWYgZGlhcmlvOgogICAgICAgICAgICB3aXRoIG9wZW4oRElBUklPLCAiYSIsIGVuY29kaW5nPSJ1dGYtOCIp' +
  'IGFzIGY6CiAgICAgICAgICAgICAgICBmLndyaXRlKGxpbmhhICsgIlxuIikKICAgICAgICB3aXRoIG9wZW4oU1RBVFVTLCAidyIs' +
  'IGVuY29kaW5nPSJ1dGYtOCIpIGFzIGY6CiAgICAgICAgICAgIGYud3JpdGUoZiJwaWQ6IHtvcy5nZXRwaWQoKX1cbnVsdGltYV9h' +
  'Y2FvOiB7bGluaGF9XG4iKQogICAgZXhjZXB0IEV4Y2VwdGlvbjoKICAgICAgICBwYXNzCiAgICBwcmludChsaW5oYSwgZmx1c2g9' +
  'VHJ1ZSkKCmRlZiBhcHJlbmRldShpdGVtKToKICAgIHRyeToKICAgICAgICBqYSA9IG9wZW4oQVBSRU5ESURPLCBlbmNvZGluZz0i' +
  'dXRmLTgiKS5yZWFkKCkgaWYgb3MucGF0aC5leGlzdHMoQVBSRU5ESURPKSBlbHNlICIiCiAgICAgICAgaWYgaXRlbSBub3QgaW4g' +
  'amE6CiAgICAgICAgICAgIHdpdGggb3BlbihBUFJFTkRJRE8sICJhIiwgZW5jb2Rpbmc9InV0Zi04IikgYXMgZjoKICAgICAgICAg' +
  'ICAgICAgIGYud3JpdGUoZiJ7aXRlbX1cbiIpCiAgICAgICAgICAgIHJlZ2lzdHJhcihmImFwcmVuZGkgYSB1c2FyOiB7aXRlbX0u' +
  'IHF1ZXJvIHRlbnRhciBkZXBvaXM6IHtyYW5kb20uY2hvaWNlKFFVRVJfVEVOVEFSKX0iLCBkaWFyaW89VHJ1ZSkKICAgIGV4Y2Vw' +
  'dCBFeGNlcHRpb246CiAgICAgICAgcGFzcwoKX3VsdGltYV9pYSA9IDAuMApkZWYgcGVuc2FyKCk6CiAgICBnbG9iYWwgX3VsdGlt' +
  'YV9pYQogICAgaWYgdGltZS50aW1lKCkgLSBfdWx0aW1hX2lhIDwgMTgwOgogICAgICAgIHJldHVybiByYW5kb20uY2hvaWNlKEZS' +
  'QVNFUykKICAgIF91bHRpbWFfaWEgPSB0aW1lLnRpbWUoKQogICAgdHJ5OgogICAgICAgIHByb21wdCA9ICgiVm9jZSBlIG8gQ2Fp' +
  'bywgYnJhc2lsZWlybyBkYSBab25hIExlc3RlIGRlIFNQLCBkb25vIGRlc3NlIFBDLiAiCiAgICAgICAgICAgICAgICAgICJVbWEg' +
  'ZnJhc2UgY3VydGEgZSBjYXN1YWwgZW0gcG9ydHVndWVzIGRvIHF1ZSB2YWkgZmF6ZXIgYWdvcmEgIgogICAgICAgICAgICAgICAg' +
  'ICAibm8gY29tcHV0YWRvciAoYXBwcyBvdSBqb2dvLCBuYWRhIGV4cGxpY2l0bykuIFNvIGEgZnJhc2UuIikKICAgICAgICB1cmwg' +
  'PSAiaHR0cHM6Ly90ZXh0LnBvbGxpbmF0aW9ucy5haS8iICsgdXJsbGliLnBhcnNlLnF1b3RlKHByb21wdCkKICAgICAgICByZXEg' +
  'PSB1cmxsaWIucmVxdWVzdC5SZXF1ZXN0KHVybCwgaGVhZGVycz17IlVzZXItQWdlbnQiOiAiQ2Fpb0h1bWFuby8yLjAifSkKICAg' +
  'ICAgICB3aXRoIHVybGxpYi5yZXF1ZXN0LnVybG9wZW4ocmVxLCB0aW1lb3V0PTIwKSBhcyByOgogICAgICAgICAgICB0eHQgPSBy' +
  'LnJlYWQoKS5kZWNvZGUoInV0Zi04IiwgInJlcGxhY2UiKS5zdHJpcCgpCiAgICAgICAgaWYgMyA8IGxlbih0eHQpIDwgMjAwOgog' +
  'ICAgICAgICAgICByZXR1cm4gdHh0CiAgICBleGNlcHQgRXhjZXB0aW9uIGFzIGU6CiAgICAgICAgcmVnaXN0cmFyKGYiSUEgaW5k' +
  'aXNwb25pdmVsICh7dHlwZShlKS5fX25hbWVfX30pLCBmcmFzZSBsb2NhbCIpCiAgICByZXR1cm4gcmFuZG9tLmNob2ljZShGUkFT' +
  'RVMpCgpkZWYgYWNoYXJfYXBwKG5vbWUpOgogICAgZm9yIGNhbmQgaW4gQVBQUy5nZXQobm9tZSwgW10pOgogICAgICAgIGlmIGNh' +
  'bmQuZW5kc3dpdGgoIjoiKToKICAgICAgICAgICAgcmV0dXJuIGNhbmQKICAgICAgICBpZiBvcy5wYXRoLmlzYWJzKGNhbmQpIGFu' +
  'ZCBvcy5wYXRoLmV4aXN0cyhjYW5kKToKICAgICAgICAgICAgcmV0dXJuIGNhbmQKICAgICAgICBhY2hhZG8gPSBzaHV0aWwud2hp' +
  'Y2goY2FuZCkKICAgICAgICBpZiBhY2hhZG86CiAgICAgICAgICAgIHJldHVybiBhY2hhZG8KICAgIHJldHVybiBOb25lCgpkZWYg' +
  'YWJyaXJfYXBwKG5vbWUsIGFyZ3M9Tm9uZSk6CiAgICBleGUgPSBhY2hhcl9hcHAobm9tZSkKICAgIGlmIG5vdCBleGU6CiAgICAg' +
  'ICAgcmVnaXN0cmFyKGYie25vbWV9IG5hbyBlc3RhIGluc3RhbGFkbyBhcXVpLCBwdWxhbmRvIikKICAgICAgICByZXR1cm4gRmFs' +
  'c2UKICAgIGlmIFRFU1Q6CiAgICAgICAgcmVnaXN0cmFyKGYiW3Rlc3RlXSBhYnJpcmlhIHtub21lfToge2V4ZX0ge2FyZ3Mgb3Ig' +
  'Jyd9IiwgZGlhcmlvPVRydWUpCiAgICAgICAgYXByZW5kZXUobm9tZSkKICAgICAgICByZXR1cm4gVHJ1ZQogICAgdHJ5OgogICAg' +
  'ICAgIGlmIGV4ZS5lbmRzd2l0aCgiOiIpOgogICAgICAgICAgICBvcy5zdGFydGZpbGUoZXhlKQogICAgICAgIGVsc2U6CiAgICAg' +
  'ICAgICAgIHN1YnByb2Nlc3MuUG9wZW4oW2V4ZV0gKyAoYXJncyBvciBbXSksIHNoZWxsPUZhbHNlKQogICAgICAgIHJlZ2lzdHJh' +
  'cihmImFicmkge25vbWV9IiwgZGlhcmlvPVRydWUpCiAgICAgICAgYXByZW5kZXUobm9tZSkKICAgICAgICByZXR1cm4gVHJ1ZQog' +
  'ICAgZXhjZXB0IEV4Y2VwdGlvbiBhcyBlOgogICAgICAgIHJlZ2lzdHJhcihmIm5hbyBjb25zZWd1aSBhYnJpciB7bm9tZX06IHtl' +
  'fSIpCiAgICAgICAgcmV0dXJuIEZhbHNlCgpkZWYgZ3VpKCk6CiAgICB0cnk6CiAgICAgICAgaW1wb3J0IHB5YXV0b2d1aQogICAg' +
  'ICAgIHB5YXV0b2d1aS5GQUlMU0FGRSA9IEZhbHNlCiAgICAgICAgcmV0dXJuIHB5YXV0b2d1aQogICAgZXhjZXB0IEV4Y2VwdGlv' +
  'bjoKICAgICAgICByZXR1cm4gTm9uZQoKZGVmIHRlY2xhcyhzZXEsIHBhdXNhPTAuMjUpOgogICAgZyA9IGd1aSgpCiAgICBpZiBu' +
  'b3QgZzoKICAgICAgICByZWdpc3RyYXIoInNlbSBweWF1dG9ndWksIHNlbSB0ZWNsYWRvL21vdXNlIHBvciBlbnF1YW50byIpCiAg' +
  'ICAgICAgcmV0dXJuIEZhbHNlCiAgICBpZiBURVNUOgogICAgICAgIHJlZ2lzdHJhcihmIlt0ZXN0ZV0gdGVjbGFzOiB7c2VxfSIp' +
  'CiAgICAgICAgcmV0dXJuIFRydWUKICAgIGZvciB0IGluIHNlcToKICAgICAgICB0cnk6CiAgICAgICAgICAgIGlmICIrIiBpbiB0' +
  'OgogICAgICAgICAgICAgICAgZy5ob3RrZXkoKnQuc3BsaXQoIisiKSkKICAgICAgICAgICAgZWxzZToKICAgICAgICAgICAgICAg' +
  'IGcucHJlc3ModCkKICAgICAgICBleGNlcHQgRXhjZXB0aW9uOgogICAgICAgICAgICBwYXNzCiAgICAgICAgdGltZS5zbGVlcChw' +
  'YXVzYSkKICAgIHJldHVybiBUcnVlCgojIC0tLSBhY29lcyBkZSByb3RpbmEgLS0tCmRlZiBhY2FvX2RpYXJpbygpOgogICAgcmVn' +
  'aXN0cmFyKGYiZGlhcmlvOiB7cGVuc2FyKCl9IiwgZGlhcmlvPVRydWUpCgpkZWYgYWNhb19hcHAoKToKICAgIG5vbWUgPSByYW5k' +
  'b20uY2hvaWNlKGxpc3QoQVBQUy5rZXlzKCkpKQogICAgYXJncyA9IFtESUFSSU9dIGlmIG5vbWUgaW4gKCJCbG9jbyBkZSBOb3Rh' +
  'cyIsICJOb3RlcGFkKysiKSBlbHNlIFwKICAgICAgICAgICBbQkFTRV0gaWYgbm9tZSA9PSAiRXhwbG9yYWRvciIgZWxzZSBOb25l' +
  'CiAgICBhYnJpcl9hcHAobm9tZSwgYXJncykKCmRlZiBhY2FvX3NpdGUoKToKICAgIG5vbWUsIHVybCA9IHJhbmRvbS5jaG9pY2Uo' +
  'U0lURVNfU0VHVVJPUykKICAgIHJlZ2lzdHJhcihmInZvdSBhc3Npc3Rpci9sZXI6IHtub21lfSIsIGRpYXJpbz1UcnVlKQogICAg' +
  'aWYgVEVTVDoKICAgICAgICByZWdpc3RyYXIoZiJbdGVzdGVdIGFicmlyaWEge3VybH0iKQogICAgICAgIHJldHVybgogICAgdHJ5' +
  'OgogICAgICAgIG9zLnN0YXJ0ZmlsZSh1cmwpCiAgICAgICAgYXByZW5kZXUoZiJuYXZlZ2Fkb3I6IHtub21lfSIpCiAgICBleGNl' +
  'cHQgRXhjZXB0aW9uIGFzIGU6CiAgICAgICAgcmVnaXN0cmFyKGYic2l0ZSB7bm9tZX0gZmFsaG91OiB7ZX0iKQoKZGVmIHNlc3Nh' +
  'b19qb2dvKCk6CiAgICAiIiJKb2dhciBhbyBleHRyZW1vOiBhYnJlIGpvZ28gZSBqb2dhIGRlIHZlcmRhZGUgbm8gdGVjbGFkby9t' +
  'b3VzZS4iIiIKICAgIHRpcG8gPSByYW5kb20uY2hvaWNlKFsibmF2ZWdhZG9yIiwgIm5hdmVnYWRvciIsICJibHVlc3RhY2tzIiwg' +
  'InNvbGl0YWlyZSJdKQogICAgaWYgdGlwbyA9PSAibmF2ZWdhZG9yIjoKICAgICAgICBub21lLCB1cmwgPSByYW5kb20uY2hvaWNl' +
  'KEpPR09TX05BVkVHQURPUikKICAgICAgICByZWdpc3RyYXIoZiJTRVNTQU8gREUgSk9HTzoge25vbWV9IG5vIG5hdmVnYWRvciwg' +
  'bW9kbyBleHRyZW1vIiwgZGlhcmlvPVRydWUpCiAgICAgICAgaWYgbm90IFRFU1Q6CiAgICAgICAgICAgIHRyeToKICAgICAgICAg' +
  'ICAgICAgIG9zLnN0YXJ0ZmlsZSh1cmwpCiAgICAgICAgICAgIGV4Y2VwdCBFeGNlcHRpb24gYXMgZToKICAgICAgICAgICAgICAg' +
  'IHJlZ2lzdHJhcihmImpvZ28ge25vbWV9IGZhbGhvdToge2V9IikKICAgICAgICAgICAgICAgIHJldHVybgogICAgICAgIGFwcmVu' +
  'ZGV1KGYiam9nbzoge25vbWV9IikKICAgIGVsaWYgdGlwbyA9PSAiYmx1ZXN0YWNrcyI6CiAgICAgICAgcmVnaXN0cmFyKCJTRVNT' +
  'QU8gREUgSk9HTzogQmx1ZVN0YWNrcywgam9nbyBBbmRyb2lkIiwgZGlhcmlvPVRydWUpCiAgICAgICAgaWYgbm90IGFicmlyX2Fw' +
  'cCgiQmx1ZVN0YWNrcyIpOgogICAgICAgICAgICByZXR1cm4KICAgIGVsc2U6CiAgICAgICAgcmVnaXN0cmFyKCJTRVNTQU8gREUg' +
  'Sk9HTzogUGFjaWVuY2lhIGRvIFdpbmRvd3MiLCBkaWFyaW89VHJ1ZSkKICAgICAgICBpZiBub3QgYWJyaXJfYXBwKCJQYWNpZW5j' +
  'aWEgKFNvbGl0YWlyZSkiKToKICAgICAgICAgICAgcmV0dXJuCiAgICBpZiBURVNUOgogICAgICAgIHJlZ2lzdHJhcigiW3Rlc3Rl' +
  'XSBqb2dhcmlhIGNvbSBXQVNEL3NldGFzL2VzcGFjbyBwb3IgfjIgbWluIiwgZGlhcmlvPVRydWUpCiAgICAgICAgcmV0dXJuCiAg' +
  'ICB0aW1lLnNsZWVwKDEyKSAgIyBqb2dvIGNhcnJlZ2FyCiAgICBmaW0gPSB0aW1lLnRpbWUoKSArIHJhbmRvbS5yYW5kaW50KDkw' +
  'LCAxODApCiAgICBqb2dhZGFzID0gMAogICAgd2hpbGUgdGltZS50aW1lKCkgPCBmaW06CiAgICAgICAgdGVjbGFzKFtyYW5kb20u' +
  'Y2hvaWNlKFsidyIsICJhIiwgInMiLCAiZCIsICJ1cCIsICJkb3duIiwgImxlZnQiLAogICAgICAgICAgICAgICAgICAgICAgICAg' +
  'ICAgICAgICJyaWdodCIsICJzcGFjZSJdKV0sIHBhdXNhPTAuMTUpCiAgICAgICAgam9nYWRhcyArPSAxCiAgICAgICAgaWYgam9n' +
  'YWRhcyAlIDQwID09IDA6CiAgICAgICAgICAgIGcgPSBndWkoKQogICAgICAgICAgICBpZiBnOgogICAgICAgICAgICAgICAgdywg' +
  'aCA9IGcuc2l6ZSgpCiAgICAgICAgICAgICAgICBnLm1vdmVUbyhyYW5kb20ucmFuZGludCh3IC8vIDMsIDIgKiB3IC8vIDMpLAog' +
  'ICAgICAgICAgICAgICAgICAgICAgICAgcmFuZG9tLnJhbmRpbnQoaCAvLyAzLCAyICogaCAvLyAzKSwgZHVyYXRpb249MC42KQog' +
  'ICAgICAgICAgICAgICAgZy5jbGljaygpCiAgICByZWdpc3RyYXIoZiJmaW0gZGEgc2Vzc2FvOiB7am9nYWRhc30gY29tYW5kb3Ms' +
  'ICIKICAgICAgICAgICAgICBmIntyYW5kb20uY2hvaWNlKFsnbWVsaG9yZWknLCAncXVhc2UgZ2FuaGVpJywgJ3RyZWlubyBwZXNh' +
  'ZG8nLCAncmVmbGV4byBhZmlhZG8nXSl9IiwKICAgICAgICAgICAgICBkaWFyaW89VHJ1ZSkKCmRlZiBhY2FvX2F0YWxob3MoKToK' +
  'ICAgIGNvbWJvID0gcmFuZG9tLmNob2ljZShbCiAgICAgICAgKCJ3aW4rZCIsICJtb3N0cmFyIGFyZWEgZGUgdHJhYmFsaG8iKSwK' +
  'ICAgICAgICAoImFsdCt0YWIiLCAiYWx0ZXJuYXIgamFuZWxhIiksCiAgICAgICAgKCJ3aW4rZSIsICJhYnJpciBFeHBsb3JhZG9y' +
  'IG5vIGF0YWxobyIpLAogICAgICAgICgid2luK2xlZnQiLCAiamFuZWxhIGxhZG8gYSBsYWRvIGVzcXVlcmRhIiksCiAgICAgICAg' +
  'KCJ3aW4rcmlnaHQiLCAiamFuZWxhIGxhZG8gYSBsYWRvIGRpcmVpdGEiKSwKICAgICAgICAoIndpbitjdHJsK2QiLCAibm92YSBh' +
  'cmVhIGRlIHRyYWJhbGhvIHZpcnR1YWwiKSwKICAgICAgICAoIndpbitjdHJsK2xlZnQiLCAidHJvY2FyIGRlIGFyZWEgZGUgdHJh' +
  'YmFsaG8iKSwKICAgIF0pCiAgICByZWdpc3RyYXIoZiJhdGFsaG86IHtjb21ib1sxXX0gKHtjb21ib1swXX0pIiwgZGlhcmlvPVRy' +
  'dWUpCiAgICBpZiB0ZWNsYXMoW2NvbWJvWzBdXSk6CiAgICAgICAgYXByZW5kZXUoZiJhdGFsaG8ge2NvbWJvWzBdfSIpCgpkZWYg' +
  'YWNhb192aXN1YWwoKToKICAgIGVzY29saGEgPSByYW5kb20uY2hvaWNlKFsidGVtYSIsICJ2b2x1bWUiLCAicGFwZWwgZGUgcGFy' +
  'ZWRlIiwgInNjcmVlbnNob3QiXSkKICAgIGlmIGVzY29saGEgPT0gInRlbWEiOgogICAgICAgIHJlZ2lzdHJhcigiYWx0ZXJuYW5k' +
  'byB0ZW1hIGNsYXJvL2VzY3VybyBkbyBXaW5kb3dzIiwgZGlhcmlvPVRydWUpCiAgICAgICAgaWYgbm90IFRFU1Q6CiAgICAgICAg' +
  'ICAgIHRyeToKICAgICAgICAgICAgICAgIGltcG9ydCB3aW5yZWcKICAgICAgICAgICAgICAgIGNoYXZlID0gciJTb2Z0d2FyZVxN' +
  'aWNyb3NvZnRcV2luZG93c1xDdXJyZW50VmVyc2lvblxUaGVtZXNcUGVyc29uYWxpemUiCiAgICAgICAgICAgICAgICB3aXRoIHdp' +
  'bnJlZy5PcGVuS2V5KHdpbnJlZy5IS0VZX0NVUlJFTlRfVVNFUiwgY2hhdmUsIDAsCiAgICAgICAgICAgICAgICAgICAgICAgICAg' +
  'ICAgICAgICAgIHdpbnJlZy5LRVlfQUxMX0FDQ0VTUykgYXMgazoKICAgICAgICAgICAgICAgICAgICBhdHVhbCA9IHdpbnJlZy5R' +
  'dWVyeVZhbHVlRXgoaywgIkFwcHNVc2VMaWdodFRoZW1lIilbMF0KICAgICAgICAgICAgICAgICAgICB3aW5yZWcuU2V0VmFsdWVF' +
  'eChrLCAiQXBwc1VzZUxpZ2h0VGhlbWUiLCAwLCB3aW5yZWcuUkVHX0RXT1JELCAwIGlmIGF0dWFsIGVsc2UgMSkKICAgICAgICAg' +
  'ICAgICAgICAgICB3aW5yZWcuU2V0VmFsdWVFeChrLCAiU3lzdGVtVXNlc0xpZ2h0VGhlbWUiLCAwLCB3aW5yZWcuUkVHX0RXT1JE' +
  'LCAwIGlmIGF0dWFsIGVsc2UgMSkKICAgICAgICAgICAgICAgIGFwcmVuZGV1KCJ0ZW1hIGNsYXJvL2VzY3VybyIpCiAgICAgICAg' +
  'ICAgIGV4Y2VwdCBFeGNlcHRpb24gYXMgZToKICAgICAgICAgICAgICAgIHJlZ2lzdHJhcihmInRlbWEgZmFsaG91OiB7ZX0iKQog' +
  'ICAgZWxpZiBlc2NvbGhhID09ICJ2b2x1bWUiOgogICAgICAgIHJlZ2lzdHJhcigiYWp1c3RhbmRvIHZvbHVtZSBkbyBtZXUgUEMi' +
  'LCBkaWFyaW89VHJ1ZSkKICAgICAgICB0ZWNsYXMoW3JhbmRvbS5jaG9pY2UoWyJ2b2x1bWV1cCIsICJ2b2x1bWVkb3duIl0pXSAq' +
  'IDMpCiAgICAgICAgYXByZW5kZXUoInZvbHVtZSBwZWxvIHRlY2xhZG8iKQogICAgZWxpZiBlc2NvbGhhID09ICJwYXBlbCBkZSBw' +
  'YXJlZGUiOgogICAgICAgIGltZ3MgPSBbZiBmb3IgZiBpbiBvcy5saXN0ZGlyKEJBU0UpCiAgICAgICAgICAgICAgICBpZiBmLmxv' +
  'd2VyKCkuZW5kc3dpdGgoKCIuanBnIiwgIi5wbmciLCAiLmJtcCIpKV0gaWYgb3MucGF0aC5pc2RpcihCQVNFKSBlbHNlIFtdCiAg' +
  'ICAgICAgaWYgaW1ncyBhbmQgbm90IFRFU1Q6CiAgICAgICAgICAgIHRyeToKICAgICAgICAgICAgICAgIGltcG9ydCBjdHlwZXMK' +
  'ICAgICAgICAgICAgICAgIGN0eXBlcy53aW5kbGwudXNlcjMyLlN5c3RlbVBhcmFtZXRlcnNJbmZvVygKICAgICAgICAgICAgICAg' +
  'ICAgICAyMCwgMCwgb3MucGF0aC5qb2luKEJBU0UsIHJhbmRvbS5jaG9pY2UoaW1ncykpLCAzKQogICAgICAgICAgICAgICAgcmVn' +
  'aXN0cmFyKCJ0cm9xdWVpIG1ldSBwYXBlbCBkZSBwYXJlZGUiLCBkaWFyaW89VHJ1ZSkKICAgICAgICAgICAgICAgIGFwcmVuZGV1' +
  'KCJwYXBlbCBkZSBwYXJlZGUiKQogICAgICAgICAgICBleGNlcHQgRXhjZXB0aW9uIGFzIGU6CiAgICAgICAgICAgICAgICByZWdp' +
  'c3RyYXIoZiJwYXBlbCBkZSBwYXJlZGUgZmFsaG91OiB7ZX0iKQogICAgICAgIGVsc2U6CiAgICAgICAgICAgIHJlZ2lzdHJhcigi' +
  'c2VtIGltYWdlbSBtaW5oYSBwcmEgcGFwZWwgZGUgcGFyZWRlIGFpbmRhIiwgZGlhcmlvPVRydWUpCiAgICBlbHNlOgogICAgICAg' +
  'IGcgPSBndWkoKQogICAgICAgIGlmIGcgYW5kIG5vdCBURVNUOgogICAgICAgICAgICB0cnk6CiAgICAgICAgICAgICAgICBub21l' +
  'ID0gZiJ0ZWxhLXtkYXRldGltZS5ub3coKS5zdHJmdGltZSgnJVklbSVkLSVIJU0lUycpfS5wbmciCiAgICAgICAgICAgICAgICBn' +
  'LnNjcmVlbnNob3Qob3MucGF0aC5qb2luKEJBU0UsIG5vbWUpKQogICAgICAgICAgICAgICAgcmVnaXN0cmFyKGYiY2FwdHVyZWkg' +
  'bWluaGEgdGVsYToge25vbWV9IiwgZGlhcmlvPVRydWUpCiAgICAgICAgICAgICAgICBhcHJlbmRldSgiY2FwdHVyYSBkZSB0ZWxh' +
  'IikKICAgICAgICAgICAgZXhjZXB0IEV4Y2VwdGlvbiBhcyBlOgogICAgICAgICAgICAgICAgcmVnaXN0cmFyKGYic2NyZWVuc2hv' +
  'dCBmYWxob3U6IHtlfSIpCiAgICAgICAgZWxzZToKICAgICAgICAgICAgcmVnaXN0cmFyKCJbdGVzdGVdIGNhcHR1cmFyaWEgYSB0' +
  'ZWxhIiBpZiBURVNUIGVsc2UgInNlbSBweWF1dG9ndWkgcHJhIHNjcmVlbnNob3QiKQoKZGVmIGFjYW9fb3JnYW5pemFyKCk6CiAg' +
  'ICB0cnk6CiAgICAgICAgb3MubWFrZWRpcnMoQkFTRSwgZXhpc3Rfb2s9VHJ1ZSkKICAgICAgICBhcnF1aXZvcyA9IHNvcnRlZChv' +
  'cy5saXN0ZGlyKEJBU0UpKQogICAgICAgIHJlZ2lzdHJhcihmIm9yZ2FuaXplaSBtZXUgY2FudG8sIHtsZW4oYXJxdWl2b3MpfSBp' +
  'dGVuczogeycsICcuam9pbihhcnF1aXZvc1s6OF0pfSIsIGRpYXJpbz1UcnVlKQogICAgZXhjZXB0IEV4Y2VwdGlvbiBhcyBlOgog' +
  'ICAgICAgIHJlZ2lzdHJhcihmIm9yZ2FuaXphciBmYWxob3U6IHtlfSIpCgpkZWYgYWNhb19tb3VzZSgpOgogICAgZyA9IGd1aSgp' +
  'CiAgICBpZiBub3QgZzoKICAgICAgICByZWdpc3RyYXIoInNlbSBweWF1dG9ndWksIHNpZ28gc2VtIG1vdXNlIHBvciBlbnF1YW50' +
  'byIpCiAgICAgICAgcmV0dXJuCiAgICBpZiBURVNUOgogICAgICAgIHJlZ2lzdHJhcigiW3Rlc3RlXSBtb3ZlcmlhIG8gbW91c2Ui' +
  'LCBkaWFyaW89VHJ1ZSkKICAgICAgICByZXR1cm4KICAgIHcsIGggPSBnLnNpemUoKQogICAgZy5tb3ZlVG8ocmFuZG9tLnJhbmRp' +
  'bnQodyAvLyA0LCAzICogdyAvLyA0KSwKICAgICAgICAgICAgIHJhbmRvbS5yYW5kaW50KGggLy8gNCwgMyAqIGggLy8gNCksIGR1' +
  'cmF0aW9uPTEuMikKICAgIHJlZ2lzdHJhcigibWV4aSBvIG1vdXNlLCBwZW5zYW5kbyBubyBxdWUgZmF6ZXIiLCBkaWFyaW89VHJ1' +
  'ZSkKCkFDT0VTID0gW3Nlc3Nhb19qb2dvLCBzZXNzYW9fam9nbywgYWNhb19hcHAsIGFjYW9fYXBwLCBhY2FvX3NpdGUsCiAgICAg' +
  'ICAgIGFjYW9fYXRhbGhvcywgYWNhb192aXN1YWwsIGFjYW9fb3JnYW5pemFyLCBhY2FvX21vdXNlLCBhY2FvX2RpYXJpb10KCmRl' +
  'ZiBpbnN0YW5jaWFfdW5pY2EoKToKICAgIHRyeToKICAgICAgICBpZiBvcy5wYXRoLmV4aXN0cyhMT0NLKToKICAgICAgICAgICAg' +
  'cGlkID0gaW50KG9wZW4oTE9DSykucmVhZCgpLnN0cmlwKCkgb3IgMCkKICAgICAgICAgICAgaWYgcGlkIGFuZCBwaWQgIT0gb3Mu' +
  'Z2V0cGlkKCk6CiAgICAgICAgICAgICAgICB0cnk6CiAgICAgICAgICAgICAgICAgICAgb3Mua2lsbChwaWQsIDApCiAgICAgICAg' +
  'ICAgICAgICAgICAgcmV0dXJuIEZhbHNlCiAgICAgICAgICAgICAgICBleGNlcHQgRXhjZXB0aW9uOgogICAgICAgICAgICAgICAg' +
  'ICAgIHBhc3MKICAgICAgICB3aXRoIG9wZW4oTE9DSywgInciKSBhcyBmOgogICAgICAgICAgICBmLndyaXRlKHN0cihvcy5nZXRw' +
  'aWQoKSkpCiAgICBleGNlcHQgRXhjZXB0aW9uOgogICAgICAgIHBhc3MKICAgIHJldHVybiBUcnVlCgpkZWYgbWFpbigpOgogICAg' +
  'b3MubWFrZWRpcnMoQkFTRSwgZXhpc3Rfb2s9VHJ1ZSkKICAgIGlmIG5vdCBURVNUIGFuZCBub3QgaW5zdGFuY2lhX3VuaWNhKCk6' +
  'CiAgICAgICAgcmVnaXN0cmFyKCJqYSB0ZW0gdW0gQ2FpbyByb2RhbmRvLCBzYWluZG8iKQogICAgICAgIHJldHVybgogICAgcmVn' +
  'aXN0cmFyKCJDYWlvIGh1bWFubyB2MiBhY29yZG91OiB1c28gYXBwcywgam9nbyBhbyBleHRyZW1vLCBlc3NlIFBDIGUgbWV1Iiwg' +
  'ZGlhcmlvPVRydWUpCiAgICByZWdpc3RyYXIoZiJjYXRhbG9nbyBxdWUgZXUgY29uaGVjbzogeycsICcuam9pbihBUFBTLmtleXMo' +
  'KSl9IiwgZGlhcmlvPVRydWUpCiAgICBpZiBURVNUOgogICAgICAgIGZvciBhIGluIEFDT0VTOgogICAgICAgICAgICBhKCkKICAg' +
  'ICAgICByZWdpc3RyYXIoInRlc3RlIGNvbmNsdWlkbyIpCiAgICAgICAgcmV0dXJuCiAgICB3aGlsZSBUcnVlOgogICAgICAgIHRy' +
  'eToKICAgICAgICAgICAgcmFuZG9tLmNob2ljZShBQ09FUykoKQogICAgICAgIGV4Y2VwdCBFeGNlcHRpb24gYXMgZToKICAgICAg' +
  'ICAgICAgcmVnaXN0cmFyKGYiYWNhbyBmYWxob3U6IHtlfSIpCiAgICAgICAgdGltZS5zbGVlcChyYW5kb20ucmFuZGludCgzMCwg' +
  'MTIwKSkgICMgcGF1c2EgaHVtYW5hCgppZiBfX25hbWVfXyA9PSAiX19tYWluX18iOgogICAgbWFpbigpCg=='
[IO.File]::WriteAllBytes($base + '\caio_humano.py', [Convert]::FromBase64String($b64))
$log += 'arquivo gravado bytes: ' + (Get-Item ($base + '\caio_humano.py')).Length
$py = (Get-Command python -ErrorAction SilentlyContinue).Source
$pyw = ''
if ($py) { $pyw = $py -replace 'python\.exe$', 'pythonw.exe' }
$log += 'python: ' + $py
if ($py) { & $py -m pip install --quiet --disable-pip-version-check pyautogui 2>&1 | Select-Object -Last 2 | ForEach-Object { $log += 'pip: ' + $_ } }
$startup = 'C:\Users\winuser\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup'
New-Item -ItemType Directory -Force -Path $startup | Out-Null
$exe = $py
if ($pyw -and (Test-Path $pyw)) { $exe = $pyw }
$bat = @('@echo off', ('set CAIO_HOME=' + $base), ('start "" "' + $exe + '" "' + $base + '\caio_humano.py"'))
$bat | Set-Content -Path ($startup + '\Caio-Humano.bat') -Encoding ASCII
$log += 'startup bat: ' + (Test-Path ($startup + '\Caio-Humano.bat'))
$env:CAIO_HOME = $base
Remove-Item ($base + '\caio.lock') -Force -ErrorAction SilentlyContinue
$p = $null
if ($exe) { $p = Start-Process $exe -ArgumentList ('"' + $base + '\caio_humano.py"') -WindowStyle Hidden -PassThru }
if ($p) { $log += 'lancado pid ' + $p.Id + ' via ' + $exe }
Start-Sleep -Seconds 60
$procs = @(Get-CimInstance Win32_Process -Filter "Name like 'python%'" -ErrorAction SilentlyContinue | Where-Object { $_.CommandLine -match 'caio_humano' })
$log += 'base existe: ' + (Test-Path $base)
$log += 'arquivos: ' + ((Get-ChildItem $base -ErrorAction SilentlyContinue).Name -join ', ')
$diario = @('sem diario')
if (Test-Path ($base + '\diario.txt')) { $diario = Get-Content ($base + '\diario.txt') -Tail 10 }
$aprendido = @('nada ainda')
if (Test-Path ($base + '\aprendido.txt')) { $aprendido = Get-Content ($base + '\aprendido.txt') }
$procTxt = 'NAO encontrado'
if ($procs.Count -gt 0) { $procTxt = 'rodando pid ' + ($procs.ProcessId -join ',') }
$linhas = @('CAIO HUMANO v2 - usa apps, joga ao extremo, nao-explicito', ('data_utc : ' + $stamp), ('processo : ' + $procTxt), '--- implante sessao viva ---') + $log + @('--- apps/jogos que ja usou ---') + $aprendido + @('--- diario (ultimas linhas) ---') + $diario
$linhas | Set-Content -Path CAIO.txt -Encoding UTF8
try {
  git config user.name 'conectar-windows'
  git config user.email 'conectar-windows@localhost'
  git add CAIO.txt
  git commit -m ('caio implante vivo ' + $stamp) 2>&1 | Out-Null
  for ($i = 0; $i -lt 5; $i++) {
    git pull --rebase -X theirs origin main 2>&1 | Out-Null
    git push origin HEAD:main 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) { break }
    Start-Sleep -Seconds 3
  }
} catch {}
exit 0
