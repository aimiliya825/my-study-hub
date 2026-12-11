# MyStudyHub 本机一键启动脚本（自动优先使用 JAVA_HOME 下的真实 JDK）
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$javaBin = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME 'bin\java.exe' } else { 'java' }
$jarPath = Join-Path $root 'mystudy-backend\mystudy-web\target\mystudy-web-1.0.0.jar'
$frontendDir = Join-Path $root 'mystudy-frontend'

if (-not (Test-Path $jarPath)) {
  Write-Host '未找到后端打包产物，请先执行: mvn -s mystudy-backend\.mvn\settings.xml -f mystudy-backend\pom.xml clean package' -ForegroundColor Red
  exit 1
}

Write-Host "1/2 启动 SpringBoot3 后端 (8081) -> $javaBin" -ForegroundColor Cyan
Start-Process -FilePath $javaBin -ArgumentList @('-jar', $jarPath, '--server.port=8081') -WorkingDirectory (Join-Path $root 'mystudy-backend\mystudy-web')

Write-Host '2/2 启动 Vue3 Vite 前端 (5173)...' -ForegroundColor Cyan
Write-Host '稍后浏览器访问: http://127.0.0.1:5173  (默认账号: admin / 123456)' -ForegroundColor Green
npm --prefix $frontendDir run dev
