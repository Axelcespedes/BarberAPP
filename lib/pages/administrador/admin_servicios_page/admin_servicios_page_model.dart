import '/backend/supabase/supabase.dart';
import '/components/servicio_admin_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'admin_servicios_page_widget.dart' show AdminServiciosPageWidget;
import 'package:flutter/material.dart';

class AdminServiciosPageModel
    extends FlutterFlowModel<AdminServiciosPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for txtNombre widget.
  FocusNode? txtNombreFocusNode;
  TextEditingController? txtNombreTextController;
  String? Function(BuildContext, String?)? txtNombreTextControllerValidator;
  // State field(s) for txtPrecio widget.
  FocusNode? txtPrecioFocusNode;
  TextEditingController? txtPrecioTextController;
  String? Function(BuildContext, String?)? txtPrecioTextControllerValidator;
  // State field(s) for txtDuracion widget.
  FocusNode? txtDuracionFocusNode;
  TextEditingController? txtDuracionTextController;
  String? Function(BuildContext, String?)? txtDuracionTextControllerValidator;
  bool isDataUploading_uploadData9kp = false;
  FFUploadedFile uploadedLocalFile_uploadData9kp =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData9kp = '';

  Stream<List<ServiciosRow>>? listViewSupabaseStream;
  // Models for ServicioAdminItem dynamic component.
  late FlutterFlowDynamicModels<ServicioAdminItemModel> servicioAdminItemModels;

  @override
  void initState(BuildContext context) {
    servicioAdminItemModels =
        FlutterFlowDynamicModels(() => ServicioAdminItemModel());
  }

  @override
  void dispose() {
    txtNombreFocusNode?.dispose();
    txtNombreTextController?.dispose();

    txtPrecioFocusNode?.dispose();
    txtPrecioTextController?.dispose();

    txtDuracionFocusNode?.dispose();
    txtDuracionTextController?.dispose();

    servicioAdminItemModels.dispose();
  }
}
