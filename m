Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DB8606A33F
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 23:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FoBJxRCv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C39F5605CB;
	Mon, 21 Dec 2026 23:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wp4icXdkZOqA; Mon, 21 Dec 2026 23:17:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DDBEB605D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797895074;
	b=TnWSbJNEtqTd6l4Fmw06wqgYfP/+Qo+h+v/dqQrcW8yThGv1SVhm+kMl8ITaAnOviGWe
	 MeNqWF5XYQXblW6VYO9ck0L21ea1wyhGuFiIqQ5mnSw3TmAP21v7Zv+uBtA97nhINFXVg
	 /rF8HdMciEDCQbzWFmGBoo389jz1chIzZhBIyigKUJh2Dh1LjDvTg5dsEtswPT1vYocjP
	 HvXqsu6MElhdcIs3wuq2pUoVMpbQX299DbvX8ybzAxI4bPtUIBkLYRLjUFPtCcWUcsftX
	 O8UZGhRQXi+Nn+EEfjJzxblEVnFh7yLuUzlHRS2KjF24B8hdCrbUrELw6xTYIJxwS8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797895074;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=axLjz3Xh9GzqOOY4wlA0BB0HBDZH9W2S5ortcLlCXCc=;
	b=Wg5kFjcu9x6yMEza1TixJpl5JyLdNNpZtjULPT8YKDEXsAN8fT1osTfoIbV9ME+2OPJg
	 tKwhCFKxkOhxon26cA4O6NTNs6PLA5bmIjhAOEpJUovfH30xpjtVURy/9xb8lI+Bih3Wa
	 EUoc3IJpviqyuU3YTs29rarNidnsBIJ2yqHc3JavwXc35i8c2jaUWuJGntlHM3jzHBhgq
	 PkbHVos4ZFQBewoHGHv7imNdRkbgHkB+BXoktGsco5GFq30/er001iN0m0qCX0w6NPQCp
	 5++1Zj2iTV/EA9owtRDLxzBnCTysRD+sZf8Ub3o9SACye+JzKTz90H0e2DpKmAtFUWw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797895073;
	bh=axLjz3Xh9GzqOOY4wlA0BB0HBDZH9W2S5ortcLlCXCc=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=FoBJxRCv6wJfvTXRTZI7S1S3TACDbYBaILcvJiadbNGn6UKqdU1rE+J/LCZs4ziI4
	 nhYozycFSvBKNjeE071lG3xXybbscZHn0QWWwSIojI6DejM185663yISKkRBhyzLos
	 7t4sStaEzSsMhJJ9E2H9X7sYxbV15hbfzk3tG1YS2yBkxk5QR62HKAjPocNbcGu9Pf
	 tVkGVSnOP+sfprkb8KGOxOtOx14HbzM0hvEExF/ch0yOMDDt0vs1cBZ/WGstMciGfN
	 k7qSABjHZUD+AZxtwBRXhtjb7Q7cNnJshcnqcHfdaE4kkPh2EwShc09or12RmZ9lzc
	 xZYpLod+wspOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DDBEB605D4;
	Mon, 21 Dec 2026 23:17:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B637330
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 23:17:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 74B0340543
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 23:17:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dYorUZAK2tnL for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 23:17:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 405B0402E6
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 405B0402E6
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 23:17:50 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so34421766b.3
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 15:17:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797895069; x=1798499869;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R7OT6JJPqoTuRoHGmXAreR8c2rxIe/IgkAxCSZMObN0=;
 b=SN8KAafoqsDPmnncYSmT45Ee4KyNKwOoytMuHjms5MCj3FYdWSrlzjOXvvTqMV9321
 G/7/dqee5M36ggbxVGlhLQ+pUQWQZHr6LZNs/q9J1IpE3TFHR5/TbtDt78GkAcgPztvS
 9RNUTTtIO3BxhskQ1QU9imtaMqtfJosOJnqFSyHdQnnOjipLEHECSYHoC689Sokf6Bvo
 RQceo3GzAwTZL0KG8aKfVpC77w27QuteCg8+CaKJo3X+oey4TqR9F2/W4U4b9SrDpNFA
 7C8P6Tub94CLZnTlHHFnxdY2kV4EuZtjQe+QDQgBncW0cb3CGHmQEob6Ys1AvgOqfNKc
 dUQg==
X-Gm-Message-State: AB4q+uHjh9GJkxsOyDFXCx4GfFBuX8mITNsUs9+hFylbwmcc6VKvqUUN
 k49EgK93CijpvugC13fgM5b/UlvetZFVjG9VROXesC3wHv6gBiL2dKaVBPZ/fA==
X-Gm-Gg: AZFdTZcqg2QXlniqhFZpeFCkj6aDsyGDWl+LquLwM06iLvdB6cwFYAF+8MVFZ26F/zR
 2Pl2PFheH9X1jJthJdMHdlmH5pQaVx14ngF4Abj1Ciy7eyvxacW6zkGR3ICIIb0HCClF1Q5/1Zn
 xPjmuAn8n6J4XdjIlCzs/cAvSa2nSnlj4Lc7I6D3ULFvlK8KR5v6cioR49NZUnY4IvpTZUwOIgy
 YZSDd5l997HPXqGN4FfPfVHrFHYbzDYlTbnodGtNECTpmtx/EBe+sYLMpgOEMWYb7EJqeV7IYq5
 +KYfRRh+p5vmjVsl2M35jVIEeOsXbBimUfFtd6YDejCop1UYIlk7z8uCeQknctEjeJLBUWXCdpV
 RyiXCp5rS6PKgpaGdt7tgWnO4QsXpDCB/1GEX5QPdsYrtoy8+eCtTheQNhQfPPllegpeXv+Zg17
 JLd3eBJEaKhmxqjD9CRuLxmSR7ZWp37PFTMqSR3aRz82q5pnYC6ITyFPLaIMNob4q1fcq/shv67
 ezCIG+eHLhin3P5xK3oP6moNVLgDffrAt4sfnpwjgscrOrez17BGA4PT6HHXC2wysI4XRKKa73f
 7pQA4uDOVwNoHMTs7TpjIo2NBFBooky0OZxxAJdB90QWwhSj2/kusyl7oPI2msorm7hUfZuJqv4
 kUr9yX8wkqLG1P1B5Uyh0VMLMm3vDlQ==
X-Received: by 2002:a17:906:c112:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c59ea949095mr1182566b.43.1797895068708; 
 Mon, 21 Dec 2026 15:17:48 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a43ec17sm200629366b.2.2026.12.21.15.17.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 15:17:48 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 00:17:47 +0100
Message-Id: <20261221231747.3526480-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-xmodem: fix build without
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
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport an upstream submitted patch that removes wheel from xmodem's
build dependencies, as it is not needed with modern setuptools.

Fixes:
https://autobuild.buildroot.org/results/c895750fb33aca1c621de891b187ab090390472e

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...01-Do-not-require-wheel-for-building.patch | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 package/python-xmodem/0001-Do-not-require-wheel-for-building.patch

diff --git a/package/python-xmodem/0001-Do-not-require-wheel-for-building.patch b/package/python-xmodem/0001-Do-not-require-wheel-for-building.patch
new file mode 100644
index 0000000000..a4e98fc9d2
--- /dev/null
+++ b/package/python-xmodem/0001-Do-not-require-wheel-for-building.patch
@@ -0,0 +1,31 @@
+From 36e46f0f9c8fbe978e624e62114c9a5666406846 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Mon, 21 Dec 2026 23:33:01 +0100
+Subject: [PATCH] Do not require wheel for building
+
+setuptools.build_meta doesn't need wheel listed: setuptools < 70.1
+requests it itself, newer versions build wheels without it. Listing it
+breaks builds without build isolation where wheel isn't installed,
+e.g. in Buildroot.
+
+Upstream: https://github.com/tehmaze/xmodem/pull/64
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index e7ed8d9..eaa850d 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=61", "wheel"]
++requires = ["setuptools>=61"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
