Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0663F606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ETlPkLn8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ND+Nra9u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 817A480DC0;
	Tue, 22 Dec 2026 08:40:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JB9UHXJjfNiA; Tue, 22 Dec 2026 08:39:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3AEF80DB5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928798;
	b=GoXqqFUNPfW5KLY5d1t5/+d05EHHCZuOnJdDY8zrtSRS1+k2yu/j7mfMqPnBMAVV/31m
	 O2+gWSPW8EJpvew3YrI8t8sHd1fn3GjRFnOOhexAiOa1S+DgJLyYPqz9XQRpCRxEmZLDp
	 jXG9vf81CYOoxImqQDwUqMlyIED/SJ//BbGCID6A9jM0YV6JxGrUwtOA3Kf8sAfLj8H/C
	 ZmmgKXkF8f2evPJoELZJ1eB6vtceebaMtwoI2sYKgF318dQCPb2iFa576W1zZXuRx/gjU
	 5xb4WYFE8uEq3fLiUZ0QT/nyyCbb3NlvkY/VYF7zCDl4jJ3D7bx101b19dtj2pRueIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928798;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=g8TnTG83BWYQDgXky1ial6m2O2e6CFX5xNkEY7R257g=;
	b=c06G8FDaAPhpl/AiGFIXnmatPlygGYkRW7/pEy+0QWZFFan7/oAW798X17ME5rHfo1ZI
	 ubxg5m0XERocU9a7Z4R/JnQXbKWmYGJDIcDGYmZnOTlWbdx3SIDlPDPvZdSQizSH0gMAj
	 1U390TAQsb8AAUaj9g+edXIBmNhfFNeLogypCIJaITnByywzEN7AaMXRMbfxjDaKH1XY0
	 VQvcMBFVa5cYqjAuMbFCbOmQFdLqQoPins6THS4ABjGtnUMuwQ8UPvAR+PANiMV6ERLzH
	 LLAbGiLvdecrTlKQ2krSX8tfMAuYzRdqZiSUDChXnYWfQueMDWZoOXg6UduJMHfIuug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928798;
	bh=g8TnTG83BWYQDgXky1ial6m2O2e6CFX5xNkEY7R257g=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ETlPkLn8IRAbcJ3xHIhKgZWEjk385cwpwSaiRxMwbitSXkGS1372/IoE9seWx7sRF
	 hYcA5385iawdA8rYgp2aMm6X+JxIrxq9sJis6uP4rK+jbUFkWnkStUaPZjlLHxf+Q/
	 DLLeMEbq1Yi0vJeCSmby8z27Sz2zNjOTQBZEKaVmrCNBCfRGlNNPdbsFCbkJkLsbgi
	 SC237B6De72qDfFHVPN8Y/9BNa+sPkKrzfrx7BXMCMCXrFXgapKtPzBY8G3yV+9YE1
	 Tbhz0H+jtkrDcBOBQW+kPq4vZleQrySrXJ14ySY7bNdn4pgHF6SM8bCUt2F4f6t8ZI
	 3WHPcT/WztXaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3AEF80DB5;
	Tue, 22 Dec 2026 08:39:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 60D6DEC9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 37BD44055C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HT1gaK8r2wkT for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D5BB140557
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ND+Nra9u
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D5BB140557
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:54 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPSx6cW4tleFfvPUxIb8i; Tue, 22 Dec 2026 09:39:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928792; bh=TJKVP8Jv7z//JFphaWjVJb4hbwkt7F+GXHki8zZqZRE=;
 h=From:To:Subject:Date:MIME-Version;
 b=ND+Nra9uieb1EgsHflBaIUAA4JujneAZ1nJjw0ZFBVdAro7BGYvqiEHPqm0AlGXIg
 Y8D7bDgLIMmF22lr911Dg5Q6HVFKsW1k2PUhEJYV4DxowD24Q1Su+c2wv//4z2zFtB
 XNgq0I0QEYgizY+cgxlcUTT9dx48tgnZb2ZtEyQA0yYgr2trRUNb0hkIBQFoIkdq4Z
 38Cj81Trx603SgCl1hiXsYdJ05OF6q4Mwscadt5nIzbhW8pLQIm5zSTpZ9J+B26tFd
 1mpNfQQby1t93V5bLFlFJaGSJbLLop4JVEHC9AbaS4hmOFfYvG5Q2ab9MD4WpgTxFa
 3ggw22ukcV2mA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:33 +0100
Message-ID: <20261222083950.198742-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG7lflu8xPmCJoUL7ZddRWWtLiCh9gecp4XIbxP0dahebazisr3swrH2VOLeENrDK6zFmqLv9LVpiTmSeAHKIrnn9ICQxqT1+wxfAKzI3hm1i0VT0rnX
 pI7icFagKD0rPGeqTKWOkTPUkT3dmdwgPb/gkXC/zSrfPXUAWNLgVK7UjfRIgjRqq7WRGhUhEDBQPR0mqRzT9aDDlr7cJobCqpyEiS0HUmLtNjrTHTQsTgef
 pGlxuZdi9AGBeskRC8Gfpbm6YyrUg8NMa2mPgZ+mnehM2jdQyA8JwdDOQUdGgsLdqGVY+wE9NHytIzk9rLh8nA==
Subject: [Buildroot] [PATCH 04/16] package/python-tinyrpc: do not install
 the tests package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tinyrpc installs its tests as a top-level "tests" package in
site-packages, so the installation fails when another package has
already done the same:

  FileExistsError: File already exists: .../target/usr/lib/python3.15/site-packages/tests/__init__.py

Add a patch, submitted upstream, that excludes the tests from the
installed packages.

Fixes:
https://autobuild.buildroot.org/results/eff158b820ca588bb9312f1068102d550ece9634

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ....py-do-not-install-the-tests-package.patch | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch

diff --git a/package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch b/package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch
new file mode 100644
index 0000000000..cf5d78be7f
--- /dev/null
+++ b/package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:33:32 +0100
+Subject: [PATCH] setup.py: do not install the tests package
+
+find_packages() also finds the tests directory, so the wheel installs a
+top-level "tests" package in site-packages. Besides polluting the global
+namespace, this conflicts with any other package doing the same, e.g.
+in Buildroot:
+
+  FileExistsError: File already exists: .../site-packages/tests/__init__.py
+
+Exclude the tests from the installed packages.
+
+Upstream: https://github.com/mbr/tinyrpc/pull/122
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ setup.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/setup.py b/setup.py
+index 78323bb..c5f8e70 100644
+--- a/setup.py
++++ b/setup.py
+@@ -14,7 +14,7 @@ setup(
+                 'library that, among other things, supports JSON-RPC and zmq.',
+     long_description=read('README.rst'),
+     long_description_content_type="text/x-rst",
+-    packages=find_packages(exclude=['examples']),
++    packages=find_packages(exclude=['examples', 'tests', 'tests.*']),
+     keywords='json rpc json-rpc jsonrpc 0mq zmq zeromq',
+     author='Marc Brinkmann',
+     author_email='git@marcbrinkmann.de',
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
