#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="089"
SKILL_SLUG="dgt-social-network-license"
REPO_URL="https://github.com/vbc-official/dgt-social-network-license.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông số lưu lượng & mô hình" "Ước tính lượt truy cập thường xuyên (lớn hơn hay nhỏ hơn 10.000 lượt/tháng hoặc 1.000 người dùng thường xuyên) để xác định cấp phép hay thông báo."
  printf '  - %s: %s\n' "Hạ tầng kỹ thuật & máy chủ" "Hợp đồng thuê máy chủ đặt tại Việt Nam, hệ thống xác thực SĐT/VNeID, bộ lọc từ khóa và lưu trữ nhật ký."
  printf '  - %s: %s\n' "Thỏa thuận cung cấp dịch vụ MXH" "Điều khoản sử dụng mạng xã hội công khai, cơ chế báo cáo vi phạm và quy trình xử lý tài khoản vi phạm."
  printf '  - %s: %s\n' "Hồ sơ nhân sự quản trị" "Thông tin người chịu trách nhiệm quản lý nội dung (tốt nghiệp đại học trở lên) và nhân sự kỹ thuật vận hành 24/7."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Đơn đề nghị và Đề án thiết lập Mạng xã hội theo Nghị định 147/2024/NĐ-CP."
  printf '%s\n' "2. [ ] Văn bản Thỏa thuận cung cấp và sử dụng dịch vụ mạng xã hội công khai."
  printf '%s\n' "3. [ ] Đặc tả kỹ thuật luồng xác thực SĐT/VNeID, lưu trữ IP/log tại Việt Nam và bộ lọc kiểm duyệt."
  printf '%s\n' "4. [ ] Hồ sơ nhân sự chịu trách nhiệm nội dung/kỹ thuật và tài khoản kiểm thử phục vụ thẩm định."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Phân loại nghĩa vụ Thông báo hay Xin cấp phép theo NĐ 147/2024"
  printf '   - %s\n' "Đánh giá quy mô người dùng: Mạng xã hội có lượng truy cập thường xuyên thấp thực hiện Thông báo; khi vượt ngưỡng phải nộp hồ sơ Xin cấp phép."
  printf '   - %s\n' "Kiểm tra điều kiện ngành nghề trên ĐKKD và tính hợp lệ của tên miền .vn / quốc tế."
  printf '%s\n' "2. Hoàn thiện tính năng xác thực tài khoản và kiểm duyệt kỹ thuật"
  printf '   - %s\n' "Tích hợp bắt buộc xác thực tài khoản người dùng bằng số điện thoại di động tại Việt Nam hoặc định danh điện tử (VNeID) trước khi đăng bài, bình luận hoặc livestream."
  printf '   - %s\n' "Xây dựng hệ thống lọc tự động từ khóa vi phạm, công cụ báo cáo nội dung xấu độc và lưu trữ dữ liệu người dùng tại Việt Nam."
  printf '%s\n' "3. Soạn thảo Thỏa thuận sử dụng dịch vụ MXH và Đề án"
  printf '   - %s\n' "Soạn Thỏa thuận cung cấp và sử dụng dịch vụ mạng xã hội nêu rõ các hành vi bị cấm, cơ chế bảo vệ dữ liệu cá nhân và bảo vệ trẻ em."
  printf '   - %s\n' "Hoàn thiện Đơn đề nghị và Đề án thiết lập mạng xã hội kèm sơ đồ tổ chức, nhân sự và hạ tầng kỹ thuật."
  printf '%s\n' "4. Nộp hồ sơ và chuẩn bị môi trường thẩm định thực tế"
  printf '   - %s\n' "Nộp hồ sơ tới cơ quan có thẩm quyền (Cục Phát thanh, Truyền hình và Thông tin điện tử hoặc Sở được phân cấp)."
  printf '   - %s\n' "Cung cấp tài khoản test (User/Moderator/Admin) để cơ quan thẩm định kiểm tra luồng xác thực SĐT, đăng bài và gỡ bài."
  printf '%s\n' "5. Vận hành hậu kiểm và báo cáo định kỳ"
  printf '   - %s\n' "Hiển thị số Giấy phép/Xác nhận thông báo và đường link Thỏa thuận dịch vụ ở chân trang."
  printf '   - %s\n' "Thực hiện gỡ bỏ nội dung vi phạm trong vòng 24 giờ kể từ khi nhận yêu cầu từ cơ quan chức năng và báo cáo thống kê định kỳ hằng năm."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc xác thực: Chỉ tài khoản đã xác thực bằng SĐT tại Việt Nam hoặc VNeID mới được viết bài, bình luận, livestream và chia sẻ thông tin."
  printf '  * %s\n' "Quy tắc lưu trữ: Lưu trữ thông tin tài khoản, thời gian đăng nhập/đăng xuất và địa chỉ IP tối thiểu 02 năm theo quy định."
  printf '  * %s\n' "Quy tắc 24 giờ: Gỡ bỏ nội dung xâm phạm an ninh quốc gia, bôi nhọ, tin giả trong vòng 24 giờ (hoặc 3 giờ đối với nội dung khẩn cấp)."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
