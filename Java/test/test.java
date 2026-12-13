import java.time.LocalDate;
import java.time.Period;
import java.util.ArrayList;
import java.util.List;

public class test {

    public static int calculateAge(LocalDate birthDate) {
        if (birthDate != null) {
            return Period.between(birthDate, LocalDate.now()).getYears();
        } else {
            return 0;
        }
    }

    public static void main(String[] args) {
        int test = calculateAge(LocalDate.of(1986, 3, 9));
        System.out.println(test + " лет");

        List<String> list1 = new ArrayList<>();
                list1.add("test1");


        for (int i = 0; i < list1.size(); i++) {
            System.out.println(list1.get(i));
        }

    }
}
