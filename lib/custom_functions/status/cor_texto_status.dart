
import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';

Color corTextoStatus(String status) {
  switch (status.trim().toLowerCase()) {
    case 'criado':
      return const Color(0xFFF7BD52);
    case 'preparando':
      return const Color(0xFFFFB07F);
    case 'a caminho':
      return const Color(0xFF9CC8FF);
    case 'entregue':
      return const Color(0xFF8FDB9B);
    case 'cancelado':
      return const Color(0xFFF5A596);
    default:
      return const Color(0xFFF1DFB8);
  }
}
