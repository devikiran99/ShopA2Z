import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';
import '../providers/telescope_provider.dart';

class ReportPage extends StatefulWidget {
  static const String routeName = 'report';

  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  DateTime selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                width: 300,
                height: 300,
                child: Consumer<OrderProvider>(
                  builder: (context, provider, child) =>
                      FutureBuilder<List<Map<String, dynamic>>>(
                    future: provider.preparePieChartDataForBrand(
                        Provider.of<TelescopeProvider>(context, listen: false)
                            .telescopeList),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        final mapList = snapshot.data!;
                        return PieChart(PieChartData(
                            sections: mapList
                                .map((e) => PieChartSectionData(
                                    title:
                                        '${e['brand']}\n${(e['percent'] as double).round()}%',
                                    showTitle: true,
                                    value: e['percent'],
                                    color: e['color'],
                                    radius: 80,
                                    titleStyle: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16.0,
                                      color: Colors.white,
                                    )))
                                .toList()));
                      }
                      if (snapshot.hasError) {
                        return const Center(
                          child: Text('Error loading data'),
                        );
                      }
                      return Center(child: const CircularProgressIndicator());
                    },
                  ),
                ),
              ),
              const SizedBox(height: 30,),
              SizedBox(
                width: 200,
                height: 200,
                child: YearPicker(
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                  selectedDate: selectedDate,
                  onChanged: (value) {
                    setState(() {
                      selectedDate = value;
                    });
                  },
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.95,
                height: 400,
                child: Consumer<OrderProvider>(
                  builder: (context, provider, child) => FutureBuilder<Map<num, double>>(
                    future: provider.prepareLineChartForYearlySale(selectedDate.year),
                    builder: (context, snapshot) {
                      if(snapshot.hasData) {
                        final map = snapshot.data!;
                        return LineChart(
                          LineChartData(
                            minX: 1,
                            minY: 0,
                            maxX: 12,
                            maxY: provider.findMaxY(map),
                            lineBarsData: [
                              LineChartBarData(
                                spots: provider.generateSpots(map),
                                isCurved: true,
                                isStrokeCapRound: true,
                                barWidth: 4,
                                color: Colors.deepPurple,

                              ),
                            ],
                            titlesData: FlTitlesData(
                              topTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: false)
                              ),
                              rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false)
                              ),
                              bottomTitles: AxisTitles(
                                axisNameWidget: const Text('Month of the year'),
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 30,
                                  getTitlesWidget: getBottomTitleWidgets
                                )
                              )
                            )
                          )
                        );
                      }
                      if (snapshot.hasError) {
                        return const Center(
                          child: Text('Error loading data'),
                        );
                      }
                      return Center(child: const CircularProgressIndicator());
                    },
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget getBottomTitleWidgets(double value, TitleMeta meta) {
    Widget text;
    const style = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.bold,
    );
    switch(value.toInt()) {
      case 2:
        text = const Text('FEB', style: style,);
        break;
      case 4:
        text = const Text('APR', style: style,);
        break;
      case 6:
        text = const Text('JUN', style: style,);
        break;
      case 8:
        text = const Text('AUG', style: style,);
        break;
      case 10:
        text = const Text('OCT', style: style,);
        break;
      case 12:
        text = const Text('DEC', style: style,);
        break;
      default:
        text = const Text('', style: style,);
        break;
    }

    return SideTitleWidget(axisSide: meta.axisSide, child: text);
  }
}
