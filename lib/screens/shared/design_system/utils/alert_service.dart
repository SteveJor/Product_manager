import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/config/color_opacity.dart';
import '../../../../app/config/colors.dart';
import '../../../../app/config/constants.dart';
import '../../../../app/l10n/l10n.dart';
import '../../../../app/navigation/routes.dart';
import '../../../../util/dependancies.dart';
import '../../widget/customButton.dart';
import 'dimens.dart';

class AlertService {
  AlertService._();

  static const int _durationSeconds = 3;
  static const int _durationWithActionsSeconds = 6;

  static void showAlert({
    required BuildContext context,
    required String message,
    String? title,
    int? seconds,
    String? actionText,
    String? actionLeftText,
    String? actionRightText,
    Widget? content,
    VoidCallback? onAction,
    VoidCallback? onPressRight,
    VoidCallback? onPressLeft,
    VoidCallback? activePosition,
    Color? backgroundColor,
    Color? actionTextColor,
    Color? actionLeftColor,
    Color? actionRightColor,
    double? snackBarElevation,
    ShapeBorder? snackBarShape,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    TextAlign? textAlign,
    bool isBarrier = true,
    bool withBarrierColor = false,
    AlertType type = AlertType.topBar,
  }) {
    seconds =
        seconds ??
        (onAction == null ? _durationSeconds : _durationWithActionsSeconds);
    switch (type) {
      case AlertType.topBar:
        Flushbar<dynamic>(
          flushbarPosition: FlushbarPosition.TOP,
          flushbarStyle: margin != null
              ? FlushbarStyle.FLOATING
              : FlushbarStyle.GROUNDED,
          animationDuration: const Duration(milliseconds: 500),
          margin: margin?.resolve(TextDirection.ltr) ?? EdgeInsets.zero,
          padding:
              padding?.resolve(TextDirection.ltr) ?? const EdgeInsets.all(16),
          titleText: title == null
              ? null
              : Text(title, textAlign: textAlign ?? TextAlign.center),
          messageText: Text(message, textAlign: textAlign ?? TextAlign.center),
          backgroundColor:
              backgroundColor ?? Theme.of(context).colorScheme.primary,
          duration: Duration(seconds: seconds),
          onTap: (_) => onAction!(),
          mainButton: (onAction != null && actionText != null)
              ? TextButton(onPressed: onAction, child: Text(actionText))
              : null,
        ).show(context);
        break;
      case AlertType.snackBar:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            elevation: snackBarElevation,
            shape: snackBarShape,
            margin: margin,
            padding: padding,
            duration: Duration(seconds: seconds),
            backgroundColor: backgroundColor,
            content: Text(message, textAlign: textAlign),
            action: (onAction != null && actionText != null)
                ? SnackBarAction(
                    label: actionText,
                    onPressed: onAction,
                    textColor:
                        actionTextColor ??
                        Theme.of(context).colorScheme.primary,
                  )
                : null,
          ),
        );
        break;
      case AlertType.modalInfo:
        showDialog<void>(
          context: context,
          builder: (context) {
            return StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                  backgroundColor: ColorsApp.backgroundDark,
                  titlePadding: EdgeInsets.zero,
                  buttonPadding: EdgeInsets.zero,
                  contentPadding: EdgeInsets.zero,
                  actionsPadding: EdgeInsets.zero,
                  title: title != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(15),
                              child: Text(
                                title,
                                style: const TextStyle(
                                  color: ColorsApp.primary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            Divider(
                              color: Colors.grey[300],
                              thickness: 1,
                              height: 0,
                            ),
                          ],
                        )
                      : null,
                  content: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          message,
                          style: const TextStyle(
                            color: ColorsApp.primary,
                            fontFamily: Constants.roboto,
                            fontSize: 22,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    Divider(color: Colors.grey[300], thickness: 1, height: 0),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'OK',
                            style: TextStyle(
                              color: ColorsApp.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
        break;
      case AlertType.modalAction:
        showDialog<void>(
          barrierColor: ColorsApp.background,
          barrierDismissible: isBarrier,
          context: context,
          builder: (context) {
            return StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                  backgroundColor: ColorsApp.backgroundDark,
                  titlePadding: EdgeInsets.zero,
                  buttonPadding: EdgeInsets.zero,
                  contentPadding: EdgeInsets.zero,
                  title: title != null
                      ? Container(
                          decoration: BoxDecoration(
                            border: Border.all(),
                            color: ColorsApp.primary,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(10.0),
                              topRight: Radius.circular(10.0),
                            ),
                          ),
                          //width: double.infinity,
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Text(
                              title,
                              style: const TextStyle(
                                color: ColorsApp.surface,
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        )
                      : null,
                  content: Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(),
                        left: BorderSide(),
                        right: BorderSide(),
                      ),
                      color: ColorsApp.surface,
                    ),
                    child: content,
                  ),
                );
              },
            );
          },
        );
        break;
      case AlertType.modalDoubleAction:
        showDialog<void>(
          barrierColor: withBarrierColor
              ? ColorsApp.background
              : Colors.black54,
          barrierDismissible: isBarrier,
          context: context,
          builder: (context) {
            return StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                  backgroundColor: ColorsApp.surface,
                  titlePadding: const EdgeInsets.only(
                    top: 10,
                    right: 15,
                    left: 15,
                  ),
                  //buttonPadding: EdgeInsets.zero,
                  actionsPadding: const EdgeInsets.only(
                    bottom: 10,
                    right: 10,
                    left: 10,
                  ),
                  contentPadding: EdgeInsets.zero,
                  title: title != null
                      ? Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10.0),
                              topRight: Radius.circular(10.0),
                            ),
                          ),
                          //width: double.infinity,
                          child: Text(
                            title,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 18.sp,
                            ),
                          ),
                        )
                      : null,
                  content: Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: const BoxDecoration(color: ColorsApp.surface),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                        vertical: 15,
                      ),
                      child: content,
                    ),
                  ),
                  actions: [
                    IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                //color: actionLeftColor ?? ColorsApp.primary,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(5),
                                ),
                                border: Border.all(color: ColorsApp.primary),
                              ),
                              child: TextButton(
                                onPressed: onPressLeft,
                                child: Text(
                                  actionLeftText ?? '',
                                  style: const TextStyle(
                                    color: ColorsApp.primary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(color: ColorsApp.surface, width: 10),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: actionRightColor ?? ColorsApp.primary,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                              child: TextButton(
                                onPressed: onPressRight,
                                child: Text(
                                  actionRightText ?? '',
                                  style: const TextStyle(
                                    color: ColorsApp.surface,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
        break;
      case AlertType.modalTripleAction:
        showDialog<void>(
          barrierColor: withBarrierColor
              ? ColorsApp.background
              : Colors.black54,
          barrierDismissible: isBarrier,
          context: context,
          builder: (context) {
            return StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                  backgroundColor: ColorsApp.backgroundDark,
                  titlePadding: const EdgeInsets.only(
                    top: 10,
                    right: 15,
                    left: 15,
                  ),
                  //buttonPadding: EdgeInsets.zero,
                  actionsPadding: const EdgeInsets.only(
                    bottom: 10,
                    right: 10,
                    left: 10,
                  ),
                  contentPadding: EdgeInsets.zero,
                  title: title != null
                      ? Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10.0),
                              topRight: Radius.circular(10.0),
                            ),
                          ),
                          //width: double.infinity,
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        )
                      : null,
                  content: Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: const BoxDecoration(color: ColorsApp.surface),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                        vertical: 15,
                      ),
                      child: content,
                    ),
                  ),
                  actions: [
                    IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                //color: actionLeftColor ?? ColorsApp.primary,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(5),
                                ),
                                border: Border.all(color: ColorsApp.primary),
                              ),
                              child: TextButton(
                                onPressed: onPressLeft,
                                child: Text(
                                  actionLeftText ?? '',
                                  style: const TextStyle(
                                    color: ColorsApp.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Container(color: ColorsApp.surface, width: 10),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: actionRightColor ?? ColorsApp.primary,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                              child: TextButton(
                                onPressed: onPressRight,
                                child: Text(
                                  actionRightText ?? '',
                                  style: const TextStyle(
                                    color: ColorsApp.surface,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
        break;
      case AlertType.modalPhoto:
        showDialog<void>(
          barrierColor: withBarrierColor
              ? ColorsApp.background
              : Colors.black54,
          barrierDismissible: isBarrier,
          context: context,
          builder: (context) {
            return StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                  backgroundColor: ColorsApp.backgroundDark,
                  titlePadding: const EdgeInsets.only(
                    top: 10,
                    right: 15,
                    left: 15,
                  ),
                  //buttonPadding: EdgeInsets.zero,
                  actionsPadding: const EdgeInsets.only(
                    bottom: 10,
                    right: 10,
                    left: 10,
                  ),
                  contentPadding: EdgeInsets.zero,
                  title: title != null
                      ? Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10.0),
                              topRight: Radius.circular(10.0),
                            ),
                          ),
                          //width: double.infinity,
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                        )
                      : null,
                  content: Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: const BoxDecoration(color: ColorsApp.surface),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                        vertical: 15,
                      ),
                      child: content,
                    ),
                  ),
                );
              },
            );
          },
        );
        break;
      case AlertType.withoutAction:
        showDialog<void>(
          barrierColor: withBarrierColor
              ? ColorsApp.background
              : Colors.black54,
          barrierDismissible: isBarrier,
          context: context,
          builder: (context) {
            return StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                  backgroundColor: ColorsApp.background,
                  titlePadding: EdgeInsets.zero,
                  buttonPadding: EdgeInsets.zero,
                  contentPadding: EdgeInsets.zero,
                  title: title != null
                      ? Container(
                          decoration: const BoxDecoration(
                            color: ColorsApp.primary,
                            //shape: BoxShape.circle,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(8.0),
                              topRight: Radius.circular(8.0),
                            ),
                          ),
                          //width: double.infinity,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            child: Text(
                              title,
                              style: const TextStyle(
                                color: ColorsApp.surface,
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        )
                      : null,
                  content: content,
                );
              },
            );
          },
        );
        break;
      case AlertType.activeLocation:
        {
          showModalBottomSheet(
            isDismissible: false,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
            ),
            backgroundColor: ColorsApp.surface,
            isScrollControlled: true,
            useSafeArea: true,
            context: context,
            builder: (context) {
              return StatefulBuilder(
                builder: (BuildContext context, setState) {
                  return SizedBox(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 20,
                          right: 20,
                          bottom: 40,
                        ),
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/world.png",
                              height: MediaQuery.of(context).size.height * 0.30,
                            ),
                            const Text(
                              "Besoin de votre localisation",
                              style: TextStyle(
                                color: ColorsApp.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'Pour simplifier et rendre plus intéressante cette partie, nous avons besoin de connaître votre position lors des différentes prises de photos.',
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.02,
                            ),
                            Text(
                              "Votre localisation ne sera jamais communiquée sans votre consentement",
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.15,
                            ),
                            CustomButton(
                              color: ColorsApp.success,
                              text: "Autoriser ma localisation",
                              onTap: activePosition!,
                            ),
                            const SizedBox(height: 20),
                            CustomButton(
                              textColor: ColorsApp.primary,
                              color: ColorsApp.surface,
                              // colorBorder: ColorsApp.primary,
                              text: "Plus tard",
                              onTap: () {
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        }
    }
  }

  static void showWarringSession({
    required BuildContext context,
    required String message,
    required String? title,
  }) {
    showDialog<void>(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return WillPopScope(
              onWillPop: () async => false,
              child: AlertDialog(
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                backgroundColor: ColorsApp.backgroundDark,
                titlePadding: EdgeInsets.zero,
                buttonPadding: EdgeInsets.zero,
                contentPadding: EdgeInsets.zero,
                title: title != null
                    ? Container(
                        decoration: const BoxDecoration(
                          color: ColorsApp.secondary,
                          //shape: BoxShape.circle,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8.0),
                            topRight: Radius.circular(8.0),
                          ),
                        ),
                        //width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Text(
                            title,
                            style: const TextStyle(
                              color: ColorsApp.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      )
                    : null,
                content: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        message,
                        style: const TextStyle(
                          color: ColorsApp.primary,
                          fontFamily: Constants.roboto,
                          fontSize: 22,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  Divider(color: Colors.grey[300], thickness: 1, height: 0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () {
                          Dependencies.clearAllLocalData();
                          Navigator.of(context).pushNamedAndRemoveUntil<void>(
                            Routes.splashScreen,
                            (route) => false,
                          );
                        },
                        child: Row(
                          children: [
                            Text(
                              'OK',
                              style: TextStyle(
                                color: ColorsApp.primary,
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static void updateApp({
    required BuildContext context,
    required String message,
    required String? title,
  }) {
    showDialog<void>(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return WillPopScope(
              onWillPop: () async => false,
              child: AlertDialog(
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                backgroundColor: ColorsApp.backgroundDark,
                titlePadding: EdgeInsets.zero,
                buttonPadding: EdgeInsets.zero,
                contentPadding: EdgeInsets.zero,
                title: title != null
                    ? Container(
                        decoration: const BoxDecoration(
                          color: ColorsApp.secondary,
                          //shape: BoxShape.circle,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8.0),
                            topRight: Radius.circular(8.0),
                          ),
                        ),
                        //width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Text(
                            title,
                            style: const TextStyle(
                              color: ColorsApp.surface,
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      )
                    : null,
                content: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        message,
                        style: const TextStyle(
                          color: ColorsApp.primary,
                          fontFamily: Constants.roboto,
                          fontSize: 22,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  Divider(color: Colors.grey[300], thickness: 1, height: 0),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static void showSnack(
    BuildContext context, {
    required String message,
    bool isSuccess = false,
    Duration duration = const Duration(seconds: 3),
    required VoidCallback onPressed,
    required String actionText,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: isSuccess ? ColorsApp.success : ColorsApp.error,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(15),
          content: Text(
            message,
            // context.l10n.loadingData,
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: Constants.roboto,
              fontWeight: FontWeight.w500,
              color: ColorsApp.surface,
            ),
          ),
          action: SnackBarAction(
            label: actionText,
            textColor: ColorsApp.surface,

            onPressed: onPressed,
          ),
          duration: const Duration(seconds: 5),
        ),
      );
  }

  static void showLoad(BuildContext context) {
    AlertDialog alert = AlertDialog(
      titlePadding: const EdgeInsets.all(0.0),
      buttonPadding: const EdgeInsets.all(0.0),
      backgroundColor: ColorsApp.surface,
      contentPadding: const EdgeInsets.only(
        left: 15.0,
        top: 11.0,
        right: 15.0,
        bottom: 15.0,
      ),
      actionsPadding: const EdgeInsets.only(right: 15, left: 15),
      content: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircularProgressIndicator(color: applyOpacity(ColorsApp.primary, 80)),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              "Un instant, nous effectuons cette opération.",
              style: TextStyle(fontSize: 14, color: ColorsApp.textPrimary),
            ),
          ),
        ],
      ),
    );
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return WillPopScope(onWillPop: () async => false, child: alert);
      },
    );
  }

  static void showLoadModal(
    bool isActived,
    BuildContext context, {
    bool? goBack,
    bool? success,
  }) {
    if (isActived) {
      AlertService.showLoad(context);
    } else if (success != null && success) {
      Navigator.pop(context, true);
    } else if (goBack == null) {
      Navigator.pop(context);
    }
  }

  static void error404(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(30),
          content: const Text(
            'La ressource demande n\' est plus disponible ',
            style: TextStyle(
              fontSize: 18,
              color: ColorsApp.surface,
              fontFamily: Constants.roboto,
            ),
          ),
          action: SnackBarAction(
            label: 'OK',
            textColor: ColorsApp.primary,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          duration: const Duration(seconds: 30),
        ),
      );
  }

  static void bottomSheetLoader(BuildContext context) {
    showModalBottomSheet(
      isDismissible: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
      ),
      backgroundColor: ColorsApp.surface,
      isScrollControlled: false,
      enableDrag: false,
      useSafeArea: true,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, setState) {
            return SizedBox(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 40,
                    right: 40,
                    top: 25,
                    bottom: 40,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Opération en cours...',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: Dimens.marginMedium),
                      Text(
                        context.l10n.chargement,
                        style: const TextStyle(fontWeight: FontWeight.w300),
                      ),
                      const SizedBox(height: Dimens.marginLarge),
                      LinearProgressIndicator(
                        backgroundColor: applyOpacity(ColorsApp.primary, 20),
                        color: applyOpacity(ColorsApp.primary),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

enum AlertType {
  topBar,
  snackBar,
  modalInfo,
  modalAction,
  modalDoubleAction,
  modalTripleAction,
  modalPhoto,
  withoutAction,
  activeLocation,
}
