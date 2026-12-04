
import '/backend/schema/structs/index.dart';

List<MensagemChatStruct> inverterMensagens(
    List<MensagemChatStruct>? mensagens) {
  return mensagens?.reversed.toList() ?? [];
}
