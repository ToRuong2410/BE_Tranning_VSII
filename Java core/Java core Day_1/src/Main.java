import java.util.ArrayList;
import java.util.List;

public class Main {

    /**
     * Xử lý danh sách: chỉ lấy phần tử chứa '@',
     * xóa các '@' phía trước (chỉ giữ '@' cuối cùng),
     * và thay phần sau '@' cuối cùng bằng "..."
     */
    public static List<String> processList(List<String> inputList) {
        List<String> result = new ArrayList<>();

        for (String item : inputList) {
            if (item == null || !item.contains("@")) {
                continue; // bỏ qua phần tử không chứa '@'
            }

            int lastAtIndex = item.lastIndexOf('@');

            // Phần trước '@' cuối cùng, loại bỏ tất cả ký tự '@'
            String prefix = item.substring(0, lastAtIndex).replace("@", "");

            // Ghép lại: prefix + '@' + "..."
            result.add(prefix + "@...");
        }

        return result;
    }

    public static void main(String[] args) {
        List<String> input = List.of(
                "Java",
                "JavaCore",
                "List",
                "ArrayList",
                "tran.the.dung@vsi-international.com",
                "dungtt@gmail.com",
                "d@ung@vsi-international.com",
                "VietSoftw@re@vsi-international.com",
                "@@@gmail.com"
        );

        List<String> output = processList(input);

        System.out.println("Danh sách kết quả:");
        for (String s : output) {
            System.out.println(s);
        }
    }
}