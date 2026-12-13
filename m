Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D735606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AVX1e27p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KjpUvHHK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CEAB60608;
	Sun, 13 Dec 2026 14:11:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1_N6SIw09SVM; Sun, 13 Dec 2026 14:11:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 27C536067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797171060;
	b=Av+z0rK9mjdnl36FQZwfhCZQ5ThmPePf5cU3mn/GjvlPHxhOtRb491iYc1BAHEQXhmHZ
	 IcD8QHDK87tpPdE0o+9Gop4RROSYj+mehlRBgaxsnwqrSQE00s51sxVlZs0U3W95GjVrf
	 NLPoJ/3aCcehhNZxDZlfpA+vYNluiBpFOEh4TZWNb/ZGJ60XwvTTk5KPfp583YE7+8SL+
	 iJ392phaP0Q0Beua58x6oC+mEP2xjtMUByalKFx+WtcYpFpupdDlkXNvBkDdWsw62mQBL
	 ycii5fPSABQjRHm/97yzypgVUTicXYkVI34NGgMfbE+ttee23Gwe92rzuICqo9N3AHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797171060;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=nyFpnYyfqsiadEBWlK0XVsEg21RTswNM5j6xzD+iw1M=;
	b=jzXrkQ2M6cTnxRX70MwcC8T7y4/SIp6JwDYAgCNZcsOTfmpOo6VDAcTQ5JdZ2LL3T2Zu
	 lD4wP6/czohYDC38uYSUTxbQchOIoD2j27fkUoXPot16k+DtoDCYNwQ/FD4K00gVgPlWW
	 8lhu5MJaRQdX7JYBEo6n8QU8EUveNtsNTGQqm0lqq6eZUI6SIDIVtLMO8tBu05wRdckAd
	 nuOLM8glrKQWMr+RHfoUDkI/gvGbUXTsC4BYyFrbqVt+YCdMMWoFRua72acbnb81+Uk3i
	 6izMNTpnFxhG+peQT+unLCkJcTste9FFwy5nMnX9qzS6gtHnTYnZY4WBF3wKX29kQpg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797171060;
	bh=nyFpnYyfqsiadEBWlK0XVsEg21RTswNM5j6xzD+iw1M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AVX1e27pkLEt0+2cwgvc6BY+e+Rs3E9av9FRC07If2B2IaJ6TDtHXavKbK2kL92cD
	 E1NPE5ZbnUV1zajwMrqg5gvlbD1+m//rmnPOnUjtQWGGS5owxRsXP/zSZva2+mIsPd
	 PaqCHWIDRRN1E6HQL4viwnmXUBU7R9p4UuhvLURKVjRIy7AwSJnoKUNuen67v5XE5W
	 tV5FDma+rZjpyLTihwz2to5LBwkwe4+VxoBqnvlYz1wMojH1B/ulVvuHDVqNJFnJnX
	 2EktdU8t9wR4LcdlByJzxjatjqZUOxivLe0hdgy8NX82UNJIAHKcYa42s59oK1o1UQ
	 0C1gq1pcHyLiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 27C536067D;
	Sun, 13 Dec 2026 14:11:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 420C9364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F6F94009D
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0eV2IWo6Tzfp for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 95E8B40097
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=KjpUvHHK
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 95E8B40097
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:10:50 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id ckHnx7AbKtleFckHnxNIFf; Sun, 13 Dec 2026 15:10:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797171048; bh=BLTER14eCg/tZ+6MuRWIjlLN10TqFJaBwLKoGpXxPkQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=KjpUvHHKbgKA90Y9cgCN1mNP2JEMqlESjEyuZBZWlf/KXptutBHPNx3mPgLYwg0ol
 /ohRIDVPqa2yvZA2Msx0HR4E2w6jvQhXXvPe/wH5RliM9/sjxIHdqfFYUmXUI4dbOZ
 UAMKohtN/xUxdzpGC2GgaNYNEwdtBakS6hlX53fsvaDiKJWsvF32zZkZGYST/RD5fO
 0TPfWGirRHGlPLYrO602/0aoZnB7uyKX2HdRSQAJWTAskZ6Cbmy7XcgV5bs4Ubxeeh
 p141f0heYo3YByysu/ZO1VcpKp7jW4rsLimrhodYu7i7FVWHnfciRrubFlSAU6LNa2
 r946ZQgi/5Iow==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sun, 13 Dec 2026 15:10:45 +0100
Message-ID: <905d25a8b8205030f9cc6d54dba87011d2ff5728.1797161636.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEBEyw/2V6hP6R8P0cb56NzMTAfdF6RfoJFUvNKP10LVLA3dPzwspQKaH03vAkTiD3qbyOJhiI2UDqJp242htfjLiiRZaaLKOYyi7cE7+FmZbm5ClU61
 1sEZqQhkZ4nwpokQp9+33m1SqwS5IHoluE7T/8Adt4I56nrS7xzOOCQXOk5sqE+SIfvM3rWJlJRkNWJR4a6Mv+o47GDTDsH5eDikHwLXwUqwWOn76Cf59x7H
 ZR8qKD8hTcjD86yZLilGQnnHRo80lTQqVADWrMzYf4Y=
Subject: [Buildroot] [PATCH 2/4] support/testing: add mongoose runtime test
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	NUMERIC_HTTP_ADDR,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mongoose is a static library, so add a br2-external providing a small
HTTP server using it. Run it on the target, and check with wget that
it serves a static file, parses a query string and a JSON request
body, and returns a 404 error for a missing file.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  2 +
 .../package/br2-external/mongoose/Config.in   |  1 +
 .../br2-external/mongoose/external.desc       |  1 +
 .../package/br2-external/mongoose/external.mk |  1 +
 .../mongoose/package/mongoose-test/Config.in  |  5 ++
 .../package/mongoose-test/mongoose-test.c     | 55 +++++++++++++++++++
 .../package/mongoose-test/mongoose-test.mk    | 19 +++++++
 .../testing/tests/package/test_mongoose.py    | 52 ++++++++++++++++++
 8 files changed, 136 insertions(+)
 create mode 100644 support/testing/tests/package/br2-external/mongoose/Config.in
 create mode 100644 support/testing/tests/package/br2-external/mongoose/external.desc
 create mode 100644 support/testing/tests/package/br2-external/mongoose/external.mk
 create mode 100644 support/testing/tests/package/br2-external/mongoose/package/mongoose-test/Config.in
 create mode 100644 support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.c
 create mode 100644 support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.mk
 create mode 100644 support/testing/tests/package/test_mongoose.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 12ffd16bca..8b1006f111 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1390,6 +1390,7 @@ F:	package/vim/
 F:	package/wilc-driver/
 F:	package/wireshark/
 F:	package/zlib-ng/
+F:	support/testing/tests/package/br2-external/mongoose/
 F:	support/testing/tests/package/sample_python_libconf.py
 F:	support/testing/tests/package/test_at.py
 F:	support/testing/tests/package/test_bind.py
@@ -1405,6 +1406,7 @@ F:	support/testing/tests/package/test_libnvme/
 F:	support/testing/tests/package/test_minicom.py
 F:	support/testing/tests/package/test_minicom/
 F:	support/testing/tests/package/test_mmc_utils.py
+F:	support/testing/tests/package/test_mongoose.py
 F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
 F:	support/testing/tests/package/test_putty.py
diff --git a/support/testing/tests/package/br2-external/mongoose/Config.in b/support/testing/tests/package/br2-external/mongoose/Config.in
new file mode 100644
index 0000000000..bee4e961cb
--- /dev/null
+++ b/support/testing/tests/package/br2-external/mongoose/Config.in
@@ -0,0 +1 @@
+source "$BR2_EXTERNAL_MONGOOSE_PATH/package/mongoose-test/Config.in"
diff --git a/support/testing/tests/package/br2-external/mongoose/external.desc b/support/testing/tests/package/br2-external/mongoose/external.desc
new file mode 100644
index 0000000000..69c0c55051
--- /dev/null
+++ b/support/testing/tests/package/br2-external/mongoose/external.desc
@@ -0,0 +1 @@
+name: MONGOOSE
diff --git a/support/testing/tests/package/br2-external/mongoose/external.mk b/support/testing/tests/package/br2-external/mongoose/external.mk
new file mode 100644
index 0000000000..87d397fe3a
--- /dev/null
+++ b/support/testing/tests/package/br2-external/mongoose/external.mk
@@ -0,0 +1 @@
+include $(sort $(wildcard $(BR2_EXTERNAL_MONGOOSE_PATH)/package/*/*.mk))
diff --git a/support/testing/tests/package/br2-external/mongoose/package/mongoose-test/Config.in b/support/testing/tests/package/br2-external/mongoose/package/mongoose-test/Config.in
new file mode 100644
index 0000000000..c72bea8ee5
--- /dev/null
+++ b/support/testing/tests/package/br2-external/mongoose/package/mongoose-test/Config.in
@@ -0,0 +1,5 @@
+config BR2_PACKAGE_MONGOOSE_TEST
+	bool "mongoose-test"
+	depends on BR2_PACKAGE_MONGOOSE
+	help
+	  HTTP server using the Mongoose library, for runtime testing.
diff --git a/support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.c b/support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.c
new file mode 100644
index 0000000000..10c66f57ed
--- /dev/null
+++ b/support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.c
@@ -0,0 +1,55 @@
+#include <stdlib.h>
+
+#include <mongoose.h>
+
+/*
+ * GET /api/sum?a=X&b=Y and POST /api/sum with {"a":X,"b":Y} reply
+ * {"sum":X+Y}, other URIs are served from the directory given as
+ * argument.
+ */
+static void handler(struct mg_connection *c, int ev, void *ev_data)
+{
+	struct mg_http_message *hm = ev_data;
+	const char *root = c->fn_data;
+	long a, b;
+
+	if (ev != MG_EV_HTTP_MSG)
+		return;
+
+	if (mg_match(hm->uri, mg_str("/api/sum"), NULL)) {
+		if (mg_strcmp(hm->method, mg_str("POST")) == 0) {
+			a = mg_json_get_long(hm->body, "$.a", 0);
+			b = mg_json_get_long(hm->body, "$.b", 0);
+		} else {
+			char buf[32];
+
+			mg_http_get_var(&hm->query, "a", buf, sizeof(buf));
+			a = strtol(buf, NULL, 10);
+			mg_http_get_var(&hm->query, "b", buf, sizeof(buf));
+			b = strtol(buf, NULL, 10);
+		}
+		mg_http_reply(c, 200, "Content-Type: application/json\r\n",
+			      "{%m:%ld}\n", MG_ESC("sum"), a + b);
+	} else {
+		struct mg_http_serve_opts opts = { .root_dir = root };
+
+		mg_http_serve_dir(c, hm, &opts);
+	}
+}
+
+int main(int argc, char *argv[])
+{
+	struct mg_mgr mgr;
+
+	if (argc != 3)
+		return 1;
+
+	mg_log_set(MG_LL_ERROR);
+	mg_mgr_init(&mgr);
+	if (mg_http_listen(&mgr, argv[1], handler, argv[2]) == NULL)
+		return 1;
+	for (;;)
+		mg_mgr_poll(&mgr, 1000);
+
+	return 0;
+}
diff --git a/support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.mk b/support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.mk
new file mode 100644
index 0000000000..a2a7737c13
--- /dev/null
+++ b/support/testing/tests/package/br2-external/mongoose/package/mongoose-test/mongoose-test.mk
@@ -0,0 +1,19 @@
+################################################################################
+#
+# mongoose-test
+#
+################################################################################
+
+MONGOOSE_TEST_DEPENDENCIES = mongoose
+
+define MONGOOSE_TEST_BUILD_CMDS
+	$(TARGET_CC) $(TARGET_CFLAGS) -o $(@D)/mongoose-test \
+		$(MONGOOSE_TEST_PKGDIR)/mongoose-test.c \
+		$(TARGET_LDFLAGS) -lmongoose
+endef
+
+define MONGOOSE_TEST_INSTALL_TARGET_CMDS
+	$(INSTALL) -D -m 0755 $(@D)/mongoose-test $(TARGET_DIR)/usr/bin/mongoose-test
+endef
+
+$(eval $(generic-package))
diff --git a/support/testing/tests/package/test_mongoose.py b/support/testing/tests/package/test_mongoose.py
new file mode 100644
index 0000000000..6f043f8d1c
--- /dev/null
+++ b/support/testing/tests/package/test_mongoose.py
@@ -0,0 +1,52 @@
+import os
+
+import infra.basetest
+
+
+class TestMongoose(infra.basetest.BRTest):
+    # Mongoose is a static library: it is tested through a small HTTP
+    # server using it.
+    br2_external = [infra.filepath("tests/package/br2-external/mongoose")]
+    config = infra.basetest.BASIC_TOOLCHAIN_CONFIG + \
+        """
+        BR2_PACKAGE_MONGOOSE=y
+        BR2_PACKAGE_MONGOOSE_TEST=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv5",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+        url = "http://127.0.0.1:8000"
+        self.assertRunOk("mkdir -p /tmp/www")
+        self.assertRunOk("echo 'Hello from Mongoose' > /tmp/www/index.html")
+        self.assertRunOk(f"mongoose-test {url} /tmp/www &")
+        self.assertRunOk(f"for i in $(seq 30); do wget -q -O /dev/null {url}/ "
+                         "&& break; sleep 1; done")
+
+        # Static file serving.
+        output, exit_code = self.emulator.run(f"wget -q -O - {url}/index.html")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ["Hello from Mongoose"])
+
+        # Query string parsing.
+        output, exit_code = self.emulator.run(f"wget -q -O - '{url}/api/sum?a=2&b=40'")
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ['{"sum":42}'])
+
+        # JSON request body parsing.
+        cmd = f"wget -q -O - --header 'Content-Type: application/json' " \
+            f"--post-data '{{\"a\":-8,\"b\":108}}' {url}/api/sum"
+        output, exit_code = self.emulator.run(cmd)
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, ['{"sum":100}'])
+
+        # Missing files return a 404 error.
+        self.assertRunNotOk(f"wget -q -O - {url}/missing.html")
+
+        self.assertRunOk("kill %1")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
