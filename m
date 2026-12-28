Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0414606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gVUNP8Ad
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 79A788085A;
	Mon, 28 Dec 2026 09:36:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gCEDHX1um8_M; Mon, 28 Dec 2026 09:36:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A432C80848
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450595;
	b=CAxui1HLxzjQ22wf9tlMuC6Q7+AjRCRBaEAOD1Kx6yiuwIhVr0RSzfW7G9Zra8HsXB8z
	 nOqW7s6kJ67a4ktQMpmEBoBKtiq60kOUjGOzISRq/4kZuue6bww9We9nbe6NtX1bfpVsE
	 f7+fmTkQhlh69rR78bFv1cAhEt8DVrLgDX7lZECF/4hVM5N1XYbDzmipOQkMVc7qziL7i
	 zsENnDbygqHMqstLP8PjSjrXikc2+a0R77E0XLhNMI928Sb1kHDetMbPmlseOQeqLTRrG
	 nki7Gq0E2zK1HtcVYwEELSUtQUrOFp0uYzbsJeSsSnMs3wDIe38EWFwVKw+4kUIQeJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450595;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=qEVAJKQ0zB+N9JnD5sabz0F9RIEdP2ZjuN7hBPBeeac=;
	b=W+XhRg0ws5PwAoz+74mbMXrRAOcyolvQErUygVwF5Fn1Mph7ny3Md6G5IKh0uhYrU3Bk
	 79QIo1aSJvbvH8TqpJk04Wh09Tb57X7eNdwlORlyONwG0w7FebYNhsH1202xSd9qxx6gI
	 c+lVj0ycFk5xjjTKGGcz0T7o86SrBZPjX5zG04tLfbw/tianZV4D7HLfLDm8ptwkav5O2
	 ADlx+wBbBML3psZR1QSkjydMBDvUwqwssCijMhLo4/O2vL0sAKpYLWYnbY4EybKl1ZP3W
	 c48/EpsIXpz8PEzpHBCK6pPFIAKN76TugaiDKZYy1ABbFmuZ6dHQpC9QM531+dCip0Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450595;
	bh=qEVAJKQ0zB+N9JnD5sabz0F9RIEdP2ZjuN7hBPBeeac=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=gVUNP8AdbBWAsoLjyhm7f7Idd1ekVJx5nK7FWigPdZJ/Sd8JMfa61zuQxDKmgAqED
	 FuYf/PtPbzwNEhy2MoFFYh5ZjGKvhZMC9e7DHJYFXgu4Mw3anEH9g4UHs+W0WvGdGe
	 WpbBGWPc6mnk237coLRHaF7wLO4B6EDidLzcWPH+MwL/O1jHJYZuhDKeNd3o+FsTDV
	 MxVrVkvPepArVkiA4lZ2Y+uWoCkC6zY4VxSu+Xwg849tgaZG4sqdGRvlYk/njtSD+y
	 CIOjXCpnM3CIfP3PdSy4PJU6uBjq6ZIysjq7KdUHIlETfmGekVdGucD1UU7CeYCbDs
	 u+Q3n6tI3QStg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A432C80848;
	Mon, 28 Dec 2026 09:36:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F7A81A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:36:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 25578400CE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:36:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BoxVt4_aq3bH for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:36:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2A92B4008D
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2A92B4008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:36:32 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6de557d8bbcso192132a12.2
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 01:36:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798450591; x=1799055391;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c/XieZATTDrvf6Fa9UpuURTO4N+8pH0g8QfM8Rfv/mc=;
 b=Pir7BJKC5fPC/fZBg+y6FZ4/8aVHUfzymd+wM8YVVh+9tVW8bR1SFBTSH6ouFM4W9H
 Tr/NLQIU7gwvnhA8NQZr9yI/SI/ngfc6wxDkJvkaARgADjUFPIvSu9z478eJiRFTA6ag
 ItPCzqb/6VIlisQ3qtZo05r6kmR0ktCh9+4PYYUz4Rv/OCFKW4dOW0moDARRTuY7QL7P
 1jQIe+XhwsTkrzWCQooivZH0kMlpSMLf/TkahADBWm5wDY66ew3Zru54pwi7hJ+rjC+x
 6FV9PIA4XpqblJkI2bd44mHU7556PiBDYNMm2uPiicp6Us13DOSJC4ROoPcZH/sS4qHi
 1UPQ==
X-Gm-Message-State: AB4q+uG6mZT+cFREYP2RBUlK9NFtfUBnvENxWiIV/zE7W83C4RyqYR3g
 thEY8bnSQ1QlEb1vz9jLxc+npbcI4w0+AK5x6aFnLKzPpg7hejJXgRmmCuxFLA==
X-Gm-Gg: AZFdTZfPtWM3C43AR9S7crttmd7mlAInFTWuPB51VmT1FGe/m2UvJoY68dyqqb9iieU
 rIy08u9roUo6DfOibMF60iAODRbMCy0oUc2U+34I+Y/qOGIKTxejlC+G5bhON6PxwevnE8wIGV5
 U0pMCHGAHSRABWDp24JGRLb/VHNakQiKgotgB5uVvqo8AbLjclIuwn1pJbdZChJQNsMkVxFik86
 cIP+5/cvq7REqrdbWMsYAv6odo7I/Epujd4OxmNE0H7cFv8QiSaY+n34EoIM7KINQccykfKSZNv
 tI7WUAhkugzFqClhNxkQYHwSH1EjhUKywf32HyaVHuUgiAB+0I+LHX5imhFdRpGePJngS+AJCfK
 SAEhhFaT5IIEik2JQ+HVtbqBdeg4vvgzqLLkjzHoItCYLfxd69iVFHb3Bgi3TXaTDoJUigcpzL/
 ECgigQ0KJqzQw3P4ldwP/qgLWbZVczVL9KBJvVjYHt3iG0P3YzY3fQanXzalgTtAEGQmti0MBLM
 TmKPFqCVeo9e5gVWSVmJ1vgJGHchBlx6ZbebxOHUsgmQoi1RnnbTsivx1Kll/x3T9oHjBRdQDAC
 YE6ep+leYltU6WYANAcTLuauSqM4bfxfu+h9YM70bIslbY1NhN3GV1Wn+0QkDKmFVQ0vlFSntrQ
 p7HvEuljhjDnTFK47zXo6p2vt+8Yg2w==
X-Received: by 2002:a17:906:99c2:b0:c4d:31cd:9dec with SMTP id
 a640c23a62f3a-c59ea8257e2mr1062419366b.30.1798450590852; 
 Mon, 28 Dec 2026 01:36:30 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca76bsm754330466b.19.2026.12.28.01.36.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 01:36:30 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 10:36:29 +0100
Message-Id: <20261228093629.3153790-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libxmlb: bump version to 0.3.30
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/hughsie/libxmlb/releases/tag/0.3.30

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/libxmlb/libxmlb.hash | 4 ++--
 package/libxmlb/libxmlb.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/libxmlb/libxmlb.hash b/package/libxmlb/libxmlb.hash
index 7d18c22fa4..98c82af439 100644
--- a/package/libxmlb/libxmlb.hash
+++ b/package/libxmlb/libxmlb.hash
@@ -1,4 +1,4 @@
-# From https://github.com/hughsie/libxmlb/releases/tag/0.3.29
-sha256  448294be33bfae62f00fa66e506f1cae80237ce71b7ab6530aefa75005eeb08a  libxmlb-0.3.29.tar.xz
+# From https://github.com/hughsie/libxmlb/releases/tag/0.3.30
+sha256  2cb894b873aac5fc9e9b6228d4e795f7236d16e429ed2de8f95179a131be3a68  libxmlb-0.3.30.tar.xz
 # Locally computed:
 sha256  20c17d8b8c48a600800dfd14f95d5cb9ff47066a9641ddeab48dc54aec96e331  LICENSE
diff --git a/package/libxmlb/libxmlb.mk b/package/libxmlb/libxmlb.mk
index 8384876ecd..acb40ae732 100644
--- a/package/libxmlb/libxmlb.mk
+++ b/package/libxmlb/libxmlb.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBXMLB_VERSION = 0.3.29
+LIBXMLB_VERSION = 0.3.30
 LIBXMLB_SITE = https://github.com/hughsie/libxmlb/releases/download/$(LIBXMLB_VERSION)
 LIBXMLB_SOURCE = libxmlb-$(LIBXMLB_VERSION).tar.xz
 LIBXMLB_LICENSE = LGPL-2.1+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
