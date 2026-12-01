#!/bin/bash
cd "$(dirname "$0")"

echo "========================================================"
echo "  教學檔案處理工具包 - Mac 一鍵安裝程式"
echo "========================================================"
echo ""

# [1/3] 檢查 Python 3
if ! command -v python3 &> /dev/null; then
    echo "❌ 找不到 Python 3！"
    echo "請先前往 https://www.python.org/downloads/ 下載安裝 Python 3.10 以上版本，"
    echo "或請您的 AI Agent (Antigravity) 協助安裝。"
    echo ""
    read -p "按 Enter 鍵結束..."
    exit 1
fi

echo "✅ [1/3] 偵測到 Python 版本："
python3 --version
echo ""

# [2/3] 安裝套件
echo "📦 [2/3] 正在安裝 requirements.txt 中的所有工具..."
echo "（視現場網路速度，大約需要 1~3 分鐘，請稍候...）"
echo ""
python3 -m pip install -r requirements.txt
if [ $? -ne 0 ]; then
    echo ""
    echo "❌ 套件安裝過程發生錯誤，請檢查網路連線，或將錯誤訊息貼給 Antigravity 處理。"
    read -p "按 Enter 鍵結束..."
    exit 1
fi

# [3/3] 驗證匯入
echo ""
echo "🔍 [3/3] 正在驗證所有套件是否可正常使用..."
python3 -c "import docx, docxcompose, openpyxl, xlsxwriter, pandas, pptx, pypdf, fitz, pdfplumber, pdf2image, reportlab, fpdf, PIL, matplotlib, qrcode, markitdown, ocrmypdf, docx2pdf, edge_tts, yt_dlp, youtube_transcript_api; print('✅ 全部核心套件匯入成功！')"

if [ $? -ne 0 ]; then
    echo ""
    echo "⚠️ 部分套件匯入失敗，請將畫面訊息提供給 Antigravity 協助檢查。"
    read -p "按 Enter 鍵結束..."
    exit 1
fi

echo ""
echo "========================================================"
echo "  🎉 安裝與驗證全部完成！您可以關閉這個視窗了。"
echo "========================================================"
read -p "按 Enter 鍵結束..."
