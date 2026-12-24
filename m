Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D179606A321
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bw1qiCiz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmzwReve
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 555DE60B65;
	Thu, 24 Dec 2026 10:34:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lmWBztKHzeT6; Thu, 24 Dec 2026 10:34:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6235760BAC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798108455;
	b=m310hQXIz+wYnzxHhEmO0kkROMewuXdXUYAG5H2iipggMQUvro/ZJTQVK3GR3CN4/dme
	 GuHQv/e3SQQ4MwHgSStMLRhq1zoGmkkF6/eV0JjleanciFBo1TwJt/yvMGeDA6GABocan
	 fI+JSqKWlQws5Q/rK8g1LgJr3zA21AViRdm/i9sG8diZ8okrhXSxdnjqGrnhTP5jxzjTE
	 3aki8PE0ut/+ANNIOUdbDgS2SzeFKtKf3JWD38VqDesyDaSiX2qGV/wk/SzV4xB4Hg5cC
	 QB8OKANLuOqgIV5UpWw7h5EQY01B+lbcswpskQBoL1cA6jXJjfHVqCiZwRW5UYWH4VQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798108455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PMwIGPAQWUaXADusEtkxuCp3J7uQADQoHvGAmxEsteQ=;
	b=SNmRRnkl940bMsfu40DG7pC5oGm877NZIMFImWPyVrajRu8uuRRuAe/iO2S8LFu77kgo
	 eUfGRFmMnynRdvo+rBAvfahTkNxup4C81MU3IklC+HnInGq+G4/vrPYgb4gUzJ6KYllno
	 jBnaBHB1QGy/SpQf7BZoMAAuKQ+BjPmAEDVOdYOQSEzbEUALl3d4eR9L7M+zgHxUMB1fQ
	 2nw6WqAMOe1nHhvgQKRCKhElaAReiPUZETrb3gTeip4pYZS6+jixbVwBiCZeCS0G0IbgC
	 dkAjb3wmdZ60yJeNuV04CXM+xUOQPiFs9lTTLqaAKMm111/2D7QS94PxRB+GlUzjdbA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798108455;
	bh=PMwIGPAQWUaXADusEtkxuCp3J7uQADQoHvGAmxEsteQ=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bw1qiCizW6sZS0Ua/TCXN15MFU7lTdmbcHu73PelztSJkMU8tcgzjrO15zqD+U3N9
	 N31igJnsJFoGvXLQq29gFOGL84GL8NL5rm+Afz09ojR8bbk5egc+UHxI9+Hupv+fCv
	 uMxVOyz1I1lS1GG5N54TPExBZ2kKViZ9EUyU+gP9ec7Q+aMyBPvjrseUJVeBCduk/T
	 Pz4drzBNk7oqzD42PlLHZDhjYzdIx3CpZGMpgsTD17LDAvtQRRydiyS2iSEUcigiMN
	 4nhRMUV+DQ8VGnHcHxGNaSH0wc+hVQ+gObX62xBwkoCr9bI+Tkk+yhurYXZdTzp5yg
	 ioFGQ7C2TyrtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6235760BAC;
	Thu, 24 Dec 2026 10:34:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3FE0B75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:34:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 31761810EE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:34:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XumkPeHdY9bx for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:34:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1BDF4810ED
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=WmzwReve
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1BDF4810ED
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 10:34:12 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso1581235f8f.2
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 02:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798108451; x=1798713251; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7ETCmYuQzEg9QzGumIbl4398Pqp8hs4CKccXZ/3EIfg=;
 b=WmzwRevetSy3K8jEx1m0AEJLBbAtJMugDGhb25vwa8V9chvJbyLwGwQ5Gqq36W5/Sq
 DyEtDjqD/pCPUFr3ruLRnoad4iMeSKlfEbmWqGDoXyswLSnUW1XFz5aBpuSkqkthgSoL
 TygueHg6vj9+pD7AsEwt3hYSTjxaVMX01Dn1zZ7D0Oys22y1PPn34sfn/nK+gNWhieQn
 KD8Mpo5plT/TRPkx+iRvs1PSjZdXtODzHB7Jf1N5Itu+dF6khf+tLH868QwYBig10JpE
 yHcZ9S9PIF5Ja3hX9/xBFjAkkq96PqgzHV6T2m5trlBScMNzoVl0gv0zWj6YiPfDGN8T
 WlvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798108451; x=1798713251;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7ETCmYuQzEg9QzGumIbl4398Pqp8hs4CKccXZ/3EIfg=;
 b=pIv49+R63G0wtjiBYoGtJ1yVDIVScj8RnWVdulXf2Yq3G0c97eMdIB8nRiKrVCA2Fe
 g80vJZBEXmdrTjHmwgUgSD748toRNsDC6duGudFjtDjJnHUEayf2gZQPhLSSJNIgRQP1
 xtQ8RXudNy5hqfaCKIEPtD39U9LEVYQ3IyJGjGA+1/VKlxSE2kI8wpvpyiYdraH4KwOe
 Hq/3s4oVfRubaexzGXxySq+sIgLg3XYz8qOdm6brgJ9LXzSUASZzWz+l6SxCJaIsbTSt
 KL1tNlbpIBZsDZeVeYg/io5sofgxnXlkv7eoFWECk+6i4wHTtsqgEVb9T5lhQhTbbF48
 6C8w==
X-Gm-Message-State: AB4q+uEvqwJMsqZYcbKs73hFIJ32RB4hlP0RmDrbwGPu2PMNn0n0v+ZZ
 fxbs/zwTZK4w+RQ8KWsb829RBpaTbn0WPqfCzh7KqW23/JWMSDsmxGUV4yyExg==
X-Gm-Gg: AZFdTZdGaliVfmHz6He6tGIsY8nBYTgbhyeCyAb3rbO4xyg1+rvks1+xv3FMqlYqiub
 M/4QJ9pp7HUsPazeM8R/enwDmwjb6DyVfh+L82kdivvrlkvV1lWAoIf+yc2R013tNYmaUcax61N
 6pElShaekh1oVVxUNOgm8XKTClDeS2M+9yrt5QiohWZrbvEmhaXNO5yrxa0SQLCY/w21UxME5ct
 iXvnHiCjiDvrB9ojZEVpbrf8rFwZN3C/6DupihWzK4VyBy9LF/RXMABbMQzHWePTOUAfcXbe+V5
 TadloncE673HP4A/DK5LDkeptcF49OYgz8D+Sq1C/jRFnqf8+iSaJtSt1h5fNR0ySHi8pV9Lj0B
 yTxLI66/joVpSn5RPCyGy89pKOycThtDefBs5qcGZ3uBbbFrW09CG5hNnxmBp8eITIS5QeljEZ4
 rQIbPQ/hqm/H7fDqCcKaQ2xvfvPRZyE/YlxhlLqfTlHoVpNHC7qBrQQNHM9SpGqpBdq5q8AEuzY
 b+3DgWGUZeF6Eh4B++TKMvPW3JHNhOjW6p+q/g6Uyv1esGKjZ+dIsPoyJNTts25Fb6xWJLCQvuR
 AxmIjOfmrGFEo+rqikXbzUir76WQVOq4R/8VlSSQAz2qKQNfH0mEVXWa9fk7sG1PRtOUVHSZ8UL
 zVJ9YiiL4ruN6T4neoWPd+D16O3rttg==
X-Received: by 2002:a05:6000:2283:b0:4f1:510e:ae08 with SMTP id
 ffacd0b85a97d-4f1510eaf5dmr2199508f8f.36.1798108450411; 
 Thu, 24 Dec 2026 02:34:10 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a588sm5180774f8f.5.2026.12.24.02.34.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:34:10 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 24 Dec 2026 11:34:00 +0100
Message-ID: <20261224103401.305519-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/lua-utf8: bump to version 0.3.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

see https://github.com/starwing/luautf8/releases/tag/0.3.0

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/lua-utf8/lua-utf8.hash | 4 ++--
 package/lua-utf8/lua-utf8.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/lua-utf8/lua-utf8.hash b/package/lua-utf8/lua-utf8.hash
index 1e56d8b5c..b6ea98054 100644
--- a/package/lua-utf8/lua-utf8.hash
+++ b/package/lua-utf8/lua-utf8.hash
@@ -1,3 +1,3 @@
 # computed by luarocks/buildroot
-sha256  70c1590a6c2cfca417755b0bc79207bdfd0b469f854bfcc4e2cc5a39b5e3e3b6  luautf8-0.2.1-1.src.rock
-sha256  74506285923bcc3e58aaca1b774db26461021783d02b2dc26bafcaa02ef7a00b  luautf8-0.2.1/LICENSE
+sha256  2d7f5d8e4200c7c1557272868c4f8237a6e7cf53bd79197a73097bb96e162de5  luautf8-0.3.0-1.src.rock
+sha256  74506285923bcc3e58aaca1b774db26461021783d02b2dc26bafcaa02ef7a00b  luautf8-0.3.0/LICENSE
diff --git a/package/lua-utf8/lua-utf8.mk b/package/lua-utf8/lua-utf8.mk
index c15967471..03bf66321 100644
--- a/package/lua-utf8/lua-utf8.mk
+++ b/package/lua-utf8/lua-utf8.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LUA_UTF8_VERSION = 0.2.1-1
+LUA_UTF8_VERSION = 0.3.0-1
 LUA_UTF8_NAME_UPSTREAM = luautf8
 LUA_UTF8_LICENSE = MIT
 LUA_UTF8_LICENSE_FILES = $(LUA_UTF8_SUBDIR)/LICENSE
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
