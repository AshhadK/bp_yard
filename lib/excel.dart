// import 'package:android_path_provider/android_path_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';

class _BloodPressureReadings {
  String date;
  String day;
  int systolic;
  int diastolic;
  String time;
  _BloodPressureReadings(
      this.date, this.day, this.time, this.diastolic, this.systolic);
}

class ImportData {
  Future<void> importData(selectedValue) async {
    final Workbook workbook = Workbook();
    List<String> sheetNames = [];
    DateTime currentDateTime = DateTime.now();

    DateFormat monthFormat = DateFormat('MMMM');

    DateTime startDateTime =
        (selectedValue == "Dadda") ? DateTime(2024, 3) : DateTime(2024, 6);

    // Starting from March 2024

    // Generate month names from March 2024 to the current month
    for (DateTime date = startDateTime;
        date.isBefore(currentDateTime) ||
            (date.month == currentDateTime.month &&
                date.year == currentDateTime.year);
        date = DateTime(date.year, date.month + 1)) {
      String month = monthFormat.format(date);
      sheetNames.add(month);
    }

    // Create a worksheet for each month
    for (var sheetName in sheetNames) {
      final Worksheet sheet = workbook.worksheets.addWithName(sheetName);
      List<_BloodPressureReadings> readings =
          await _getBloodPressureReadingsFromFirebase(sheetName, selectedValue);
      List<ExcelDataRow> dataRows = await _buildBloodPressureDataRows(readings);

      // Check if dataRows is not empty before importing
      if (dataRows.isNotEmpty) {
        // Import the list to the corresponding sheet.
        sheet.importData(
            dataRows, 2, 2); // Import data to the first row and column
      }
    }

    // Save and launch the excel.
    final List<int> bytes = workbook.saveAsStream();

    // Dispose the document.
    workbook.dispose();

    // Get the storage folder location using path_provider package.
    try {
      if (await _requestPermission(Permission.storage)) {
        // var downloadsPath = await AndroidPathProvider.downloadsPath;
        // final File file = File('$downloadsPath/BPReadings$selectedValue.xlsx');

        // await file.writeAsBytes(bytes, flush: true);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<bool> _requestPermission(Permission permission) async {
    if (await permission.isGranted) {
      return true;
    } else {
      var result = await permission.request();
      if (result == PermissionStatus.granted) {
        return true;
      }
    }
    return false;
  }

  Future<List<_BloodPressureReadings>> _getBloodPressureReadingsFromFirebase(
      String month, String selectedValue) async {
    List<_BloodPressureReadings> readings = [];

    try {
      String selectedCollection = selectedValue == "Dadda"
          ? "readings$month"
          : "readings$selectedValue$month";

      QuerySnapshot<Map<String, dynamic>> querySnapshot =
          await FirebaseFirestore.instance
              .collection(selectedCollection)
              .orderBy("date", descending: false)
              .get();

      for (var docSnapshot in querySnapshot.docs) {
        Map<String, dynamic> data = docSnapshot.data();
        _BloodPressureReadings reading = _BloodPressureReadings(
          data['date'],
          data['day'],
          data['time'],
          data['diastolic'],
          data['systolic'],
        );
        readings.add(reading);
      }
    } catch (e) {
      print("Error fetching blood pressure readings for $month: $e");
    }

    return readings;
  }

  Future<List<ExcelDataRow>> _buildBloodPressureDataRows(
      List<_BloodPressureReadings> readings) async {
    return readings.map<ExcelDataRow>((_BloodPressureReadings dataRow) {
      return ExcelDataRow(cells: <ExcelDataCell>[
        ExcelDataCell(columnHeader: 'Date', value: dataRow.date),
        ExcelDataCell(columnHeader: 'Day', value: dataRow.day),
        ExcelDataCell(columnHeader: 'Time', value: dataRow.time),
        ExcelDataCell(columnHeader: 'Systolic', value: dataRow.systolic),
        ExcelDataCell(columnHeader: 'Diastolic', value: dataRow.diastolic),
      ]);
    }).toList();
  }
}
