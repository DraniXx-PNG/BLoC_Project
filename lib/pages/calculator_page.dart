import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/calculator_bloc.dart';

class CalculatorPage extends StatelessWidget {
  CalculatorPage({super.key});

  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();

  double get a => double.tryParse(aController.text) ?? 0;
  double get b => double.tryParse(bController.text) ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kalkulator BLoC')),
      body: Container(
        margin: const EdgeInsets.all(10),
        child: Column(
          children: [
            /// INPUT
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: aController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Nilai A',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: bController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Nilai B',
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            /// BUTTON OPERASI
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    child: const Text("+"),
                    onPressed: () {
                      context.read<CalculatorBloc>().add(
                            AddEvent(num1: a, num2: b),
                          );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    child: const Text("-"),
                    onPressed: () {
                      context.read<CalculatorBloc>().add(
                            SubtractEvent(num1: a, num2: b),
                          );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    child: const Text("x"),
                    onPressed: () {
                      context.read<CalculatorBloc>().add(
                            MultiplyEvent(num1: a, num2: b),
                          );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    child: const Text("/"),
                    onPressed: () {
                      context.read<CalculatorBloc>().add(
                            DivideEvent(num1: a, num2: b),
                          );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// HASIL
            BlocBuilder<CalculatorBloc, CalculatorState>(
              builder: (context, state) {
                if (state is CalculatorResult) {
                  return Text(
                    'Hasil: ${state.result}',
                    style: const TextStyle(fontSize: 24),
                  );
                } else if (state is CalculatorError) {
                  return Text(
                    state.message,
                    style: const TextStyle(fontSize: 18, color: Colors.red),
                  );
                }
                return const Text(
                  'Hasil',
                  style: TextStyle(fontSize: 24),
                );
              },
            ),

            const Spacer(),

            /// RESET
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Reset"),
                onPressed: () {
                  aController.clear();
                  bController.clear();
                  context
                      .read<CalculatorBloc>()
                      .add(ResetCalculator());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
