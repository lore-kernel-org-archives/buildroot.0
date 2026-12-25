Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2449D606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GHISS901
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEB58406CE;
	Fri, 25 Dec 2026 22:06:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kBHVur4mlo22; Fri, 25 Dec 2026 22:06:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0D4A0406DF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798236405;
	b=pHlbjVWG5+hlNhzfrFR8Pt+NyDKnUkgCcyJCcYUnIx++FFs3WGEfKFL6jvnqGoQrEqoS
	 jzchIMv2GL/BJxWVz0+1OyGr6c7qi8zQYdO7BMQAQnKjq2XWe7TiO6TFfveO8bnyE1LOK
	 U2FHB6JOkYyPwiK42XOE3wva/BjvbuedK4S2MIfDESK2ujpoDTpWYajKMKySBRNmq4yDx
	 3OiWJ2RdFaaLPF2ScB/XUhTdOiIJkqtIjq+3RHjKuVhvl+kvNJCDIlUnFOzPK5Csi1q1B
	 wN0Do5M18u7cRmNoWH0uKeO3btvT+f7+x8lpLGtjS/WYdQLGVs6+cSByS7RcJ4d6SsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798236405;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=b++DQBPl/vx71Oj0c9En3ra0M+LlZANYaE2vv0AQVCw=;
	b=YYvIlvk1EqsuFP/8uAXkJn8Aml89G6sBLCN5p6I9QDDoNBfyFHhBzDA5yBwL0Ap8YFhg
	 OlIstAsidmSavUwSLs6kTFYfFut2t9kAJvG9Y2Q8zOgLWKJTtl6LczjQlWJaVfm7bJ/ah
	 ZX6ArK7BmhWpfEH8PDTHQLbLn2ToHtHPbwWONPbBSB85JAzgpxfho+sazmW8OgmX4ZEf0
	 6L87aXxp0Zsa5WNjSYCk++sKYj4dcS+HcLunCqyUYIsjkaODRFwB5ZK5/s/xo6u5Iy23l
	 G2t9T7BSUywWgLtB4Tew2wN7zFIb07YTR1QHtREybhaOY76i7/oDa4HAqNVNWSVNWLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798236405;
	bh=b++DQBPl/vx71Oj0c9En3ra0M+LlZANYaE2vv0AQVCw=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=GHISS901IlCkCh8jd6dDggotQ1ODwpPBQewM9s/e6zL25Nu2dxPRUfqSY2UUcKrh8
	 VStvtFDpgENc5pUPdZuZArHDR90T2InexgnTRs1GkxvZIrOHspvjY8lr1qoKPvFdey
	 UrdEg9wdxZVTbZ1jczx+7j2dZR7+1mPIonqaVpnxp0ClVqoDQrTuBONcMd8FDOHV1b
	 EejbKZQG3ZlrYPHZSPSvJuDu4L7UVaDreNVd8Rqg30plDA3k386mzcZmIjmS+rJBPA
	 EXNAV7bGH4qi5LHZb4wmh+0Xkn8owz7LNMTGUWacM7prGLQ/mTjvf0p/QSswcJITCD
	 yR3fdiHc+8uCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D4A0406DF;
	Fri, 25 Dec 2026 22:06:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 013E56C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:06:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DBF916062D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:06:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o_Zgrt_pvZq8 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:06:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ED1A16061E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ED1A16061E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:06:42 +0000 (UTC)
Received: from bubutux.localdomain (unknown [79.140.117.79])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 7B32C2C8579C;
 Fri, 25 Dec 2026 23:06:40 +0100 (CET)
To: buildroot@buildroot.org
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Date: Fri, 25 Dec 2026 23:06:12 +0100
Message-ID: <20261225220614.704921-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/crudini: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport two upstream commits that drop wheel from crudini's build
dependencies. We need both commits here, as the first one only drops it
from pyproject.toml but missed an additional dependency declaration in
setup.cfg, which setuptools still also adds to the build dependencies.

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 ...project.toml-remove-wheel-dependency.patch | 34 +++++++++++++++++++
 ...cfg-remove-wheel-from-setup_requires.patch | 27 +++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 package/crudini/0001-pyproject.toml-remove-wheel-dependency.patch
 create mode 100644 package/crudini/0002-setup.cfg-remove-wheel-from-setup_requires.patch

diff --git a/package/crudini/0001-pyproject.toml-remove-wheel-dependency.patch b/package/crudini/0001-pyproject.toml-remove-wheel-dependency.patch
new file mode 100644
index 0000000000..6ef1a80670
--- /dev/null
+++ b/package/crudini/0001-pyproject.toml-remove-wheel-dependency.patch
@@ -0,0 +1,34 @@
+From ae3be577f64523e13453b6efa61a546e8ba1c203 Mon Sep 17 00:00:00 2001
+From: Marcus Hoffmann <bubu@bubu1.eu>
+Date: Fri, 18 Dec 2026 00:32:04 +0100
+Subject: [PATCH] pyproject.toml: remove wheel dependency
+
+The wheel is not required for building crudini. It was only ever
+required for building a wheel/bdist, never for the sdist. And since
+setuptools 70.1 (released Jun 19, 2024) it's also no longer required for
+that (as setuptools vendored the necessary code for building wheels).
+
+This fixes a build error when not building with 'python -m build --no-isolation'
+i.e. in a distro build and not providing the wheel package (because it's
+never going to be used).
+
+Upstream: https://github.com/pixelb/crudini/commit/ae3be577f64523e13453b6efa61a546e8ba1c203
+Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 66ddafd..03bdffd 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=44", "wheel", "setuptools_scm[toml]>=3.4.3"]
++requires = ["setuptools>=44", "setuptools_scm[toml]>=3.4.3"]
+ build-backend = "setuptools.build_meta"
+ 
+ [tool.setuptools_scm]
+-- 
+2.56.1
+
diff --git a/package/crudini/0002-setup.cfg-remove-wheel-from-setup_requires.patch b/package/crudini/0002-setup.cfg-remove-wheel-from-setup_requires.patch
new file mode 100644
index 0000000000..41874391b4
--- /dev/null
+++ b/package/crudini/0002-setup.cfg-remove-wheel-from-setup_requires.patch
@@ -0,0 +1,27 @@
+From 1f0df3220214cab68fa9f75d788a222fa0ebe72b Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?P=C3=A1draig=20Brady?= <P@draigBrady.com>
+Date: Fri, 18 Dec 2026 08:56:16 +0000
+Subject: [PATCH] setup.cfg: remove wheel from setup_requires
+
+Upstream: https://github.com/pixelb/crudini/commit/1f0df3220214cab68fa9f75d788a222fa0ebe72b
+Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
+---
+ setup.cfg | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/setup.cfg b/setup.cfg
+index e2c4c18..4d5baae 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -20,7 +20,7 @@ classifiers =
+ [options]
+ install_requires = iniparse>=0.5
+ py_modules = crudini
+-setup_requires = setuptools>=44; wheel; setuptools_scm[toml]>=3.4.3
++setup_requires = setuptools>=44; setuptools_scm[toml]>=3.4.3
+ 
+ [bdist_wheel]
+ universal = 1
+-- 
+2.56.1
+
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
