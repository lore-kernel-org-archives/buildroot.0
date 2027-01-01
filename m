Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2564606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c7acixC6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CusUIsKA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7EFD880C4D;
	Fri,  1 Jan 2027 18:06:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 35xJ346JQPiC; Fri,  1 Jan 2027 18:06:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4297680C4E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826776;
	b=rR/uIgY+VunTLR6gN4b6/KaRY6HXaRBq8jtm9jHJFGsZ1T3Nk69SDXoGGEM9YatECEFh
	 e6kU0IUCJdAUnSvudaY4W2ddbz6qoeUd7E4BnVyDZSEHnW8YhhvVqfvGvK22sZg4Rc4ii
	 O6eYoirJwvOfKtf/FyHCApJByVB3ptNZjXbAgsQSQmfdUlFd5BbF+JROg+8MsUpDO3hVi
	 /04eeCoZtOhPEl33rxk9dVkOUT+pQr5/tUNrpDor8MgCLTvZxPYLBBh/JWfuHTP2FeTuu
	 OIWuPh/H4av5g/Ydv9cUv+lleWPDiV8MkhLxa2ghK7zYE8+gLIXtV/AiF+rZ6tYRtcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=c3RjjeU23ald53ss7fhzuaHZdAK6W1HmmRfmVQgA6vc=;
	b=Zs+1DbJi4sWmCux26jLaBLGD3FmTnqcoMhRHmkJbC/P3IxXboN5hhjkcPLTsdQkV59Lf
	 9u8Ooxfd8SA5lMTGyaOliitc9zdcxd6cNCaHye0RDrUQeR2hYg4HzCcU7HNb4tal68pcO
	 TOIxC04xAQVCNjBP6YNjXJ9XP95nQbkqmIBnNi1FyBYCIOQp97eeIY2dBBN7jcnD6byqf
	 SPKPqI5nUvZqg0ZxeS05TmpAneXJYB4D8Xz/AANuA8tFFmuw6mxGJPOdCVSpQp509rB5B
	 I13MzejFI3XB9Xn1a6UgcjhUh/NfzEwpym1VITABFPH/gb2z/dji87wygOJpOhps5Mw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826776;
	bh=c3RjjeU23ald53ss7fhzuaHZdAK6W1HmmRfmVQgA6vc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=c7acixC6kg9Cr00TB3lFauQWu1OnAsHq75HUXkNxaUC+gLwaQZJcvyWpcH8u4aa1r
	 acvQS+yi8yTAg2Muhd3eocsZmg18S4rvE6VWuoUhY1K9b2A4wHB5f7NKYdiZou1Atq
	 FD2jDmFu85j8sMPSpbxWbqwByCC6yf3kPwJPFY2qqH2aAviubRICA4GeC5yQrmcQlc
	 ModVU27triWakVslyV0ZmVfGjx9Den8hu73SNQrHgHBdlfe+u7rCtex0u2T4QEoFen
	 03c9Wc6wPYmU+UqwrofZc5LUMPbjdx9DOxKiJogVy75x9XzAFSyWJRm/SF362VVEs+
	 n68NWuWUr4gCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4297680C4E;
	Fri,  1 Jan 2027 18:06:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 701C5D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60F2A40782
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jPeCiA21BErF for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:06:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DEDE2405D7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CusUIsKA
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DEDE2405D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:10 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so4901339f8f.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826769; x=1799431569; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NKNjLQNzgzDPjQaZesO1uYlEDTpAjxK+1Cbnnyiilqo=;
 b=CusUIsKAFSbFboj4R6y+Wll/fIb+mFZf/22NxARt/29FLaR5I9ugNAb24nTOVJQT7D
 jBQgw/nuvLb0U+9bxBgu7scykF8uWtLgzbUCosyoFQNFC9GPXg+3lqZf0tN710X95M3w
 iEon+pYZzDoyWu6gXRbYjscaLm0a7OvwnGmQEXbwHhQ1JoYzO6X3SSUqEFi5VgLfPP9p
 nH69mz3kSg67r+UX+3yQBhinbO8k1r8cYDgMe9aZIJ+Vs0kT52Fom6mreVjiUMU0WCLW
 DdO2J/NCSvU/WnLdrTuRHJm3ziRKx7Q6EzXSoXaXm0Y/+OA8WD5pzxvd3a4w345utOht
 UwPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826769; x=1799431569;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NKNjLQNzgzDPjQaZesO1uYlEDTpAjxK+1Cbnnyiilqo=;
 b=Ed+lg/LbBng3TCfOeons9AlqJVC7bikL+D1cj31WxzU2FTQWOw2cgLBZHstIGFHWHk
 D8tc0u/D5PEbBceI280+AtnTdMrJsNlp7CtzU4QRS+UIiEE5Mn6qwJp0UAXR+ekv6nza
 lvemiWeDySpPxRu+BLmqaVmwiSjt3iet3nYwxpKRZG1zRt0z+wTCmacgD2KduzMfIr54
 Z4+P0/t3+C1lpXxhkAjm8GCzMH3dG5kkPwk9yUfDPz7E8R3nh0e6bhE1WkcHbRJ8JQOE
 VUc48M17+wdCm+l1zzvdxhao987FoAhG04t5me+tH4KIBOzvsRESoPIdleWgclGCiScL
 Qf/g==
X-Gm-Message-State: AB4q+uEWgYJ+vPAt8yoiW14r7aCKzCkByzUQZy1w067U0Fa1qvIPZci0
 63EW32Vw+MpgGdlBWrSZAUUdhN7IhS7z1CuKeO1bmhNtA+yLOl5pd3a5GYCbnQ==
X-Gm-Gg: AZFdTZfpLkFx8RbgdxF4sOselvmK+6yxbyaidKdciEzfsVngpK5+uVADB0AUbGw7L6/
 jwOdoHgEjWpzEiDFC/zVSlwga3qeQXlGurMMVTp/mO2SpwV5aujVNvF2+ruVxtMk/DWVkpslf8v
 GumpCuH2aY+Dl9EFylGlIVKcYUhu/pOoSRv67TcmgBhiH5OiiQR3JO5MVCAppI1PJLoOC2Dohd0
 67vlnYO/m1uDS+XYJCwqvEHQaimX2/wL40k9ZgY+BBbHenQQhlxCWJR+Fqa0uI6uvHWCq2+1mn5
 eV5tTO3ZQ5ozdqJxd+NG3NW7b2omfYInDXlp1EyQILKj/JfP4KhFXaqaiurwFZhQNhgeTY6/lSe
 Q/1f2g4ipKc6mqMP7wx8FpIjz9yD4Tsf3VMQ6qDyJa328dHZ8Jc9kjEyh/Mq/tMdq688DmbdgSF
 ILuLYtN9BipC/ABXbHW+SGmD+WXasjco4hOd6i9wXyh6DXQqJuZh85LUkgMvZIXsz/N/TVKejfe
 S5pMr8WyPMYp6bEOf1vwnyABdkIRhr5jz+TAGIs3MRlFBOOFhX/9vqtW2hmxmJsWFo1n+K2Qr1J
 QvzzoSkmK0XAJMQthFqRoF2lMjpuXJgt2GsAg9owl9jTXDwBM1A9o8MUYwGlfGTAww+/9lrMbQp
 WPdYW8mL+LPzo7SwKlw==
X-Received: by 2002:a05:6000:1788:b0:4f1:5ee8:632f with SMTP id
 ffacd0b85a97d-4f15ee8dd8emr35263827f8f.16.1798826769058; 
 Fri, 01 Jan 2027 10:06:09 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f227c175f1sm815962f8f.7.2027.01.01.10.06.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:06:08 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 19:05:58 +0100
Message-ID: <20270101180604.3981957-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
References: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/8] package/python-portalocker: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Vincent Cruz <mooz@blockos.org>, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vincent Cruz <mooz@blockos.org>

Cross-platform file locking library.

https://github.com/wolph/portalocker

Signed-off-by: Vincent Cruz <mooz@blockos.org>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
  - bump to version 4.5.0. Version 4 builds with uv_build: use the pep517
    setup type and host-python-uv-build, with --skip-dependency-check as
    the other uv_build packages
  - download from the scanpypi-style URL, as the other python packages
  - hash file: add the md5 from PyPI, drop the PKG-INFO hash, and give
    the license file by its plain name [Giulio Benetti]
  - test: version 4 raises AlreadyLocked with another message. Print the
    name of the exception instead [Giulio Benetti]
  - test: pass the file name to the worker, join the process after
    terminating it, and fix the flake8 warnings [Giulio Benetti]
  - test: wait longer. On python 3.14 and later, the child process starts
    a new interpreter, which is slow on the emulator [Giulio Benetti]
  - DEVELOPERS: add the test files
  - now part of the py4web series, which needs it

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20260422143243.214664-1-mooz@blockos.org/

 DEVELOPERS                                    |  3 ++
 package/Config.in                             |  1 +
 package/python-portalocker/Config.in          |  6 +++
 .../python-portalocker.hash                   |  5 ++
 .../python-portalocker/python-portalocker.mk  | 16 ++++++
 .../package/sample_python_portalocker.py      | 51 +++++++++++++++++++
 .../tests/package/test_python_portalocker.py  | 24 +++++++++
 7 files changed, 106 insertions(+)
 create mode 100644 package/python-portalocker/Config.in
 create mode 100644 package/python-portalocker/python-portalocker.hash
 create mode 100644 package/python-portalocker/python-portalocker.mk
 create mode 100644 support/testing/tests/package/sample_python_portalocker.py
 create mode 100644 support/testing/tests/package/test_python_portalocker.py

diff --git a/DEVELOPERS b/DEVELOPERS
index 8ceeec2423..72c1f30028 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3523,7 +3523,10 @@ N:	Victor Huesca <victor.huesca@bootlin.com>
 F:	support/testing/tests/core/test_root_password.py
 
 N:	Vincent Cruz <mooz@blockos.org>
+F:	package/python-portalocker/
 F:	package/python-transitions/
+F:	support/testing/tests/package/sample_python_portalocker.py
+F:	support/testing/tests/package/test_python_portalocker.py
 
 N:	Vincent Jardin <vjardin@free.fr>
 F:	board/nvidia/bf3/
diff --git a/package/Config.in b/package/Config.in
index f8515146e4..d7dd9775c1 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1310,6 +1310,7 @@ menu "External python modules"
 	source "package/python-platformdirs/Config.in"
 	source "package/python-pluggy/Config.in"
 	source "package/python-ply/Config.in"
+	source "package/python-portalocker/Config.in"
 	source "package/python-portend/Config.in"
 	source "package/python-posix-ipc/Config.in"
 	source "package/python-priority/Config.in"
diff --git a/package/python-portalocker/Config.in b/package/python-portalocker/Config.in
new file mode 100644
index 0000000000..6225a659d2
--- /dev/null
+++ b/package/python-portalocker/Config.in
@@ -0,0 +1,6 @@
+config BR2_PACKAGE_PYTHON_PORTALOCKER
+	bool "python-portalocker"
+	help
+	  Cross-platform file locking library.
+
+	  https://github.com/wolph/portalocker
diff --git a/package/python-portalocker/python-portalocker.hash b/package/python-portalocker/python-portalocker.hash
new file mode 100644
index 0000000000..2d2652be4b
--- /dev/null
+++ b/package/python-portalocker/python-portalocker.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/portalocker/json
+md5  a72ad831184eacaf57259be1f7be867c  portalocker-4.5.0.tar.gz
+sha256  80a98b111507da89685729816248e2d52e29fa78fd2523ae1b64b55817690fce  portalocker-4.5.0.tar.gz
+# Locally computed sha256 checksums
+sha256  a50570fa3b3102a42d7babb0569238b0b3c0aedce0063c8e4d65060dfd3f7293  LICENSE
diff --git a/package/python-portalocker/python-portalocker.mk b/package/python-portalocker/python-portalocker.mk
new file mode 100644
index 0000000000..0a2b55a317
--- /dev/null
+++ b/package/python-portalocker/python-portalocker.mk
@@ -0,0 +1,16 @@
+################################################################################
+#
+# python-portalocker
+#
+################################################################################
+
+PYTHON_PORTALOCKER_VERSION = 4.5.0
+PYTHON_PORTALOCKER_SOURCE = portalocker-$(PYTHON_PORTALOCKER_VERSION).tar.gz
+PYTHON_PORTALOCKER_SITE = https://files.pythonhosted.org/packages/22/0e/f2d4cbf18d54a7c0f9e677e2bbdbb9ce2412cd351c46d7fa2c44625a926f
+PYTHON_PORTALOCKER_SETUP_TYPE = pep517
+PYTHON_PORTALOCKER_LICENSE = BSD-3-Clause
+PYTHON_PORTALOCKER_LICENSE_FILES = LICENSE
+PYTHON_PORTALOCKER_DEPENDENCIES = host-python-uv-build
+PYTHON_PORTALOCKER_BUILD_OPTS = --skip-dependency-check
+
+$(eval $(python-package))
diff --git a/support/testing/tests/package/sample_python_portalocker.py b/support/testing/tests/package/sample_python_portalocker.py
new file mode 100644
index 0000000000..e7aebd1b1e
--- /dev/null
+++ b/support/testing/tests/package/sample_python_portalocker.py
@@ -0,0 +1,51 @@
+import multiprocessing
+import time
+from pathlib import Path
+from portalocker import utils, LockFlags
+
+flags = LockFlags.EXCLUSIVE | LockFlags.NON_BLOCKING
+
+
+def worker(filename, result):
+    try:
+        lock = utils.Lock(filename, fail_when_locked=True, flags=flags)
+        lock.acquire()
+        result.put((True, 'ok'))
+        lock.release()
+    except Exception as e:
+        result.put((False, type(e).__name__))
+
+
+def run(filename):
+    queue: multiprocessing.Queue[tuple[bool, str]] = (
+        multiprocessing.Queue()
+    )
+
+    proc = multiprocessing.Process(
+        target=worker, args=(str(filename), queue)
+    )
+
+    proc.start()
+    try:
+        result, msg = queue.get(timeout=30)
+        print(f"{result} {msg}")
+    finally:
+        proc.join(timeout=10)
+        if proc.is_alive():
+            proc.terminate()
+            proc.join()
+
+
+if __name__ == '__main__':
+    filename = Path('/tmp/foo')
+
+    lock = utils.Lock(filename, fail_when_locked=True, flags=flags)
+    assert lock.filename == str(filename)
+
+    lock.acquire()
+    time.sleep(0.1)
+    run(filename)       # should fail
+    lock.release()
+
+    time.sleep(0.1)
+    run(filename)       # success
diff --git a/support/testing/tests/package/test_python_portalocker.py b/support/testing/tests/package/test_python_portalocker.py
new file mode 100644
index 0000000000..fb91c541b4
--- /dev/null
+++ b/support/testing/tests/package/test_python_portalocker.py
@@ -0,0 +1,24 @@
+import os
+from tests.package.test_python import TestPythonPackageBase
+
+
+class TestPythonPortalocker(TestPythonPackageBase):
+    __test__ = True
+    config = TestPythonPackageBase.config + \
+        """
+        BR2_PACKAGE_PYTHON3=y
+        BR2_PACKAGE_PYTHON_PORTALOCKER=y
+        """
+    sample_scripts = ["tests/package/sample_python_portalocker.py"]
+
+    def test_run(self):
+        self.login()
+        self.check_sample_scripts_exist()
+
+        cmd = self.interpreter + " " + os.path.basename(self.sample_scripts[0])
+        output, exit_code = self.emulator.run(cmd, timeout=60)
+        self.assertEqual(exit_code, 0)
+        self.assertEqual(output, [
+            'False AlreadyLocked',
+            'True ok',
+        ])
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
