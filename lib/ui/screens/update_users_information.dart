import 'package:flutter/material.dart';
import 'package:owner/core/models/updateUser_model.dart';
import 'package:owner/core/models/user_model.dart';
import 'package:owner/core/repositories/wholesaler_repository.dart';
import 'package:owner/core/view_models/picture_provider.dart';
import 'package:owner/core/view_models/user_data_provider.dart'; // يجب تعديل اسم Provider
import 'package:owner/ui/utils/ui_tools/my_alert_dialog.dart';
import 'package:owner/ui/widgets/reusable_text_field.dart';
import 'package:provider/provider.dart';

import '../widgets/update_image_preview.dart';

class UpdateWholesalerInformation extends StatefulWidget {
   List<WholesalerModel> wholesaler;
   UpdateWholesalerInformation( this.wholesaler);
  
  @override
  State<UpdateWholesalerInformation> createState() => _UpdateWholesalerInformationState(this.wholesaler);
}

class _UpdateWholesalerInformationState extends State<UpdateWholesalerInformation> {
     List<WholesalerModel> wholesaler;
_UpdateWholesalerInformationState(this.wholesaler);
  late final FocusNode _nameTradingNode;
  late final FocusNode _phoneNode;
    late final FocusNode _userNode;

    late final FocusNode _fullname;

  late final FocusNode _addressNode;
  final _formKey = GlobalKey<FormState>();
  String initialLogoPath = '';
  String initialRecordImgPath = '';
  bool _isLoading = false;
  late final TextEditingController nameTradingController;
  late final TextEditingController fullnameTradingController;
    late final TextEditingController UseridTradingController;

  late final TextEditingController phoneController;
  late final TextEditingController addressController;
  late int _selectedSectorId;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _setupInitialData();
  }

  void _initializeControllers() {
    _nameTradingNode = FocusNode();
    _phoneNode = FocusNode();
      _fullname = FocusNode();
      _userNode = FocusNode();

    _addressNode = FocusNode();

    fullnameTradingController = TextEditingController();
    UseridTradingController = TextEditingController();

    nameTradingController = TextEditingController();
    phoneController = TextEditingController();
    addressController = TextEditingController();
  }

  void _setupInitialData() {
    nameTradingController.text = widget.wholesaler[0].nametrading;
    //phoneController.text = widget.wholesaler.phone;
     fullnameTradingController.text=widget.wholesaler[0].fullname;
    addressController.text = widget.wholesaler[0].address;
    UseridTradingController.text = widget.wholesaler[0].userId;

    initialLogoPath = widget.wholesaler[0].logo;

    initialRecordImgPath = widget.wholesaler[0].recordImg;
    _selectedSectorId = widget.wholesaler[0].idSector;
  }

  @override
  void dispose() {
    _disposeFocusNodes();
    _disposeControllers();
    super.dispose();
  }

  void _disposeFocusNodes() {
    _nameTradingNode.dispose();
    _phoneNode.dispose();
    _addressNode.dispose();
  }

  void _disposeControllers() {
    nameTradingController.dispose();
    phoneController.dispose();
    addressController.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    final wholesalerDataProvider = Provider.of<WholesalerProvider>(context, listen: false);
    final pictureProvider = Provider.of<PicturesProvider>(context, listen: false);

    setState(() => _isLoading = true);

    try {
      final updatedProduct = WholesalerUpdateModel(
      nametrading: nameTradingController.text,
        address:  addressController.text ,
        phone:phoneController.text ,
       fullname:   fullnameTradingController.text,
       userId: UseridTradingController.text

   
      );
      
      await _handleImagesUpdate(pictureProvider);
      await wholesalerDataProvider.updateWholesaler(updatedProduct,widget.wholesaler[0].idWho);
      if (mounted) Navigator.pop(context);
    } catch (error) {
      _handleError(error);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleImagesUpdate(PicturesProvider pictureProvider) async {
    // تحديث صورة الشعار إذا تغيرت
    if (initialLogoPath != widget.wholesaler[0].logo) {
      if (initialLogoPath.contains('http')) {
        await pictureProvider.deleteSinglePicture(url: initialLogoPath);
      }
      final newLogoUrl = await pictureProvider.uploadSinglePicture(
        fileLocationinDevice: widget.wholesaler[0].logo,
      );
      widget.wholesaler[0].logo = newLogoUrl;
    }

    // تحديث صورة السجل التجاري إذا تغيرت
    if (initialRecordImgPath != widget.wholesaler[0].recordImg) {
      if (initialRecordImgPath.contains('http')) {
        await pictureProvider.deleteSinglePicture(url: initialRecordImgPath);
      }
      final newRecordImgUrl = await pictureProvider.uploadSinglePicture(
        fileLocationinDevice: widget.wholesaler[0].recordImg,
      );
      widget.wholesaler[0].recordImg = newRecordImgUrl;
    }
  }

  void _handleError(dynamic error) {
    if (mounted) {
      if (error.toString().toLowerCase().contains('network')) {
        MyAlertDialog.connectionError(context);
      } else {
        MyAlertDialog.error(context, error.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: const Text('تحديث بيانات تاجر الجملة'),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
               //    _buildLogoImageSection(),
                  const SizedBox(height: 20),
                  // _buildRecordImageSection(),
                  const SizedBox(height: 30),
                  _buildFormFields(),
                  const SizedBox(height: 30),
                  _buildActionButtons(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoImageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('شعار المتجر', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Center(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              UpdateImagePreViewer(imagePath: widget.wholesaler[0].logo),
              Positioned(
                bottom: -10,
                left: -10,
                child: IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                  ),
                  onPressed: () async {
                    final pickedImage = await MyAlertDialog.imagePickerForAuth(context);
                    if (pickedImage != null && mounted) {
                      setState(() => widget.wholesaler[0].logo = pickedImage);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecordImageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('السجل التجاري', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Center(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              UpdateImagePreViewer(imagePath: widget.wholesaler[0].recordImg),
              Positioned(
                bottom: -10,
                left: -10,
                child: IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                  ),
                  onPressed: () async {
                    final pickedImage = await MyAlertDialog.imagePickerForAuth(context);
                    if (pickedImage != null && mounted) {
                      setState(() => widget.wholesaler[0].recordImg = pickedImage);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
         ReusableTextField(
          valueKey: 'fullname',
          hintText: 'الاسم ',
          controller: fullnameTradingController,
          focusNode: _fullname,
          validator: (value) => value!.isEmpty ? 'مطلوب' : null,
          keyboardType: TextInputType.text,
          labelText: 'الاسم ',
          onEditingComplete: () => FocusScope.of(context).requestFocus(_phoneNode),
          onSaved: (value) => widget.wholesaler[0].fullname = value!,
        ),
        const SizedBox(height: 20),
        ReusableTextField(
          valueKey: 'nametrading',
          hintText: 'ادخل الاسم التجاري',
          controller: nameTradingController,
          focusNode: _nameTradingNode,
          validator: (value) => value!.isEmpty ? 'مطلوب' : null,
          keyboardType: TextInputType.text,
          labelText: 'الاسم التجاري',
          onEditingComplete: () => FocusScope.of(context).requestFocus(_phoneNode),
          onSaved: (value) => widget.wholesaler[0].nametrading = value!,
        ),
        const SizedBox(height: 20),
        
        ReusableTextField(
          valueKey: 'phone',
          hintText: 'ادخل رقم الهاتف',
          controller: phoneController,
          focusNode: _phoneNode,
          validator: (value) => value!.isEmpty ? 'مطلوب' : null,
          keyboardType: TextInputType.phone,
          labelText: 'رقم الهاتف',
          onEditingComplete: () => FocusScope.of(context).requestFocus(_addressNode),
          onSaved: (value) => widget.wholesaler[0].phone = value!,
        ),
       
       
        const SizedBox(height: 20),
        ReusableTextField(
          valueKey: 'address',
          hintText: 'ادخل العنوان',
          controller: addressController,
          focusNode: _addressNode,
          labelText: 'العنوان',
          validator: (value) => value!.isEmpty ? 'مطلوب' : null,
          onEditingComplete: _submitForm,
          onSaved: (value) => widget.wholesaler[0].address = value!,
        ),
        const SizedBox(height: 20),
        // DropdownButtonFormField<int>(
        //   value: _selectedSectorId,
        //   items: const [
        //     DropdownMenuItem(value: 1, child: Text('قطاع الأغذية')),
        //     DropdownMenuItem(value: 2, child: Text('قطاع الملابس')),
        //   ],
        //   onChanged: (value) {
        //     setState(() {
        //       _selectedSectorId = value!;
        //       widget.wholesaler[0].idSector = value;
        //     });
        //   },
        //   decoration: const InputDecoration(
        //     labelText: 'اختر القطاع',
        //     border: OutlineInputBorder(),
        //   ),
        // ),
     
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildButton(
          'إلغاء', 
          Icons.close, 
          Colors.grey, 
          () => Navigator.pop(context)
        ),
        _buildButton(
          'تحديث', 
          Icons.save, 
          Theme.of(context).primaryColor,
          _isLoading ? null : _submitForm
        ),
      ],
    );
  }

  
  Widget _buildButton(
      String text, IconData icon, Color color, VoidCallback? onPressed) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon: _isLoading && icon == Icons.save
          ? const CircularProgressIndicator(color: Colors.white)
          : Icon(icon, color: Colors.white),
      label: Text(
        text,
        style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontFamily: 'Cairo',
            fontWeight: FontWeight.bold),
      ),
      onPressed: onPressed,
    );
  }

}