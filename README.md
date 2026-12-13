# GeekBrain — учебные проекты

Архив учебных работ, практических заданий и конспектов по программированию.

## Основные разделы

- [Bootcamps](Bootcamps/)
- [C#](C%23/)
- [HTML](HTML/)
- [Java](Java/)
- [Python](Python/)
- [Базы Данных](%D0%91%D0%B0%D0%B7%D1%8B%20%D0%94%D0%B0%D0%BD%D0%BD%D1%8B%D1%85/)
- [Введение в контроль версий](%D0%92%D0%B2%D0%B5%D0%B4%D0%B5%D0%BD%D0%B8%D0%B5%20%D0%B2%20%D0%BA%D0%BE%D0%BD%D1%82%D1%80%D0%BE%D0%BB%D1%8C%20%D0%B2%D0%B5%D1%80%D1%81%D0%B8%D0%B9/)
- [Введение в программирование](%D0%92%D0%B2%D0%B5%D0%B4%D0%B5%D0%BD%D0%B8%D0%B5%20%D0%B2%20%D0%BF%D1%80%D0%BE%D0%B3%D1%80%D0%B0%D0%BC%D0%BC%D0%B8%D1%80%D0%BE%D0%B2%D0%B0%D0%BD%D0%B8%D0%B5/)

## Импортированные проекты (23)

История основных веток исходных репозиториев сохранена в коммитах объединения.

- [Final_control_1](Imported/C%23/FinalProjects/Final_control_1/) — C# / FinalProjects
- [MS_SQL_Seminar_5](Imported/Databases/MS_SQL_Seminar_5/) — Databases
- [GitInstructionWorkshop_2023-10-08](Imported/Git/GitInstructionWorkshop_2023-10-08/) — Git
- [Calculator](Imported/Java/Calculator/) — Java
- [Exceptions](Imported/Java/Exceptions/) — Java
- [JavaCore_Homework_2](Imported/Java/JavaCore_Homework_2/) — Java
- [JavaCore_Homework_3](Imported/Java/JavaCore_Homework_3/) — Java
- [JavaCore_Homework_4](Imported/Java/JavaCore_Homework_4/) — Java
- [JavaDevelopment_Seminar_1](Imported/Java/JavaDevelopment_Seminar_1/) — Java
- [JavaDevelopment_Seminar_2](Imported/Java/JavaDevelopment_Seminar_2/) — Java
- [JavaDevelopment_Seminar_3](Imported/Java/JavaDevelopment_Seminar_3/) — Java
- [JavaDevelopment_Seminar_4](Imported/Java/JavaDevelopment_Seminar_4/) — Java
- [JavaDevelopment_Seminar_5](Imported/Java/JavaDevelopment_Seminar_5/) — Java
- [JavaDevelopment_Seminar_6](Imported/Java/JavaDevelopment_Seminar_6/) — Java
- [Java_Certification](Imported/Java/Java_Certification/) — Java
- [Java_core_seminar3_Terekhov](Imported/Java/Java_core_seminar3_Terekhov/) — Java
- [Leason4](Imported/Java/Leason4/) — Java
- [OOP](Imported/Java/OOP/) — Java
- [gb-notebook](Imported/Java/gb-notebook/) — Java
- [solid-principle-first-seminar](Imported/Java/solid-principle-first-seminar/) — Java
- [Seminar8_file_system](Imported/Python/Seminar8_file_system/) — Python
- [Children_goods_store](Imported/Unclassified/Children_goods_store/) — Unclassified
- [Excample1](Imported/Unclassified/Excample1/) — Unclassified

## Конспект C#

## Синтаксис и команды для работы с языком программирования C#

* **dotnet new** -  Команда создает проект в папке в которой мы находимся. Этой командой мы передаем какой проект мы создаем, самое частое это **"console"**. Получается такая команда **"dotnet new console"** мы говорим что создаваемый проект будет представлять консольное приложение.

* **dotnet run** - эта команда запускает проект. Вводим ее в командной строке/терминале.

<br>

* **Console.Write();** - Инструкция которая выводит данные в консоль/терминал.
* **Console.WriteLine();** - Инструкция которая выводит данные в консоль/терминал, с последующим переходм на новую строку.
* **Console.ReadLine();** - Инструкция которая принимает данные из консоли/терминала.

<br>

* **while** - Инструкция **while** выполняет оператор или блок операторов, пока определенное логическое выражение равно значению **true**. Так как это выражение оценивается перед каждым выполнением цкла, цикл **while** выполняется ноль или несколько раз. 
   * while (условие){  
         Тело цикла  
     }
     * условие - раздел в котором определяется, следует ли выполнять следующую итерацию в цикле. Если значение **true** равно или нет, выполняется следующая итерация; в противном случае цикл завершается. Раздел условие должен быть логическим выражением.
     * тело цикла - должно быть оператором или блоком операторов.

<br>

* **for** - Инструкция **for** выполняет оператор или блок операторов, пока определенное логическое выражение равно значению **true**. 
  
  * for (инициализатор; условие; итератор){  
  Тело цикла   
  }
    * инициализатор - выполняется только один раз при входе в цикл. Как правило, в этом разделе обьявляется и инициализируется локальная переменная цикла. Доступ к объявленной переменной извне оператор **for** невозможен.
    * условие - раздел в котором определяется, следует ли выполнять следующую итерацию в цикле. Если значение **true** равно или нет, выполняется следующая итерация; в противном случае цикл завершается. Раздел условие должен быть логическим выражением.
    * итератор - раздел который определяет, что происходит после каждого выполнения тела цикла.
    * тело цикла - должно быть оператором или блоком операторов.

<br>

* **if if/else и switch** - Операторы **if, if/else и switch** выбирают операторы для выполнения из множества возможных путей на основе значения выражения. Оператор **if** выполняет оператор только в том случае, если предствленное логическое выражение имеет значение **true**. Оператор **if-else** позволяет выбрать, какой из двух путей кода следует использовать на основе логического выражения. Инструкиция **switch** выбирает список инструкций для выполнения на основе сопоставления шаблона с выражением.

<br>

* **int** - оператор указывает что пепеменная является целочисленным типом. Тип **int** это диапозон числе от - 2 147 483 648 до 2 147 483 648, 32-разрядное целое число со знаком.

<br>

* **string** - С точки зрения регулярного программирования строковый тип данных **string** относится к числу самых важных в **C#**. Этот тип определяет и поддерживает символьные строки. В целом ряде других языков программирования строка представляет собой массив символов. А в **C#** строки являются объектами. Следовательно, тип **string** относится к числу ссылочных.

