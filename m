Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32645606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 10:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c5KDEYtu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=f53Zs/ER
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8B8A40642;
	Mon, 14 Dec 2026 10:55:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hrJQ9dyn1Vpe; Mon, 14 Dec 2026 10:55:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 16B93406CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245744;
	b=iVT2GXdXmdLQpt8W7QZ06G6O4jNp4QZtL1EJ61TtKmzngworz1Afv8LIi5UxWZK+4APY
	 /NUD43BbO9GctJZTT3Zoh3PgbLcLIIVo+Ev5Ww6ueOkpgMopDTRJxAlC4DRAiMn8X5TW0
	 5feYXF9rrXvkc4AI8nUmWCI1A10VDaMo1cHOkhCZ9bHzZlr0VKbaERLSUqmBWrX/fR+ar
	 0yqitd25d7uAubNj8Kf03PlYaVPdzH9VG/xTnhwU4y6OQLo/qgzkz056t/nAZyPpzTtEh
	 6Ygy6by1J2Ty4v7yh1tdkKoB+S/FWPN+QzSEusGr5a0Dk83xKLVRpC+tf9l7RhaGpeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245744;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+t4GrteaFLYc1p58wzGjbjcMXYfEl0X1qND49SxXESw=;
	b=nwEVFDM9erINAz6xxDEFJt8wdiqbVC9kIcBmCbdTh/ksJYum3pQxe5+g7mxWxcJjIH0m
	 zbtb/bLjYUYtdPi1TTDbtCi6mlejHpn4+oJlhaGXT8t3gmyXOoIME2HVph9llk1XBjmLo
	 ovQKim5wxobei9l3fiRngBzLOkDnrTyAzkfTzr33ydOEo8VbP3alRk1BPoZQjU6BEa1xz
	 /rQhx1ZRuPWTUrv/5/atqVoPQTtwhT3kIPC02nx8xdOMctR4p99aiACuiRoJzQ9y+U86Q
	 AzCIlnlq6tRuhvjqeSEZr9ZaWCpXKPskmPUHc+3NEO3wSJiw/q42dk7xHE9p1b1wHfw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797245744;
	bh=+t4GrteaFLYc1p58wzGjbjcMXYfEl0X1qND49SxXESw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=c5KDEYtuA2cNXgJDvHJFV3QsmPCzwEwxtiJK3TmFNcpE/1byjZpo2JouaXqCKlCZA
	 7/Bx1FZaR1lQ9LWKBEAgJy3CDKirQBu/9yg4SqGTjlGRnLRdcfVG+IB4WZNAqjMCoh
	 xbjt7FxOtUKlhmenpiPjp/1CDp1tDBuHGc4EMD3CF8n/I11u9JSKcAdcDs4/1gLROg
	 GYPL5jqw81rrj2s+LRrlCc64WEgEoSYboJVDPNqadQIibeciKAAENtt3kvS5ePexGh
	 4uDK60USh3Cmdftt3fToM7t+xOdw3oQwxQs6+Av33xyjRFs/49Lp/sFUsHWIf14aGx
	 MMCZ+ryurwTQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16B93406CF;
	Mon, 14 Dec 2026 10:55:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D162D3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:55:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 619BC40207
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:55:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IW5_NazFyjmF for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 10:55:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 36E1A401F4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=f53Zs/ER
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 36E1A401F4
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:55:40 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so428031466b.2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 02:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797245739; x=1797850539; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zh5TigfrWAlDcwh/8+5p307SLBUkENbVTn7XyX0X6D0=;
 b=f53Zs/ERIBJFbtjgf1oNpfM8zsZPbzHiWUTAAbMbCLDnkppjTsqVfByPqy4om5S4Ad
 t9AqN5zVZu6bIVqd84lWbzWP4WXTHM2AoCD5NviwPk9NXasRrOxjc4TvXwfZ+S1OlQpc
 Wn4yrIxaMmO+fazZuL8q0kPjf/pev4xq4xr/qRkDRbb3+aM7Sde/9wiJ3WoUttzHpG8R
 pHpRgBBy/l7ACVDPmBNG21Vok6uADrxdGCysp0evjKGyQ+WVqh6wp4Bp922LP0FtUpJf
 vxVbuFRsRGERR6u83ekudNr6WpETuaFztbshZ0Zfa9k6obWzPMzYwDpN7g8qUulZrBBt
 JR6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245739; x=1797850539;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zh5TigfrWAlDcwh/8+5p307SLBUkENbVTn7XyX0X6D0=;
 b=05cIPqA1iVBxZRaMJ/Xi02ESnRdEChBuIEb0EOInqPLe3LFF5hJQ1jPo6pK8YYYyFN
 4URek08MC5Tcp6Bag05+o58qcp84JSYA8yK/6lq7gmEEVnpUQbW13jkzaO3AOujsOGh7
 TflyiFgD36AEAVsASYhHxaCnB5E8kRBHnyuh4bq9Z+FKjR49Aw+wpVMii2FXlv9WMsVV
 QxEC1Ad/zpJgRelg3W7bdix0jAGqrWemTo+Omb7a8vA/i1j7S4oyJGhg6vGRSUe7Ie9B
 L/JFQLLO8COIgR7wDdePpF0VOyaC5/rOWDhDdmFWCEPgusiHMVwZ1duywHbGztI342sY
 24VQ==
X-Gm-Message-State: AB4q+uHTeGuZZNOyTExbqaxZq68brt9w4+V1ehgBqE0Stzj7XdhfbPa+
 sdQBYys75zTFXUqLg42Z8TLQhrO8b7ObS9mlrKuDTkoc7pLcT43hysVPnroa+w==
X-Gm-Gg: AZFdTZcykBYKyawpp1si0kqXi7IY5RNhsufn2a3EOVdUjKolrfVdzau5eYzJyDzSTmk
 NLSp21nemJMRGJcAxCBUq34WJny53RK6z0SPBv1DH1SwEnyo7OMsyQY9xbgiy2O7LoWCpS/HKSq
 zt3QVnv4Dn2gSLVo6gmYCHN5WfNQdi2T1dU+GUo5lron6mt6k3MUog/lemJxjp3+KoHAKkA/MIM
 5FRQNT0IxIT2WVkn5SrjvtVGRVZM7wx9mWwcCNyh3+QJS2QO4cOLHDkg9e/OmXjp4PCBoTHJypK
 H229Oi41j8MSoiBf3HUagSh0IpWYT8+5RhCbFr5Eqatgax59aPVqlgQDtRRrSD+k2/WnsG6Odvw
 GlQqT3eYWvl+S3b2w7CbeVLCWdillUozkVW5LS6qPdbQK6vRUazt25gFDodXz3Xf25GvoCAgeVr
 1JPTuk6brZABbH3YD8qwJhJOkC5y97r8YqcYfdQwlX3CVfd1kstlOHFVdl3VQnjVNdvv2/4Gi9j
 Lb/vufpSxOUcQiER30MUvIHzsliepD6+jciuooYMkfqaaMEotf8amoABZ5b3EsHbRiAgN6GZq9b
 ZhFC1Oo80mL0qoThRzwL440G5drYNvKYDi0CXtSjiBX2poxv/aQv80p7JIcBQ3jqAW049cSgYKi
 Y4pLAujnQ
X-Received: by 2002:a17:907:2d11:b0:c50:564b:c63 with SMTP id
 a640c23a62f3a-c55ed8796a5mr408296066b.6.1797245738663; 
 Mon, 14 Dec 2026 02:55:38 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017fe359sm163447966b.75.2026.12.14.02.55.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:38 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 11:55:37 +0100
Message-Id: <20261214105537.2797136-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/netsurf: pass CFLAGS/LDFLAGS to the
 install step
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netsurf builds its internal libraries into $(@D)/tmpusr and finds
their headers and libraries through the -I/-L options in
NETSURF_MAKE_ENV, which is only used for the build step.

The install step runs make again, and git-testament.pl regenerates
testament.h if its content changed. It contains the compile date
(WT_COMPILEDATE, dd.mm.yyyy), so when the build step and the install
step run on different days, e.g. when the build crosses local
midnight, testament.h changes, content/fetchers/about.c is recompiled
during the install step without the tmpusr include path, and the
build fails:

 TESTMENT: build/Linux-framebuffer/testament.h
 COMPILE: content/fetchers/about.c
In file included from content/fetchers/about.c:35:
include/netsurf/plot_style.h:29:10: fatal error: libwapcaplet/libwapcaplet.h: No such file or directory

In the autobuilder failure, the netsurf build step ran from 06:55 to
07:01 UTC, i.e. across midnight for a builder at UTC-7. Earlier
failures of the same kind also finished shortly after 07:00 (winter)
or 06:00 UTC (summer).

Use NETSURF_MAKE_ENV for the install step as well, so that anything
rebuilt there is built with the same flags as during the build step.

This issue has been present since commit 1da0a84f788c
("package/netsurf: change how CFLAGS/LDFLAGS are passed"), which moved
the -I/-L options from CC, passed to both steps through
NETSURF_MAKE_OPTS, to NETSURF_MAKE_ENV, which is only used for the
build step. It therefore affects 2019.05 and later, including all
maintained branches.

Fixes:
https://autobuild.buildroot.org/results/cfc5fbe441c66ea7c4c629f1eef5ee29805d02e0

Fixes: 1da0a84f788c637b6a2ce4eda5bb77b7ce7abe06 ("package/netsurf: change how CFLAGS/LDFLAGS are passed")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/netsurf/netsurf.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/netsurf/netsurf.mk b/package/netsurf/netsurf.mk
index 383cd8ab9d..dc4182206e 100644
--- a/package/netsurf/netsurf.mk
+++ b/package/netsurf/netsurf.mk
@@ -113,7 +113,7 @@ define NETSURF_BUILD_CMDS
 endef
 
 define NETSURF_INSTALL_TARGET_CMDS
-	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) $(NETSURF_MAKE_OPTS) \
+	$(NETSURF_MAKE_ENV) $(MAKE) -C $(@D) $(NETSURF_MAKE_OPTS) \
 		DESTDIR=$(TARGET_DIR) install
 endef
 
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
