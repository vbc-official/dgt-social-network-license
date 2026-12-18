#!/usr/bin/env python3
"""Python runner and input validator for dgt-social-network-license."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "089",
  "slug": "dgt-social-network-license",
  "title": "Thủ tục xin Giấy phép thiết lập Mạng xã hội trực tuyến",
  "description": "Hướng dẫn chuẩn bị điều kiện kỹ thuật, xác thực người dùng qua số điện thoại/VNeID, lưu trữ dữ liệu tại Việt Nam và lập hồ sơ xin cấp Giấy phép thiết lập Mạng xã hội theo Nghị định 147/2024/NĐ-CP.",
  "category": "TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông số lưu lượng & mô hình",
      "detail": "Ước tính lượt truy cập thường xuyên (lớn hơn hay nhỏ hơn 10.000 lượt/tháng hoặc 1.000 người dùng thường xuyên) để xác định cấp phép hay thông báo."
    },
    {
      "field": "Hạ tầng kỹ thuật & máy chủ",
      "detail": "Hợp đồng thuê máy chủ đặt tại Việt Nam, hệ thống xác thực SĐT/VNeID, bộ lọc từ khóa và lưu trữ nhật ký."
    },
    {
      "field": "Thỏa thuận cung cấp dịch vụ MXH",
      "detail": "Điều khoản sử dụng mạng xã hội công khai, cơ chế báo cáo vi phạm và quy trình xử lý tài khoản vi phạm."
    },
    {
      "field": "Hồ sơ nhân sự quản trị",
      "detail": "Thông tin người chịu trách nhiệm quản lý nội dung (tốt nghiệp đại học trở lên) và nhân sự kỹ thuật vận hành 24/7."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân loại nghĩa vụ Thông báo hay Xin cấp phép theo NĐ 147/2024",
      "actions": [
        "Đánh giá quy mô người dùng: Mạng xã hội có lượng truy cập thường xuyên thấp thực hiện Thông báo; khi vượt ngưỡng phải nộp hồ sơ Xin cấp phép.",
        "Kiểm tra điều kiện ngành nghề trên ĐKKD và tính hợp lệ của tên miền .vn / quốc tế."
      ]
    },
    {
      "stepTitle": "Hoàn thiện tính năng xác thực tài khoản và kiểm duyệt kỹ thuật",
      "actions": [
        "Tích hợp bắt buộc xác thực tài khoản người dùng bằng số điện thoại di động tại Việt Nam hoặc định danh điện tử (VNeID) trước khi đăng bài, bình luận hoặc livestream.",
        "Xây dựng hệ thống lọc tự động từ khóa vi phạm, công cụ báo cáo nội dung xấu độc và lưu trữ dữ liệu người dùng tại Việt Nam."
      ]
    },
    {
      "stepTitle": "Soạn thảo Thỏa thuận sử dụng dịch vụ MXH và Đề án",
      "actions": [
        "Soạn Thỏa thuận cung cấp và sử dụng dịch vụ mạng xã hội nêu rõ các hành vi bị cấm, cơ chế bảo vệ dữ liệu cá nhân và bảo vệ trẻ em.",
        "Hoàn thiện Đơn đề nghị và Đề án thiết lập mạng xã hội kèm sơ đồ tổ chức, nhân sự và hạ tầng kỹ thuật."
      ]
    },
    {
      "stepTitle": "Nộp hồ sơ và chuẩn bị môi trường thẩm định thực tế",
      "actions": [
        "Nộp hồ sơ tới cơ quan có thẩm quyền (Cục Phát thanh, Truyền hình và Thông tin điện tử hoặc Sở được phân cấp).",
        "Cung cấp tài khoản test (User/Moderator/Admin) để cơ quan thẩm định kiểm tra luồng xác thực SĐT, đăng bài và gỡ bài."
      ]
    },
    {
      "stepTitle": "Vận hành hậu kiểm và báo cáo định kỳ",
      "actions": [
        "Hiển thị số Giấy phép/Xác nhận thông báo và đường link Thỏa thuận dịch vụ ở chân trang.",
        "Thực hiện gỡ bỏ nội dung vi phạm trong vòng 24 giờ kể từ khi nhận yêu cầu từ cơ quan chức năng và báo cáo thống kê định kỳ hằng năm."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc xác thực: Chỉ tài khoản đã xác thực bằng SĐT tại Việt Nam hoặc VNeID mới được viết bài, bình luận, livestream và chia sẻ thông tin.",
    "Quy tắc lưu trữ: Lưu trữ thông tin tài khoản, thời gian đăng nhập/đăng xuất và địa chỉ IP tối thiểu 02 năm theo quy định.",
    "Quy tắc 24 giờ: Gỡ bỏ nội dung xâm phạm an ninh quốc gia, bôi nhọ, tin giả trong vòng 24 giờ (hoặc 3 giờ đối với nội dung khẩn cấp)."
  ],
  "pitfalls": [
    "Xây dựng tính năng cộng đồng/diễn đàn trên app bán hàng nhưng không xin phép/thông báo mạng xã hội, dễ bị xử phạt thiết lập MXH không phép.",
    "Cho phép người dùng đăng nhập bằng email ẩn danh và đăng bài tự do mà không xác thực số điện thoại Việt Nam.",
    "Không hiển thị Thỏa thuận sử dụng dịch vụ MXH ngay tại màn hình đăng ký tài khoản."
  ],
  "checklist": [
    "Đơn đề nghị và Đề án thiết lập Mạng xã hội theo Nghị định 147/2024/NĐ-CP.",
    "Văn bản Thỏa thuận cung cấp và sử dụng dịch vụ mạng xã hội công khai.",
    "Đặc tả kỹ thuật luồng xác thực SĐT/VNeID, lưu trữ IP/log tại Việt Nam và bộ lọc kiểm duyệt.",
    "Hồ sơ nhân sự chịu trách nhiệm nội dung/kỹ thuật và tài khoản kiểm thử phục vụ thẩm định."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
