typedef LoteLocal = ({
  Map<String, Object?> dados,
  Map<String, String> arquivos,
  Map<String, int> versoesPedidos,
});

abstract interface class BaseSincronizacao {
  Future<String> credencialDaInstalacao();
  Future<String?> ultimaVersaoSincronizada();
  Future<int> reservarRevisao();
  Future<LoteLocal> prepararLote();
  Future<Map<String, String>> confirmarSincronizacao({
    String? versao,
    required Map<String, int> versoesPedidos,
    required Map<String, String> statusRemotos,
  });
}
