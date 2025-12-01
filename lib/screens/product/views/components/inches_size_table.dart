import 'package:flutter/material.dart';

import '../../../../constants.dart';

class InchesSizeTable extends StatelessWidget {
  const InchesSizeTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // يدعم العربية
      child: SizedBox(
        width: double.infinity,
        child: ClipRRect(
          borderRadius:
              const BorderRadius.all(Radius.circular(defaultBorderRadious)),
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(
              Theme.of(context).brightness == Brightness.light
                  ? Colors.grey[200]
                  : Colors.grey[800],
            ),
            border: TableBorder.all(
              color: Theme.of(context).brightness == Brightness.light
                  ? Colors.black12
                  : Colors.white10,
            ),
            columns: const <DataColumn>[
              DataColumn(label: Text('المقاس')),
              DataColumn(label: Text('الرقم')),
              DataColumn(label: Text('الصدر')),
              DataColumn(label: Text('الخصر')),
              DataColumn(label: Text('الأرداف')),
            ],
            rows: const <DataRow>[
              DataRow(
                cells: <DataCell>[
                  DataCell(Text('S')),
                  DataCell(Text('2-4')),
                  DataCell(Text('32')),
                  DataCell(Text('23-25')),
                  DataCell(Text('34-35')),
                ],
              ),
              DataRow(
                cells: <DataCell>[
                  DataCell(Text('M')),
                  DataCell(Text('6-8')),
                  DataCell(Text('34')),
                  DataCell(Text('26-27')),
                  DataCell(Text('36-39')),
                ],
              ),
              DataRow(
                cells: <DataCell>[
                  DataCell(Text('L')),
                  DataCell(Text('9-10')),
                  DataCell(Text('36')),
                  DataCell(Text('28-30')),
                  DataCell(Text('40-42')),
                ],
              ),
              DataRow(
                cells: <DataCell>[
                  DataCell(Text('XL')),
                  DataCell(Text('11-12')),
                  DataCell(Text('38')),
                  DataCell(Text('31-33')),
                  DataCell(Text('40-44')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
