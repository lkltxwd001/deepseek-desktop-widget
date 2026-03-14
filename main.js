const { app, BrowserWindow } = require('electron');
const path = require('path');

function createWindow() {
  const win = new BrowserWindow({
    width: 350,
    height: 500,
    type: 'toolbar',    // 窗口类型
    frame: false,       // 去掉标题栏和边框
    transparent: true,  // 背景半透明（如果 CSS 支持）
    alwaysOnTop: true,  // 永远置顶
    webPreferences: {
      nodeIntegration: true,
      contextIsolation: false
    }
  });

  // 初始加载 DeepSeek 官网测试，后续我们可以改成加载本地 HTML
  win.loadURL('https://www.deepseek.com');

  // 调试用的，如果想看控制台可以取消下面一行的注释
  // win.webContents.openDevTools();
}

app.whenReady().then(createWindow);

app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') app.quit();
});