import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
