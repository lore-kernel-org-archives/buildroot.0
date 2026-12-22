Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906ED606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aKNNI72m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GUky4Uc9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6ECB880DD8;
	Tue, 22 Dec 2026 08:40:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N3vm8_jv6oA1; Tue, 22 Dec 2026 08:40:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8E7BB80DC1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928809;
	b=Vjh6yCxper6MHuYpyn4Srro/WlTEp5bn7eYaHw5BOg4ELPV56B5vh0R4XmhkNd+U3Bgs
	 qgneN86ri6Lkr4lYHnhjgDCmqm6K/5V4qHNlRF3Ej/0BacLjBR7/CZF9/YDXTZAiuEPOk
	 Wlbg777bu7bdiweFXAK1nY5d6JVzZWGTDbf4p4mA98641ZLLEMlSgoPqUa2YhCkv/Wbuy
	 WjDy3DHy9GBsibYisLqm0LcCdLRXe+Vbiix5BiW2mctoP2o2yutk0UJ4S7bDJK4fzXeNA
	 HOuyKCK4opk1yXpGpWj/DY0nqM+2L41eoEB+L1UYDivksBPWrmQ1ZqlPWbfc1Gcu51A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928809;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=h2JuscE36C4mw4m14UmTCnsaOUIyRo4zCZ5VPho7h2Q=;
	b=GNhYWft4a0XBecsvXkX7xAh4NHEkjoH03UYEndtyzgxdeoNSEjquSVtHYwq12S88Kl8L
	 UwmZpLvBELScSBU1+K1rUP97ZaBQWB8/LLy20Y09uN2iMbhkE8yg237sOIUpfG+ZJI3tR
	 7fPnVteKY3Pktls2uylf8vB12Cfw0JObSGTgxR8TchRqop/WVFT0b1KXZRw3ZWdrckFvn
	 bNSH6vQM1xCH4Dn3wil4kmkpl6HhgWsZGcbnC5nfeemIIxx/sFQiaOJL+9tJl2nzacv/o
	 Pqj2ec5oYx7Ea32GKBVUctchGEWFAAiGkv8YQPAuoXnMA6x1x+hZCGIYS+vd47HK2Iw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928809;
	bh=h2JuscE36C4mw4m14UmTCnsaOUIyRo4zCZ5VPho7h2Q=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=aKNNI72mVj0ssGmSA7nXfMhWaTpWbY3ri6LZFpQ6UXQIkxaMA5Ad3eUskS9axhsrd
	 jKvtZuXfa7Yc6ndUecZ5t2rCzd0mVKqeMJTWAj6u3fKD5gyWKIoSPdxff+RULuTdLp
	 pfLyRPVnb7DH3Dc1aLvBZKaHuG1ojcT7Oth5+Gd4END+NVB8mN4vriGyy4ZOISsNBi
	 sNET+UjE87hEbSyS6FNF9xUyJJc6sMvI5Q/7nsiR1Nd2ew3ox8nuL3BcvPFREG+aRE
	 0sQ1NBF5lzjL9JohPaK5b//1U2lrrrKBokHG3cs2UyYfYp6Nyutw+tfNIG5ahd9EQj
	 iOGOyt5/suaBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E7BB80DC1;
	Tue, 22 Dec 2026 08:40:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B1A1EC9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8C8D360727
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o1qYihiLotAq for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6FD126080F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=GUky4Uc9
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6FD126080F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:04 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPfx6cgktleFfvPgxIbGC; Tue, 22 Dec 2026 09:40:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928804; bh=3+xOKUEMTXJ0u7ixHwgRpFdJkSTjA1zwsRYYxTU+G7I=;
 h=From:To:Subject:Date:MIME-Version;
 b=GUky4Uc97LVGnM55rX5yrgOMJyvYzj/XYamXk7V6rjBR2SqQYkOh23xEgXvA1Rl17
 JNSEQ70OqnGYGb8pDzGHN0at8hMDlpzd0y3rc1j1iOSsZjYenONEaWBdrXqQds6y1B
 Jd7xX/REqzFu4JPWOPnJflMzyYwnA3y6OCsuDLCkX/XQu9ZegisMqXdWIFf1EuNLk9
 ADCywA1fPcKnHG6tTuyhubVDJukF3B9KAcxJr4JmyCMQMSRdYSWO2BdFl8MYABuyoA
 C8Yl4tlHGZ3FXXEL54JkGYwKCDvD59H+5/8cyRmcU0eV2j9caNP4qSgmEeI5XohCyS
 3meMmUC94GSZg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:36 +0100
Message-ID: <20261222083950.198742-7-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCQqYauKuWWXTwCOxAqggUajL4OSqsJylcX3nUeJ7HRILhQnDxqGUATItZGUIKv1Ag9d+ca8LD/uxiXtQj41euyJMK3wRy69MM8nb6V6NN+azdqu/hky
 HFFZcWVOiTl2+XU1suz2MAnACuCJx1Sz0N8WjbgQwXNgfJA7eZRhp8HMzhOEl/Ho9yUB+mZZkdzi7xCVNeSvXZ0zeZOxCzeK9Nd4LgtAinByuR20SZOIgUKB
 RVMHtGsEVJZ1dYiVJQ0Uih1YKHkiQJNxLTjgySs1HnaOB4m16a3Q2Eeoafkf2GFNIAHFGv5DzCTpACY0lvsUkw==
Subject: [Buildroot] [PATCH 07/16] package/python-fire: fix build without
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

fire lists wheel in the build-system requirements of its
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
https://autobuild.buildroot.org/results/be456be49c1bdb4a274b5a689949c05997522bb3

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/python-fire/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-fire/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-fire/0001-pyproject.toml-do-not-require-wheel.patch
new file mode 100644
index 0000000000..e52d2f08c2
--- /dev/null
+++ b/package/python-fire/0001-pyproject.toml-do-not-require-wheel.patch
@@ -0,0 +1,37 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:32:36 +0100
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
+Upstream: https://github.com/google/python-fire/pull/748
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index eccee91..3222a4c 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=45", "wheel"]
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
