Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A8E606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jGNqe7TF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=R8cmhdne
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E6AD405FF;
	Tue, 22 Dec 2026 08:40:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HUpMD0hhQrrV; Tue, 22 Dec 2026 08:40:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6B6540632
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928812;
	b=PbyYaGwcCLYagK73wRZqlnQ2DRyx+d6yrDhHUNy05rN9ogZXIm/Rz+xOWZuvKAmgK4GS
	 Ase5uX+yID9HAYaNYZcLUpSHYa4l2VZ2Vs7qVmcga5tZu3wG/VDDmLOxDjz8ldi45cGRc
	 r4EcyXSvRx5Qbt8qBb3fm0MYZXFEymjh5bYRPdQ24M1bwpW/90xsWLr8OW6CRwOB4kjpT
	 xaYOXCvU+ZCeV6rKZ6cCLHwPrXnFkkNkMjDy5RYARA5qzgoEmW4UHXsARK91yyGflCByJ
	 vP60ooxVNg2voezYhcKPPoL8fKOqLn8M7ClNz34DBuqLPbiwxDdxIYyFnTbVSDmtO3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928812;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MuHaHRCOIm4mjQsZtBohobmxxaglray2Mzv9Ok8MIJ8=;
	b=nfYVsvMMxA8+e2TcgtQ3CE011rZGYGMtwq6u0lKhNJyEqtct+VwxjtAagTLQrzL3rZ7Y
	 Wb/DDHu1uLlkHOmfRlmdy0Cl/Sg5xzAd4yLsREJ2Oaa4Aq8TH5UDIv9B8EXWlNmIQZFCD
	 lrBcwPh9ILq1fGpeFPYCctMvB+EcXENbucO9yDeWUmN2qTMCeZxAjEbQQptigboGok3QK
	 18nGdC9hnR6CL4aIz5EeIzbwCuD1Fr1MPHG0WR3kZXk3fQWyINbgjkhsKbbB+SZ4woIPN
	 ZqALvzitn5C9UryUl9y7KdRR9IzUFDk6JPJW915MGbI6iDVzIxTemaN0/wq3Arei5uw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928812;
	bh=MuHaHRCOIm4mjQsZtBohobmxxaglray2Mzv9Ok8MIJ8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=jGNqe7TFFUVrJGSgFskhcEjjS+Y2aBK1pwYzjSb3nR7RH2lIN/EtAP0rO63wTO6TX
	 m04UZTYLvmVUm6vODDk9htLlcdXe/SL+GI95VGgXtFtQBa/LbhN2mhLnEGmU15D03N
	 kWyQ3xb2d3zGQBB/bsob2sPjb7QYMa8QCGgmeAPiEU3mughZUjUshy4uSZ9AiQDexS
	 ZJK/HBxjLhK0Voye+1WDzPHA0Y8OoJ5I5uNnm5Jjg4YUamGf09sdIt0V2fN5neqgIw
	 tR7zvxwGsN4YqeE2BZ3p99yOgOLrkuj3KfI8q6Cyf5LoZF4j3/nzQMqgfrHDHwh+1I
	 MNLTKR0Cp63rA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6B6540632;
	Tue, 22 Dec 2026 08:40:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C5E41A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7F8BC401C7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N8k4LUaqO73b for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 77B6940120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=R8cmhdne
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 77B6940120
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPfx6cgktleFfvPgxIbGw; Tue, 22 Dec 2026 09:40:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928805; bh=HcRtRUvOGif05aojtoxOjFMmKsIDH/5ToDjqNr/cXGo=;
 h=From:To:Subject:Date:MIME-Version;
 b=R8cmhdnemzjGPstji/hQzlUtasapkJ3KfSG/AbcyauAa9qr0WYHBp+JCgVBLRZiEn
 gHLNf7BDFoAPh8EPf3lmZI/vbpxOpjbfJWUnLRC/mdcedNcnkyr+DQLfvCuacOxZle
 OUU9RfvBtCShkzYTX9wGrMDlFSQNaVyEnD4C7w6XYl365dYmCwX8c/bY0lzly1/1Ja
 zfp69ImXC1tVGFQgB0RNeoCI432o7wqjOI2kLs8AfEhTubeDMfyYMWTIDRZ4HZDXN9
 lQy/Rt7ZVrHyr7ow0sdHV1rpaY1a2VYmiLVzRZpHFZlKI+6wBN6Tp3EO53XRYRCTiy
 94Ru7RuE9OVlg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:38 +0100
Message-ID: <20261222083950.198742-9-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOrxSqivZGI9lHwiyKRdqW6gRuVmdf60C4lRRkZGPk3x92oO3EPsMC6OXihCEQTZBhHPeuGNYURgBCzhtSwh/TtK2N3ZT8YoO2IfeEnUl0cLceM9QWMw
 IwMJ56oIMpk15Uywss/62cCWn5bBIJg8TQ8VQLg3heu+x4AaSgy4sC7hVN5DU4X6W4bXNwNLRl1c92kNzEEO16glBiqZfK74e78JwFeD16NTv4QXYgFqZAtW
 70nMoCxT3/UEml/YnkG6+emqw68ByloPh3RO3cyWtxXVGoYNOxODuIKAoLp2+7sNNE/bi9t6hJ5OmusfuNWs8A==
Subject: [Buildroot] [PATCH 09/16] package/python-zipremove: fix build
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zipremove lists wheel in the build-system requirements of its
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
https://autobuild.buildroot.org/results/4715ffee7af8b8c6a9aa6b579a49c47a2b037e22

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/python-zipremove/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-zipremove/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-zipremove/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..becec3c915
--- /dev/null
+++ b/package/python-zipremove/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,37 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:32:55 +0100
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
+Upstream: https://github.com/danny0838/zipremove/pull/4
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index e83e3f2..c800fd2 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=61.0", "wheel"]
++requires = ["setuptools>=70.1"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
