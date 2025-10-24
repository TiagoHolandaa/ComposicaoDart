import 'cliente.dart';
import 'produto.dart';
import 'venda_item.dart';
import 'venda.dart';

void main() {
  var cliente = Cliente(nome: 'Wesley Silva', cpf: 12345678900);

  var produto1 = Produto(codigo: 1, nome: 'Mouse Gamer', preco: 150.00, desconto: 0.1);
  var produto2 = Produto(codigo: 2, nome: 'Teclado Mecânico', preco: 300.00);

  var item1 = VendaItem(produto: produto1, quantidade: 2);
  var item2 = VendaItem(produto: produto2, quantidade: 1);

  var venda = Venda(cliente: cliente, itens: [item1, item2]);

  print(venda);
}
