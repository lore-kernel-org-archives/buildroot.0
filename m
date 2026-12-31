Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542B8606A686
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 15:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Rpn53XOS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LQ05WxRZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3390F805E1;
	Thu, 31 Dec 2026 15:16:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tnYusCTDN3nI; Thu, 31 Dec 2026 15:16:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 361AC805F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730200;
	b=bPAtR90+60L1BiOqtzKXrSKzWm/2h4XCXKMuRYPZYdgqG9JxL7rlL8pm6dXH2Bz9KXn2
	 KsxlR85iXanNwkMI7XpgKj8dWVr9SnxDF96Oi10u5BIq7RZFI83bfwJgBCoD72eU714Xv
	 KEFFre3spnNXAfdbqLmokG3jxS06IDeRyWLIksA7gMMeTACCC+gdf4eCKMoqJeDUoyxBz
	 TCRLk8xkNIFU8IOcDgcA10KERC7fNQY6MhOdSrJgJMpbZhUOxEK8VSHhuvhIDXlf4qRAq
	 faIWFsdYZfe6JNTpj+ztSSNZL7F31Y+jwRyBOmCIoRPecjBq2fJQictgcY///Pohx2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730200;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=W/YTq0Qnc3db/Yob+rc33Fi0VxbRR/y8A/Trh68SLeI=;
	b=detkVrRC1RS6cnSPkdZC2j6zhYag4o5IOCftO/ps0RoFaOjvwEThntWZo/9+Dm7nz2YC
	 7J6wD8XLAEL6szXh5MA1nRTH65evpiyn8cbYG24hJYfZChg82z1DQnfmkAAHjQszaHQv3
	 EQwOTspHUdZuX8gqD4t9mQB/8viWkfYM4U6J4xAjpBTaijOBL+t6TMcw2TrneF/3qqxBX
	 X+Y37HxAj7Twg39UXgy8qq1cnz13O0RA7/73eIfnZpOnT0H59avvpD0Yz/8h7UUG73L5X
	 M8j/VVE5ewCEvYBACE0HDQHZahHmzPysMyo1NFBOmbpaO3tSJVT4QVTlhZ483Nt9R3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798730200;
	bh=W/YTq0Qnc3db/Yob+rc33Fi0VxbRR/y8A/Trh68SLeI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rpn53XOSzqz8+kKDzuhSdm3uvbVQRdOg3eNeW7CB0+gk5349wMBkvQKWSNuYpl1/1
	 uV8HQ/SGLQcxVjBwVCwOVcBKgtBDYsR4S6OJyDRMIc369L/DNmKPxx92UvTGYF3PPt
	 6xTWfUOt5MzHV+536mfcNWTWNLBKIz4fXKm8Fg4ii7t4dJnk2qjj2HVh2gG2rQPxp3
	 2SK2R89pMguRhZ5Xso//D6Hu1BZiirvCZOJJyMcyNtFc3EKujrLxxnHVUCzB+RRWko
	 nRjAeLJgxOpDdNDHPbjE/vt/xWbllbeTsq6egEF2AobLZ0CQ9xHvmIggx92g96CDJ6
	 GAWs6o42GhMgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 361AC805F5;
	Thu, 31 Dec 2026 15:16:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 058AD3C4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DC9D760651
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WF4Z9PWXuNvR for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 15:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C53C560707
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.176
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.176;
 helo=smtpcmd15176.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LQ05WxRZ
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C53C560707
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:29 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jHtCx8EiM75O9jHtCxbnCr; Thu, 31 Dec 2026 16:16:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798730186; bh=vC1lAZ5pq5P6HD2ewZTWEx35fYDjJPKCDE3G3BR54Fw=;
 h=From:To:Subject:Date:MIME-Version;
 b=LQ05WxRZrmZbfTAZ68E7Vg5oxWo+ebUP8pLFnVcXH2O3ufE31AtzDjeEU0cIYe5B7
 8+6f9X5DebFD+4BeUPv7tXu1Nfatkpz9Db5us0sX5ZtsOO7GchxXFsG55La6njtiaf
 I5YYS6IDO7MpBCTk9N0Z5XWp06EkwyDawZty9mvwO+dBsGXA/HfvzYW3kdlii1CeEl
 BNqR8swuNweucduddN73bykejCZxZlSXU8aqpyhgr5Rrm/ebqsi+jb5Mwfi1JATVoH
 vfU9YkLuBDq2ITdak2s1pF3opcpFb5aJpEd47Hu8iTLz3hVxFOGjuLq6vAoOR2ddvq
 cAqLH0BkPgg0w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 16:16:22 +0100
Message-ID: <20261231151626.2497602-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-4-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-4-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEoXO21RbvXq//H9JIv0fLzyhkgKh7KBkf8drBcT6OQQic2J2qF7yo30iPrsXebKM39xp/Dsk76xatBQirw0qPetXGpSDbe2HXIuIAw0pcGDq0//LnlR
 aaMf5OePhSBZQPMS4EWujr1N5M9urFRlspguGE+sxIpA8cUZvK2DKGrYnxQPJDqgZ816bXdoiixKyMd9jvvMUcszVtAxbAyMRHLQXUaGYoqPwQ/76zXLmYzs
 BSrv/+HFLPQRNOEmjNYfBlk5CeY9eoOyhBL+i5r8UuXrFge/GuQEO5a72Lgkh9Wp0CaTgPLUt+Yp2jNF7yXi9A==
Subject: [Buildroot] [PATCH v2] package/python-tinyrpc: do not install the
 tests package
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since version 1.1.6, tinyrpc installs its tests as a top-level "tests"
package in site-packages, so the installation fails when another
package has already done the same:

  FileExistsError: File already exists: .../target/usr/lib/python3.15/site-packages/tests/__init__.py

Add a patch, submitted upstream, that excludes the tests from the
installed packages.

The problem exists since the bump from 1.1.4 to 1.1.7, so 2025.02.x is
affected as well.

Fixes:
https://autobuild.buildroot.org/results/eff158b820ca588bb9312f1068102d550ece9634

Fixes: b612a5e25c58 ("package/python-tinyrpc: bump to version 1.1.7")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
  - add the Fixes tag: the problem is there since the bump to 1.1.7,
    2025.02.x is affected (Thomas)
  - explain the problem without Buildroot in the upstream patch, and
    keep the tests in the source distribution (Thomas)

 ....py-do-not-install-the-tests-package.patch | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch

diff --git a/package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch b/package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch
new file mode 100644
index 0000000000..b800d882f3
--- /dev/null
+++ b/package/python-tinyrpc/0002-setup.py-do-not-install-the-tests-package.patch
@@ -0,0 +1,48 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 29 Dec 2026 23:30:27 +0100
+Subject: [PATCH] setup.py: do not install the tests package
+
+find_packages() also finds the tests directory, so installing tinyrpc
+creates a top-level "tests" package in site-packages. This name is not
+specific to tinyrpc: any other project doing the same installs the same
+tests/__init__.py. Depending on the installer, one package then
+overwrites the files of the other, or the installation fails:
+
+  FileExistsError: File already exists: .../site-packages/tests/__init__.py
+
+It can also hide the tests package of a user's own project.
+
+The tests were added to the packages in commit 07e17a05081f ("Include
+tests in package"), so that distributions can run them when building
+the package. Keep them in the source distribution for that, using
+MANIFEST.in, but do not install them.
+
+Upstream: https://github.com/mbr/tinyrpc/pull/122
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ MANIFEST.in | 1 +
+ setup.py    | 2 +-
+ 2 files changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/MANIFEST.in b/MANIFEST.in
+index a5021c6..fe24396 100644
+--- a/MANIFEST.in
++++ b/MANIFEST.in
+@@ -1,2 +1,3 @@
+ include README.rst
+ include LICENSE
++recursive-include tests *.py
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
