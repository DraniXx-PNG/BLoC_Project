part of '../bloc/calculator_bloc.dart';

@immutable
abstract class CalculatorEvent {
  final double num1;
  final double num2;

  CalculatorEvent({required this.num1, required this.num2});
}



class AddEvent extends CalculatorEvent {
  AddEvent({required super.num1, required super.num2});
}

class SubtractEvent extends CalculatorEvent {
  SubtractEvent({required super.num1, required super.num2});
}

class MultiplyEvent extends CalculatorEvent {
  MultiplyEvent({required super.num1, required super.num2});
}

class DivideEvent extends CalculatorEvent {
  DivideEvent({required super.num1, required super.num2});
}

class ResetCalculator extends CalculatorEvent {
  ResetCalculator() : super(num1: 0, num2: 0);
}




