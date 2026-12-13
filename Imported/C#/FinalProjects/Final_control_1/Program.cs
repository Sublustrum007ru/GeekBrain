void PrintArray(string[] array){
    Console.WriteLine("[{0}]", string.Join(", ", array));
}

int FindLength(string[] array, int length){
    int result = 0;
    for(int i = 0; i < array.Length; i++){
        if(array[i].Length <= length){
            result = result + 1;
        }
    }
    return result;
}

string[] CreateArray(string[] array, int newLength){
    string[] newArray = new string[newLength];
    int index = 0;
    for(int i = 0; i < array.Length; i++){
        if(array[i].Length <= newLength){
            newArray[index] = array[i];
            index = index + 1;
        }git 
    }
    return newArray;
}

string[] array = {"Hello", "-2", "world", ":-)", "321", "khg"};
Console.WriteLine($"Исходный массив");
PrintArray(array);
int length = 3;
int newLength = FindLength(array, length);
string[] newArray = CreateArray(array, newLength);
Console.WriteLine();
Console.WriteLine($"Получившийся массив");
PrintArray(newArray);