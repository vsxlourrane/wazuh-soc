Detecção de Intrusão e Análise de Logs com Wazuh (XDR/SIEM)
------
Este projeto demonstra a configuração de um ambiente de monitoramento Blue Team para detecção de tentativas de acesso não autorizadas em endpoints Windows, utilizando a stack Wazuh em ambiente Docker.
------
Cenário do Projeto
O objetivo foi simular o papel de um Analista SOC N1, configurando a telemetria entre um agente (Endpoint) e o Manager (SIEM) para identificar táticas de Acesso Inicial e Evasão de Defesa.
------
Caso de Estudo: Detecção de Falha de Autenticação (Nível 5)

1. O Ataque (Simulação)
Foi executada uma tentativa de logon via rede (Logon Type 3) utilizando um usuário inexistente no sistema (usuario_falso_ataque). Esta técnica é frequentemente usada em estágios iniciais de reconhecimento para enumeração de usuários.

2. Evidência Técnica (Log Bruto)
O Wazuh capturou o EventID 4625 (Falha de Logon do Windows). Abaixo, o trecho do JSON extraído que confirma a tentativa:

JSON
win": {
      "eventdata": {
        "subjectLogonId": "0x0",
        "ipAddress": "::1",
        "authenticationPackageName": "NTLM",
        "workstationName": "LOURRANNY",
        "subStatus": "0xc0000064",
        "logonProcessName": "NtLmSsp",
        "targetUserName": "usuario_falso_ataque",
        "keyLength": "0",
        "subjectUserSid": "S-1-0-0",
        "processId": "0x0",
        "ipPort": "54884",
        "failureReason": "%%2313",
        "targetUserSid": "S-1-0-0",
        "logonType": "3",
        "status": "0xc000006d"
      },
      "system": {
        "eventID": "4625",
        "keywords": "0x8010000000000000",
        "providerGuid": "{54849625-5478-4994-a5ba-3e3b0328c30d}",
        "level": "0",
        "channel": "Security",
        "opcode": "0",
        "message": "\"Falha no logon de uma conta.\r\n\r\nRequerente:\r\n\tIdentificação de segurança:\t\tS-1-0-0\r\n\tNome da conta:\t\t-\r\n\tDomínio da conta:\t\t-\r\n\tIdentificação de logon:\t\t0x0\r\n\r\nTipo de logon:\t\t\t3\r\n\r\nConta cujo logon falhou:\r\n\tIdentificação de segurança:\t\tS-1-0-0\r\n\tNome da conta:\t\tusuario_falso_ataque\r\n\tDomínio da conta:\t\t-\r\n\r\nInformações da falha:\r\n\tRazão da falha:\t\tNome de usuário desconhecido ou senha incorreta.\r\n\tStatus:\t\t\t0xC000006D\r\n\tSubstatus:\t\t0xC0000064\r\n\r\nInformações do processo:\r\n\tID de processo do chamador:\t0x0\r\n\tNome de processo do chamador:\t-\r\n\r\nInformações da rede:\r\n\tNome da estação de trabalho:\tLOURRANNY\r\n\tEndereço da rede de origem:\t::1\r\n\tPorta de origem:\t\t54884\r\n\r\nInformações detalhadas da autenticação:\r\n\tProcesso de logon:\t\tNtLmSsp \r\n\tPacote de autenticação:\tNTLM\r\n\tServiços transitados:\t-\r\n\tNome do pacote (somente NTLM):\t-\r\n\tComprimento da chave:\t\t0\r\n\r\n:Este evento é gerado quando uma solicitação de logon falha. Ele é gerado no computador em houve a tentativa de acesso.\r\n\r\nOs campos do assunto indicam a Conta Sistema Local que solicitou o logon. Comumente, isto é um serviço como o de servidor ou um processo local como Winlogon.exe ou Services.exe.\r\n\r\nO campo tipo de logon indica o tipo de logon ocorrido. Os tipos mais comuns são 2 (interativo) e 3 (em rede).\r\n\r\nOs campos de informações do processo indicam qual conta ou processo do sistema solicitaram o logon.\r\n\r\nOs campos informações de rede indicam onde a solicitação de logon remoto se originou. O nome da estação de trabalho nem sempre está disponível e pode ser deixado em branco em alguns casos.\r\n\r\nOs campos de informações de autenticação fornecem informações detalhadas sobre esta solicitação específica de logon.\r\n\t- Serviços transitados indicam qual serviço intermediário participou desta solicitação de logon.\r\n\t- Nome de pacote indica qual subprotocolo foi usado, entre os protocolos NTLM.\r\n\t- Comprimento da chave indica o comprimento da chave da sessão gerada. Ele será 0 se nenhuma chave de sessão foi solicitada.\"",
        "version": "0",
        "systemTime": "2026-03-08T22:04:41.9499169Z",
        "eventRecordID": "1009208",
        "threadID": "20336",
        "computer": "Lourranny",
        "task": "12544",
        "processID": "1220",
        "severityValue": "AUDIT_FAILURE",
        "providerName": "Microsoft-Windows-Security-Auditing"
      }
    }
  },
  "rule": {
    "mail": false,
    "level": 5,
    "hipaa": [
      "164.312.b"
    ],

3. Análise (Insights)
Código de Erro 0xc0000064: Identificado através do campo subStatus. Este código é crítico pois confirma que o nome de usuário tentado não existe no banco de dados SAM local, indicando uma tentativa de "adivinhação" de nomes de conta.
-------
Mapeamento MITRE ATT&CK:

rule.mitre.id
T1078, T1531
	
rule.mitre.tactic
Defense Evasion, Persistence, Privilege Escalation, Initial Access, Impact
	
rule.mitre.technique
Valid Accounts, Account Access Removal

-------

Ferramentas Utilizadas:

Wazuh (XDR/SIEM)

Docker & Docker Compose

Windows Event Channels

PowerShell (Para simulação de ataques)