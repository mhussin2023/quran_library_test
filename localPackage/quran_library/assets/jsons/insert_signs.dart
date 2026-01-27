import 'dart:convert';
import 'dart:io';
import 'dart:async';

import 'package:path/path.dart' as path;

const String mark="۞";


List<Map<String, int>> pointers=[
  {"sura":2,"aya":26},
  {"sura":2,"aya":30},
  {"sura":3,"aya":15}

];

Future<List<dynamic>> readJsonFile(String filePath) async {
  var input = await File(filePath).readAsString();
  var map = jsonDecode(input);
  return map;
}


main() async {
  // Source - https://stackoverflow.com/a/71633953
// Posted by TYJ, modified by community. See post 'Timeline' for change history
// Retrieved 2026-01-25, License - CC BY-SA 4.0
var filePath = 'C:\\Flutter_Projects\\quran_library_test\\localPackage\\quran_library\\assets\\jsons\\quran_hafs.json';
var data= await readJsonFile(filePath);
var newData=[];
var dataList=data.toList();


//int fnd_indx=dataList.indexWhere((test)=>test['sura_no']==y['sura'] && test['aya_no']==y['aya']);


  for (Map<String, int> y in pointers) {
    int fnd_indx=dataList.indexWhere((test)=>test['sura_no']==y['sura'] && test['aya_no']==y['aya']);
    dataList[fnd_indx]['aya_text']=mark+dataList[fnd_indx]['aya_text'];

    //var found=data.firstWhere((test)=>test['sura_no']==y['sura'] && test['aya_no']==y['aya']);

    print(dataList[fnd_indx]['aya_text']);
  }

  for(int i=0;i<dataList.length;i++){
newData.add(dataList[i]);
  }
//print(newData);

  // 1. Encode the list of maps to a JSON string.
  var newJsonString = jsonEncode(newData);

  // 2. Define the path for the new file.
  var newFilePath = 'C:\\Flutter_Projects\\quran_library_test\\localPackage\\quran_library\\assets\\jsons\\quran_hafs_updated.json';

  // 3. Write the string to the new file.
  await File(newFilePath).writeAsString(newJsonString);

  print('Successfully wrote updated data to $newFilePath');


}