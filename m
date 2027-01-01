Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32CC606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tI4PMIpA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A8FCA80C17;
	Fri,  1 Jan 2027 16:31:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UhYPnnBgwwHq; Fri,  1 Jan 2027 16:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 63CD180BE6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798821076;
	b=iT5Os02je3YmaGNr20srlHDTKWOqc363ZaWaStN5NLg0KQntsXexPQ/NeFA2ozhN/kiE
	 0sfMkbsFPLh7g/Oer2eIVrsRfZ9zoUt2uLwrcass/luzjEsV21QFkVBlMkP3CrxGx2liN
	 4Tpz7TAFccXEVkdqCHS8aAoz7OKSZvNeYXxksMC8jA7tgWvV6/vv+RrjiO0faSvmEFhiA
	 JSY2DEM7Xdf/T4QXvHe1qDQuwTFAg+6sEH1PNgL2PRjCJd15F1CIE+ureu0QMGu3Xt6n9
	 uvSe/yx+oflrddh/4y5ITvSGrbdRwxsEUaVbEnJEOw7tL/eMMSQWwe8Y0IcCgzX6GTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798821076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=taFFpxLQS+bZqlRb7wXRPLrqfe4YLoP/+YX0RU1k0gQ=;
	b=CpwZ8Me1tiKDRJbIkKIjvpUmVp5K/4JB6SUnpRuY1wt/KY9C3dR3/OdfF9BJvD7OMczr
	 +ncimnqWKmcnQiMXaOfoKLTyQRNhUQeRuF/Wk3svQv7cuUquyTtl2C0ignKMcihyQI9JR
	 T5EKiONncoU0EzBnVYoB5ghZcg7TxDcwx4g2DnCl0CCctZVwLDhZMTc8kmvPFyRIbs6+U
	 vkiVpQq/879fEL8V7U58MJDjA7J42W8ZYNcDjaDmNFe7A+iW1ydfo/78eHg4kgEfMZJ6W
	 UiBRrcNGuhS69UdvRwkNDpNTmO9WdCi+LeAItCd5jAvfjT/Ju8A7gNhXfRhMTs7vl7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798821076;
	bh=taFFpxLQS+bZqlRb7wXRPLrqfe4YLoP/+YX0RU1k0gQ=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=tI4PMIpAdbdHWAGndqWz0K3W5cgb/fTGAZzN6ka2JwixPBmxrzAQyyN1HChzu50mx
	 a99NzZDRCq6ouYgQVJgLYbCSuOaLOjtdR0CYfRk48qQ4Xr0VaWRiBZSEfjPPPZspB2
	 72F0AIN9ke08MFwhN+XvsGbZf2eO8EqG2cORRz5qKM9jbGBGTSiwZv9zlN474osOfT
	 Wggr5Ux5DI3mXz5I3f6fuTg8OhuqEXj6dRTtxpnSm8WcZo96wKxiAh0b71QMJPXb/u
	 9Bc2gOALkYxQ/n4LIGncL9xGO7i/2LDFPq91faAH2zOq+o5y/E9hIUXXJURWDXFork
	 duKCsXa7XDDog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 63CD180BE6;
	Fri,  1 Jan 2027 16:31:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DC08106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 807F9402C2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NkJTiTaGJod6 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:31:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B142340076
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B142340076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8AD7D4E40502
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 59AF1608D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8CDE011550051; Fri, 01 Jan 2027 17:31:09 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri,  1 Jan 2027 17:29:16 +0100
Message-ID: <20270101162920.1284748-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 0/2] Fix some cdrkit issue
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This small series fixing a corner case issue in cdrkit.

cdrkit is not maintained at all, so I'm wondering if we should keep it
at all.

In addition, it's a narrow issue: it only affects ARC750d, which don't
have any atomic instructions at all, and therefore require libatomic
even for 1-byte __atomic intrinsics. But that issue affects all users
of libcap, even if it's only on ARC750d.

So even if we drop cdrkit, the issue might still exist for other
packages that link against libcap, just on ARC750d.

So if we wanted to ignore the issue, we would have to drop ARC750d
entirely.

I'm open to suggestions here.

Thomas

Thomas Petazzoni (2):
  package/libcap: detect when -latomic is needed
  package/nodejs: security bump to v22.24.0

 ...odim-use-pkg-config-to-detect-libcap.patch | 63 +++++++++++++
 ....Rules-detect-when-latomic-is-needed.patch | 92 +++++++++++++++++++
 2 files changed, 155 insertions(+)
 create mode 100644 package/cdrkit/0006-wodim-use-pkg-config-to-detect-libcap.patch
 create mode 100644 package/libcap/0001-Make.Rules-detect-when-latomic-is-needed.patch

-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
