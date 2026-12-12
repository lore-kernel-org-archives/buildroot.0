Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C89606A325
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ES34U2To;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UnK6OJsr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 489C481240;
	Sat, 12 Dec 2026 18:49:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O2SOn69IVO4E; Sat, 12 Dec 2026 18:49:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2872B8124D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101360;
	b=nrTWnq1o5Zv/hSgJbKkPN3BUkcezgSjNTvEnF0CR8W2xhDsmH0TX5S9T+p9x+/SP2lOL
	 GXl8LCfJXS47STk0q297UCQ7XasxFvnOurR8fVsJ5f9SFDDSx+3BxhmZcfLXwB3+LzZ0M
	 b2C0yuswpa346AlgjJHmFUVwA63C06dnzHDHic027YBMfq7fPn1OO7R6A9Ui79dNFgs9A
	 QKiRpVfw5Q6CBObF29GRNM/OJxpGEVYS9CWXyQ1uLrHPt0TijsvQjPDHNvRPrm1/Na17G
	 7ITUn/FJGuJRPRVqFMco7PvLN2/1KOT7YwCnBb04EIhVReJkDDVqnqFP6dpXmt5a2YA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101360;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TQyAw8PfxxX25SFK+8jbbve1WdkCJpBPeYKcNCC4SE4=;
	b=TVgjvvAx5VyCxTaDhjpHpZPhl6f+5U+0YorPjn1ylhaQa6T/mBvl0TkrlE22RHmG2Bt9
	 sH3GZxc8jSAuqFAug+CwNONFU/GimSAjDnjk7psjaqEEQbBbm/5L75RdjIM8EoobhNFLi
	 GsVFLp6h7V7HZYNR8BACydv4nHIqnsCjbj39uR0cbJXt2Dt3QrrXdaqrvCYC8N4UGuZgC
	 OikHT20gPFVcQgbLMgKilvxMAwMJr8WP5LLCxMLe2rLTE1gAe+LGfxD05sZMDpPOj38rH
	 B/SKgOkcf93hccu1zbv8FlkzGvWsRijzPHPeZT78+C/TBv6oksyUj6SX/K9C/ErlIfQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UnK6OJsr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101360;
	bh=TQyAw8PfxxX25SFK+8jbbve1WdkCJpBPeYKcNCC4SE4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ES34U2ToDQ7heELwofZb7lj/+V9W9rwqdc69Y2lDR3iW4SEktAhC1E6HQnZgI2Mpj
	 Qk7YrIv2tjykt5cvqaTlJTeqKq56o6DGOujx+sAwePIDHjD2i2l9vUrGx6mynVqbHZ
	 ft5NvbKOQsCKzPD+B37D+JcQXxAlvhLWEDN2s6mgJlLFwSzcjDlUZKxk0ByE2RtdQQ
	 yUky8cm46VWTq38YtFR6ZsRssdIpQtQQKObi8ISvl7pGiVNQLviJXH5XU042BZbkUe
	 j5aKP2dUPQ2mA/YTUxv7XKrDP+Vgiqwc5SDcZ239SadRFLZcVo0NkyKpkNOlExWgFA
	 wz5Mkjz+lYYRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2872B8124D;
	Sat, 12 Dec 2026 18:49:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D77212DF
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD3B88122D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dFeDQWP8ms2P for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7993281223
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=UnK6OJsr
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7993281223
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:09 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cS9axeZroiOfWcS9bxoV86; Sat, 12 Dec 2026 19:49:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101347; bh=OU0wX8aV/vDqc/OPuYND3NztKdrO0OxOI1ZyWvCTdi0=;
 h=From:To:Subject:Date:MIME-Version;
 b=UnK6OJsrUuS5uPj/DWYsUCzwtJon+FO9q+iTVrn+Sgt/J1YVN57CznANxsDd1PN2N
 V0RUH0CZ8a1Nu+y4SkvlNKIO5XriVsfo7469mDae8FKmeTzQZORDpOXt6h9CxggBMt
 yRKnTnsBXXqOPzHLDZfAak7fkqCL4PuyA+BuaQWX+v5RTd3V8DJNzpUarEYN+P2xA4
 bU3Hl2sz5Pc44msFZ1PLkTvorY4bqZk9icSww0+xECaMQMamuJpR+l5LRmvNyytAga
 yArnYq52q48+7z3+tB2NwcmwvNfUQEMf5I6mxJqbJHZwALcwMQrU7gwbMxKz2y1XCS
 amuJ4peINaPlw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:49:05 +0100
Message-ID: <c3661caa506caf13f72fa599967e6f897fd37d7f.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHh/OqLjpSXKg9I48vZqluz0h4PkVfL+RdOUC/8oVHxK7Dw0P10ofOgUxv9oxWDG19ai67LMObQEEAvhDzFOsVM52CHql7IdQqR9fjIYbj0sbeylSHXP
 W4rutim9JnHual2ZMQ0yzgJwAezPcvbJhS0pZN5fvZ2gbdFRL70Hdpa6CP31kOTsFjAfgEBiPLniEdipJGfFxeQYJU23mHuu8Mp9v1VXkNU4CoeV3grB3MN+
Subject: [Buildroot] [PATCH 03/12] support/testing: add bind runtime test
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The overlay provides a configuration serving a zone on the loopback
interface. Check the configuration and the zone with named-checkconf
and named-checkzone, that the init script generates the control key
and starts named as the named user, then query the records of the
zone with dig, host and nslookup, reload a modified zone with rndc,
and stop named through the init script.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  2 +
 support/testing/tests/package/test_bind.py    | 78 +++++++++++++++++++
 .../rootfs-overlay/etc/bind/db.example.test   | 13 ++++
 .../rootfs-overlay/etc/bind/named.conf        | 13 ++++
 4 files changed, 106 insertions(+)
 create mode 100644 support/testing/tests/package/test_bind.py
 create mode 100644 support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/db.example.test
 create mode 100644 support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/named.conf

diff --git a/DEVELOPERS b/DEVELOPERS
index 024c53e2f5..9f6efa768b 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1392,6 +1392,8 @@ F:	package/wireshark/
 F:	package/zlib-ng/
 F:	support/testing/tests/package/sample_python_libconf.py
 F:	support/testing/tests/package/test_at.py
+F:	support/testing/tests/package/test_bind.py
+F:	support/testing/tests/package/test_bind/
 F:	support/testing/tests/package/test_dash.py
 F:	support/testing/tests/package/test_dash/
 F:	support/testing/tests/package/test_erlang_jiffy.py
diff --git a/support/testing/tests/package/test_bind.py b/support/testing/tests/package/test_bind.py
new file mode 100644
index 0000000000..b48d607c96
--- /dev/null
+++ b/support/testing/tests/package/test_bind.py
@@ -0,0 +1,78 @@
+import os
+
+import infra.basetest
+
+
+class TestBind(infra.basetest.BRTest):
+    # The overlay provides a configuration serving a zone on the
+    # loopback interface, so that the init script starts named.
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_BIND=y
+        BR2_PACKAGE_BIND_SERVER=y
+        BR2_PACKAGE_BIND_TOOLS=y
+        BR2_ROOTFS_OVERLAY="{}"
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """.format(
+            infra.filepath("tests/package/test_bind/rootfs-overlay"))
+
+    def dig(self, args):
+        output, exit_code = self.emulator.run(f"dig @127.0.0.1 +short {args}", timeout=30)
+        self.assertEqual(exit_code, 0)
+        return output
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+        self.assertRunOk("named-checkconf /etc/bind/named.conf")
+        self.assertRunOk("named-checkzone example.test /etc/bind/db.example.test")
+
+        # The init script generated the control key and started named
+        # as the named user. Wait for it to answer.
+        self.assertRunOk("[ -s /etc/rndc.key ]")
+        self.assertRunOk("pidof named")
+        output, exit_code = self.emulator.run("ls -ld /proc/$(pidof named) | awk '{print $3}'")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["named"])
+        cmd = "for i in $(seq 60); do rndc status >/dev/null 2>&1 && break; sleep 1; done; rndc status"
+        output, exit_code = self.emulator.run(cmd, timeout=90)
+        self.assertEqual(exit_code, 0)
+        self.assertIn("server is up and running", "\n".join(output))
+
+        # Query the records of the zone.
+        self.assertEqual(self.dig("www.example.test A"), ["192.0.2.10"])
+        self.assertEqual(self.dig("mail.example.test AAAA"), ["2001:db8::25"])
+        self.assertEqual(self.dig("example.test MX"), ["10 mail.example.test."])
+        self.assertEqual(self.dig("info.example.test TXT"), ["\"Buildroot\""])
+
+        output, exit_code = self.emulator.run("dig @127.0.0.1 nothere.example.test A")
+        self.assertEqual(exit_code, 0)
+        self.assertIn("status: NXDOMAIN", "\n".join(output))
+
+        # The other client tools.
+        output, exit_code = self.emulator.run("host www.example.test 127.0.0.1", timeout=30)
+        self.assertEqual(exit_code, 0)
+        self.assertIn("www.example.test has address 192.0.2.10", "\n".join(output))
+
+        output, exit_code = self.emulator.run("nslookup -type=AAAA mail.example.test 127.0.0.1", timeout=30)
+        self.assertEqual(exit_code, 0)
+        self.assertIn("2001:db8::25", "\n".join(output))
+
+        # Change the zone, reload it, and check the new record.
+        self.assertRunOk("cp /etc/bind/db.example.test /tmp/db.orig")
+        self.assertRunOk("sed -i 's/2026121201/2026121202/' /etc/bind/db.example.test")
+        self.assertRunOk("echo 'new IN A 192.0.2.20' >> /etc/bind/db.example.test")
+        self.assertRunOk("rndc reload example.test", timeout=30)
+        cmd = "for i in $(seq 30); do dig @127.0.0.1 +short new.example.test A | grep -q . && break; sleep 1; done"
+        self.assertRunOk(cmd, timeout=60)
+        self.assertEqual(self.dig("new.example.test A"), ["192.0.2.20"])
+
+        # Stop the server through the init script.
+        self.assertRunOk("/etc/init.d/S81named stop", timeout=30)
+        self.assertRunOk("for i in $(seq 30); do pidof named || break; sleep 1; done", timeout=60)
+        self.assertRunNotOk("pidof named")
diff --git a/support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/db.example.test b/support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/db.example.test
new file mode 100644
index 0000000000..d3d45a7317
--- /dev/null
+++ b/support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/db.example.test
@@ -0,0 +1,13 @@
+$TTL 3600
+@	IN	SOA	ns.example.test. admin.example.test. (
+		2026121201	; serial
+		3600		; refresh
+		600		; retry
+		86400		; expire
+		3600 )		; minimum
+@	IN	NS	ns
+@	IN	MX	10 mail
+ns	IN	A	127.0.0.1
+www	IN	A	192.0.2.10
+mail	IN	AAAA	2001:db8::25
+info	IN	TXT	"Buildroot"
diff --git a/support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/named.conf b/support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/named.conf
new file mode 100644
index 0000000000..a4a06b7b70
--- /dev/null
+++ b/support/testing/tests/package/test_bind/rootfs-overlay/etc/bind/named.conf
@@ -0,0 +1,13 @@
+options {
+	directory "/tmp";
+	pid-file none;
+	listen-on port 53 { 127.0.0.1; };
+	listen-on-v6 { none; };
+	recursion no;
+	allow-query { 127.0.0.1; };
+};
+
+zone "example.test" {
+	type primary;
+	file "/etc/bind/db.example.test";
+};
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
