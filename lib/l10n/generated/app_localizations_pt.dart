// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get account => 'Conta';

  @override
  String get accountBalance => 'Saldo em conta';

  @override
  String get accountDeletionBlockedByBalance =>
      'Não é possível excluir quando possuir saldo na conta.';

  @override
  String get accountDetails => 'Detalhes da conta';

  @override
  String get accountNotFound => 'Conta não encontrada.';

  @override
  String get accountsBalance => 'Saldo em contas';

  @override
  String get accountUsedCreditCard =>
      'Esta conta está sendo utilizada por um cartão de crédito.';

  @override
  String get accounts => 'Contas';

  @override
  String get addCreditCard => 'Adicionar cartão de crédito';

  @override
  String get allFilter => 'Todas';

  @override
  String get allPeriod => 'Tudo';

  @override
  String get alreadyHaveAccount => 'Já tem uma conta?';

  @override
  String get amount => 'Valor';

  @override
  String get amountOutstanding => 'Falta pagar';

  @override
  String get available => 'Disponível';

  @override
  String get availableLimit => 'Limite disponivel de';

  @override
  String get backup => 'Backup';

  @override
  String get backupButton => 'Fazer backup';

  @override
  String get backupButtonFinalized => 'Finalizado';

  @override
  String get backupSubtitleExplication =>
      'Realizar backups é essencial para manter seus dados protegidos contra imprevistos.';

  @override
  String get backupTitleExplication => 'Preserve suas informações importantes!';

  @override
  String get balanceReadjustment => 'Reajuste de saldo';

  @override
  String balanceZeroAtCurrentPace(Object date) {
    return 'No ritmo atual, seu saldo zera em $date.';
  }

  @override
  String get bestMonth => 'Melhor mês';

  @override
  String get bill => 'Fatura';

  @override
  String get billAlreadyPaid => 'Fatura já paga.';

  @override
  String get billClosedInDateTransaction =>
      'A fatura já está fechada nesta data da transação.';

  @override
  String get billClosed => 'Fechada';

  @override
  String get billGreaterThanZero =>
      'O valor da fatura deve ser maior que zero.';

  @override
  String get billNoMovements => 'Sem movimentações';

  @override
  String get billNotFound => 'Fatura não encontrada.';

  @override
  String get billOutstanding => 'Aberta';

  @override
  String get billOverdue => 'Vencida';

  @override
  String get billPaid => 'Paga';

  @override
  String get billPayment => 'Pagamento de fatura';

  @override
  String get bills => 'Faturas';

  @override
  String get brand => 'Bandeira';

  @override
  String get brands => 'Bandeiras';

  @override
  String get calculator => 'Calculadora';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cardExpense => 'Despesa de cartão';

  @override
  String get creditCard => 'Cartão de crédito';

  @override
  String get creditCards => 'Cartões de crédito';

  @override
  String get categories => 'Categorias';

  @override
  String get category => 'Categoria';

  @override
  String get categoryCashback => 'Cashback';

  @override
  String get categoryClothing => 'Vestuário';

  @override
  String get categoryEducation => 'Educação';

  @override
  String get categoryLeisure => 'Lazer';

  @override
  String get categoryEvents => 'Eventos';

  @override
  String get categoryFuel => 'Combustível';

  @override
  String get categoryGifts => 'Presentes';

  @override
  String get categoryMarket => 'Mercado';

  @override
  String get categoryHealth => 'Saúde';

  @override
  String get categoryHome => 'Casa';

  @override
  String get categoryInvestments => 'Investimentos';

  @override
  String get categoryNotFound => 'Categoria não encontrada.';

  @override
  String get categoryOthers => 'Outros';

  @override
  String get categoryReadjustment => 'Reajuste';

  @override
  String get categoryRestaurant => 'Restaurante';

  @override
  String get categorySalary => 'Salário';

  @override
  String get categoryServices => 'Serviços';

  @override
  String get categoryTravel => 'Viagem';

  @override
  String get categoryTransport => 'Transporte';

  @override
  String get changeInitialAmount => 'Alterar valor inicial';

  @override
  String get changeInitialAmountExplication =>
      'Será alterado seu saldo inicial e reajustado seu saldo atual, o que resultará em possíveis variações nos saldos ao final do mês.';

  @override
  String get changeInitialAmountConfirmation =>
      'Reajustar saldo inicial da conta?';

  @override
  String get clear => 'Limpar';

  @override
  String get close => 'Fechar';

  @override
  String get closingDay => 'Dia fechamento';

  @override
  String get closureDate => 'Fechamento';

  @override
  String get color => 'Cor';

  @override
  String get completed => 'Concluído';

  @override
  String get completeRegistration => 'Concluir cadastro';

  @override
  String get confirm => 'Confirmar';

  @override
  String get confirmEmail => 'Confirmar email';

  @override
  String get confirmEmailExplication =>
      'Enviamos uma confirmação para seu endereço de email.\nLocalize-o na sua caixa de entrada e siga o procedimento.';

  @override
  String get confirmPassword => 'Confirme sua senha';

  @override
  String get continueButton => 'Continuar';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get createAccountWithGoogle => 'Criar conta com Google';

  @override
  String get createCategory => 'Criar categoria';

  @override
  String get createCreditCard => 'Criar cartão de crédito';

  @override
  String get createTransaction => 'Criar transação';

  @override
  String get createTransactionExplication =>
      'Será criado uma transação para reajustar o saldo atual.';

  @override
  String get createTransactionConfirmation => 'Criar transação de reajuste?';

  @override
  String get creditCardNotFound => 'Cartão de crédito não encontrado.';

  @override
  String get creditCardBillNotFound =>
      'Fatura do cartão de crédito não encontrada.';

  @override
  String get currentMonthPartial => 'Mês atual (parcial)';

  @override
  String get currentNetWorth => 'Patrimônio atual';

  @override
  String get date => 'Data';

  @override
  String get delete => 'Excluir';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get deleteAccountConfirmation =>
      'Deseja realmente excluir esta conta?';

  @override
  String get deleteBillPayment => 'Excluir pagamento de fatura';

  @override
  String get deleteBillPaymentConfirmation =>
      'Deseja realmente excluir este pagamento de fatura?';

  @override
  String get deleteData => 'Apagar dados';

  @override
  String get deleteDataConfirmation =>
      'Deseja realmente apagar seus dados permanentemente do sistema?';

  @override
  String get deleteDataExplication =>
      'Apague seus dados permanentemente do sistema.';

  @override
  String get deleteCardExpense => 'Excluir despesa de cartão';

  @override
  String get deleteCardExpenseConfirmation =>
      'Deseja realmente excluir esta despesa de cartão?';

  @override
  String get deleteExpense => 'Excluir despesa';

  @override
  String get deleteExpenseConfirmation =>
      'Deseja realmente excluir esta despesa?';

  @override
  String get deleteIncome => 'Excluir receita';

  @override
  String get deleteIncomeConfirmation =>
      'Deseja realmente excluir esta receita?';

  @override
  String get deletingTransactions => 'Excluindo transações...';

  @override
  String get description => 'Descrição';

  @override
  String get destination => 'Destino';

  @override
  String get doNotHaveAccount => 'Não tem uma conta?';

  @override
  String get dueDay => 'Dia vencimento';

  @override
  String get dueDate => 'Vencimento';

  @override
  String get edit => 'Editar';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Email inválido.';

  @override
  String get emailInUse => 'Email já está em uso.';

  @override
  String get emailNotVerified => 'Email não verificado.';

  @override
  String get erase => 'Apagar';

  @override
  String get errorStartDateAfterEndDate =>
      'A data inicial deve ser anterior a data final.';

  @override
  String get evolution => 'Evolução';

  @override
  String get expandChart => 'Expandir gráfico';

  @override
  String get expense => 'Despesa';

  @override
  String get expenses => 'Despesas';

  @override
  String get failedToAuthenticate => 'Falha ao autenticar.';

  @override
  String get filter => 'Filtrar';

  @override
  String get filters => 'Filtros';

  @override
  String get financialInstitution => 'Instituição financeira';

  @override
  String get financialInstitutions => 'Instituições financeiras';

  @override
  String get firstSteps => 'Primeiros passos';

  @override
  String get firstStepsExplication => 'Configure o Finan Master do seu jeito';

  @override
  String get forgotPassword => 'Esqueci minha senha';

  @override
  String get from => 'De';

  @override
  String get fullName => 'Nome completo';

  @override
  String get greaterThan => 'O valor deve ser maior que';

  @override
  String get greaterThanZero => 'O valor deve ser maior que zero.';

  @override
  String get hidePassword => 'Ocultar senha';

  @override
  String get history => 'Histórico';

  @override
  String get home => 'Início';

  @override
  String get icon => 'Ícone';

  @override
  String get income => 'Receita';

  @override
  String get incomes => 'Receitas';

  @override
  String get includeTotalBalance => 'Contabilizar no saldo total';

  @override
  String get includeTotalBalanceExplication =>
      'O saldo desta conta será considerado no cálculo do saldo total exibido.';

  @override
  String get incorrectPassword => 'Senha incorreta.';

  @override
  String get initialAccountBalance => 'Saldo inicial da conta';

  @override
  String get initialAmount => 'Valor inicial';

  @override
  String get insufficientDataToProject =>
      'Ainda não há dados suficientes para projetar. Continue registrando por pelo menos 3 meses completos.';

  @override
  String get inThePeriod => 'no período';

  @override
  String get introduction1Title => 'Controle suas finanças em um só lugar';

  @override
  String get introduction1subtitle =>
      'Acompanhe suas despesas e receitas, e tenha uma visão geral de suas finanças.';

  @override
  String get introduction2Title => 'Simplifique suas transações';

  @override
  String get introduction2subtitle =>
      'Organize suas despesas e receitas de forma eficiente, eliminando a papelada e simplificando sua vida financeira.';

  @override
  String get introduction3Title => 'Equilibre suas finanças para o sucesso';

  @override
  String get introduction3subtitle =>
      'Domine a organização financeira e libere seu poder para alcançar novos patamares de estabilidade e realização pessoal.';

  @override
  String get invalidValue => 'Valor inválido.';

  @override
  String get language => 'Idioma';

  @override
  String get languages => 'Idiomas';

  @override
  String get lastBackupDate => 'Data do último backup';

  @override
  String get lastSixMonths => 'Últimos 6 meses';

  @override
  String get lessThan => 'O valor deve ser menor que';

  @override
  String get lessThanZero => 'O valor deve ser menor que zero.';

  @override
  String get limit => 'Limite';

  @override
  String get login => 'Login';

  @override
  String get loginButtonName => 'Entrar';

  @override
  String get loginWithGoogle => 'Entrar com o Google';

  @override
  String get markAsPaid => 'Marcar como pago';

  @override
  String get markAsReceived => 'Marcar como recebido';

  @override
  String medianLastMonths(Object amount, Object months) {
    return 'Mediana dos últimos $months meses: $amount/mês.';
  }

  @override
  String get menu => 'Menu';

  @override
  String get monthByMonth => 'Mês a mês';

  @override
  String get monthlyAverage => 'Média mensal';

  @override
  String get moreDetails => 'Mais detalhes';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get monthlyBalanceCumulative => 'Saldo mensal acumulado';

  @override
  String get monthlyBalance => 'Balanço mensal';

  @override
  String get monthlyExpense => 'Despesa mensal';

  @override
  String get monthlyIncome => 'Receita mensal';

  @override
  String get netWorthEndOfMonth => 'Patrimônio no fim do mês';

  @override
  String get netWorthEvolution => 'Evolução patrimonial';

  @override
  String get newCategory => 'Nova categoria';

  @override
  String get newAccount => 'Nova conta';

  @override
  String get newCreditCard => 'Novo cartão de crédito';

  @override
  String get next => 'Próximo';

  @override
  String nMonths(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString meses',
      one: '1 mês',
    );
    return '$_temp0';
  }

  @override
  String get noAccountsRegistered => 'Nenhuma conta cadastrada.';

  @override
  String get noCategoryRegistered => 'Nenhuma categoria cadastrada.';

  @override
  String get noCreditCardRegistered => 'Nenhum cartão de crédito cadastrado.';

  @override
  String get noInternetConnection => 'Conexão com a internet.';

  @override
  String get noMovementsToPay => 'Nenhuma movimentação para pagar.';

  @override
  String get noRecordsFound => 'Nenhum registro encontrado.';

  @override
  String get notDisplayAgain => 'Não exibir novamente';

  @override
  String get notPossibleShare => 'Não foi possível compartilhar.';

  @override
  String get notPossibleEditTransactionCreditCardPaid =>
      'Não é possível editar uma transação de cartão de crédito já paga.';

  @override
  String get notPossibleEditTransactionBillClosed =>
      'Não é possível editar uma transação de uma fatura fechada.';

  @override
  String get notPossibleDeleteTransactionCreditCardPaid =>
      'Não é possível excluir uma transação de cartão de crédito já paga.';

  @override
  String get notPossibleDeleteTransactionBillClosed =>
      'Não é possível excluir uma transação de uma fatura fechada.';

  @override
  String get noTransactionsRegistered => 'Nenhuma transação cadastrada.';

  @override
  String get notPossibleToPayBill =>
      'O pagamento dessa fatura não pode ser realizado.';

  @override
  String nSelected(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString selecionados',
      one: '1 selecionado',
    );
    return '$_temp0';
  }

  @override
  String nYears(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString anos',
      one: '1 ano',
    );
    return '$_temp0';
  }

  @override
  String get observation => 'Observação';

  @override
  String get oneMonth => '1M';

  @override
  String get oneYear => '1A';

  @override
  String get openBillAmount => 'Valor da fatura aberta';

  @override
  String get operationCanceled => 'Operação cancelada.';

  @override
  String get optional => 'Opcional';

  @override
  String get or => 'ou';

  @override
  String get paid => 'Pago';

  @override
  String get password => 'Senha';

  @override
  String get passwordsNotMatch => 'As senhas não coincidem.';

  @override
  String get payable => 'A pagar';

  @override
  String get paymentExceedBillAmount =>
      'O pagamento não pode ser superior ao valor da fatura.';

  @override
  String get paymentRequirementWhenClosedBill =>
      'É necessário pagar o valor total da fatura quando ela estiver fechada.';

  @override
  String get payBill => 'Pagar fatura';

  @override
  String get period => 'Período';

  @override
  String get prepay => 'Pagar antecipado';

  @override
  String get previous => 'Anterior';

  @override
  String get projection => 'Projeção';

  @override
  String projectionAtCurrentPace(Object amount, Object date) {
    return 'No ritmo atual, você terá $amount em $date.';
  }

  @override
  String projectionInMonths(Object months) {
    return 'Projeção em $months meses';
  }

  @override
  String get readjustBalance => 'Reajustar saldo';

  @override
  String get readjustmentTransaction => 'Transação de reajuste';

  @override
  String get receivable => 'A receber';

  @override
  String get received => 'Recebido';

  @override
  String get recentTransactions => 'Transações recentes';

  @override
  String get registeredData => 'Dado já cadastrado.';

  @override
  String get reports => 'Relatórios';

  @override
  String get resendEmail => 'Reenviar email';

  @override
  String get reset => 'Redefinir';

  @override
  String get resetDataTitle => 'Redefinir seus dados no sistema';

  @override
  String get resetPassword => 'Redefinir senha';

  @override
  String get resetPasswordExplication =>
      'Será enviado um email com instruções para redefinir sua senha.';

  @override
  String get resetPasswordNotification =>
      'Redefinição de senha enviada para seu email.';

  @override
  String get restoreBackup => 'Restaurar backup';

  @override
  String get restoreBackupExplication =>
      'Restaure um backup para substituir seus dados atuais pelos dados do backup.';

  @override
  String get resultNotFound => 'Nenhum resultado foi encontrado.';

  @override
  String get requiredField => 'Campo obrigatório.';

  @override
  String get save => 'Salvar';

  @override
  String get scenarios => 'Cenários';

  @override
  String get search => 'Pesquisar';

  @override
  String seconds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '1 segundo',
    );
    return '$_temp0';
  }

  @override
  String get see => 'Ver';

  @override
  String get seeAll => 'Ver tudo';

  @override
  String get selectAccount => 'Selecionar conta';

  @override
  String get selectBrand => 'Selecionar bandeira';

  @override
  String get selectCategory => 'Selecionar categoria';

  @override
  String get selectCreditCard => 'Selecionar cartão de crédito';

  @override
  String get selectDate => 'Selecionar data';

  @override
  String get selectMonthDate => 'Selecionar mês e ano';

  @override
  String get selectFileInvalid => 'O arquivo selecionado é inválido.';

  @override
  String get selectIcon => 'Selecionar ícone';

  @override
  String get selectFinancialInstitution => 'Selecionar instituição financeira';

  @override
  String get sent => 'Enviado';

  @override
  String get settings => 'Configurações';

  @override
  String get sevenDays => '7D';

  @override
  String get shortPassword => 'A senha deve ter pelo menos oito caracteres.';

  @override
  String get showPassword => 'Mostrar senha';

  @override
  String get signup => 'Criar conta';

  @override
  String get sixMonth => '6M';

  @override
  String get skip => 'Pular';

  @override
  String get stepAccount => 'Crie sua primeira conta bancária';

  @override
  String get stepCreditCard => 'Configure um cartão de crédito';

  @override
  String get stepExpense => 'Cadastre sua primeira despesa';

  @override
  String get stepIncome => 'Cadastre sua primeira receita';

  @override
  String get source => 'Origem';

  @override
  String get sourceAccountAndDestinationEquals =>
      'A conta de origem e a conta de destino devem ser diferentes.';

  @override
  String get theme => 'Tema';

  @override
  String get threeMonth => '3M';

  @override
  String get to => 'Para';

  @override
  String get today => 'Hoje';

  @override
  String get total => 'Total';

  @override
  String get totalPaid => 'Total pago';

  @override
  String get totalPayable => 'Total a pagar';

  @override
  String get totalReceivable => 'Total a receber';

  @override
  String get totalReceived => 'Total recebido';

  @override
  String get totalSpent => 'Total gasto';

  @override
  String get transactionAmountExceedLimitBill =>
      'O valor da transação não pode exceder o limite disponível na fatura.';

  @override
  String get transactions => 'Transações';

  @override
  String get transactionDescription => 'Descrição da transação';

  @override
  String get transactionNotFound => 'Transação não encontrada.';

  @override
  String get transfer => 'Transferência';

  @override
  String get transferAmountDivergent =>
      'Valor da conta de saída e de entrada estão divergentes.';

  @override
  String get type => 'Tipo';

  @override
  String get typeCategory => 'Tipo de categoria';

  @override
  String get undoPayment => 'Desfazer pagamento';

  @override
  String get undoReceipt => 'Desfazer recebimento';

  @override
  String get uninformedAccount => 'Conta não informada.';

  @override
  String get uninformedCreditCard => 'Cartão de crédito não informado.';

  @override
  String get uninformedCardBrand => 'Bandeira do cartão não informada.';

  @override
  String get uninformedCategory => 'Categoria não informada.';

  @override
  String get uninformedColor => 'Cor não informado.';

  @override
  String get uninformedDescription => 'Descrição não informada.';

  @override
  String get uninformedEmail => 'Email não informado.';

  @override
  String get uninformedFinancialInstitution =>
      'Instituição financeira não informada.';

  @override
  String get uninformedIcon => 'Ícone não informado.';

  @override
  String get uninformedName => 'Nome não informado.';

  @override
  String get uninformedPassword => 'Senha não informada.';

  @override
  String get uninformedTypeCategory => 'Tipo de categoria não informado.';

  @override
  String get unopened => 'Não aberto';

  @override
  String get unpaid => 'Não pago';

  @override
  String get unReceived => 'Não recebido';

  @override
  String get unrealized => 'Não realizado';

  @override
  String get userNotFound => 'Conta não encontrada.';

  @override
  String get unsharedBackup => 'Backup não compartilhado.';

  @override
  String get utilized => 'Utilizado';

  @override
  String get value => 'Valor';

  @override
  String get viewAll => 'Ver tudo';

  @override
  String get wallet => 'Carteira';

  @override
  String get worstMonth => 'Pior mês';

  @override
  String get yesterday => 'Ontem';
}
