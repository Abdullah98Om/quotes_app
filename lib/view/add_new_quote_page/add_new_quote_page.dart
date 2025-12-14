import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_app/core/di/dependancy_injection.dart';
import 'package:quotes_app/core/theme/app_color.dart';
import 'package:quotes_app/core/widgets/my_app_bar.dart';
import 'package:quotes_app/view/add_new_quote_page/widgets/form_widget.dart';
import 'package:quotes_app/view/add_new_quote_page/widgets/save_quote_button_widget.dart';
import 'package:quotes_app/view/add_new_quote_page/widgets/upper_part_widget.dart';
import 'package:quotes_app/viewmodel/add_quote_view_model/add_quote_cubit.dart';

class AddNewQuotePage extends StatefulWidget {
  const AddNewQuotePage({super.key});

  @override
  State<AddNewQuotePage> createState() => _AddNewQuotePageState();
}

class _AddNewQuotePageState extends State<AddNewQuotePage> {
  late final TextEditingController contentController;
  late final TextEditingController authorController;
  @override
  void initState() {
    super.initState();
    contentController = TextEditingController();
    authorController = TextEditingController();
  }

  @override
  void dispose() {
    contentController.dispose();
    authorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddQuoteCubit>(),
      child: Scaffold(
        appBar: myAppBar(
          title: "New Quote",
          acts: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                "Save",
                style: TextStyle(
                  color: AppColor.secondryColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
          leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },

            child: Icon(Icons.close, color: AppColor.primaryColor),
          ),
          backgroundColor: Colors.transparent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UpperPartWidget(),

              FormWidget(
                contentController: contentController,
                authorController: authorController,
              ),
              Spacer(),

              SaveQuoteButtonWidget(
                contentController: contentController,
                authorController: authorController,
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
