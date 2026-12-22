Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B13606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IW303Iki;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EJRgmb1g
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CD1C80DD9;
	Tue, 22 Dec 2026 08:40:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TZ9Y59-unnLF; Tue, 22 Dec 2026 08:40:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 502E280DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928803;
	b=EA6LxroyfNKzNifl/rwb1J3Xywwx3WnClcDOU8d7wLNzdmO9Z7miH/kg5r1NpL6U/mXc
	 bxRLUHZTS4X8gE1odst5Onurgidlkv2Nv2syZRv97fAZgT7tFFE46AT+ijHXtYtRLRAu9
	 T9xGZkPx87Zh2yhP45Qc3/BmoMNhgkjjgo8PoSxrR3PrUth4BLdbKATo/vXkK/ztlGeBO
	 tsKmfFQGZ/eLtEl3uQ8L9ukYTG1GQs7/a6n569a4ur6PO8dbgWDBKQptxeaZZtOD+jjWP
	 STmhCXzZqDuAGHN8g0t/O++Jvna81IoWPmDE89MDNr78aUbcUoHnObivkuyuI5+CHwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CmYFlYHpcyHzvNDpbCCikB/rAkzBiVnnlVf+SNLn9Rg=;
	b=Umb8TBUge6jWhqIEZM3mXyHMJP450qhtanlgfw2A31tab5x8JNW2hfx+8POLjvc3JwDp
	 tkSSbyIPb/PL4jHVG1GVAOf7uGIL/IC4p7Q6vdm038ZlI+mZ7nRrUg2tqyBeS/KOz/9g/
	 +bUPK0nXPJzCAbZnyYesh3k0kS1JMO9Mg0gfhI91PhEcNz2hxw1IFR6iiF6aAJRyf/cO+
	 AP7d5FBrImF1GyTSF5546L9SWyBOfR+AMlSiMykYND/abGbtFGkisG07lLcykob0XcMTg
	 bdwazDkSzPTnfrTG04lktBcrEv/EQ5nfCQ7UCsYX76mNZVszCbVLOC4Jx1NKoDk3CEQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928803;
	bh=CmYFlYHpcyHzvNDpbCCikB/rAkzBiVnnlVf+SNLn9Rg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=IW303IkiG05xsIFLl7oliaJhH03YtMRgaQMDiVo/UIIX9fHGnUFvo9ykk8RJLB1he
	 JGetuE18498mdE6gmSy8nQ5i3BMXZzuEQcl9a3nUAadc6wxoOdWx/bRou71EpZqJ5C
	 I2fmVXje8/QoBJu+3Uwxnem8QffOYbZ9kePNmyUrvJkd83rXjbWDDAF0T0P400UE9f
	 DuJ6m/AftaLmXIzb9arkWDHKKWoP1asYUeI1QjWF58mZEYsAZ+45kc9yfVZugvcaxA
	 eyr3u8x84yUuzC53HhcaXvH74HF3EeuX9OYNuCF1oQfolAUoOtJa+IAbMTQarIlqrd
	 DL2J1L92xn91Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 502E280DCA;
	Tue, 22 Dec 2026 08:40:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 73B4C349E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 50E3E40557
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dtbqZlIlO9-i for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:39:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D579B4051A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=EJRgmb1g
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D579B4051A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:53 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPSx6cW4tleFfvPTxIb87; Tue, 22 Dec 2026 09:39:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928791; bh=rXzQUrxLMZIBk9B72hdSH5yNB+8c8XZoQRSkyf6Pkow=;
 h=From:To:Subject:Date:MIME-Version;
 b=EJRgmb1gWCqxnAS/P7ToTDquFb00soc/uILb2+Xb1opiB4UUtiXSBJy3BpQecsjvB
 6wpkOz6ndSJ3KhpoSmXLm3up335pAdLcTzinRoOEBf0a9rqoJ2JMynUEzGSudY9ke4
 w0wgUi03p5oxyZrRg86PkStIw9iB3lu8SKJ/FzU6+AIzi417Qeu5u7iaa28+5tNK77
 lrs9FfVRy2xXTNJelOv+Zguy1gwF2W6QxsYlGx/Drfr0UgE1mLp3addcKFzynEAo49
 /FIC+iYUdKE705rS3OiO+PthA67KMHxk06lC+wLUFwNlZdI94+b8gjKrQJ971y+ayW
 8IHfYzQXXZGsw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:30 +0100
Message-ID: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBdWbjAh5EyMFlqjdSyz698/8BD0G9cVpGty4AS5Y/3mbkiH2PhX9IBQP2+sVW44uPMcGZUsCxiSQRMod4/lSJfpdpYYah0vy9hzghfvMaj47RLCJMdF
 /bKuCibiKIuuWYcdLL+VWtFVMccemftbDcWqvyYoh5mfajYtTFi285aKiniGv3gWUflDiIeg1MyUz/GZuAbxxemKHUGhBeM2wpDrFynIseoFj9OPOwk+YakJ
 eTnCnHJkrcGQt6kNHiEwSeDebBILJmXipO5ZYfkPi3dlv78+3WXxJDMGjioZj/i/tG7kcc2hIa/agN7B3Pb+tA==
Subject: [Buildroot] [PATCH 01/16] package/python-asttokens: fix build
 without host-python-wheel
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

asttokens lists wheel in the build-system requirements of its
pyproject.toml, so the build fails when nothing else has installed
host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Add a patch, submitted upstream, that drops wheel from these
requirements, as setuptools >= 70.1 doesn't need it.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/35f2cfac4cb08bdd65ccbd193ac39c624b1ca5a3

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/python-asttokens/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-asttokens/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-asttokens/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..f2fe473504
--- /dev/null
+++ b/package/python-asttokens/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,37 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:32:08 +0100
+Subject: [PATCH] pyproject.toml: do not require wheel
+
+setuptools >= 70.1 builds wheels without the wheel package, so listing
+wheel in the build-system requirements is not needed.
+
+With it, PEP 517 builds without build isolation, as done by
+distributions and embedded build systems like Buildroot, fail unless
+wheel happens to be installed:
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel
+                  wanted: any
+                  found: not installed
+
+Also raise the minimum setuptools version to 70.1 accordingly.
+
+Upstream: https://github.com/gristlabs/asttokens/pull/200
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 43cc634..c8a903b 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=44", "wheel", "setuptools_scm[toml]>=3.4.3"]
++requires = ["setuptools>=70.1", "setuptools_scm[toml]>=3.4.3"]
+ build-backend = "setuptools.build_meta"
+ 
+ [tool.setuptools_scm]
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
