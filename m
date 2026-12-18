Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4C0606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 08:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eA1YYfdk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16944822E1;
	Fri, 18 Dec 2026 08:25:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EGpFJrXUoTsa; Fri, 18 Dec 2026 08:25:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABE79822CF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797582309;
	b=jDtBSJiuMh/uggh133XfLdmbAISIi4lYiLFX4tlAtmA8EfGw/awO+cCkC78srsT1FsMh
	 VI5jat+jK74mk4+dET8aRQqrjKudscRiObD8Gf8iBld3g1qePJa7BUQoNEeCF24xVUnOO
	 3nhsMIci0sp10dFhbYRQ/R0zvFcn0ncSYeI8rbyZIkse1LXLT1F2nSdXO1+84jeTaYW4+
	 2QoeumHc33zYX8tLmo4ihDkuuqId+GtGj1cjWTGrWxh3nFtp15pbURmqGaBVAuOAch5v6
	 9DvukjPZuaTXv2g6tTrGwZxOq4IMC7YKzBVeuZjekijU+/cF8Jf5pAjypqlOcgUa/yQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797582309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=HvK+CgIspF390wv8FLoMdVCEgXd+llf0oBPvRdw1gG4=;
	b=f+0LzfzpHKXUAzKRzBG6EaBmnnUXSjYRvGcf0123L4YPXNXHAjzJuai5RJinkcwYo0Iz
	 LVRZUl8IH7NPqqzYYJMsP8065w/Cwu8iCZ6NsHvE9fUgL2L2CcdXBJjD2HJzlFsekBPh0
	 aH9kwYIG040aB4TyCob4ArmAVzqtBaOmDZs/J3UJexeJlHl9/HQAo3pzQU4+uvAZ6b78g
	 ywRJXshiRQsjBodi37KyJafqZj+Q5K+qyxLmFVBjAsMwy5pU4PLVWeVcXHN7rGt9aVfX8
	 /7DAdvEbYeBe6eEVW9ht2zMu9w8eQc8h9ZfUSrrEjf8W2X5QtwmRdNUpNqu/5efK4sA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797582309;
	bh=HvK+CgIspF390wv8FLoMdVCEgXd+llf0oBPvRdw1gG4=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=eA1YYfdkFUHkOjOyQ03t3iU65Px/qgi2zlnzyXJd25RrT1qHgZ3Kf+PN7DMYKdKM6
	 MjDydsjOHBpg05XL6Ltq1+av0Qlb+IS2MZneBZlR+v+hDH+Uh5XQ5dlzn5NSz8qnb/
	 sfYm7tsumJViirUiR9x42qg1mCxJoFw/nszBkOY3QD0bmNhLTALMyax0CwRL+kn8SS
	 2s0n9JoSdKg3IIgYcghX+RRyyKPOPNheDZATuLxlLgGnb3X/FB2prgN0itVHPf2sfU
	 kbY4B7HWQt2Wa1gdCYg7a/zzn2gMyGmez9VFaRurk9HqAa9IW4SKwfJEakj/7k0y+f
	 O+0TSbIIzKKgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABE79822CF;
	Fri, 18 Dec 2026 08:25:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 090792A8
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 08:25:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE877822CF
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 08:25:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nm0iL61Fgyyn for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 08:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ECBA581EB7
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ECBA581EB7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 08:25:07 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c525b413cceso296313766b.1
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 00:25:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797582305; x=1798187105;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cLtvHoXJgnECRbjhp8D9YXFSG39b2D/OcpQhTvWOMOs=;
 b=RcyFeycTL0JoytKZR7yqy4OCz0q58FOfBgU3YDIsjaAQDmhaLSw3EVmL0PPnwwWtPU
 xgyjmztAEqURtTj/cpl6q2XjNgfVAvc0TcRCZelRL/aVuMYBJ1zmw/+AkYPZL01p5gVM
 1nIG8hWuXU9aL0iGoJX0tYhIRNepdjcQvxqlhv5IBo82BVik3ll8M+deqY8tETXwanoe
 YkMQC2sq22d+DBuE/kX63nOtP4NaGb+zyp4xdaotolEmTZtv7Y0APp78VudkwzSWhMH2
 9Z0NLkV1VeoGNDm+ZSFVdXf9VWh5tsnH4AU20bl4f+RIe86HvrULDZO949yF8CFoTnL3
 upCw==
X-Gm-Message-State: AB4q+uHngDEnx6WmFzx9GeVV4UoJYXkMUwP63/JRYx9s1N21uYT07fOu
 TpPe9RgVOheKLXEmH08OPohRt2ebN45PKpGU85W7hhl56Y3Frg1XwBtxwMvPWQ==
X-Gm-Gg: AZFdTZfwg5LouReRZ+eMalzCRha6lWikIbsRjL83E7HL7jnFN2KcvoAlRklYpwz+BSa
 Cw0lxPVX40alPH/ua+I2IXL7N5vyql66FNJs3U7oounnpWdA4RIV4AMfvPIFOLvdDzl6QnkeT6W
 LHZn+iT6/VlO1wrlDceciTAvq5EYziNh52zKJDMhoIoAFUl09JkC8/xEFVBLyQt9qZkytt/ugZ3
 5hXunNoZxyuh1FZI9OEskTB8TY+wquLib404QYeOnQUYODrcJrm+SZOqk4fjEIcnXqV5saxiVTL
 lAz/JiGLkjPXYIyhvH4iPmbBFnKGr4KMTbX0sfTnaaUo8kUsjOKAznv2nmh+GV4wCfBmEDcpmfl
 JS8X0bhUNKTChxpSnF1KCox2gMzttwZofku3S1k4nawubCz1PKOvzuTkeoAhQt0c4R8hp/cdRxZ
 FhdKqQujo+GOtx3GVP5qRdvhk6hepxJ6V0gekDIQvtwJsWFX94C0579I/7IVay4Ozd2PJbX69bV
 poVslV7Q+cjD7zYkqe+umTv+mKSc6jNyt1mm9Zan07w7zKGAeOFlLD2VSZJUse5sPLlDHoQShwF
 ElHhTlIS9/bfLusje27BhbVEJcNp3/96AA8mhCh+n3vOEMrZOeWvVYynigqFEq07+DBGT41jXsQ
 DJe5fPPZ79/NBDh6JCbuSIzzMpNjByB8=
X-Received: by 2002:a17:907:3d4a:b0:c52:4214:1de with SMTP id
 a640c23a62f3a-c56a3785b6dmr305610066b.45.1797582305455; 
 Fri, 18 Dec 2026 00:25:05 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5677578c04sm221409066b.79.2026.12.18.00.25.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 00:25:04 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 09:25:04 +0100
Message-Id: <20261218082504.1908756-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-uswid: fix build without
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
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uswid lists wheel in setup_requires in its setup.py, which setuptools
reports as a build requirement, so the build fails when nothing else
has installed host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Add a patch, submitted upstream, that drops it, as setuptools >= 70.1
doesn't need wheel.

This issue has been present since commit 13b242fdaf77
("package/python-setuptools: remove obsolete wheel dependency"), as
host-python-wheel was pulled in by host-python-setuptools until then.
That commit is not part of any release yet.

Fixes:
https://autobuild.buildroot.org/results/d30155c91b8e45718212261f5cbf09c85fa9a951

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...-not-require-wheel-in-setup_requires.patch | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 package/python-uswid/0001-Do-not-require-wheel-in-setup_requires.patch

diff --git a/package/python-uswid/0001-Do-not-require-wheel-in-setup_requires.patch b/package/python-uswid/0001-Do-not-require-wheel-in-setup_requires.patch
new file mode 100644
index 0000000000..e64f747857
--- /dev/null
+++ b/package/python-uswid/0001-Do-not-require-wheel-in-setup_requires.patch
@@ -0,0 +1,35 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Fri, 18 Dec 2026 08:37:08 +0100
+Subject: [PATCH] Do not require wheel in setup_requires
+
+setuptools >= 70.1 builds wheels without the wheel package, and
+pyproject.toml already requires setuptools >= 77, so listing wheel in
+setup_requires is not needed.
+
+With it, PEP 517 builds without build isolation, e.g. in Buildroot,
+fail unless wheel happens to be installed, as setuptools reports it
+through get_requires_for_build_wheel():
+
+  ERROR Unmet dependencies (checked against .../host/bin/python3):
+          wheel
+                  wanted: any
+                  found: not installed
+
+Assisted-by: Claude:claude-opus-5-5
+Upstream: https://github.com/hughsie/python-uswid/pull/110
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ setup.py | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/setup.py b/setup.py
+index 0c40551..8c0b3fc 100755
+--- a/setup.py
++++ b/setup.py
+@@ -77,5 +77,4 @@ setup(
+             "__init__.pyi",
+         ]
+     },
+-    setup_requires=["wheel"],
+ )
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
