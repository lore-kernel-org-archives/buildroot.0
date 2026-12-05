Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C86606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=so+6fG69
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E80DA6067A;
	Sat,  5 Dec 2026 14:03:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vE9WXVPrWN6D; Sat,  5 Dec 2026 14:03:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 047F160657
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479409;
	b=hDB3PX6FTQMhRBH/5canlEOCH7xZdQrzEpvawVSlBXPjNf5JpE73nkXjem6yDQB+nDPW
	 zCxpL1UFzm8+WUpX3+YUwYR43dSWEudI+p6VDtL1KX0ZvJXNhapfGzuWHXJwfu6qbwXM+
	 1wf0b3/IFVg0moJ/HYVdIjx7MkMM/qlygZkRf1FehIlX8iesa9LWNskGYd9lb1+dH4oFp
	 47XnWNqp3QNY6xTXU5t02ky+DGVD8mEIG7kG2vDHN+AOEWLg533OCTyxKF5yjeklmQXf+
	 COcTxFeoE4aB8OTQWkSIJqFVyvxF8cUrn0cqNY51oG2+x+1I+KjAZ23+d9n9sJpp0pg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479409;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uRszL7q38H7M3uduIirsJnK19AeGhRGDzofdcwDtep0=;
	b=NuhObRpelixLPARGafSUF2+PHPESXXZZoemDbB3HKoHJ+IoIHb0+ZIoYz1TRBf+vnPl0
	 gYsfooKCdBBSAmYSThmd1bzja/gRp3Fqtc6bnwWiRjElebs5yZ1BvLuY5Mf3P/O5UKbLb
	 7dgSeguqU/uQWsMe6XxQAuld8gwLPRv0FyXjoZuCIfJEz9Jx2ltB/6HbhYlllG6/naOTf
	 G4jZeQbJXJlL4mTIvVA1yIpTpkP6fhr57BE6qD1ibyHtugYmSESc0PClqeW6h9BqctOv3
	 AaKO8+krerXpnUEj9GuEqaiKPg/C8L7rTo6hyPSR/soVNIafVU4EUYa+M/JNgOIzr2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479409;
	bh=uRszL7q38H7M3uduIirsJnK19AeGhRGDzofdcwDtep0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=so+6fG69LN08YyUwpKAiv9IzlReP1dGSD+EG6uCb/fIvvX03uvR1GMm/GzNzr94RV
	 FfqO7rNuxKPchyZLtY9ZRkRWTmPv9hzQPsa/E0Z66p5zjni5uMgGSJ6bRg0g+/jwrx
	 YxeIqefsmwrf0VjXJ/+nAMdpHSbFxHPCBZTXa5+nTu398s7F+oRIH2WFAaUN7ECtk7
	 3ICvTlp4qUXB/kDzowOSU1JEWYNGifLq0GQTRfRz3oLTuSrpN9tXRaEB1l07YldGrj
	 CO7LIAZelwaIhRwDIPl29LJJvOyevkrbYy0+9BNigrXhgoWJFGKMmMiiSD5XpurfJN
	 igP/1TDMAbUIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 047F160657;
	Sat,  5 Dec 2026 14:03:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C829D2A8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AD2B040A58
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q7-V7IwobhRA for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AE4DD40A53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=209.85.221.47
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.221.47;
 helo=mail-wr1-f47.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AE4DD40A53
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:26 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so1045947f8f.3
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479405; x=1797084205;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GSdXrqjzl2M+eqQvIx9DIuvK9f/5XGgRjW5ev2KnzfU=;
 b=pBBRZd+B+vZVrwR2pTwzl66X+P+8WUfShaoZ4UguENB5H7v/p6dsQ5WfERt1Ncv9+e
 0X3MJMPHMTuCg9MPLgzzr65DCAIVZy3gPN3MR8HXibgazy1o8jfJIRr7QI2UtZ7qGB/g
 Rud//rDRZLIIb/A3DsyD5Rl+pfiWE/BlzsjHpQ5iabmtJLgtNgBwOBhySf9R9nFhkQF9
 AFVOteCBk6qx4PpRqFeIpJEOJqyQ3NzfEFTGcDfEtWCdUPU0ChmrMt9Kv/TkOXyXapeQ
 mPILARNvtkG0QzSReBsjxD+vPU0EHzQSJtXN5kks39fec5TatQObN0kKQksX+E7Qu0bu
 CGTQ==
X-Gm-Message-State: AB4q+uHaGl4XK1JDszevLRwVjr20kYI50ArxXyODHJq/FmYkvda4xW7O
 fZwYIN1mlYZgZyVOm6iUgjLnYqerp0y/OzDSxIZOoqVuTtzhHWHlnVjelnl3lYylD2Zvsg==
X-Gm-Gg: AZFdTZczIocMyw7lx1+WRaGWY9FzmcFDJSzYU7o5jkZ47zB5xKYs/OmBKEi0VQPN1w9
 IkuS4kZlRWO5I02qEhRSEWhv5HqHJE9Q9s+AO0ZzCSFKdZgS7J8qJSIYEnTS1geL1sFhrmDKukZ
 3uix3mz9vgZgtVMFWXpsudWo39dIXklF+cNwLZahtgyBYDNFPnqe9QwP2Qbwosuc+eJLG1E/x3y
 1HLRdOar6/6GFgRQEpCtOT+R6MJPDqUIlZaPSxNetnwDGtTnKdwMtnYB2OjGY4TSBUZ5rWOQoPi
 Ffjvj3BncljbV8crBy5dZnP4isXGX/B3zwgbfV42Wl0q/NyoErNjK66N1GzfH1lEzQongDEeZ0D
 5z1pZHu+31giNVsOhJi/IFGb1nI2uwC10oa6iaqr46oa6nAD7VtISRM/sxDxq0SiApN2UgS5Soa
 //2hL8iCnVEa5nOiloSKcSKCArH3KlPNheExoU0No1At2B0O1s+/sKql9K5n9Nzti11b6luUB/q
 z8WNQ+tv94fIgjLHUevtcse2ZXgknbFnT1rZzW1pILiMq619WsIjLyXA0M1ty2ZKekSitLImc9R
 eOsSPVgBJbKtClgSqeBIRLNI0tOXxE15HYgtaoeP1RXF+QxPBHoTqSaCeavlfcweSHIhs5OTKlg
 F9cq559av+aah0cSSWchA4lpfhlNozDwlX3W0EOhXlv3kapv1HwChn3eZQnk0mwJQJuykdTGjH+
 JD6TnIUlozGA==
X-Received: by 2002:a05:6000:430d:b0:4bf:6241:aac2 with SMTP id
 ffacd0b85a97d-4d1e9b20951mr11335137f8f.33.1796479404782; 
 Sat, 05 Dec 2026 06:03:24 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:23 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:04 +0100
Message-ID: <20261205140310.2400263-6-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 06/11] package/libsrtp: bump to version 2.8.1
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release:
https://github.com/cisco/libsrtp/releases/tag/v2.8.1

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 package/libsrtp/libsrtp.hash | 2 +-
 package/libsrtp/libsrtp.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/libsrtp/libsrtp.hash b/package/libsrtp/libsrtp.hash
index 89a5820f496..e3b01ead59e 100644
--- a/package/libsrtp/libsrtp.hash
+++ b/package/libsrtp/libsrtp.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  d123dcff5c56d4f1a9006f2b311ea99a85016cbf3bb24b1007885d422237db85  libsrtp-2.8.0.tar.gz
+sha256  ef5569220749529d778013aae1178391d972570a2b4f7288dda22effa875b07c  libsrtp-2.8.1.tar.gz
 sha256  8e19d42a1eec9561f3f347253ddf2e385c55f392f025bb0fd41b88dbf38db5ae  LICENSE
diff --git a/package/libsrtp/libsrtp.mk b/package/libsrtp/libsrtp.mk
index 076270cbf92..7f3f91516d2 100644
--- a/package/libsrtp/libsrtp.mk
+++ b/package/libsrtp/libsrtp.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBSRTP_VERSION = 2.8.0
+LIBSRTP_VERSION = 2.8.1
 LIBSRTP_SITE = $(call github,cisco,libsrtp,v$(LIBSRTP_VERSION))
 LIBSRTP_INSTALL_STAGING = YES
 LIBSRTP_LICENSE = BSD-3-Clause
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
