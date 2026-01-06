part of '../bloc/calculator_bloc.dart';

@immutable
abstract class CalculatorState {}

class CalculatorInitial extends CalculatorState {}

class CalculatorResult extends CalculatorState {
  final double result;

  CalculatorResult({required this.result});
}

class CalculatorError extends CalculatorState {
  final String message;

  CalculatorError({required this.message});
}