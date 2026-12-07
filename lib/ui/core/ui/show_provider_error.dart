import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wallet_app/l10n/app_localizations.dart';

void showProviderError(
  BuildContext context,
  WidgetRef ref,
  AsyncValue<Object?>? previous,
  AsyncValue<Object?> next,
  VoidCallback? onRetry,
) {
  next.whenOrNull(
    error: (error, _) {
      final localizations = AppLocalizations.of(context)!;
      late final String message;
      if (error is DioException) {
        switch (error.type) {
          case DioExceptionType.connectionError:
            message = localizations.noInternet;
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.sendTimeout:
          case DioExceptionType.receiveTimeout:
            message = localizations.requestTimeout;
          case DioExceptionType.badResponse:
            message = localizations.requestFailed;
          case DioExceptionType.cancel:
            message = localizations.requestCancelled;
          default:
            message = localizations.unknownError;
        }
      } else {
        message = localizations.unknownError;
      }

      final messenger = ScaffoldMessenger.of(context);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(message),
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.only(left: 10, right: 10),
            action: onRetry == null
                ? null
                : SnackBarAction(
                    label: localizations.retry,
                    onPressed: onRetry,
                  ),
          ),
        );
    },
  );
}
