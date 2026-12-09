// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Xem trước đổi tên tệp';

  @override
  String get appDescription =>
      'Xem trước thay đổi tên và phát hiện kết quả trùng lặp mà không truy cập tệp.';

  @override
  String get languageMenuTooltip => 'Chọn ngôn ngữ';

  @override
  String get privacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get appearanceTooltip => 'Chọn giao diện';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Phẳng';

  @override
  String get appearanceSoft => 'Mềm mại';

  @override
  String get purpose =>
      'Xem trước thay đổi mà không truy cập hoặc đổi tên tệp. Nhập một tên tệp trên mỗi dòng không trống.';

  @override
  String get currentFilenames => 'Tên tệp hiện tại';

  @override
  String get filenamesHint => 'ảnh 1.jpg\nảnh 2.jpg';

  @override
  String get findText => 'Văn bản cần tìm';

  @override
  String get replaceWith => 'Thay thế bằng';

  @override
  String get prefix => 'Tiền tố';

  @override
  String get suffix => 'Hậu tố';

  @override
  String get stemOnly => 'Chỉ áp dụng cho tên không gồm phần mở rộng';

  @override
  String get previewChanges => 'Xem trước thay đổi';

  @override
  String get clearInput => 'Xóa nội dung nhập';

  @override
  String get previewResults => 'Kết quả xem trước';

  @override
  String changedCount(int count) {
    return 'Đã đổi: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Không đổi: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Trùng lặp: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Dòng $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Tên đề xuất bị trùng ở các dòng $rows';
  }

  @override
  String get errorNoFilenames => 'Nhập ít nhất một tên tệp.';

  @override
  String get errorTooManyCharacters =>
      'Nội dung nhập không được vượt quá 50.000 ký tự.';

  @override
  String get errorTooManyFilenames => 'Chỉ nhập tối đa 500 tên tệp.';

  @override
  String get errorNoRule => 'Thêm ít nhất một quy tắc thay đổi.';

  @override
  String get errorForbiddenCharacter =>
      'Tên và quy tắc không được chứa ký tự điều khiển, / hoặc \\.';

  @override
  String get errorEmptyProposedName => 'Một quy tắc tạo ra tên tệp trống.';

  @override
  String get errorProposedNameTooLong =>
      'Tên tệp đề xuất vượt quá 255 ký tự Unicode.';

  @override
  String get helpTooltip => 'Trợ giúp & Hướng dẫn';

  @override
  String get helpTitle => 'Hướng dẫn xem trước đổi tên tệp';

  @override
  String get helpProblemSolvedTitle => 'Vấn đề giải quyết';

  @override
  String get helpProblemSolvedContent =>
      'Cho thấy danh sách tên tệp sẽ ra sao sau khi tìm và thay thế, thêm tiền tố và hậu tố, đồng thời đánh dấu các tên đề xuất sẽ trùng nhau, mà không mở, đổi tên hay truy cập bất kỳ tệp nào.';

  @override
  String get helpHowToUseTitle => 'Cách sử dụng';

  @override
  String get helpHowToUseContent =>
      '1. Nhập hoặc dán tên vào Tên tệp hiện tại, mỗi dòng một tên. Dòng trống bị bỏ qua và khoảng trắng ở hai đầu được cắt bỏ.\n2. Điền tùy ý Văn bản cần tìm, Thay thế bằng, Tiền tố và Hậu tố. Việc tìm có phân biệt chữ hoa chữ thường; để trống để chỉ thêm tiền tố hoặc hậu tố.\n3. Khi bật Chỉ áp dụng cho tên không gồm phần mở rộng, phần mở rộng sau dấu chấm cuối cùng được giữ nguyên; tắt đi để đổi toàn bộ tên.\n4. Chạm vào Xem trước thay đổi. Xóa nội dung nhập làm trống mọi ô và xóa bản xem trước.';

  @override
  String get helpReadingResultsTitle => 'Đọc kết quả';

  @override
  String get helpReadingResultsContent =>
      'Đã đổi, Không đổi và Trùng lặp tóm tắt cả danh sách. Mỗi hàng hiển thị số dòng, tên gốc và sau mũi tên là tên đề xuất. Quy tắc được áp dụng theo thứ tự: thay mọi lần xuất hiện của văn bản cần tìm, sau đó thêm tiền tố, rồi thêm hậu tố. Khi các tên đề xuất giống hệt nhau, mỗi tên được đánh dấu bằng Tên đề xuất bị trùng ở các dòng kèm số dòng.';

  @override
  String get helpExampleTitle => 'Ví dụ';

  @override
  String get helpExampleContent =>
      'Tên tệp hiện tại: photo 1.jpg, photo 2.jpg, photo 3.jpg\nVăn bản cần tìm: photo · Thay thế bằng: trip · Hậu tố: _web · Chỉ áp dụng cho tên không gồm phần mở rộng: bật\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nĐã đổi: 3 · Không đổi: 0 · Trùng lặp: 0';

  @override
  String get helpLimitsTitle => 'Xác thực & Giới hạn';

  @override
  String get helpLimitsContent =>
      'Nhập từ 1 đến 500 tên tệp và không quá 50.000 ký tự, và đặt ít nhất một quy tắc: văn bản cần tìm khác với Thay thế bằng, tiền tố hoặc hậu tố. Tên và quy tắc không được chứa ký tự điều khiển, / hoặc \\. Quy tắc không được tạo ra tên trống hoặc tên dài hơn 255 ký tự Unicode. Ở chế độ chỉ áp dụng cho tên, dấu chấm ở vị trí đầu hoặc cuối không được coi là dấu tách phần mở rộng. Trùng lặp là khớp chính xác có phân biệt chữ hoa chữ thường; ứng dụng không kiểm tra quy tắc đặt tên tệp của hệ điều hành nào. Sau khi có lỗi, bản xem trước hợp lệ gần nhất vẫn ở trên màn hình.';

  @override
  String get helpDataAndPrivacyTitle => 'Dữ liệu cục bộ & Quảng cáo';

  @override
  String get helpDataAndPrivacyContent =>
      'Tên tệp, quy tắc và bản xem trước gần nhất chỉ được lưu trên thiết bị này và được khôi phục khi bạn mở lại ứng dụng; Xóa nội dung nhập sẽ xóa chúng. Ứng dụng không bao giờ đọc, đổi tên hay lưu tệp, không tự đọc bộ nhớ tạm và không cần quyền bộ nhớ hay tài khoản; bản thân ứng dụng không gửi gì lên máy chủ. Bản xem trước chỉ rời khỏi ứng dụng khi bạn nhấn Sao chép kết quả để đưa văn bản vào bộ nhớ tạm, hoặc Chia sẻ kết quả để chuyển văn bản, kể cả tên tệp, cho ứng dụng bạn chọn trong bảng chia sẻ của hệ thống; sau đó ứng dụng đó quyết định văn bản được gửi đi đâu.Ngôn ngữ và giao diện bạn chọn cũng được lưu trên thiết bị này. Biểu ngữ AdMob tiêu chuẩn ở cuối màn hình là phần duy nhất của ứng dụng dùng mạng.';

  @override
  String get adPrivacyOptions => 'Tùy chọn quyền riêng tư quảng cáo';

  @override
  String get adPrivacyError =>
      'Tùy chọn quyền riêng tư hiện không khả dụng. Vui lòng thử lại sau.';

  @override
  String get copyResultTooltip => 'Sao chép kết quả';

  @override
  String get shareResultTooltip => 'Chia sẻ kết quả';

  @override
  String get resultCopied => 'Đã sao chép kết quả';

  @override
  String get tryExample => 'Thử ví dụ';
}
