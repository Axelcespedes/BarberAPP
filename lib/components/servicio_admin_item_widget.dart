import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'servicio_admin_item_model.dart';
export 'servicio_admin_item_model.dart';

class ServicioAdminItemWidget extends StatefulWidget {
  const ServicioAdminItemWidget({
    super.key,
    this.activo,
    this.servicioId,
    this.nombre,
    this.precio,
  });

  final bool? activo;
  final int? servicioId;
  final String? nombre;
  final double? precio;

  @override
  State<ServicioAdminItemWidget> createState() =>
      _ServicioAdminItemWidgetState();
}

class _ServicioAdminItemWidgetState extends State<ServicioAdminItemWidget> {
  late ServicioAdminItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ServicioAdminItemModel());

    _model.switchValue = widget.activo!;
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Switch.adaptive(
          value: _model.switchValue!,
          onChanged: (newValue) async {
            safeSetState(() => _model.switchValue = newValue);
            if (newValue) {
              await ServiciosTable().update(
                data: {
                  'activo': true,
                },
                matchingRows: (rows) => rows.eqOrNull(
                  'id',
                  widget.servicioId,
                ),
              );
            } else {
              await ServiciosTable().update(
                data: {
                  'activo': false,
                },
                matchingRows: (rows) => rows.eqOrNull(
                  'id',
                  widget.servicioId,
                ),
              );
            }
          },
          activeColor: FlutterFlowTheme.of(context).primary,
          activeTrackColor: FlutterFlowTheme.of(context).primary,
          inactiveTrackColor: FlutterFlowTheme.of(context).alternate,
          inactiveThumbColor: FlutterFlowTheme.of(context).secondaryBackground,
        ),
        FlutterFlowIconButton(
          borderRadius: 8.0,
          buttonSize: 40.0,
          fillColor: FlutterFlowTheme.of(context).primary,
          icon: Icon(
            Icons.delete,
            color: FlutterFlowTheme.of(context).info,
            size: 24.0,
          ),
          onPressed: () async {
            await ServiciosTable().delete(
              matchingRows: (rows) => rows.eqOrNull(
                'id',
                widget.servicioId,
              ),
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Servicio eliminado',
                  style: TextStyle(
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                ),
                duration: Duration(milliseconds: 4000),
                backgroundColor: FlutterFlowTheme.of(context).secondary,
              ),
            );
          },
        ),
        Expanded(
          child: Text(
            '${widget.nombre}  ·  ₡${widget.precio?.toString()}',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
        ),
      ],
    );
  }
}
