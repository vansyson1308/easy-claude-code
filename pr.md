# Easy Claude Code — Biến Claude Code thành một đội ngũ chuyên gia

## Bạn đang dùng Claude Code sai cách.

Hầu hết mọi người mở Claude Code lên, gõ yêu cầu, và hy vọng nó làm đúng. Đôi khi được, đôi khi không. Code ra thì generic, không khớp style project, thiếu test, thiếu error handling. Rồi bạn phải sửa lại, giải thích lại, mất thời gian hơn là tự viết.

**Vấn đề không phải Claude Code dở. Vấn đề là nó đang làm việc một mình.**

---

## Thử tưởng tượng thế này.

Thay vì một con AI cố gắng làm tất cả, bạn có **một đội 24 chuyên gia**, mỗi người giỏi một thứ:

- Bạn cần lên kế hoạch? Có **Planner** — nghiên cứu, phân tích codebase, rồi đưa ra plan chi tiết từng bước.
- Bạn cần code? Có **Frontend Dev** và **Backend Dev** — đọc code cũ của bạn trước, rồi viết code mới theo đúng style project.
- Bạn cần test? Có **Tester** — chạy test, kiểm tra coverage, báo cáo lỗi cụ thể.
- Có bug? **Debugger** truy tìm nguyên nhân gốc, không phải chữa triệu chứng.
- Sắp deploy? **Security Auditor** quét lỗ hổng bảo mật, **Code Reviewer** kiểm tra chất lượng.

Và đây chỉ là đội Engineering. Bạn làm marketing? Có thêm đội nữa:

- **Copywriter** viết headline chuyển đổi cao, **SEO Specialist** tìm keyword, **Email Marketer** thiết kế automation flow, **Growth Hacker** chạy thử nghiệm tăng trưởng...

**24 chuyên gia. Gõ một lệnh. Xong.**

---

## Dùng như thế nào?

Cài vào project của bạn trong 30 giây. Sau đó mở Claude Code và gõ:

**Muốn build feature mới?**
> `/plan Thêm đăng nhập bằng Google OAuth`
> `/cook Implement theo plan vừa tạo`

**Có bug cần fix gấp?**
> `/hotfix User không login được từ sáng nay`

**Sắp merge code?**
> `/review Kiểm tra trước khi merge`
> `/ship Check toàn bộ trước khi deploy`

**Cần viết content?**
> `/blog Viết bài về xu hướng AI 2025`
> `/landing Tạo landing page cho sản phẩm mới`

**Cần chạy quảng cáo?**
> `/ads Setup Google Ads cho sản phẩm B2B`
> `/copy Viết 3 phiên bản headline để A/B test`

Mỗi lệnh tự động gọi đúng chuyên gia, đúng quy trình, trả về kết quả chất lượng production.

---

## Tại sao nó tốt hơn dùng Claude Code thường?

**Claude Code thường:** Bạn nhờ nó viết API → nó viết code generic, thiếu validation, thiếu error handling, không khớp style project của bạn.

**Với Easy Claude Code:** Bạn gõ `/cook Viết API cho products` → Backend Dev agent đọc code cũ của bạn trước, hiểu convention, rồi viết code khớp 100% với project — có validation, có error handling, có test đi kèm.

| | Claude Code thường | Easy Claude Code |
|---|---|---|
| Hiểu project conventions | Phải giải thích mỗi lần | Tự đọc và follow |
| Chất lượng code | Tuỳ hên xui | Nhất quán, production-ready |
| Test | Thường quên | Tự viết kèm |
| Bảo mật | Không check | Có Security Auditor |
| Marketing content | Generic | Framework-driven (PAS, AIDA) |

---

## Ai nên dùng?

- **Developer** muốn ship feature nhanh hơn mà vẫn đảm bảo chất lượng
- **Indie hacker / solopreneur** vừa code vừa làm marketing, cần AI hỗ trợ cả hai
- **Team lead** muốn setup Claude Code chuẩn cho cả team dùng chung
- **Marketer** cần viết content, chạy ads, làm SEO mà không cần background kỹ thuật
- **Freelancer** muốn tăng output gấp đôi với cùng thời gian

---

## Có gì bên trong?

**Engineer Kit** — 12 chuyên gia code
> Lên plan, viết frontend, viết backend, thiết kế database, chạy test, debug, review code, setup CI/CD, kiểm tra bảo mật, viết docs, quản lý git, tối ưu performance.

**Marketing Kit** — 12 chuyên gia marketing
> Viết blog, SEO, email marketing, social media, chạy ads, viết copy, phân tích data, growth hacking, CRM, branding, thiết kế funnel, outreach.

**Bonus: Self-Knowledge** — Tài liệu mà Claude tự viết về cách phát huy tối đa chính nó. Thứ mà không ai khác có.

---

## Miễn phí. Open source. MIT License.

Không phải $99. Không phải $149. **Free.**

```
git clone https://github.com/vansyson1308/easy-claude-code.git
bash easy-claude-code/engineer-kit/install.sh /path/to/your/project
```

30 giây cài đặt. 24 chuyên gia AI sẵn sàng.

**https://github.com/vansyson1308/easy-claude-code**
