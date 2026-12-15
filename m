Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A501E606A31F
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 13:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OeaHZjxk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8219F60A56;
	Tue, 15 Dec 2026 13:53:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZYBvfaMJHA4b; Tue, 15 Dec 2026 13:53:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8EB2C608AE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797342787;
	b=mHDLDe82GNi3Q4CU8DuQFt7Kp55xXtUAMY2JUgbORUnLDEiuEh+L5Im9jZe0yZd4XKiv
	 hBnNH01JpY1w1ShytmnOLwzwBCbnIJr1s7y5NpTY6MrXn5LSSy3GnK9h6YM2CEFik62f2
	 RhD4MJ744pXd6Eu3VXI2a5jpvqYOLMnNeQQ0T2KBu0Tx24UoRfiTnsR4hN73piofvFs6l
	 7vsemIntHXOLQq79qHV2CnLxv0+S57tPsws1MD7Nv8sr2b0HFPLd+PLqligimFzDtbgCb
	 pyi0eW+pg5CcWOYIIXcTLTXZtl3jfR3AuTQ/mGVNKB9yv+414bWbFQ++mwJh5nMj+nQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797342787;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=b+poar12E/s3r1X7DMb8J3e17wpkWoSiLTjJBRGs0rA=;
	b=nWi07b/w8vVvSSSUnfQwdczAF9AXf/oX1td++xSifSKkVq3UrzGE5FKbUUy/xY0zRIt1
	 Oy9iiOkbEKj2A10Rjp63AzfaWzjI4Pbdpn1zXZXtoga/+ogl43I/ilrH4bA3zyNw4iSay
	 oczMbsYsFvOYLF6huL+otP2alsNpI/+v5l5NxgjjQL5FmsNeJlwtvIlKl5q0D7r7IaHA4
	 tP8Kor+oymdZ5hicp59qwJ4x85qqVtA5vXihdP2NDcV3BvVV8EnYxXFTRzZIP85DaOY8E
	 QRjbYGOtS/GQvYJd8TfVIxIHPGvnFpKmesG+PuS4d71G0Yy3F1QFH5LGSF1ul6DOiZQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797342787;
	bh=b+poar12E/s3r1X7DMb8J3e17wpkWoSiLTjJBRGs0rA=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=OeaHZjxknr+gO0CZ7RnWPWyp8vHapWhuY3ESnRAcu7UoSZQk0RU3sEAtdg83mSO30
	 TvqH59yBPhCZKo9EHsU0w3150d/VxXzIDfvKc3dg4vGMlnU/auzCddJEhueZY/nKO8
	 G0HlVnag5pQos33azAeI6thHFu6z06EvfNl+Dsk4bDRXI7MbMLVLHySqaf4qAuNBfm
	 e5VqCuTNxUswz3fR41MEkI4V1+zsFNqcx/VyTon6DGs9qL36xwRQ0B0xdeUw9YEnbR
	 KdSxSoZs0kqWe2ED4LWo9TWnWBmTch1DNqqIMOD7EAcFHKNZttDSCPLe8ClQbR9SIV
	 xCypXTLoVAL+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8EB2C608AE;
	Tue, 15 Dec 2026 13:53:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A654B1A6
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 96E33400BB
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h_vqYi14bZF2 for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 13:53:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1F10140594
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1F10140594
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:03 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797342781; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:KFNgFGQHP+PWI8URr0KN/gXuod1v
 nBowHmVoafRgPBqgXZ2+39Gge81lyfdBlvB6Gk2Y9sFBMt4ETabUrgtlNORqF1y7a/Qxyjekj8g
 lXnBNa2/IdAKmJ5pSCwT5vVsnFUqSgyx7sfHCBFsdvAML6H6nNgrAi85qXEnVbCw7VQSAXmND5O
 0HXMzjsj1PvvoS7UTzMZZX5k+/qoWmiTe4TLmIQXNPmUTxJpVF96f3smiuA5SJA9pTSwE6hj741
 /XGX5lCAPmFE4VSJwg3ZR/WlOuUsaDg7WGXhjYQqw/H14dY0oEezf0qMhgNLPssj0d2H/PSLHpQ
 Lae3US0OKtL0Jg==;
Message-Instance: m=1; h=sha256: Iiew37NrJZ72NdIHTulJi44WSe3xo64LpoecnAOSOpc=:
 RAH6INMO9mmQUGUT+0DGbUTayK+g0Tmeiv0wAiBeJfg=, sha512:
 VCUWC7rTqObMryDAVda5DaDHRu4fUcepwp4RdYiCZfg8QmvIAoQ8HpkJbH4bhwXhbCYOTu2AlEU46Vuhral0fg==:
 lw1WQ11NvpJalHwZ4t+G5B26jR2I41hkNmHY4TlZaGtINnYGTz9C9E9bfaILbBcP+pzHG0xG3Upg1CjGTOviCg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MMGRK-1xwdjv1aBK-00JIEE; Tue, 15
 Dec 2026 14:53:01 +0100
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>, Fiona Klute <fiona.klute@gmx.de>
Date: Tue, 15 Dec 2026 14:52:47 +0100
Message-ID: <20261215135247.1198535-4-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215135247.1198535-1-fiona.klute@gmx.de>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:1/aSruYR7fln9WCGSUiC6NvoeGDqQZAn6f59DNgNX4TB7syPmia
 cw+Qq0lEE0wUoRyzXXrG8BLkUyZpuwa6LhsqJHmSNam2Pc2+v4FWnv47pHTtTPpZ7gmL3TQ
 o8mtM4tmATAFtk6rOmFURaiXeYTdOAYqSlKU/dsGW7mOSPzEgIMCnCLOm64nqYhbh1Jb/P2
 ewu23TvkehH9t/T2CDCSg==
UI-OutboundReport: notjunk:1;M01:P0:CCN9LH1vL0g=;NddzGEU1V08f+c1yaOQxjioZzzT
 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
 5gluJYV2q8xptsE5C4x9kc0k
Subject: [Buildroot] [PATCH 3/3] package/binutils: configure with
 --enable-deterministic-archives
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The effect as described in the "ar" manpage:

  When adding files and the archive index use zero for UIDs, GIDs,
  timestamps, and use consistent file modes for all files. When this
  option is used, if ar is used with identical options and identical
  input files, multiple runs will create identical output files
  regardless of the input files' owners, groups, file modes, or
  modification times.

The description is slightly different for other tools because they
have different operations, but the effect on archive members is the
same.

Building deterministic archives is required to have reproducible
builds with static libraries. Configuring binutils to produce them by
default avoids having to configure individual packages to use the
relevant flags.

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
This is not going to fix reproducible builds with external toolchains
built without --enable-deterministic-archives, but it works when
building the toolchain in the build, and for building toolchains using
"make sdk". The option was introduced in 2011, so all supported
binutils versions should have it.

 package/binutils/binutils.mk | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/package/binutils/binutils.mk b/package/binutils/binutils.mk
index c6a6380be9..41f81699ee 100644
--- a/package/binutils/binutils.mk
+++ b/package/binutils/binutils.mk
@@ -50,6 +50,7 @@ BINUTILS_CONF_OPTS = \
 	--enable-build-warnings=no \
 	--with-system-zlib \
 	--disable-gprofng \
+	--enable-deterministic-archives \
 	$(BINUTILS_DISABLE_GDB_CONF_OPTS) \
 	$(BINUTILS_EXTRA_CONFIG_OPTIONS) \
 	--without-zstd \
@@ -95,6 +96,7 @@ HOST_BINUTILS_CONF_OPTS = \
 	--without-debuginfod \
 	--enable-plugins \
 	--enable-lto \
+	--enable-deterministic-archives \
 	$(BINUTILS_DISABLE_GDB_CONF_OPTS) \
 	$(BINUTILS_EXTRA_CONFIG_OPTIONS) \
 	--without-zstd \
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
