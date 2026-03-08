@timestamp
2026-03-08T22:04:42.987Z
_id
-l97z5wBhQ3lQpK_RlLa
agent.id
001
agent.ip
127.0.0.1
agent.name
Meu-Computador-SOC
data.win.eventdata.authenticationPackageName
NTLM
data.win.eventdata.failureReason
%%2313
data.win.eventdata.ipAddress
::1
data.win.eventdata.ipPort
54884
data.win.eventdata.keyLength
0
data.win.eventdata.logonProcessName
NtLmSsp
data.win.eventdata.logonType
3
data.win.eventdata.processId
0x0
data.win.eventdata.status
0xc000006d
data.win.eventdata.subStatus
0xc0000064
data.win.eventdata.subjectLogonId
0x0
data.win.eventdata.subjectUserSid
S-1-0-0
data.win.eventdata.targetUserName
usuario_falso_ataque
data.win.eventdata.targetUserSid
S-1-0-0
data.win.eventdata.workstationName
LOURRANNY
data.win.system.channel
Security
data.win.system.computer
Lourranny
data.win.system.eventID
4625
data.win.system.eventRecordID
1009208
data.win.system.keywords
0x8010000000000000
data.win.system.level
0
data.win.system.message
"Falha no logon de uma conta.

Requerente:
	Identificação de segurança:		S-1-0-0
	Nome da conta:		-
	Domínio da conta:		-
	Identificação de logon:		0x0

Tipo de logon:			3

Conta cujo logon falhou:
	Identificação de segurança:		S-1-0-0
	Nome da conta:		usuario_falso_ataque
	Domínio da conta:		-

Informações da falha:
	Razão da falha:		Nome de usuário desconhecido ou senha incorreta.
	Status:			0xC000006D
	Substatus:		0xC0000064

Informações do processo:
	ID de processo do chamador:	0x0
	Nome de processo do chamador:	-

Informações da rede:
	Nome da estação de trabalho:	LOURRANNY
	Endereço da rede de origem:	::1
	Porta de origem:		54884

Informações detalhadas da autenticação:
	Processo de logon:		NtLmSsp 
	Pacote de autenticação:	NTLM
	Serviços transitados:	-
	Nome do pacote (somente NTLM):	-
	Comprimento da chave:		0

:Este evento é gerado quando uma solicitação de logon falha. Ele é gerado no computador em houve a tentativa de acesso.

Os campos do assunto indicam a Conta Sistema Local que solicitou o logon. Comumente, isto é um serviço como o de servidor ou um processo local como Winlogon.exe ou Services.exe.

O campo tipo de logon indica o tipo de logon ocorrido. Os tipos mais comuns são 2 (interativo) e 3 (em rede).

Os campos de informações do processo indicam qual conta ou processo do sistema solicitaram o logon.

Os campos informações de rede indicam onde a solicitação de logon remoto se originou. O nome da estação de trabalho nem sempre está disponível e pode ser deixado em branco em alguns casos.

Os campos de informações de autenticação fornecem informações detalhadas sobre esta solicitação específica de logon.
	- Serviços transitados indicam qual serviço intermediário participou desta solicitação de logon.
	- Nome de pacote indica qual subprotocolo foi usado, entre os protocolos NTLM.
	- Comprimento da chave indica o comprimento da chave da sessão gerada. Ele será 0 se nenhuma chave de sessão foi solicitada."
data.win.system.opcode
0
data.win.system.processID
1220
data.win.system.providerGuid
{54849625-5478-4994-a5ba-3e3b0328c30d}
data.win.system.providerName
Microsoft-Windows-Security-Auditing
data.win.system.severityValue
AUDIT_FAILURE
data.win.system.systemTime
2026-03-08T22:04:41.9499169Z
data.win.system.task
12544
data.win.system.threadID
20336
data.win.system.version
0
decoder.name
windows_eventchannel
id
1773007482.506544
input.type
log
location
EventChannel
manager.name
wazuh.manager
rule.description
Logon failure - Unknown user or bad password.
rule.firedtimes
2
rule.gdpr
IV_32.2, IV_35.7.d
rule.gpg13
7.1
rule.groups
windows, windows_security, authentication_failed
rule.hipaa
164.312.b
rule.id
60122
rule.level
5
rule.mail
false
rule.mitre.id
T1078, T1531
rule.mitre.tactic
Defense Evasion, Persistence, Privilege Escalation, Initial Access, Impact
rule.mitre.technique
Valid Accounts, Account Access Removal
rule.nist_800_53
AC.7, AU.14
rule.pci_dss
10.2.4, 10.2.5
rule.tsc
CC6.1, CC6.8, CC7.2, CC7.3



timestamp
2026-03-08T22:04:42.987+0000