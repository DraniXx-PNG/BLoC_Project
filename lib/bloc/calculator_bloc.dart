import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part '../event/calculator_event.dart';
part '../state/calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc() : super(CalculatorInitial()) {

    on<AddEvent>((event, emit) {
      emit(CalculatorResult(result: event.num1 + event.num2));
    });

    on<SubtractEvent>((event, emit) {
      emit(CalculatorResult(result: event.num1 - event.num2));
    });

    on<MultiplyEvent>((event, emit) {
      emit(CalculatorResult(result: event.num1 * event.num2));
    });

    on<DivideEvent>((event, emit) {
      if (event.num2 == 0) {
        emit(CalculatorError(message: "Tidak bisa dibagi 0"));
      } else {
        emit(CalculatorResult(result: event.num1 / event.num2));
      }
    });

    on<ResetCalculator>((event, emit) {
      emit(CalculatorInitial());
    });

  }
}
