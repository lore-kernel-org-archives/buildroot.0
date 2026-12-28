Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382FF606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Afoo21xm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IANFjXEX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19295405A4;
	Mon, 28 Dec 2026 16:10:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FIhZx6FFBrrZ; Mon, 28 Dec 2026 16:10:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 81A3140565
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474215;
	b=FpOhP2fQJEvjzUSJkNbNaCGH49SI8fYEuOUVBaW4F1LJGrOFcL34VpHHGhqK+9bdC6Cq
	 Epm4aLHTLbyq7udEpdV1NPScDYEgxUp5nOvVADlb+OQLbecW6n+e/Pjj2Zs73qF+oLNc6
	 arUFqD79opKTTkYvfk/JpQs8AQpiiTrb3948zs21Ivkuul74smZlH6YB7d8+69T0JJd1t
	 77sh4REuHmHvHFt4yOZZVlRd30JXa/y0WQ/Rq/lZEYiA0Ke5XYC+yYLPM077oyypyhKXE
	 qtFImC1vazh6ypFQoQVcoABBIyDcPBYZRTQ1BSwSZVU+LCeLrDg3/38EBrMeHzO6Qag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=eAp4uQN/yrHnl72Cjdiw6wNU9Un8WPOAuq98sjPgxNg=;
	b=Gb+VaWoZlxQ7vzmnZttB0LMAyCtQh/AasEyOXb2eBK9UUka59cWGIxf7P+r/6Q9YrAnm
	 dkjKGMb2vq4sMYL73MTEgAZ3UxMWIWl6M468wZh/zW4zYtRWVFuUQG46zfBMnYgq5aYyC
	 J4q6IVjaezmJFxFGo9XiJ6F/ItkE2i7E+J3h4ftTkBLXO4vck1RGULmP2uIj/GGGhq6KR
	 QKw8tocRMzXf5cWPjGr/ggfnF7eCSh8P3qeLTc77XpYLtDJEfyVDaDdW8t5U5eJhK1o5t
	 nZmFZy/LII+IuF6NS8r2oCczYbs5bEry4KTqYE0rDnPL4HN+1F/QRJ5Zu2Gb5f6imkw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474215;
	bh=eAp4uQN/yrHnl72Cjdiw6wNU9Un8WPOAuq98sjPgxNg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Afoo21xmLz3E5rzb7OFVjx4pEc9qN85zbQdycNCssiW7Ok/So3dR4CL1rb8hQJVlB
	 smo722O2qPHqWzXKwfRLIObc+fJiUz5nQ8C1eXr68JUawEiat72NkEaGA+crsWIrHM
	 hJJt6uN61Ne5NvfrHumZ22Y9e/EcEoI/LWQIJzc8BpNKDAEkhbVtDtRiDCmd34wG/J
	 4qHY8a+iDJkn7ICSumyS13LS9r1tC2Oc7c+ugBONy2F6FOS79nhiUD/Hj5q6QN1qvS
	 mDQkSUjiLzB3l6IjYQc+yLwx/uAULaGw1Vkqz6PGqtj2bOguGdkZ+MI1htZYPJTkRx
	 A5eNbMNiNZ0Wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 81A3140565;
	Mon, 28 Dec 2026 16:10:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DBB80A66
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D6B7140147
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BtmQFsgHDajq for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:10:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 78B8340135
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IANFjXEX
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 78B8340135
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDIVxOyVvLOpziDIWx6WHv; Mon, 28 Dec 2026 17:10:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798474208; bh=59BvVL/R4ypMl5IQ6t61oQEiOMiPg6ieMdwXEovAMuk=;
 h=From:To:Subject:Date:MIME-Version;
 b=IANFjXEXN7ZTbrSnrL4EIsqoNdbmc5vqFeKmwhP+Azjkn7RampScKNYYQwAoKZSfU
 bzdghDBZCEFzgajHhhTwK1fAhgXqQLyQuICj+4JBzOnWCbvw2S4VFoQRl6CsOsKtIC
 mWkE8xx5ExjAINMG/iJi965KL9Gf21yy9Yc1M8mdREPNpnMmAJg1fADnd2dFVOaZin
 gHyUyAS/zRxKoiZvahFfPGqozcMmHfiJl1ROyNZ1J94Zf3e3h4CaTj+V+d6pm2bn+1
 HfMXpueaOT+0jnK7SI0mWWPfBD3Aafj9utAG+qW6IFE1iUZ+MVSakuBZuyfbha2BZN
 NEJlWWsfW+TTA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 28 Dec 2026 17:10:07 +0100
Message-ID: <20261228170951.1736483-02-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD7CW/JWFY1ApqKWfo0uo1demV3fTsVsPWjjrSf9BnQqqqL1oDe86HcXA4qqzpBRZFpE08kJw6Q2xhl5p697yf2DurfEM+GpOdvMgOBN3Na9nBSNo0zD
 L9TVFGNrZ+3K/87sskHftO79Pzml4nt+7NCDVIbJl1IKzLHhWixAr8Fm++BdVDXajLrUs0nd7xvDiyHJURZ1NYtHsgVQW2jKt2KtxfvWRAqiIDe62UrBmzoq
 awA1GPixD8mNRiFzcC+nH3W71VwituhIlwT4dO52J/c=
Subject: [Buildroot] [PATCH] package/swugenerator: bump to version 0.10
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes since 0.9:
https://github.com/sbabic/swugenerator/compare/0.9...0.10

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/swugenerator/swugenerator.hash | 2 +-
 package/swugenerator/swugenerator.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/swugenerator/swugenerator.hash b/package/swugenerator/swugenerator.hash
index c5c78aa5ad..388e392a03 100644
--- a/package/swugenerator/swugenerator.hash
+++ b/package/swugenerator/swugenerator.hash
@@ -1,4 +1,4 @@
 # Locally calculated
-sha256  4c434a3d49a0a98076ef160bd3ec90f5c83aa7e6fb22f29a52d7db0e53b7a028  swugenerator-0.9.tar.gz
+sha256  3261b25a0b48cc2f08e3ffb1733b9636ce8c8b04b00b31d8cb68a754e7e42dca  swugenerator-0.10.tar.gz
 # Locally computed sha256 checksums
 sha256  3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986  LICENSE
diff --git a/package/swugenerator/swugenerator.mk b/package/swugenerator/swugenerator.mk
index 2076d59ef4..7530014442 100644
--- a/package/swugenerator/swugenerator.mk
+++ b/package/swugenerator/swugenerator.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SWUGENERATOR_VERSION = 0.9
+SWUGENERATOR_VERSION = 0.10
 SWUGENERATOR_SITE = $(call github,sbabic,swugenerator,$(SWUGENERATOR_VERSION))
 SWUGENERATOR_LICENSE = GPL-3.0
 SWUGENERATOR_LICENSE_FILES = LICENSE
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
