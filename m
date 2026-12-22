Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ED2606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BSaVmO6L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=k3nes+wk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 539324051A;
	Tue, 22 Dec 2026 08:40:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eajnzjo9H1Qw; Tue, 22 Dec 2026 08:40:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C84A4060F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928801;
	b=ANihPFhWpgAmHHb9+ussRont1C4ZuKPUuDe8U/jMZZscAXyn1JmynXX+/1kHyPBdAAsF
	 kRfdtvx93faQn4KbuTvx6pMUtqSc3b/jBCBFYroGpqf/WQNzrstFmgy2+3yifemGsh/qY
	 Xbn9Gm28tOajVXqzHFa6f1DF9hCV0eXkAZzT8PChaur1fJb/qVL1cgSFjtGCpJRvKBw+4
	 f31Q2ZAL9AdTmEq3p6PRhqqLIaGkBd+Z2g5eKcEJb1vHX94KLxmfDfhMJJE+NC419pBlX
	 RH4CoU0Bu+pQYXgbAz/qlasuyEnFehu4Wh5WZjdQGELIalHQ8rBJoqwtitxMietzMLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928801;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Pfq/Nx1RjfDu81XM0ntp0qd51K5D03KTSNcSZ7PH4r8=;
	b=FBdfZ41qecw7pArh8ur/94SH/CzD+HILoVWDRNJP1InkEzcJ+8R3ULOjuUs5VS3sBD4+
	 0azILVPJcoO23I0qGV4kfsOYb0rB39gGyLTXIkTS0SVpIn/81fExJXfMCdNHl88r124jg
	 OGs1VXGcfYn0etDvtvDJLb8FWtj8jMbZbJPdT3xK1Y7gyqB2N/Z2zbK9xgs0uPnOfaxvP
	 pmPmFK9NNmMCIYC3hJTg/2J0WqHED8eaFfhUsu1UnasWdwXiovSUVEbyw/aBL8K+0KLR1
	 FsxsabUGBjK4wQuRKy2qshZtBHiZI1411EP7lW73KUz8eJPwUW0QtpO6DgGcoe2J50g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928801;
	bh=Pfq/Nx1RjfDu81XM0ntp0qd51K5D03KTSNcSZ7PH4r8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=BSaVmO6LI7gDwbrgZ7oO6hLwGcO28wmlY7DnSndk91S2egp22g6msFhVB3FPLGDL+
	 ksyOybmTy4PY72fmr40FhvhlKrO7vTJBPFgCvvJSMy6wTIDd1VV2lxcbKv7khPUyr3
	 yQhtxYAFNwqv7z1QsK6EjSKYk4vNStN6z14P/ALJlWS6Hf/HG79wq89cFntAOjdPff
	 BrYG55/wKFQPK8wRja8RhU/DQlUBop+NfLDb7LLB+eEJ3PY5ulw9bAvXBq78XnXJp+
	 7CCP9fBIjMcXvWj1dk6K8QtWt2cuaQbxkCFyUYEe4Yyru0uZL3ISsxLZOaov1iFTvd
	 ceYJpaNUdCWbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C84A4060F;
	Tue, 22 Dec 2026 08:40:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 74F61349F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 51BF260727
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SjEWcjQ1nhzi for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:39:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 002166080F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=k3nes+wk
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 002166080F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:39:54 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPSx6cW4tleFfvPVxIb8w; Tue, 22 Dec 2026 09:39:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928793; bh=vtprsraehbLc2MUjk/OO/VhZiXbe0zGOg9MTXjwpeGc=;
 h=From:To:Subject:Date:MIME-Version;
 b=k3nes+wk5b+D5sEcZqBvtRJwzyQm3TQnaX+0aV7sJTKbG68XU67DrOtBpMzjgoP5C
 TRH9Pv6hI58dFPpoGOndItw4VvQNJlL3x+nbAB0islk73uMouuVhsfPAvTMIkMoEaO
 eOO+5aOwaMvNS70pRn+gia7hwc9Fj4IPsZbPfOJUxKnHreDuxpi/NwSRt39MPDlP1u
 XSgvKVHQCLvekrK8gTc+idOKt/pAxHXxBVgCVHAXt9zIR2SYHIwpdpH+UkxjtDHyMA
 45RNQZsMmlUObCgnqQSeTV+vmkeFegHYmhWaq56qwsvjxVYSgopMn/94CtX47M7aer
 TUtUuxLSfG9sw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:34 +0100
Message-ID: <20261222083950.198742-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDRfpKudHdJnDMDKW7Nkux+OBc+hALeAeyXUF4rO6lFJbOJloCBY5n0to8G84F9lpSZQGDBOW0UKAZo1e/VbyTHPLSOEl3YW3VxIbNTluWqm0rYhm4qW
 MPZRzjJsD3GfPiDQfCoI0I2Y5MFzH1032ryp0uzIxU+3ABe0RHd6mLy01NIO2ZW9QNZnENPTRfxuKZyOkLkyIkcHDDv4D8YMgfQA6qtEebg1DFfbK0AS/ies
 49mZ0ZViCeENXlMpRqnKDFtVIh5qu4Ym+oZot00kSVakRaTU8YUONEbi/erwgEATTdfCAYiAr9SPOJgeyBVhsQ==
Subject: [Buildroot] [PATCH 05/16] package/python-aiohttp-sse: fix build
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

aiohttp-sse lists wheel in the build-system requirements of its
pyproject.toml, so the build fails when nothing else has installed
host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Add a patch, submitted upstream, that drops wheel from these
requirements, as setuptools doesn't need it.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/d0ebfb700e70b158f81fb10c70b4f64c4225e5e7

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 package/python-aiohttp-sse/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-aiohttp-sse/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-aiohttp-sse/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..e2cca31187
--- /dev/null
+++ b/package/python-aiohttp-sse/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,35 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:32:26 +0100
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
+Upstream: https://github.com/aio-libs/aiohttp-sse/pull/662
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index da3cb05..c5db154 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=82.0.1", "wheel>=0.47.0"]
++requires = ["setuptools>=82.0.1"]
+ build-backend = "setuptools.build_meta"
+ 
+ [tool.black]
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
