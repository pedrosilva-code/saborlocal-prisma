
import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';

Color corFundoStatus(String status) {
  switch (status.trim().toLowerCase()) {
    case 'criado':
      return const Color(0x33E8A21F);
    case 'preparando':
      return const Color(0x33FF8A4C);
    case 'a caminho':
      return const Color(0x2E7FB7FF);
    case 'entregue':
      return const Color(0x297FD08C);
    case 'cancelado':
      return const Color(0x29F29A8A);
    default:
      return const Color(0x1FF1DFB8);
  }
}
