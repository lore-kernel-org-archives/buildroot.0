Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02419606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lOTaCBpQ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OEn0XzgH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CDA6680C5C;
	Sun, 13 Dec 2026 22:03:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dLeQrlHPJe6f; Sun, 13 Dec 2026 22:03:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E914080C93
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199395;
	b=jHCbRzgV+8CvW6SqB9B19tedH1IqfdV+YtOyemheAcyb3wkoxOAFcd1BZctuv7owDu/l
	 2iuw0TcNOFnFX2LHwfuGqR6l/P3jP7lrB/ZUh6gzyJ8HcIj4mIK04qYMW14U6Rj86OAdj
	 0Y/srEZPjFpGr04pnFdCe6/FOIGvoQyFNgT16NLJfNvz0BHuzFsXJzSSULpgxMQTcN3++
	 G0kk2Y7am8euvYYCOdvZJCogKrG1HhMWCtI8KVMJRZYqjWZRzUZeMB3UFQJ6KO7Kd7w7G
	 PRe5EnMfK90+P4z2m31KGShjuPa1UeESIrzLcyL6iHPXSirIuSrpaAm19y+CtrjWggg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vlr42DGQ+IH0a5ggZsQH3NRLlyA8F8Q1Ns2A5wW55sw=;
	b=baexub3FlbxVXQyOT3f9YNTkgXH5gdT71Sd+MtZiyFe2TWoMpbcucx19PU76OfOLtlie
	 rG/GqS2iMumUlxLSRkL9Rts5OdfKWKEyQF2Nfp/KiaISpOjtDIP2MZL0etraxohTfP/NQ
	 jivlHgwey9nQrmVoq9MB/Iji03PtYiaKChGoDBVEU/JgjayPJTgtZhkbmz6cbCC2a6JUp
	 VJbv+eC7Vq7aXCowfhr7wbz0KaWeQ+H4nnNWMUklzixAhgOZmapDeombtDeR4e4zjbMWx
	 GRhvD73Kcvs+B6/wkM4y20BuCiRVUebhZt3cOAa1kInFZ5IbqJ7hbxHdUZrjinq1x/A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OEn0XzgH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199395;
	bh=Vlr42DGQ+IH0a5ggZsQH3NRLlyA8F8Q1Ns2A5wW55sw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lOTaCBpQs18aKrl48FesHfBHp4gJ+Resui4WDYjUUWfd3IVCwuGpLkqZ6KPy7N8u4
	 NEZjSmXAl8JFpZXsN4NTIKLbHlBFMf/CSDG38bgTrzE6iO8kgVnUIicDwIfn/8uV2a
	 se5C+xnorouyEPZKpSn2N6Zemf6fJoEhRif0iPOUydkXtSlAxAwwXo5NMCtK0q2zHY
	 l9mMjLCNdAtOb1BI/cvtnhu5XpM3IjaKmdgYM1inRH4x4UGu8o3Xuqtq682FrDXElt
	 Rdf4CVxssoBJdlRnN8FEwhdWbtVydjbxsJG9FIZWf0phGRjiWPpE8k5/L+yR1RFxN1
	 rA3LGsADBgeNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E914080C93;
	Sun, 13 Dec 2026 22:03:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D1B31F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B7C8780C5C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l4kZpu014iJD for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:03:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC04880C93
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=OEn0XzgH
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AC04880C93
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:10 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id creuxqTegyeI3crevxOxcG; Sun, 13 Dec 2026 23:03:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199389; bh=ftov7mHrZd3FjQnhKhdvzaYph62tK7J8UVd7CZm8kaI=;
 h=From:To:Subject:Date:MIME-Version;
 b=OEn0XzgHGn020FEDGc9mFx/IE/fsNqxDFg5g571L8blZst/ZmoAU0hdu5VJBnjREc
 YgK60qz0dzsxksaQ29dzYWyf1z451IjD2jGyO9q0ZqnBVwMRuRY93bJ2MzqpJyNIv5
 C06cK0Bu4VnY8mdXtuyoVdL9+fWR+NAM87YKyE9HELohK8oWct4L9eOKUYAuw9C1oP
 wPKVeO1vDVAM/UWpk8Y//VLg1baSukMnoo0q9mlbvYBsqj4hg0n2N/0UYXiz2/ydIf
 cXKTjIms/Go3rLh24yq0xc8QK+c+r4yJH7pWfILmaFmiBW9DTc5IlePO7anyLniDfs
 ITUDh/u4Fn3qg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:07 +0100
Message-ID: <375cf0aaedadfb122cb3f1a4edc959fe7635b703.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBueQyGzEnQNtGiai3RoUbNSKZM2g8G2xXHCIxmbfU5xy+y0YIYyzq/yygyKdZ77NY3XpL/RQHFyxDm2/j0DBu7rsoeoGYqMw8HXg2qauRZ9TvTrTWR+
 RQ/Z5nGAFeZQIZrnu7c8Tb4EElw/jp93ujL8JL822KXil56GICCwnbVZ3lAn5Z6D1p4niNZKlmuDtFvpzDtfr/BysnOTRIHdE1i3AFxSFu3JQ1bLKZ+7IrZc
 IeHAusP9EphPT4uA8WXMnJ4bleuEzopGHcIZpOkwASFpmQO3P789ScFC2ic/2a0dX50CrHOhogwSMPyk5BCMEJ0ydXzFMppgJxfxeyg6BYG6PUp/T3IQM5Lm
 EzEHBNxf45nqLwlRuUwqo4X0M6yA3jF6TyOj1uxQMQm4eNlctG0=
Subject: [Buildroot] [PATCH v7 04/17] package/liburcu: enable on loongarch64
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

liburcu supports LoongArch since version 0.14.0 (include/urcu/arch/
loongarch.h and include/urcu/uatomic/loongarch.h), so it can be enabled
on loongarch64, and lttng-libust with it.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
---
 package/liburcu/Config.in | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/liburcu/Config.in b/package/liburcu/Config.in
index d30abc526d..83ae83e7fb 100644
--- a/package/liburcu/Config.in
+++ b/package/liburcu/Config.in
@@ -2,8 +2,8 @@ config BR2_PACKAGE_LIBURCU_ARCH_SUPPORTS
 	bool
 	default y
 	depends on BR2_arm || BR2_armeb || BR2_aarch64 || BR2_aarch64_be || \
-		BR2_i386 || BR2_mips || BR2_mips64 || BR2_mipsel || \
-		BR2_mips64el || BR2_powerpc || BR2_powerpc64 || \
+		BR2_i386 || BR2_loongarch64 || BR2_mips || BR2_mips64 || \
+		BR2_mipsel || BR2_mips64el || BR2_powerpc || BR2_powerpc64 || \
 		BR2_powerpc64le || BR2_riscv || BR2_sparc64 || BR2_s390x || BR2_x86_64
 	depends on BR2_USE_MMU # fork() in test
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
