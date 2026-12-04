

String? rotuloStatus(String status) {
  final s = status.trim();
  switch (s.toLowerCase()) {
    case 'preparando':
      return '◔ $s';
    case 'a caminho':
      return '➜ $s';
    case 'entregue':
      return '✓ $s';
    case 'cancelado':
      return '✕ $s';
    default:
      return '● $s';
  }
}
