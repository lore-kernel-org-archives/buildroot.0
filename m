Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4B2606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 22:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WDxXfUQn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9StxOcE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B06E081E58;
	Fri, 11 Dec 2026 22:26:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xf5oN9-1U6rl; Fri, 11 Dec 2026 22:26:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F308780D84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797027989;
	b=rNjvmSI1aoYCta6B/GZ61ChVutD1oC48A9yr2uu0BtmcDhHP+Ekg8yjv6vNCzY7m+dCw
	 zh1Sq5+km+U+01qm8Xhme5oNBoxwrI8NzbsqgBhJnwrO0Qf/FRPEVyt13vbKmCjo1VPBQ
	 q7Sci27t9IEyJJnse5mu8JyfrEt3eMh1BvCl4hWwcWM6aufxO2cOeSYmvo59bPukGwTO9
	 RJJeMGXoIk7n30j1UmpdcNZWEOtriewIJ3VUK5DAb+rntKB4DirPnAEodMRDk08UKx8Vv
	 /JwDuicQM7+/Ymyh11tW5CRX5iQi/A7mHIGsm3uTDutC9i8Rl1liSnTnl12IxJjxs8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797027989;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ynEBdVZvzPWcFFM953CC5wn3P0d3ixuKd9uzF/eBdQs=;
	b=FZvSsKqmRtN9KIV0HxlQfZA9Nh5ln5aj+JWV5CcLs8ud4bgansqpNoSSvO0391fjwj/u
	 HzciCl82vR1kXQJkO3ZHkCgfF0CB8ZfnXIPRreOQSU8ajBjQVve3R+UkpnuC+cd1NOQqj
	 HCUeP3CfA0gV3iaIXe+6mWW6hnYHsxEcF1+/a99GQEc5bBB6SajBdRQruirpqC0KbPUl9
	 vi5UmdDblUYVSmAvA1qMMhDP74DMfPD9/8DTFJof/glCzPOJrZGixGrZ0zcmpwKhQsb6m
	 tUYBGPkLhM8NUfj1o0AxeeyciqyI+vVfDuuIFrtcJSl7BuYfoQyG1ACQeGfm4p2r3Ag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797027989;
	bh=ynEBdVZvzPWcFFM953CC5wn3P0d3ixuKd9uzF/eBdQs=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=WDxXfUQnHK2OYfMHYWjeYxKUP7o2woEt/QAAIYijjbpZuZEGti0uyh8KAdk0RKaAh
	 sOD7ciZ+hNrj5PMWsZq1iWXkStWkLN56slJpEhd9aa3EXImSm41/c/QbWUwt6ZqQrM
	 MWh0XUxNvRpgyEq6MxfGjTxiuZNyQF2TkZHApN2787Lp0uMyaoc5k1CQlAYfTCNaew
	 oq+YiP0C2S/2XkHbKjf/YWjVBw8u/cMeFZM/m2VUpjVnGxStO7jHdukVI9LXzhjEBH
	 RpkY9ansdvIaknIcLOjvxlYnwT+o+o5/iqPwLSrrEqaEyxCSRCrudqcpoQeIjRd6u+
	 9B8isipVd90zg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F308780D84;
	Fri, 11 Dec 2026 22:26:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BF45F3
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 22:26:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0F94C60B34
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 22:26:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZmaYKD35_hmK for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 22:26:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 00E3E60B02
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=petr.vorel@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=i9StxOcE
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 00E3E60B02
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 22:26:25 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso12675455e9.1
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 14:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797027984; x=1797632784; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=u/hz3nNYg/cykiSiZN2NFo9L+FntjzIQBvomX4rr9A0=;
 b=i9StxOcEiDj6ibKhGK92s4IRdlS4p5ysamqJThBLpRE62Pn2pFbfDne+2+mTxFvD7l
 AVeRPxIWjtfPbgSjDvSiUWtWlckK9W0E2Xsxx/QMPXt8t6gXA5BFWBFigiMcSi15LGVE
 HnweLMZSjBEwYUVCtVCxp4/9i5Pmyiq3RREGeUci9pAIpRod074ixXOYau0HaHeMJStk
 7RX0g8tO6wLCsRQtsr7/t923MfBlVruDanTNWoyIUJp4dVQ88GGpxhrGCEV3ucJaO5MS
 wX6dI133/U7cYAhiBKsRvxSiDq8P7HYXzQ8ZyXeKZIAb4kKM66OoHBe9cMhQ3KL1XC+N
 lzcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797027984; x=1797632784;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u/hz3nNYg/cykiSiZN2NFo9L+FntjzIQBvomX4rr9A0=;
 b=eDuzYbY5AIczCUP/My/fuxIwRuKMZ8o646EbFbhAowK6UUwHXQB1/plv27y6G/hn3/
 JVunTlCLsZWe98sxAnzrkXnhMbH/cBKml0wz/0L1QWnnTeNBbdcpw7m+duh+iI9HN7zh
 0PdHx5/YxJnsL2aO/n/IsUF49lRdPqg/w9oOgwHXVjx0uA3IsUA5YLLZkzkxx6pTEpHk
 DSoLhODbNluVfm9w3mgWCb/IEmd2ByTRj+x92aH7hRDTZKXlhrBgC7cZ8yshVcwZpklb
 Ih3xg2jDCVC0NRst+PT8bpmeD+VtWxlFn2LFKU2jDr1PSh8IYNcBcdtx3FP+go01sbHu
 ybgg==
X-Gm-Message-State: APuU4Z+WvDYhZBKDjtBnDkdEnX51JxfXgQUdXNuvm+kXYMgMXRGK2n+j
 HwBQLOYO9tuiIsZUOw7j4RUdOHumB3BGYkc70kONThA6kWxKYOJ9Rma1ulvGUw==
X-Gm-Gg: AZFdTZeh9inxKYWpqfwnVmCGi+RjRrFrn9XizclHTju3bsUoKmM+Sg1QOMJUplKrcMR
 nkDiVrZ4ebDu3tlqBIEecWLDoeaIfWxVGJDlkHzjqhXUZOfrJ4W9ci5SJL0jyXGzYMlkOVRCbQz
 OF1RNksMixVpIHakb0IG1wuT9cB2xNTFN107aZJf/glzhs4wv4f/uqk6jxLnKA1SDMuAPmmN5sr
 0aoOtQk6QtRHa3dqijfyRNNpiC+ZfxF17yhvNFo86i30yEZpbz+7Zn5bL8e66KFPaNvqqv3mHJ+
 09VfOH2A3UFeAFmNL3k0ZliM+ijsOPHjqFKS8sPBOT/Jqaauh8oF4sFzA7OvMnpOtT+iWlG6tGL
 pRN4YDjjggP0qyiRb59UmAl8148lMrx4X5Znq74LulwS6lHvGFgucMzjL0zwHR6hyEycEZ5qlRD
 dLB+K6yMXTGm/rQJjaJlxJ4WvzZ8BZS+Erl6Iin8OMf/H6r3qt2G1Wq2u9afql4jYokVN2QDmB5
 +V3GEK3gYt3CUDGtqC4X0ZV804ZyZaC5xqjR4Yo8ohY0pmHJ/HrK/uxyK/QErklIFuVl/CQNhQJ
 X9P2w0S3FWhJV56w2RcZNwo42dzYxmOdK4ivOPRoFmQKjvW4mcbl4kTuSeZwl4Nv
X-Received: by 2002:a05:600c:524f:b0:4bc:2d6f:cea5 with SMTP id
 5b1f17b1804b1-4bc2d6fd042mr71120065e9.2.1797027983781; 
 Fri, 11 Dec 2026 14:26:23 -0800 (PST)
Received: from x230 (gw1.ms-free.net. [185.243.124.10])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a774a88sm87842625e9.5.2026.12.11.14.26.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 14:26:23 -0800 (PST)
From: Petr Vorel <petr.vorel@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 23:26:17 +0100
Message-ID: <20261211222617.232171-1-petr.vorel@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/ltp-testsuite: bump version to
 20260930
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Petr Vorel <petr.vorel@gmail.com>, Julien Olivain <ju.o@free.fr>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Petr Vorel <petr.vorel@gmail.com>
---
 package/ltp-testsuite/ltp-testsuite.hash | 4 ++--
 package/ltp-testsuite/ltp-testsuite.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/ltp-testsuite/ltp-testsuite.hash b/package/ltp-testsuite/ltp-testsuite.hash
index 1284362138..f4d9bc73d3 100644
--- a/package/ltp-testsuite/ltp-testsuite.hash
+++ b/package/ltp-testsuite/ltp-testsuite.hash
@@ -1,4 +1,4 @@
-# From: https://github.com/linux-test-project/ltp/releases/download/20260529/ltp-full-20260529.tar.xz.sha256
-sha256  685d83c6e370ac09201fb79593412f868fe031ee2890e204b5727fedcf51fb47  ltp-full-20260529.tar.xz
+# From: https://github.com/linux-test-project/ltp/releases/download/20260930/ltp-full-20260930.tar.xz.sha256
+sha256  b9837481134fa6eabce91c2fba57d96695f81360468f83e11e6982584ad4d29d  ltp-full-20260930.tar.xz
 # Locally computed
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
diff --git a/package/ltp-testsuite/ltp-testsuite.mk b/package/ltp-testsuite/ltp-testsuite.mk
index d1fb40ed55..9311868978 100644
--- a/package/ltp-testsuite/ltp-testsuite.mk
+++ b/package/ltp-testsuite/ltp-testsuite.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LTP_TESTSUITE_VERSION = 20260529
+LTP_TESTSUITE_VERSION = 20260930
 LTP_TESTSUITE_SOURCE = ltp-full-$(LTP_TESTSUITE_VERSION).tar.xz
 LTP_TESTSUITE_SITE = https://github.com/linux-test-project/ltp/releases/download/$(LTP_TESTSUITE_VERSION)
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
