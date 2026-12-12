Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99415606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 16:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pasXOQ7e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cKbh2NvR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 754C16061E;
	Sat, 12 Dec 2026 16:33:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D2S2RlYFANsu; Sat, 12 Dec 2026 16:33:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8C3E860626
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797093230;
	b=FQmZbmzmf9It/Lev7Qee9xYNVEkuz/aeKd+0a44yOFNCAY6yfem0egDAMcBfgEBdAAGx
	 Zcsg5/dj2nHh63muO6MKkFMh0iluJf2gvkgBN5PUxw1b5K3nNYCpyzTxQoppR6MEhdVhZ
	 +5zaPjIBDa85gH1bi8hVyzPBHxO98JrlI1Hxbe5ZQGSwYEsT9pntwaK2mD/EsC27TJEjK
	 Ztd//3evGcUfSkw8I1usmo46R6kMlSxb77YlUhVzS1VXVVNa32sHbbyeFdxH01kzhdmrB
	 JvXitj/ovP8PgDs7/4goimijhBZiFBYM6kVeeWL+mAIJDqoVMkvz1hjY05xM0SkwD+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797093230;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=O9PJofG6LaBhjKHKM82lJmCcOl67NB/tJ9cJEPB6uGI=;
	b=JJxNV5u2iWqUMQE+bDY1a3+J6URLxqtSn04Af8Ekl6TX0JqJhv3t9AUEE68ixmncFZC5
	 ggOre0tIUZF7bCQkxzxJD6G2ioipamlL12ZtQrYn90mRRoUyATzAUCcC1YKRKZ2lmb5bV
	 It2EQyGv/1EbXsD4bpI0G6kPbY/xySW1FTw7+KAyzJe1o8HuGkfF+1IFYXPCk9ERIKrXs
	 MXwDzaUCeCkh2Ef7II5PcbCJiSFqKCGJVhO3OJzjWIUY5KPhzg6xxsMwpG+b742DMjUIV
	 oh4outv5J8XwMRvkW6xSnyZvY2bU633Eg241cnISJabZ8r5D3zzCBZ+il7gAJzIe+Yg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797093230;
	bh=O9PJofG6LaBhjKHKM82lJmCcOl67NB/tJ9cJEPB6uGI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pasXOQ7ehNvqsQ0c+VMO0WpFxty8SbHSn0KeuyUQMov4oWLw7PpEw1KaUJAkZAf4N
	 9yEa2cE21QrPXojsaN3yLlQSAynH3jBcUuKTlePZtQT3v3B5SPEfMQcsaWt6oAzeQA
	 68xJkhT0gqbqNdQcuRbctmS+xZOG8LcHaHxjKChHGCFuGWKU3SCwORWtMFX+T0hFph
	 v1yYA9RVQ7Rmmh9RXx/041Ga7ZJkoch7QUshPGGIxmL5uOebUiWEJKoIQddMt8oNgL
	 8OrEqUcPjXyPU3Gl2H/nAk7FJSBe++c+Pgox5fRUlbf7rkkaYrGQX9LraPB6Upq6qJ
	 BKLQtP7p5URKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C3E860626;
	Sat, 12 Dec 2026 16:33:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 87B48750
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 79166400C2
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MzIVAb9936se for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 16:33:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4106F400A0
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=cKbh2NvR
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4106F400A0
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:42 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cQ2Wxos7HPJBKcQ2Wxbxqk; Sat, 12 Dec 2026 17:33:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797093220; bh=0TLsUzJoxLPqaGSUm0g2dREAZtZD0GzBCxZlwoMM/z8=;
 h=From:To:Subject:Date:MIME-Version;
 b=cKbh2NvRDyPGLTnpw8txa/kp3LJaVfDz3V4yu2w+fdQ9yhG6F+kuJFi2gih6COZjE
 cHTWFFRx8QDCJEQi0L6nQXGV4iX5jEbd+PlCUteZcFs4Jx4L2xNzBPDGXxA6rVFXna
 MyN/B/jZ3aM0UPLnzf8+qu7+UmeOGO23FEPgnQL/mC8xkyiJ/F9OG1RQTGUrjy9+CK
 qd+s2kdBx/c4EZTYboZhC+RduTohp9L0jQhkzciWUEyxFo10EuLRJTndCwrnZoIYQc
 xpdskJoEqHZTt7epKX39FUckDz8ud5qm6Fq68IfNGuIzsFNfnpJXr5IuVAK4k3uFK8
 ae3i82ClWHsWQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 17:33:38 +0100
Message-ID: <fa9ef58ef8c96935ec6bfcaf615471fbaf967410.1797091880.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797091880.git.giulio.benetti@benettiengineering.com>
References: <cover.1797091880.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFmtHpZuAujSVtTPJ0naROhXGSrBERabwKn5QRytllD69B4fsA70wqbvcuQQics+tV7UfEjqPYbuG64U7WDmKM2qG3xi9ilx6hJbGjDuKGOC5k87SiQP
 ZJwPHMD1X/WtAzcEbvRfTQcaWXE/eD6/Lk7KzJqnZnNovM+yRKuhOnvxeilTmY3pOrIKURGO7Id73n5+neHDy5P0HbsshagZaPR9pLvVXnoo0euXLZDFMgEE
Subject: [Buildroot] [PATCH 1/3] support/testing: add erlang-jiffy runtime
 test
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use jiffy from the Erlang shell to encode an Erlang term to JSON, to
decode JSON to a map, and check that invalid JSON is rejected.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  1 +
 .../tests/package/test_erlang_jiffy.py        | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 support/testing/tests/package/test_erlang_jiffy.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 9108b12b5a..686556309a 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1393,6 +1393,7 @@ F:	package/zlib-ng/
 F:	support/testing/tests/package/test_at.py
 F:	support/testing/tests/package/test_dash.py
 F:	support/testing/tests/package/test_dash/
+F:	support/testing/tests/package/test_erlang_jiffy.py
 F:	support/testing/tests/package/test_libnss.py
 F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
diff --git a/support/testing/tests/package/test_erlang_jiffy.py b/support/testing/tests/package/test_erlang_jiffy.py
new file mode 100644
index 0000000000..0a3b4688d1
--- /dev/null
+++ b/support/testing/tests/package/test_erlang_jiffy.py
@@ -0,0 +1,42 @@
+import os
+
+import infra.basetest
+
+
+class TestErlangJiffy(infra.basetest.BRTest):
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_ERLANG=y
+        BR2_PACKAGE_ERLANG_JIFFY=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def erl(self, expr):
+        cmd = f"erl -noshell -eval '{expr}, halt().'"
+        output, exit_code = self.emulator.run(cmd, timeout=60)
+        self.assertEqual(exit_code, 0)
+        return output
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv7",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+        # Encode an Erlang term to JSON.
+        output = self.erl('io:format("~s~n", [jiffy:encode({[{<<"name">>, <<"Buildroot">>}, '
+                          '{<<"list">>, [1, 2.5, true, null]}]})])')
+        self.assertEqual(output, ['{"name":"Buildroot","list":[1,2.5,true,null]}'])
+
+        # Decode JSON, to a map.
+        output = self.erl('#{<<"a">> := A, <<"b">> := B} = '
+                          'jiffy:decode(<<"{\\"a\\": [1, 2], \\"b\\": \\"x\\"}">>, [return_maps]), '
+                          'io:format("~p ~p~n", [A, B])')
+        self.assertEqual(output, ['[1,2] <<"x">>'])
+
+        # Invalid JSON raises an error.
+        output = self.erl('try jiffy:decode(<<"{bad">>) of _ -> io:format("accepted~n") '
+                          'catch error:{_, _} -> io:format("rejected~n") end')
+        self.assertEqual(output, ["rejected"])
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
