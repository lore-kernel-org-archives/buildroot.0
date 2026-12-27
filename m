Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BEF606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 23:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=A7cP8c1V
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03BC080893;
	Sun, 27 Dec 2026 23:32:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x18zyfGdb-xs; Sun, 27 Dec 2026 23:32:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 24C5C8084B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798414355;
	b=Sh8rkvvhw9UhkcWdDQz2c4vERv2f9EoI2i/5NKXMaASXZfU85Wznp9qqLKLY3XMvLgDv
	 d1NGUqqEYWps6TXFsopvziLiHQLvqdvH8sZTm/R+aLPAbpyCv1QgSR90zSIA4LJFMvnSM
	 W7MB/3s0jb6UAxm/n+/DeR9FoRyThWrMDcREmoYqppd+DMj7G4Cx9j0i5hiotbLYYVB3C
	 kYM88wmjqj7wqPsqcII+GhGacxxpRabqdORi3KzPiotKREGHxAz40rSHF2JILKuxXeuKc
	 MyXTCpWeMiktKRzOQa1GgMEdt83ktCebh2xaGO/zPfwTOxSU0wXPZzDqrZZdg5bAYLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798414355;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JiDznClo7kVSBQEml8mqNQLTt9uiknpnQ5nQwINBM+Q=;
	b=lA5mgR15aQDiMJdZhdOAT85+Jo5qgkJOtU+3XK30rbEGGMhz3/x4WMyqm3kCNq5OS74p
	 MdJ6BT8fxEj1POCidUw+JfTYOzt3e9/WWqAO5cB9xUa4qSjgtPGyVJ/FKOMpHIGSaRf5L
	 yv0KFbpybpNLjYhlhBZA2ppkrMGnluwnC/1Hw0olVP2dJ2G8TvIun+JUSyk01+YBdyujq
	 jpbf5x4vjt8jberZWq4vU9pqDMeDCOjOXjOTbHc8qcbUbTeDjWMztOaQeVQsYsE5KXsfK
	 MtRhis3dY1pEzKK61ishnm0AdiTJqEcstyHdSXjVOh7WBEtPDYvLZ5vEUOb6gf/w1PQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798414355;
	bh=JiDznClo7kVSBQEml8mqNQLTt9uiknpnQ5nQwINBM+Q=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=A7cP8c1V3OR0mxNI18qMEkLpvGWDHoqVedQ5pKSpdZXs8+OZSxyLdRo1cboZ1sSPh
	 I7Sa8TF052GaxneiJY/tSFlx2IixwlE6ipy/mXm0/EFeN3r971Bc2cx/1Xyf5MpEEC
	 3ZhR0LRkM51HwNG3Q1pGVdRSrnJZrmQ62hWpgMRXJZix/llvub1BHv17vOGVVCpJ8k
	 2wcCb2Abf+VItosxfW73E3qhYWDwWD9m18KRRF5FEUAZJ/s/cld9IbB+BINU8Of+Rv
	 91cef027fmk02mb4r7tGFmdF3M84MA+j9narv7PeZVD8z8IJ8E1zJKiXOMQW6JOo//
	 KNkteRPSopbeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 24C5C8084B;
	Sun, 27 Dec 2026 23:32:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9592F7AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:32:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7C02560608
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:32:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J7qkjZdPmO4G for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 23:32:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 93F30605B1
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 93F30605B1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 23:32:29 +0000 (UTC)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c559930c761so594458866b.2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 15:32:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798414347; x=1799019147;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=W7SxHIXQCU1BLDeWu1Ubi8VwgsfA7RqEPUM4LBYkJjk=;
 b=zoRZI9WiTmAWxWKGX6NM+dZ8DN7F7HoJaZDerJo5wpWt8/DvtLwPRfRf2LEJiiSogF
 JgPtUBmNWRODKr4M9Dc3fY67sBc0IzVYw3LuKf25dhQneU6Lt4J5mxaS2k1cQY99y/iC
 c4eBVU/OqlchfIJkuyXVnnDyeqrDwXqBD+mceR8O9IYBHu/1Cu+5B93nd6X/fP6iGVTB
 w0zaksR9Ryw69JaBXdz6sZFkIMQ+YFjWGxkXht+ulFR6lRy8fd4hpMg2cUzYjffP3qMM
 xiCRjUlLobHbT80pfEBMMi7SVXsyDbRnGG3aXCyKEN2pSYsoy902371TW2IgVdV6JvhN
 jqVA==
X-Gm-Message-State: AB4q+uHBe7ctXcrPUFDtdu0XjZ2KTRkcqaRFhVOxsqrgDAcs5AoJkaE3
 T3lC/bjamHsOez8U3N//wL07JlvbZWwFaAsO7kQeFMmQhtmWEvPwStJayBVD0A==
X-Gm-Gg: AZFdTZeWh3o9nlLNzxILvTU2fP/0f2ntqBQnA17blnlb7pFFPbghvFH/MKzG4wqElVy
 GUfaH3zcJcyYlB6Tlx6ixLkW+OaUrx+GVH5GmYs3lwz/pjZtE/NaaUXKiTf2dFlfmfQ0nJ7jIyE
 QMlVaZkA8PUPoevxmPBxsay6iT7pboQlXMgvcnXaE6dFe4CxrB/BhJfu/1oyoU9U8fFujeCJoic
 uTxHNpAWAhiGYY+aUt3P+GCc/KyVBEfC4i9rRCm/eAUX5KGY2UEHNi5yymJ+kt4qSs1iSOxexY/
 mY4hylk4QnghaKJ0DFbkdVkch/NwhOIIBAyOh9Ahi4KUSc0KFeYBKbfhwxqyK6dm9YIKpX+KjZv
 sMVxKRP35EP4IHGnmDCa323uIKyYtQV1jIXD8p6wzoR4KfDbYfKM3W368oNYaWk3qa4Q3aEeda8
 ezJ2qByTSPfit6O3vzdGB9jHvYGFAqi0tm4HkvbW5k8lF0x3137hN+WlYqZiR92IwTf9gm7bMBF
 ssp044JI3BVJwCC5TCpuuLGxe0P2c04Sk/vPrhdwE/7ckm7t0bBSXJBVeSvXrDcgKs/HP5uDf+r
 rlSc8nWHBCtJt0MIFgxizHPPqITmML2H7VNAKcjIMPUPNt68VB4a99qfTYWcYDEMcRiHzX0qZc9
 PSG6PTbvpTOyF8PcVbseUOmqRx7A+BQ==
X-Received: by 2002:a17:906:7307:b0:c56:cc8e:ea5a with SMTP id
 a640c23a62f3a-c59ea5fc8c6mr1051014066b.3.1798414347177; 
 Sun, 27 Dec 2026 15:32:27 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5a59f87ed8sm57627866b.32.2026.12.27.15.32.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 15:32:26 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 00:32:24 +0100
Message-Id: <20261227233224.2520263-3-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261227233224.2520263-1-yegorslists@googlemail.com>
References: <20261227233224.2520263-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 3/3] package/uftrace: enable on riscv64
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
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uftrace supports riscv64 since version 0.15. Its arch/riscv64 code
saves and restores the fa0-fa7 registers with fsd/fld and reads
floating-point arguments from them, so it requires the lp64d ABI.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - none. Answering Giulio: I traced a function with double, float
    and double arguments on qemu riscv64 virt (lp64d), and uftrace
    shows the right fparg values and the f64 return value. Note that
    -pg code also needs -fno-omit-frame-pointer on riscv64, as
    _mcount finds the parent return address through the caller's
    frame pointer.

 package/uftrace/Config.in | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/uftrace/Config.in b/package/uftrace/Config.in
index 6ec2761fa8..2513a3f7d1 100644
--- a/package/uftrace/Config.in
+++ b/package/uftrace/Config.in
@@ -3,6 +3,9 @@ config BR2_PACKAGE_UFTRACE_ARCH_SUPPORTS
 	default y if BR2_ARM_CPU_ARMV6 || BR2_ARM_CPU_ARMV7A
 	default y if BR2_aarch64
 	default y if BR2_i386
+	# arch/riscv64 saves and restores fa0-fa7 and reads floating-point
+	# arguments from them, so it needs the lp64d ABI
+	default y if BR2_RISCV_64 && BR2_RISCV_ABI_LP64D
 	default y if BR2_x86_64
 
 config BR2_PACKAGE_UFTRACE
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
