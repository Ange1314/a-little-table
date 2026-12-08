' 时间线 TimeLine - 启动（Windows）
'
' 干什么      双击这个文件。服务在后台起来，浏览器自己打开。
' 需要什么    Python 3.8+，且 pythonw.exe（或 python.exe）在 PATH 里。
' 没反应      弹窗会说明原因。
'
' 为什么只有这一个入口：
'    两个入口 = 用户每次都要判断"该点哪个"。现在：双击它。
'
' 桌面图标：
'    第一次双击会在桌面放一个「TimeLine」。不想要就删掉，删了不会再生成。
'    包挪了位置，下一次双击会把快捷方式的目标自动改到新位置。

Option Explicit
Dim fso, sh, base, q, pathVar, parts, i, cand, exe, icoPath, markPath

Set fso = CreateObject("Scripting.FileSystemObject")
Set sh  = CreateObject("WScript.Shell")

base = fso.GetParentFolderName(WScript.ScriptFullName)
q    = Chr(34)

' 服务脚本：优先同目录，其次上级的「时间线MVP」目录（开发源）
Dim srv
srv = base & "\文件打开服务.py"
If Not fso.FileExists(srv) Then
    srv = fso.GetParentFolderName(base) & "\时间线MVP\文件打开服务.py"
End If
If Not fso.FileExists(srv) Then
    MsgBox "找不到 文件打开服务.py。" & vbCrLf & vbCrLf & _
           "请确认这个启动器和服务脚本在同一个项目里。", 16, "时间线 TimeLine"
    WScript.Quit
End If

' 找解释器：优先 pythonw（无窗口），退回 python（隐藏窗口）
exe = ""
pathVar = sh.ExpandEnvironmentStrings("%PATH%")
parts = Split(pathVar, ";")
For Each cand In Array("pythonw.exe", "python.exe")
    For i = 0 To UBound(parts)
        If Trim(parts(i)) <> "" Then
            If fso.FileExists(Trim(parts(i)) & "\" & cand) Then
                exe = Trim(parts(i)) & "\" & cand
                Exit For
            End If
        End If
    Next
    If exe <> "" Then Exit For
Next

If exe = "" Then
    MsgBox "没找到 Python。" & vbCrLf & vbCrLf & _
           "装 Python 时勾选 Add python.exe to PATH，再双击这个文件。", 16, "时间线 TimeLine"
    WScript.Quit
End If

' 桌面图标：先放好图标，再起服务
icoPath  = base & "\icon.ico"
markPath = base & "\.desktop-icon-done"
EnsureDesktopIcon base, icoPath, markPath

' 起服务（工作目录 = 服务脚本所在目录）
sh.CurrentDirectory = fso.GetParentFolderName(srv)
sh.Run q & exe & q & " " & q & srv & q, 0, False

' 等服务就绪后打开 App
WScript.Sleep 1500
sh.Run "http://127.0.0.1:9876/", 1, False

Sub EnsureDesktopIcon(pFolder, pIcon, pMark)
    On Error Resume Next

    Dim sf, ws, desk, lnk, sc, fh, markDir, saved

    Set sf = CreateObject("Scripting.FileSystemObject")
    Set ws = CreateObject("WScript.Shell")

    saved = False
    desk = ws.SpecialFolders("Desktop")
    If desk = "" Then Exit Sub

    lnk = desk & "\TimeLine.lnk"

    markDir = sf.GetParentFolderName(pMark)
    If markDir <> "" Then
        If Not sf.FolderExists(markDir) Then sf.CreateFolder markDir
    End If

    If sf.FileExists(lnk) Then
        Set sc = ws.CreateShortcut(lnk)
        If Not sf.FileExists(sc.TargetPath) Then
            sc.TargetPath = WScript.ScriptFullName
            sc.WorkingDirectory = pFolder
            If sf.FileExists(pIcon) Then sc.IconLocation = pIcon & ",0"
            sc.Description = "时间线 TimeLine"
            sc.Save
        End If
    ElseIf Not sf.FileExists(pMark) Then
        Set sc = ws.CreateShortcut(lnk)
        sc.TargetPath = WScript.ScriptFullName
        sc.WorkingDirectory = pFolder
        If sf.FileExists(pIcon) Then sc.IconLocation = pIcon & ",0"
        sc.Description = "时间线 TimeLine"
        sc.Save
        If Err.Number <> 0 Then
            Err.Clear
        Else
            saved = True
        End If

        If saved Then
            Set fh = sf.CreateTextFile(pMark, True)
            fh.WriteLine "created " & Now
            fh.Close
        End If
    End If

    Err.Clear
    On Error GoTo 0
End Sub
