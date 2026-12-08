Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6187606A33B
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sRFPUy8s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m13ihFW+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DFEC60B0E;
	Tue,  8 Dec 2026 15:53:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sntuv9L6wkWM; Tue,  8 Dec 2026 15:53:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8040E60AA0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796745236;
	b=hoKjzqOka+mAEqjTnqF/IQYpwL6Md2JhMHNUAUjE8Ai9E27frgxFPg94lHLsYVEoRsGX
	 AQ2HSBFDg2ybjfeTGxxcLdhmuwb78anAlj7xnIfUwFQGk15euGXAdcVedTHyYjs54DTGO
	 ml/nQ8T0OQFqOHjv7C4YggMoscau/BlppvcLKrfV2uUIvA5bSe8lkU32EliUQoio8txwI
	 sOLO/HDfwRxCMUOCIvAy21LvEkupTu/ecMlY2ARi0aQXlQDjGZ/5dH1NTTj46dIjCmC4c
	 CW/mKqTO1SdgolQGRIM2EwIa+SpeZ/z8CkFe5d4Xhlc7lTg+i179LO0wj5BY6iuxAGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796745236;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2OO8WlTpjNlWIK8nBQwcTWWeCJ2P8pcPogIGHIXlyCI=;
	b=R1SNhTpXS6NUbW68+JtcOXRl5NOzY5uqoLCWWF4jRyRnOcMjDeaGXwV5fQPCSIFyarxB
	 MaDt28LEIXcJClQ0FADJAcKBARve6HIJeq5L7vwR7rtVMLmGmhUwuvfwaY2bl1J1xq55l
	 Xcjl44uk/vRt1P/rpAB/pCFu718ROW2E0QUaCybgvuS7uPIAGOaQVxbsI+fHiXa3iN7Fj
	 V2ABHahUx2hppZhi1qOtcOkTA359Pd441fgsZN0JtW9Txe853EXXQxWoxF5T8RL6DkBBu
	 uSFaCMG24+28xRwlxlVPKabH8Qx0Cb6oOymRr7AilfPEC9LlGqfrbSibOKgJHg5p1Lw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796745236;
	bh=2OO8WlTpjNlWIK8nBQwcTWWeCJ2P8pcPogIGHIXlyCI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=sRFPUy8skHh/L1thVFV+7iCRhvCgcw8JRdF340ZGnQ1aWKoeIgHJFo4wDl1A8o9H8
	 VKZ3bclccypgX4hkQi3vh4hwYlI68eSuoF6l7CKoHxwVoUimOgO7s2Zhpm+LvkbAbb
	 zPlhg611Vi+x9miOhid0zpa6NYvVqA0153CPbCCQ9Mgwet+4nPkEAPp+6gy4+uEJl0
	 4upAhuZn9K5T7ew6tCemUvKnBoHQ2dvKJuLxskRwm2rrrcQtcxsyacSC5rzfZoBfbn
	 V/GmFCZzKXz97rtU8CGvkocIU3LwRMi5PdQqncm6xjQZn8uIQ+vK3rcOwdZ/ld/2um
	 jZA26tW7TJdcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8040E60AA0;
	Tue,  8 Dec 2026 15:53:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D64225C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 15:53:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8ACE1405CF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 15:53:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MB2IeC_mjz72 for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 15:53:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8581C405C2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f36; helo=mail-qv1-xf36.google.com;
 envelope-from=an.atkinson00@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=m13ihFW+
Received: from mail-qv1-xf36.google.com (mail-qv1-xf36.google.com
 [IPv6:2607:f8b0:4864:20::f36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8581C405C2
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 15:53:54 +0000 (UTC)
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-91e7fc8265aso10547286d6.0
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 07:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796745233; x=1797350033; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BKhwh4lmM2SFGhdmsAxH+1BcR9pi9v/L4EjMmbao3EA=;
 b=m13ihFW+cpyrvQZXZZV8oPeGreozfSmnnFwWvqisYpFaUyFkKTzXMaxdL1HIs8ULPV
 6VPcn7lzF+3vndj2iDzznKfmJpfHwInWx4s6fPC9Kx8J7fQ26SOXbfkDYqTAtq++LsI6
 Tnr4UNkBB46vLv5LIt2s5ZSBpWxs05CJzYjAHuNcj6DuanID1XWJhX/NFpZfI5T8n6wc
 OXQ5jNz7+hlsnOFBwYRf9TMp3P+zsW9X+eALlFijRBuw2ZJ4OISmnjL8AockWg10br24
 y5mS1uelZBFMz8T/ZHtfBW3Gnm+zUuuRq2uOjrFRz2lVAiI9hGPWuOQ8hW2koLQFALwx
 aVTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745233; x=1797350033;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BKhwh4lmM2SFGhdmsAxH+1BcR9pi9v/L4EjMmbao3EA=;
 b=tN9Y8Nx/f9O7LC1SnZfCSxwJkPHbPl8X/2OkIXETj+25/WQyA3s8x0I4xKFH4d4ruz
 SyFwA7+1hvxWs0Mwn9zOg8qGhq/3JpHe3Fj7q/zybliwia11RPEhWIDjwU5B1MqUMTyR
 Q0dJjZNvof+R8QFdc2rwjKPM1Az/k13v0MiOuxK6OO9t4uyM1tf7+KAuPfx+5fRhmCEX
 clvO//xhsfNWI94nIiwAI2/o70cHiVbQkjcw4ttNJRiInk9gAXdeRzzJ+AV5IAynbhdc
 LI6WBuKK4O672XTb39+Y3JkMtnTvfuYVJYNzHPADEbBmDjb0GObBuEuGZ6NNTP4K/4Jw
 LwwA==
X-Gm-Message-State: AB4q+uHg1hsHxu1TaU+76zR4y+vQdorr1KxBlbObYCoC92BNfZmqd1iD
 nB6iamlJ8QBxvjkTOUBMGUvfQCIkpm/7tayFeylgT6v3iS61dpm3ustk1G60RVEeV3o=
X-Gm-Gg: AZFdTZdnfLb9jYm5XW5jiJsb47DiYnOSKTtDAU1JfBYDksql4+O8xnPU2mhYGEUjBfm
 Y6SV965ceL54xeeZ2mTGozmpeheSDd/suDpg8yXtTdCf9SeLwxodEacl4EGCKPL8ES3gfMOwN2k
 N5/Ez5tTjjFXvzseups2krG1aTHozTfdfm9JrOc44N3BcHv4CWoDPTEgFGfUyvth37s8lkSzaEo
 txgO+n7MSXsV/zK2W79dXCY6NG1G4jTtasjztAeV0N+ieHBg/+GRuuOeY3Rp7dBhJCj9SWS/b5Y
 hHIf3x7h+1ckK1zvmKCpKl7nUMQncxhtf8RmMBU7122CZodNv0+bG72uvuUx0xjCB93eojgNLtN
 OAWLCZ4n88p/pEE+eG0tpNLqDmzzZoB3ePLcd7SFlXmAAgroJ4SfavssQI/uGzPi6rtIhljENzN
 2KsLxZhlyJ6j3qbJ2CyI3DwK8WqWjv++JavsGwLxxlm3AdDjryUYgjHZ7Din/fNoI6PAP0jtqix
 CLeS0TWjDpEnTkVJG7jjVll3SKpqGk7dEpST/AiqL0VzDDqjb+MXz9OK2DcH5ep2+rKSv2obUyM
 8c8Huc1jCAyjsvKWklzHKygVuwUpo/EyELq23nhSDfVGKEcHklugZAOqYoxvkPwaYaKZKRIdkVP
 pJqNRGluBMNJF3lJxRalK6QYDIf2iyj07r1nOswKy7EoA6u00CBNnqcEbgPtkJSE9ssJAiqgGNq
 COiBF9998dIdNRhGEUJ3N2BgSXTv/WxCZEmcM1Br8vYi7UgZGKQb5CAGXCRT1EX/rKs0Vz9zzFt
 y06lzcrow==
X-Received: by 2002:a05:6214:53c2:b0:921:d3ae:41e with SMTP id
 6a1803df08f44-921e23ae2f7mr200442046d6.3.1796745232822; 
 Tue, 08 Dec 2026 07:53:52 -0800 (PST)
Received: from Rocky10.ad.reyrey.com ([206.180.38.20])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c13fdf06sm2988436d6.33.2026.12.08.07.53.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:53:52 -0800 (PST)
From: Anthony Atkinson <an.atkinson00@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 10:53:32 -0500
Message-ID: <20261208155332.382155-1-an.atkinson00@gmail.com>
X-Mailer: git-send-email 2.52.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x] package/nftables: fix crash when
 listing sets written by nft >= 1.1.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Anthony Atkinson <an.atkinson00@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since nftables 1.1.2 (upstream commit 05824601, "src: allow to map
key to nfqueue number"), nft attaches typeof userdata to set keys
that use constant expressions, such as a plain
"set s { type ipv4_addr; }". nftables 1.1.0 parses that userdata
with the matching expression ops, which have no parse_udata
callback, and calls a NULL function pointer. Any "nft list" of a
ruleset containing such a set then segfaults.

This affects Buildroot-built nft whenever a newer nft writes sets in
the same network namespace, for example a host running RHEL / Rocky
Linux 10.2 (nftables 1.1.5) with a container built from Buildroot
2025.02.x that runs nft in the host network namespace. One such case
is Calico's calico-node: on three Rocky Linux 10.2 hosts its nft
produced about 300,000 core dumps per day per host.

Backport the upstream fix, first released in nftables 1.1.4. Master
already has nftables 1.1.7, so this applies to 2025.02.x only.
Fedora shipped the same backport for its 1.1.1 package (Red Hat
Bugzilla 2443276), as does upstream Calico for its nftables 1.1.1
build (projectcalico/calico#12660).

Signed-off-by: Anthony Atkinson <an.atkinson00@gmail.com>
---
 ...crash-when-ops-doesn-t-support-udata.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/nftables/0001-src-netlink-fix-crash-when-ops-doesn-t-support-udata.patch

diff --git a/package/nftables/0001-src-netlink-fix-crash-when-ops-doesn-t-support-udata.patch b/package/nftables/0001-src-netlink-fix-crash-when-ops-doesn-t-support-udata.patch
new file mode 100644
index 0000000000..ed171e7f21
--- /dev/null
+++ b/package/nftables/0001-src-netlink-fix-crash-when-ops-doesn-t-support-udata.patch
@@ -0,0 +1,37 @@
+From be737a1986bfee0ddea4bee7863dca0123a2bcbc Mon Sep 17 00:00:00 2001
+From: Florian Westphal <fw@strlen.de>
+Date: Thu, 8 May 2025 16:29:04 +0200
+Subject: [PATCH] src: netlink: fix crash when ops doesn't support udata
+
+Whenever a new version adds udata support to an expression, then old
+versions of nft will crash when trying to list such a ruleset generated
+by a more recent version of nftables.
+
+Fix this by falling back to 'type' format.
+
+Fixes: 6e48df5329ea ('src: add "typeof" build/parse/print support')
+Signed-off-by: Florian Westphal <fw@strlen.de>
+Reviewed-by: Pablo Neira Ayuso <pablo@netfilter.org>
+
+Upstream: https://git.netfilter.org/nftables/commit/?id=be737a1986bfee0ddea4bee7863dca0123a2bcbc
+Signed-off-by: Anthony Atkinson <an.atkinson00@gmail.com>
+---
+ src/netlink.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/netlink.c b/src/netlink.c
+index 86ca3214..d8891245 100644
+--- a/src/netlink.c
++++ b/src/netlink.c
+@@ -937,7 +937,7 @@ static struct expr *set_make_key(const struct nftnl_udata *attr)
+ 
+ 	etype = nftnl_udata_get_u32(ud[NFTNL_UDATA_SET_TYPEOF_EXPR]);
+ 	ops = expr_ops_by_type_u32(etype);
+-	if (!ops)
++	if (!ops || !ops->parse_udata)
+ 		return NULL;
+ 
+ 	expr = ops->parse_udata(ud[NFTNL_UDATA_SET_TYPEOF_DATA]);
+-- 
+2.52.0
+
-- 
2.52.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
