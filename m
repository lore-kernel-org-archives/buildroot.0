Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B828F606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 16:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=STaT0qxr;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gVErfo2s
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B98E40BA2;
	Sat, 12 Dec 2026 16:33:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IO4__JFVRuxe; Sat, 12 Dec 2026 16:33:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE40740B43
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797093228;
	b=bbuH8YFhUmO8PQZVPxV1x2Jwb7SUmpuQ6yaGzCW+4VJWaKixeugX6wZ1X7R70LVRKz20
	 ALuikyAS/zueidwT+WyrW4dA8BS1Sw+PiT6YZn/SKfbTNnAEpXo/tdaw/aoUvrAL484xg
	 cqX358yGr4LtBYi7FOC/C8OuQMdjw109uqEoCJcqFgr6Y/bHvXxIIGNBAsm5aYIV13Juy
	 LbeGIPymUkpQpqIo8065gQUPWyEg8b+FJveoupVAWEd7ta7hlO99bIY6ZjUSryiIyLxuB
	 rGAk2R6Jm7tZdYeDrDps10BHooSLiGoMLgkTq70vyCpp5d1dA9qx+cmSuwEAzY8hrrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797093228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8+cawqgdkPiCYbE5udPdgetPMXvv8IAHvWuBeIjsUuU=;
	b=cZW3MHfrBtijPuugKlTgCYAe9E9R9zqPz8Lz6KK3kPrEth4oM+Qep5Au3oAREP77C/L1
	 /+NSR/Z3EyraK9tGProJmIhYODYoyvkMwOuwCLVnD94/ZwyW2iwjfi6WZM527twXHS+6f
	 wivGP8+D5GIEmLKdqjnNaAT7b+XlKr8+N+nYzKURU0bdjjJoDBQ2xvc0wSHJZ/kD3pZvc
	 O60xqGKuqPG4LO0V5SK7EdiTvOxLvigT6OKudORAzjruyD4vm8wgvnFh0dZrcHaxUnoID
	 /CXG/MoIpTxlBi2HeCX117HMH4h6POM2wj4HTZUSExsSAqr+dieqpcFvnPv0v9eWq1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797093228;
	bh=8+cawqgdkPiCYbE5udPdgetPMXvv8IAHvWuBeIjsUuU=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=STaT0qxrlczIpwoFn2mLeTVJcAFL2xQH8vFAVaHaqxkWWUHIkku4XBv889L7RXr5y
	 MQDuWYi+SizPixHpSY5rC3/ryFpmcLUEyxd+bjKMq1hxEED091EpvkHb2cmUEdFOFi
	 Bj27hobD04YHcAEj+ZhsEQ3zdC1YVLCXf7crzH+7LGQ/fgeVNOf0ZROANqU1rdY8H6
	 mYyKJIGLOhGkkXeqgLrGhopRfzPmOj6Gx+h6omr3f7xUVJH99nt70VaJrWor3oywHP
	 onSsgGmvdRgOvBvvPW/yxJLb3d9LaWotWhHk95QWq54eDuvZJldVM96utZtCiv6o9T
	 73DmoyVuXv1Dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE40740B43;
	Sat, 12 Dec 2026 16:33:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B204750
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5C2F581261
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h52MUBZ7qIP8 for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 16:33:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 412CD811DD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=gVErfo2s
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 412CD811DD
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 16:33:43 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cQ2Wxos7HPJBKcQ2Wxbxqm; Sat, 12 Dec 2026 17:33:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797093220; bh=JSLJF34PaGMTW6x0lPiCNLZv+TS46il5yyppyRBd1zQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=gVErfo2sgmuDuTjuXDx22cvds/8Kv+3128dHIHJLkw2iVMs5tId6hezV+37uHRLCD
 omHXJmYBXTtAvCUcmzArI+tgaQsaiwpkQZWxrECL1b9PoL4ft5aiU6O/BZWnxxNd3E
 6fEZ/WpbgTfEkrr20oI9LUH0nMr8Yw79PoKfTkDCtdSqyoqp3L5e+E9IQArJxSNz80
 jR9pxl5ZZZnrmA8UbeRmLfml1h70FEf0bqqHLa7RfUSNIwsKQ0WbAE8cJlPrz0PDGL
 4n2HP+Zhs13k4dmTGWwNpj3dLqcuVQ1l39KPMHNmvc9OuadlFC7WPPpj/O2Z22T8nS
 gwMN4uPtDP9Eg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 17:33:40 +0100
Message-ID: <f7b3ce9ac4d7af06fadd8a3210fbeecbcd5cee72.1797091880.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797091880.git.giulio.benetti@benettiengineering.com>
References: <cover.1797091880.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFmtHpZuAujSVtTPJ0naROhXGSrBERabwKn5QRytllD69B4fsA70wqbvcuQQics+tV7UfEjqPYbuG64U7WDmKM2qG3xi9ilx6hJbGjDuKGOC5k87SiQP
 ZJwPHMD1X/WtAzcEbvRfTQcaWXE/eD6/Lk7KzJqnZnNovM+yRKuhOnvxeilTmY3pOrIKURGO7Id73n5+neHDy5P0HbsshagZaPR9pLvVXnoo0euXLZDFMgEE
Subject: [Buildroot] [PATCH 3/3] support/testing: add python-libconf runtime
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

Parse a libconfig file with all the value types, dump it and load it
back, and check that invalid input raises an error.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |  2 +
 .../tests/package/sample_python_libconf.py    | 42 +++++++++++++++++++
 .../tests/package/test_python_libconf.py      | 11 +++++
 3 files changed, 55 insertions(+)
 create mode 100644 support/testing/tests/package/sample_python_libconf.py
 create mode 100644 support/testing/tests/package/test_python_libconf.py

diff --git a/DEVELOPERS b/DEVELOPERS
index ed989afe5e..024c53e2f5 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1390,6 +1390,7 @@ F:	package/vim/
 F:	package/wilc-driver/
 F:	package/wireshark/
 F:	package/zlib-ng/
+F:	support/testing/tests/package/sample_python_libconf.py
 F:	support/testing/tests/package/test_at.py
 F:	support/testing/tests/package/test_dash.py
 F:	support/testing/tests/package/test_dash/
@@ -1399,6 +1400,7 @@ F:	support/testing/tests/package/test_minicom.py
 F:	support/testing/tests/package/test_minicom/
 F:	support/testing/tests/package/test_nfs_utils.py
 F:	support/testing/tests/package/test_nfs_utils/
+F:	support/testing/tests/package/test_python_libconf.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/sample_python_libconf.py b/support/testing/tests/package/sample_python_libconf.py
new file mode 100644
index 0000000000..55f7b65013
--- /dev/null
+++ b/support/testing/tests/package/sample_python_libconf.py
@@ -0,0 +1,42 @@
+import io
+
+import libconf
+
+CONFIG = """
+# A libconfig file
+name = "Buildroot";
+version = 2026;
+ratio = 0.5;
+enabled = true;
+list = ("one", 2, 3.0);
+array = [1, 2, 3];
+server = {
+    host = "localhost";
+    ports = [8080, 8443];
+};
+"""
+
+config = libconf.load(io.StringIO(CONFIG))
+
+assert config.name == "Buildroot"
+assert config["version"] == 2026
+assert config.ratio == 0.5
+assert config.enabled is True
+assert config.list == ("one", 2, 3.0)
+assert config.array == [1, 2, 3]
+assert config.server.host == "localhost"
+assert config.server.ports == [8080, 8443]
+
+# Dump it and load it back.
+dumped = libconf.dumps(config)
+assert libconf.loads(dumped) == config
+
+# Invalid input must raise an error.
+try:
+    libconf.loads("name = ;")
+except libconf.ConfigParseError:
+    pass
+else:
+    raise AssertionError("invalid input was accepted")
+
+print("libconf OK")
diff --git a/support/testing/tests/package/test_python_libconf.py b/support/testing/tests/package/test_python_libconf.py
new file mode 100644
index 0000000000..9fac1cc8fc
--- /dev/null
+++ b/support/testing/tests/package/test_python_libconf.py
@@ -0,0 +1,11 @@
+from tests.package.test_python import TestPythonPackageBase
+
+
+class TestPythonPy3Libconf(TestPythonPackageBase):
+    __test__ = True
+    config = TestPythonPackageBase.config + \
+        """
+        BR2_PACKAGE_PYTHON3=y
+        BR2_PACKAGE_PYTHON_LIBCONF=y
+        """
+    sample_scripts = ["tests/package/sample_python_libconf.py"]
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
