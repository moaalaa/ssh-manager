import 'package:flutter_test/flutter_test.dart';
import 'package:ssh_manager/features/ssh/domain/ssh_config_parser.dart';

void main() {
  const parser = SshConfigParser();

  group('SshConfigParser', () {
    test('parses supported subset, multi-alias hosts, quotes, and =', () {
      const config = '''
# Comment line
Include ~/.ssh/config.d/*

Host *
    ServerAliveInterval 60

Host web-1 web-alias
    HostName 192.168.1.50
    Port=2222
    User deploy
    IdentityFile "~/.ssh/my key"

Host bastion-target
    HostName 10.0.0.9
    User admin
    ProxyJump jump.example.com
    ForwardAgent yes

Host bad-port
    HostName 10.0.0.15
    Port 99999
''';

      final result = parser.parse(config);

      expect(
        result.globalWarnings.map((w) => w.code),
        containsAll(<SshConfigWarningCode>[
          SshConfigWarningCode.includeUnsupported,
          SshConfigWarningCode.wildcardHostSkipped,
        ]),
      );

      expect(result.entries, hasLength(4));

      final web1 = result.entries[0];
      expect(web1.alias, 'web-1');
      expect(web1.hostName, '192.168.1.50');
      expect(web1.port, 2222);
      expect(web1.user, 'deploy');
      expect(web1.identityFile, '~/.ssh/my key');
      expect(web1.warnings, isEmpty);

      final webAlias = result.entries[1];
      expect(webAlias.alias, 'web-alias');
      expect(webAlias.hostName, '192.168.1.50');

      final bastionTarget = result.entries[2];
      expect(bastionTarget.alias, 'bastion-target');
      expect(bastionTarget.hasUnsupportedProxyJump, isTrue);
      expect(
        bastionTarget.warnings.map((w) => w.code),
        containsAll(<SshConfigWarningCode>[
          SshConfigWarningCode.proxyJumpUnsupported,
          SshConfigWarningCode.unsupportedDirective,
        ]),
      );

      final badPort = result.entries[3];
      expect(badPort.port, 22);
      expect(
        badPort.warnings.map((w) => w.code),
        contains(SshConfigWarningCode.invalidPort),
      );
    });
  });
}
