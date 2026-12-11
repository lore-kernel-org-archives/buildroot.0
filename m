Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B3D606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 21:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hcqVb1fA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 511FA81E6C;
	Fri, 11 Dec 2026 21:59:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XNePh0fUVEba; Fri, 11 Dec 2026 21:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D15A812BC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797026373;
	b=itfhEw+Ax3lojXzAZN57N4oqyP1srSe0GdUzKeEso0qMR/+S5YRV7VzSoPHJebdpcJ0V
	 7jzFUvjKGIP8yRjVL3uA8GDXD81QMOE8ucFlNTJjexIcSSa3S79Jyc7jwCwDQr7PjxnpC
	 A5vzjbZLItw/u0IBhbdGHycQ1e2HFi2h2TBse2xYWk5KIXrGFJGYIC/P+j4bmI3sufFcv
	 Z1uA9GTlJpw/F4Bk3beNb3BQ14HC5ugumyME0V6v1eeRL3q2As3gF0vwhkdPn/4KMiJGv
	 WW0s9ilJa7ZLTa15sZmYnp8xDYk17NhuN6EaxojhTfB9hWhy7QJcmRNPkUuYXLa8kYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:Received:To:Cc:Date:Message-ID:X-Mailer:
	 MIME-Version:X-DetectorID-Processed:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=47D8lfzjU2i9oreoReaKWwjckpvWEednxRRFW1T6E7Q=;
	b=QB/yUl5Vi3O81ObKhbkRtjOXthoGj1TtL6iv/IUObAjKtiqE/4UDI+tJFGrY5gbllXkX
	 cng0eylutN08rjPSu896vxjRr4PTreujwYnJFG4bQUrF9bxwjpHi9Apldj9WNpTHSLVe0
	 rvVSwOKFen9GdTwiEc6S5eKYsxudQoLT60fmw+7VJv7yCBziADC5szT98k33lCkOqmQo1
	 vKRWvCZGALVwsilrSG2RHoMWipPpeUXFqRXEkbCzkKpK0DeV2Dw68/eHA2Qj3vdPf+ahf
	 miLXDMOWS7v60wMALvGMuiOrIZTjlzdu6Xg285OP5cf9kX0U6ewyl9WH7jn2w1Ul3Jg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797026373;
	bh=47D8lfzjU2i9oreoReaKWwjckpvWEednxRRFW1T6E7Q=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=hcqVb1fA7DQBJPTv6AdAwvLRJe2mg3W+qVGJj/xv85HTI52l/Y8DuZ6l5tn5ARkK1
	 DslONEdeRGPFk2aZvbaysDf3m6mVe0GjiJ9vaBJAB4rKCEd88t5tkc4bpDAZuTwMRO
	 /3MlXE4lWKoM3di2HAIH0GEP1u3q+Moad7aXsJxoCdfKlWnW1pkQ7vvzYiwMJ8bPUB
	 5bpL392W9jgtFmuPqvDsWxL+rO7SJTMD5KCeQ0d1jn+a/3CmGiiYC19qcJlzDXxFnC
	 EM/gOItPTQ6OoXiHcjsgqL3J2UnEj7x8UyFQBBuURAQTIpHLYvwCY2BwWZzwW+cK/N
	 6QtaCuT6Ciq3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D15A812BC;
	Fri, 11 Dec 2026 21:59:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D6C3D364
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 21:59:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BB77D812BC
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 21:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z3UXl43Eav2b for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 21:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 80554811DD
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1063; helo=mail-pj1-x1063.google.com;
 envelope-from=markus.mayer@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pj1-x1063.google.com (mail-pj1-x1063.google.com
 [IPv6:2607:f8b0:4864:20::1063])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 80554811DD
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 21:59:29 +0000 (UTC)
Received: by mail-pj1-x1063.google.com with SMTP id
 98e67ed59e1d1-3b520f1604fso729617a91.2
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:59:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797026369; x=1797631169;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=O69TcceatzPEky+Vt7BwP1XRhn1a11GUQtwXzaLQM8M=;
 b=mM5SVvGJrsmvM0bxAJlpOpFKTFfcPzXpdUWAjd2bNwHalX+AHviQfeLvGLvtNPM+1g
 GHWQVg8bVztBcFWKJyX2W4StGsKYZF9PuTBZeklvOMvzhHigg/tO17qM0FbEvvRkfojg
 v3v1OIbnUk2chYykR3/mj4+YfF3GIIsrkY9Ndhi5ktMNDzhvIs9CycLBlWurNVwNItSG
 FM7wdaq6HfeGYmRv+FvPnAyjsanyQ5w7Y+T+jNE38FeFkaFlxSpsGnrQNUop1p/JLkj+
 bYFV7HIck4JNIXOxXzwws9ve5dqcyruAonD2IqDJYowZn9abZV9+e5mbxxEyrYngRHRa
 viiQ==
X-Gm-Message-State: AB4q+uHRTzyd1mdq1ixVGE96F7Q4AokdHoPpIhM/DrkUPIYX9aoOoe5A
 pJXSwDjy36823DOwxdsPFLUtwXME9Z3uHxq7YEPUtniLna0lYo454/JAE1zHV42ADHUS2rFST6T
 rRBvUY5BHa/8uccfrwV+YtzNLzJYAbKlqfP5px5oaFK5EU8Orx2q3Ja8EtXmSttG3ZrFQQpSPe9
 ey6G6rZ0MeP455HWNOKFLSsIWzpmus4Sze4b8gCMCUakJdIjt64djxARZBiNYkm/5LHn+d0spfC
 2fwGBRsfxVLTsE=
X-Gm-Gg: AZFdTZd40KAYiYwYEB8G9V92J+/9Jr3KMbTwN2JLCFBjvwG2CQiQ1a17CoQ/ljG52pP
 3llyoOKMGwe3yEMjoa1xsjlwmavn5GKhCPDp5ktdZUS+f1xogT5Jg90tpdzFKPKS34xLPWKFg23
 1Tjas2JGL5jBaPwhouAkgT2gbUiFI6LxKuZ7d+HlzJHl3URvRuZhapNc2YuDal4LkxNd02JFjl4
 vPPyZddSyAvKfevZfyEnYvl7H+YtnKUsWzrJWFD1priuvt0iimbHYLTod3qG2ht22XMLgdjSWLo
 tIZs4BWC6inRfd+vPhHVZsJLYd4kPyoF9l7MyeAzxRS05gm0aSpMAsXNJBllYMNDrXMh5oM03Ou
 9o7PrIrzef1b1x6UsIn00KwfCxRtOeABzi/mxkqJJvHYYxySOlz49+PhtMv/hZMB5ZehH1wdQlt
 gVUGGYXlhDms4mlOVKYa5MhAcRv9RVX9T7
X-Received: by 2002:a17:90b:2e51:b0:3aa:f4af:1e16 with SMTP id
 98e67ed59e1d1-3b8ba1c5e8fmr3098188a91.7.1797026368815; 
 Fri, 11 Dec 2026 13:59:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b8bedf099esm1524920a91.1.2026.12.11.13.59.27
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Fri, 11 Dec 2026 13:59:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-920fb8b9859so35673776d6.2
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:59:26 -0800 (PST)
X-Received: by 2002:a05:620a:d8e:b0:94a:d3ae:4a38 with SMTP id
 af79cd13be357-94ae6d150edmr639841985a.34.1797026366524; 
 Fri, 11 Dec 2026 13:59:26 -0800 (PST)
X-Received: by 2002:a05:620a:d8e:b0:94a:d3ae:4a38 with SMTP id
 af79cd13be357-94ae6d150edmr639840085a.34.1797026366080; 
 Fri, 11 Dec 2026 13:59:26 -0800 (PST)
Received: from lbrmn-mmayer.ric.broadcom.net ([192.19.161.248])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae4bfe72csm325859385a.16.2026.12.11.13.59.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 13:59:25 -0800 (PST)
Received: by lbrmn-mmayer.ric.broadcom.net (Postfix, from userid 1000)
 id 2F2CCA3A; Fri, 11 Dec 2026 14:59:24 -0700 (MST)
To: Buildroot Mailing List <buildroot@buildroot.org>
Cc: Markus Mayer <markus.mayer@broadcom.com>
Date: Fri, 11 Dec 2026 14:59:23 -0700
Message-ID: <20261211215923.4098428-1-markus.mayer@broadcom.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH] package/linux-tools: perf: only pass
 BUILD_BPF_SKEL=0 to kernels that honor it
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Markus Mayer via buildroot <buildroot@buildroot.org>
Reply-To: Markus Mayer <markus.mayer@broadcom.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit d2f3cd8cbe33 ("package/linux-tools: perf: explicitly disable BPF
skeletons") unconditionally passes BUILD_BPF_SKEL=0 to perf. This only
works for kernels where tools/perf/Makefile.config has "ifndef
BUILD_BPF_SKEL" and BUILD_BPF_SKEL defaults to 1 (6.7 and newer). Older
kernels use "ifdef BUILD_BPF_SKEL", so any value, including 0, enables
the skeletons instead of disabling them. This means the patch meant to
disable BPF skeletons has the opposite effect.

With the skeletons enabled and a host clang >= 12.0.1 in the PATH, perf
builds the bpftool bootstrap, which passes CC=$(HOSTCC) unquoted to
libbpf's make. Since HOSTCC contains extra flags (-isystem, -L,
-Wl,-rpath,...), these get parsed as make options and the build fails:

  make: invalid option -- 'y'
  Usage: make [options] [target] ...
  make[4]: *** [.../bpf_skel/.tmp/bootstrap/libbpf/libbpf.a] Error 2

Without a suitable clang, perf instead stops with "clang too old/not
installed. Please install recent clang to build with BUILD_BPF_SKEL".

To fix this, only pass BUILD_BPF_SKEL=0 when the kernel's
Makefile.config contains the "ifndef" form. Kernels using the "ifdef"
form do not build the skeletons by default, so they need no flag.

Fixes: d2f3cd8cbe33 package/linux-tools: perf: explicitly disable BPF skeletons

Signed-off-by: Markus Mayer <markus.mayer@broadcom.com>
---
 package/linux-tools/linux-tool-perf.mk.in | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/package/linux-tools/linux-tool-perf.mk.in b/package/linux-tools/linux-tool-perf.mk.in
index 45bb2bd7a379..03dc322474c6 100644
--- a/package/linux-tools/linux-tool-perf.mk.in
+++ b/package/linux-tools/linux-tool-perf.mk.in
@@ -30,8 +30,16 @@ PERF_MAKE_FLAGS = \
 	NO_LIBPYTHON=1 \
 	NO_LIBBIONIC=1 \
 	NO_RUST=1 \
-	NO_SHELLCHECK=1 \
-	BUILD_BPF_SKEL=0
+	NO_SHELLCHECK=1
+
+# Always disable perf's BPF skeletons. Newer kernels enable the skeletons by
+# default unless BUILD_BPF_SKEL=0 is given ("ifndef BUILD_BPF_SKEL"). Older
+# kernels disable them by default and treat any definition of BUILD_BPF_SKEL,
+# even 0, as a request to enable them ("ifdef BUILD_BPF_SKEL"). Let's account
+# for this and only pass BUILD_BPF_SKEL=0 when the kernel treats this as
+# "disable BPF skeletons" (i.e. when "ifndef BUILD_BPF_SKEL" is present).
+PERF_MAKE_FLAGS += $(shell grep -qs '^ifndef BUILD_BPF_SKEL' \
+	$(LINUX_DIR)/tools/perf/Makefile.config && echo BUILD_BPF_SKEL=0)
 
 # We need to pass an argument to ld for setting the emulation when
 # building for MIPS architecture, otherwise the default one will always
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
