#!/bin/bash
################################################################################
#                    GitHub Pages 部署辅助工具
################################################################################

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

clear
echo -e "${CYAN}╔═══════════════════════════════════════════════╗"
echo "║       A股监控 - GitHub Pages 部署助手         ║"
echo "╚═══════════════════════════════════════════════╝${NC}"
echo ""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${BLUE}📋 部署流程：${NC}"
echo "  1️⃣  登录 GitHub"
echo "  2️⃣  创建仓库"
echo "  3️⃣  上传文件"
echo "  4️⃣  启用 Pages"
echo "  5️⃣  访问网站"
echo ""
echo "════════════════════════════════════════════════"
echo ""

PS3="$(echo -e ${CYAN}请选择操作：${NC})"
options=(
    "🌐 打开 GitHub 登录页面"
    "📁 打开文件夹（准备上传）"
    "📖 查看详细教程"
    "✅ 验证文件完整性"
    "🔗 测试网站是否部署成功"
    "❌ 退出"
)

select opt in "${options[@]}"
do
    case $opt in
        "🌐 打开 GitHub 登录页面")
            echo ""
            echo -e "${GREEN}✓${NC} 正在打开 GitHub..."
            open "https://github.com/login"
            echo ""
            echo -e "${YELLOW}下一步：${NC}"
            echo "  1. 登录 GitHub"
            echo "  2. 点击右上角 + → New repository"
            echo "  3. 仓库名填写：stock-monitor"
            echo "  4. 选择 Public"
            echo "  5. 点击 Create repository"
            echo ""
            ;;
        "📁 打开文件夹（准备上传）")
            echo ""
            echo -e "${GREEN}✓${NC} 正在打开文件夹..."
            open "$SCRIPT_DIR"
            echo ""
            echo -e "${YELLOW}需要上传的文件：${NC}"
            echo "  ✓ index.html"
            echo "  ✓ signals.json"
            echo "  ✓ README.md"
            echo "  ✓ 快速部署.md"
            echo "  ✓ .github 文件夹（如果有）"
            echo ""
            echo -e "${YELLOW}上传方法：${NC}"
            echo "  1. 在 GitHub 仓库页面找到 'uploading an existing file'"
            echo "  2. 拖拽上面的文件到浏览器"
            echo "  3. 点击 'Commit changes'"
            echo ""
            ;;
        "📖 查看详细教程")
            echo ""
            echo -e "${GREEN}✓${NC} 正在打开教程..."
            open "$SCRIPT_DIR/【跟着做】部署教程.md"
            echo ""
            echo -e "${CYAN}💡 提示：${NC}"
            echo "  按照教程一步步操作，保证成功！"
            echo ""
            ;;
        "✅ 验证文件完整性")
            echo ""
            echo -e "${BLUE}📋 检查文件...${NC}"
            echo ""
            
            files=(
                "index.html:网页文件"
                "signals.json:数据文件"
                "README.md:说明文档"
            )
            
            all_ok=true
            for item in "${files[@]}"; do
                file="${item%%:*}"
                desc="${item##*:}"
                if [ -f "$SCRIPT_DIR/$file" ]; then
                    size=$(ls -lh "$SCRIPT_DIR/$file" | awk '{print $5}')
                    echo -e "  ${GREEN}✓${NC} $file ($desc) - $size"
                else
                    echo -e "  ${RED}✗${NC} $file ($desc) - 缺失！"
                    all_ok=false
                fi
            done
            
            echo ""
            if [ "$all_ok" = true ]; then
                echo -e "${GREEN}✅ 所有文件准备就绪！可以上传了！${NC}"
            else
                echo -e "${RED}❌ 有文件缺失，请检查！${NC}"
            fi
            echo ""
            ;;
        "🔗 测试网站是否部署成功")
            echo ""
            echo -e "${YELLOW}请输入您的 GitHub 用户名：${NC}"
            read -p "用户名: " username
            
            if [ -z "$username" ]; then
                echo -e "${RED}错误：用户名不能为空${NC}"
            else
                url="https://${username}.github.io/stock-monitor/"
                echo ""
                echo -e "${BLUE}正在测试网站...${NC}"
                echo -e "网址: ${CYAN}$url${NC}"
                echo ""
                
                # 测试网站是否可访问
                if curl -s -o /dev/null -w "%{http_code}" "$url" | grep -q "200"; then
                    echo -e "${GREEN}✅ 网站部署成功！可以访问！${NC}"
                    echo ""
                    read -p "是否在浏览器中打开？(y/n): " -n 1 -r
                    echo
                    if [[ $REPLY =~ ^[Yy]$ ]]; then
                        open "$url"
                    fi
                else
                    echo -e "${YELLOW}⚠️  网站暂时无法访问${NC}"
                    echo ""
                    echo "可能的原因："
                    echo "  1. 网站还在构建中（等待2-3分钟）"
                    echo "  2. 用户名输入错误"
                    echo "  3. 仓库名不是 stock-monitor"
                    echo "  4. GitHub Pages 未启用"
                    echo ""
                    read -p "是否尝试在浏览器中打开？(y/n): " -n 1 -r
                    echo
                    if [[ $REPLY =~ ^[Yy]$ ]]; then
                        open "$url"
                    fi
                fi
            fi
            echo ""
            ;;
        "❌ 退出")
            echo ""
            echo -e "${GREEN}感谢使用！祝部署顺利！${NC}"
            echo ""
            break
            ;;
        *)
            echo -e "${RED}无效选项${NC}"
            ;;
    esac
done

