Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0917C606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k1JcjlP4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=b4M+neo8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B054F40632;
	Tue, 22 Dec 2026 08:40:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NXYFilO8IfTl; Tue, 22 Dec 2026 08:40:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F023D40557
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928800;
	b=PemCBgOuDdOKiro/NLuqAmcV94iZ7Exw2lOEnsf0hn2cczRqQocXc7uY7XlbGLBKobgW
	 UctRSLGLyZZPQqbaqcmO1b5pzYnLPTXVj0z4lbr47rVZt32Pu/xzd2Oj6gj01pU9lbCEk
	 r6Ja3ewoGcJ/aJjfa55JOB9+0Nxt7JxP34C8lGDsQyyLNe3mLDcwEJiRLkaAk9nkXqDSD
	 akYgG/VEWlFVwsIgmCFnNAz9UVvb8bCQVzv/XJ2buDbKS4FJdVlF9oPnkqS3vgFQ02gUW
	 zfSK55TwcjfC6IctDf1/0alkTM3ya8Bp/QWdR/bAdRaj4yJqQSCTVbblth64yi3RB2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928800;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MkcFLGDA2zJjoWYenlM9SNjg/5MhcMAWEeYjZ3RDxmo=;
	b=CP0TpJ1MFPK4hECeayk1dO1mLX853dEDmUw7hM8kME3och5MDl7YUksZ7X/W0e8TzOUN
	 CUBBfWsEeN/W9wTNzFpbpr20NjOPDoylhjHVQakeFN7/jC63YDw5t6qFreOKWVWP3qCf1
	 ds/MU/4A8i2RzS8xG9izFA3jWTvqgsHhU+5t1utAVnGFQVhmj9rLRc2zme8al/sV2okMO
	 HscB/QdjQsVkM9aI9GNiU7Wyx0wFVQOisF67ruNE4mEVA/ihUH1FI1jEgVAeIx6ykEdAT
	 K/knstHSBn6bJmU6mPel1XQ5mzjOPngp+Cvsm44g9pb0F6SpUULr7vyIufPlSLsRFhw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928800;
	bh=MkcFLGDA2zJjoWYenlM9SNjg/5MhcMAWEeYjZ3RDxmo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=k1JcjlP498AhriV9zQ2aZZr2KyCLFVyFxUHInQwVU0Gfquul3b3E5dH+l374geWc1
	 sElfaE4PDz1YN6V1t1DkWOWTdnP1AKzJSiyY/Eq9hVpXqFfOHl6/KMA6YAM9qvnS85
	 iN+Cv83ihzmkfL8vx76fvF9+Mj6eQJORMcArPkzDF6Z1T9W8krNOTNGyjKDffzUXyI
	 qz+NODiOPA6V5EvbxHh5tOSDPuAV9P7eUqHrVoSLjKrQQUhungZ5XbSR/3otTNMRDQ
	 avcejVIdcINIfyBHigV4QgQuNuYQOrjCt2QrF56c9pNfoAxL61mMkwxxkqVlbj5TGL
	 kIyZoth4eYE5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F023D40557;
	Tue, 22 Dec 2026 08:39:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6AD17177B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4EBE160816
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ba2dSnoE9X3l for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5A1560727
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=b4M+neo8
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D5A1560727
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:53 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPSx6cW4tleFfvPUxIb8W; Tue, 22 Dec 2026 09:39:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928792; bh=LwWv+56HGEBYfZc/EZlaqyhQkiITQtd15iEmhWJO/Yo=;
 h=From:To:Subject:Date:MIME-Version;
 b=b4M+neo82K+DXVLlsVT4kdM5BLZzy4iaArmUubzFk2FieU7poDX8pVKArARlkLU+J
 QQt0I1b2jMDFX2yWY78f+YDgKXcz/ZU5Hrvbv9eDA+mqvZJ/KSvoPFGtjHJKmThWOY
 zNM5TXD3nM4AasKC/HdIX8g16+n9Xz1heOmvwXJUUvCnWut28KshP50HsWMD+dn/CG
 izBMssiKHKjAXOAq5qEBtX03nUB+EUFcMjI8DD0IkDn99FNninOuNkvAZRBHOEvWhD
 vr4EG+pbGWyeskKpXRh4JwSGQAfALTI/sWolyQZvb3gBf1h57xmCKesWoFRIIt48nl
 MJPmCFjl/5ARg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:32 +0100
Message-ID: <20261222083950.198742-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG7lflu8xPmCJoUL7ZddRWWtLiCh9gecp4XIbxP0dahebazisr3swrH2VOLeENrDK6zFmqLv9LVpiTmSeAHKIrnn9ICQxqT1+wxfAKzI3hm1i0VT0rnX
 pI7icFagKD0rPGeqTKWOkTPUkT3dmdwgPb/gkXC/zSrfPXUAWNLgVK7UjfRIgjRqq7WRGhUhEDBQPR0mqRzT9aDDlr7cJobCqpyEiS0HUmLtNjrTHTQsTgef
 pGlxuZdi9AGBeskRC8Gfpbm6YyrUg8NMa2mPgZ+mnehM2jdQyA8JwdDOQUdGgsLdqGVY+wE9NHytIzk9rLh8nA==
Subject: [Buildroot] [PATCH 03/16] package/python-tinyrpc: fix build without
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

tinyrpc lists wheel in the build-system requirements of its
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

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 package/python-tinyrpc/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-tinyrpc/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-tinyrpc/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..b4440f5d08
--- /dev/null
+++ b/package/python-tinyrpc/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,36 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:33:24 +0100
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
+Also require setuptools >= 70.1 accordingly.
+
+Upstream: https://github.com/mbr/tinyrpc/pull/121
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 1870a2e..e33d44d 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,4 +1,4 @@
+ [build-system]
+-requires = ["setuptools", "wheel"]
++requires = ["setuptools>=70.1"]
+ build-backend = "setuptools.build_meta"
+ 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
