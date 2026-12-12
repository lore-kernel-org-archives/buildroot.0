Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E814D606A31D
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sAbSJByJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ahLAsgI+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A306B60706;
	Sat, 12 Dec 2026 15:44:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mRLhqM6pqrRO; Sat, 12 Dec 2026 15:44:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 89771606FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090285;
	b=TelfsW0nmRUjFec3yINxYmPgBYG89sOD4eRfcuoQg/yVZ3Xo76uL3zopuio2fiX68CVG
	 AWSJRggXT7IlxFOfxWFGb1TTvbZl764Uk8+68XbbtVGq/RR14RqqYZt1/ugwuu+/n2SeK
	 gIww3V6Xi9FkNSVBcu3mfA3Sk4D3SEKfTx2R75SBjflTI6nS2UGFQ0H0YQ61aPSsJVfIe
	 3UmTyqwFaJSW2C15oxfOQgStCR2nKZQulYQEhFPP8jJbCVM0OZNQYNa/GBnxDniapK+Jo
	 Hsxa+NI1CaUiQ8iH28iaq9MGrkoM/fwSHWWmrUfD2AlE7qICWF9TveK8s+XpkfdAjLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YGy4J05SY0kbT6v8DvKCKSchmLMSRjVmYO8CzeENR1Q=;
	b=VZAqlqf3yZ/iYVC5te5v7bgEHVCmWTfWUyU10xJbaSFzWtax4dbundXpoUev2KTtSx3U
	 tEYtMYDXW+MpBUG1wW6pRyDMo4xegxqS5MkN4dSBRGDvyIk9qHj7UEGsD19fDZvhEzLgp
	 rNAOnj7tuotGJEVvAWUhghXQKrwdw9sUC9wu+PpWATwXEo2Tq5aBgXpRbd38DssR7glOI
	 rKuqPCBjngFlNLhIAqMpvwVJYnTxyt1FvH9rwDEfjAyy9fnZr5rFKkq9ZTmFy14dybiY8
	 FVqUVmMy1nIWIx2c7hyrnQJv8kgbWotoWn2B3QCT4OKID3GJJwk57x34Uwu9GLYJeiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090285;
	bh=YGy4J05SY0kbT6v8DvKCKSchmLMSRjVmYO8CzeENR1Q=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sAbSJByJ5yn85mLjCviO/hBzlAFDxPhh1jwMEP7a02V9aj2iq2VLzX2A/eaBCsd/N
	 GIv600HltZa2Z4ldvvJnSkabNHeGPebw7wOai16N/41L9cLYepb9thmTBmTpJflvXM
	 FexzKsmzXKgQ+/Yg67GHF9gHMXrusQ0L8MOPewlIb2+aaqqttC0BcaksE8aoAueD5H
	 sTsNc1DIDMHd+jmSDPg+ZXF2MeAEG9FP3cmLgoWdlirSp6MZJc8GVEQv4uYIYNI+aP
	 VuLSFnB5SSYlExQJsW05e4EFaywjB1bCay38+GYH6RUQ9qYww3ff9zAneVtZYYcz/u
	 ecj5Mw+lgNYQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89771606FA;
	Sat, 12 Dec 2026 15:44:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 031EDD28
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E9463400D5
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BcidKTe7su53 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 551D3400CE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ahLAsgI+
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 551D3400CE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:37 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cPH1xoWJ1PJBKcPH2xboxL; Sat, 12 Dec 2026 16:44:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797090276; bh=b46+BoMHcm1ayxMU+IZrHnUkSjCDaQMIDnYRu7XxuBM=;
 h=From:To:Subject:Date:MIME-Version;
 b=ahLAsgI+yBNc6zmBaeyv6XXJ8Pcol4rBPmYurfZLyf42X997qvQ2u5xrAcqwXoAWj
 x4zxf92+HGjJA2l2oE9bJn6muVA1afcZ38IGo4H8+8Vx15Jx/bwmmZbFGf6cFob/dZ
 nXPhU2knpXYLeAip2dOJUG019EtatOgQSIbr8sMM9Z299zKI7vKyeo7Vk2sF6mQJ0Y
 t5KxgycIehK34+Tb60gg5uoe0rLw0omZcc6i7U3AiRFAUaVyv4uo771DImV5EPntXw
 4+pmBTmhs6rwkRESoynRomXpm1qdXz1eEgwqP616OMCNVO3eZ/703f44iLXe98RymN
 15PO4Cm62jKWA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:44:35 +0100
Message-ID: <605728b30b392c244aeb727842539ac4401d9cea.1797090185.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
References: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAsLJRqjKohwiczwAzjpGdt9YlsDaIIBNtojorGNa0VEVjcw0kHpb72yZiXdU3gDIixOfuee4s1XF9O79MX1M+BGoMtc+8vk0VryD1jFtT+z+gNsE7XV
 xu5D8gBWQYPuPBTFaYtRN3I96gDav5kBJQBwm7NmTiUAPoQ1e4o0WKuPQ34f8NE45NxaT6DeNy/78MtLQ600h/yLr10AYtkMcnbpbLkhbHmQWol2Ez1spP2F
Subject: [Buildroot] [PATCH 4/8] support/testing: add dash runtime test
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

Check that dash is registered in /etc/shells, check its exit status
handling, "set -e" and arithmetic expansion, then run a script using
functions, loops, case, parameter expansion and a here-document.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  2 +
 support/testing/tests/package/test_dash.py    | 54 +++++++++++++++++++
 .../test_dash/rootfs-overlay/root/test.sh     | 36 +++++++++++++
 3 files changed, 92 insertions(+)
 create mode 100644 support/testing/tests/package/test_dash.py
 create mode 100755 support/testing/tests/package/test_dash/rootfs-overlay/root/test.sh

diff --git a/DEVELOPERS b/DEVELOPERS
index 83751efd8b..8a25750997 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1391,6 +1391,8 @@ F:	package/wilc-driver/
 F:	package/wireshark/
 F:	package/zlib-ng/
 F:	support/testing/tests/package/test_at.py
+F:	support/testing/tests/package/test_dash.py
+F:	support/testing/tests/package/test_dash/
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/test_dash.py b/support/testing/tests/package/test_dash.py
new file mode 100644
index 0000000000..49fe7b586a
--- /dev/null
+++ b/support/testing/tests/package/test_dash.py
@@ -0,0 +1,54 @@
+import os
+
+import infra.basetest
+
+
+class TestDash(infra.basetest.BRTest):
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_BUSYBOX_SHOW_OTHERS=y
+        BR2_PACKAGE_DASH=y
+        BR2_ROOTFS_OVERLAY="{}"
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """.format(
+            infra.filepath("tests/package/test_dash/rootfs-overlay"))
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+        # The dash package registers itself as a login shell.
+        self.assertRunOk("grep -qx /bin/dash /etc/shells")
+
+        # Arithmetic expansion.
+        output, exit_code = self.emulator.run("dash -c 'echo $((6 * 7))'")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["42"])
+
+        # The exit status of the last command is returned.
+        _, exit_code = self.emulator.run("dash -c 'exit 3'")
+        self.assertEqual(exit_code, 3)
+
+        # "set -e" stops the script at the first failing command.
+        output, exit_code = self.emulator.run(
+            "dash -c 'set -e; false; echo not-reached'")
+        self.assertNotEqual(exit_code, 0)
+        self.assertNotIn("not-reached", output)
+
+        # Run a script using functions, loops, case, parameter
+        # expansion, here-documents and command substitution.
+        output, exit_code = self.emulator.run("dash /root/test.sh")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, [
+            "sum=55",
+            "file.tar",
+            "gz",
+            "number",
+            "word",
+            "line1 line2",
+            "dash test OK",
+        ])
diff --git a/support/testing/tests/package/test_dash/rootfs-overlay/root/test.sh b/support/testing/tests/package/test_dash/rootfs-overlay/root/test.sh
new file mode 100755
index 0000000000..20e6a1322a
--- /dev/null
+++ b/support/testing/tests/package/test_dash/rootfs-overlay/root/test.sh
@@ -0,0 +1,36 @@
+#!/bin/dash
+
+sum() {
+	total=0
+	for i in "$@"; do
+		total=$((total + i))
+	done
+	echo "sum=${total}"
+}
+
+kind() {
+	case "$1" in
+	*[!0-9]*) echo word ;;
+	*) echo number ;;
+	esac
+}
+
+sum $(seq 1 10)
+
+name="file.tar.gz"
+echo "${name%.*}"
+echo "${name##*.}"
+
+kind 123
+kind abc
+
+joined=""
+while read -r line; do
+	joined="${joined:+${joined} }${line}"
+done <<HEREDOC
+line1
+line2
+HEREDOC
+echo "${joined}"
+
+echo "dash test OK"
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
