void PrintArray(string[] array){
    Console.WriteLine("[{0}]", string.Join(", ", array));
}

int FindLiength(string[] array, int length){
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
    for(int i = 0; i <= array.Length; i++){
        if(array[i].Length <= newLength){
            newArray[index] = array[i];
            index == index = 1;
        }
    }
    return newArray;
}

