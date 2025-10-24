import 'cliente.dart';
import 'venda_item.dart';

class Venda {
  Cliente cliente;
  List<VendaItem> itens;

  Venda({
    required this.cliente,
    this.itens = const [],
  });

  double get valorTotal =>
      itens.fold(0, (soma, item) => soma + (item.preco * item.quantidade));

  @override
  String toString() {
    String itensStr = itens.map((i) => '  - ${i.toString()}').join('\n');
    return '''
===== RESUMO DA VENDA =====
${cliente.toString()}

Itens:
$itensStr

Valor Total: R\$ ${valorTotal.toStringAsFixed(2)}
============================
''';
  }
}
