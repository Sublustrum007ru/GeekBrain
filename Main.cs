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