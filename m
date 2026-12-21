Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCA0606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KebKQrG9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+zT0prB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD935405CE;
	Mon, 21 Dec 2026 09:17:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zmIi-LV4YDwH; Mon, 21 Dec 2026 09:17:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B70F3405F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844644;
	b=seZnAw6W6+0fn9v58G0Ifj+dfBfYXhvhMbSuclTwx6EtEZw2sVxz9eN7lQgcxv+W93MW
	 8hcpI3p3OLapqk8iRIVJgz02YjCPvPU6RnECImXHHokSq0WZsi9x1DMEppTiT1BTSX9gP
	 2GtuwtVyIFlF9tTy+dGmyMScyYBoh2tqVTY7D5eIrre7dOxv/erY46Vt5auGjq/jwAX3P
	 6cxWpL/MHayPY1B+lLTXJJ/8fNiJ3JbBtjOo4io39Cliy2BLZKdZn5X/JZTORO2++JhMA
	 oeCv0BxYmSZ2kWiDMB0XlPL+c+p4z0v9POLK9zTPH/F0a278pt1vSXFwavCNUDpFkVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844644;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=I1orjcSz3mSGRuTO0HBhQECN5kzKeC/4ndk7Flb74bM=;
	b=MNXSWD3I8B4gStn2/OWVqlFsNStXzjIGdBEnZNK18vF8BqtlCQjFzxh2p1TS/1HyvoAh
	 90USZWP6t1DS1Y1woJQ8G9cNR5sDyUiVJc7D/5aeiOR4/raoBTan+WpQZIX5YCvBrlbQL
	 qI4E7YzoNwZkGBB6WU7JjIwgLnw6K7ZiClKgb1swGB7kbB8NITDkLRPt7/kRt/IzDzLT3
	 rFK1jm8ipiu5WJacKCVBWhg/PlSisUf6OxXRrVOVBcuEUeABnCpRyKyYJnREK7zfolKe/
	 +XuQ/pqRoq7zYSyGl+DOpt2myX13fPugF8/MDLCpGZgCcSgtmnULAF8pD08eFa2GMxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844644;
	bh=I1orjcSz3mSGRuTO0HBhQECN5kzKeC/4ndk7Flb74bM=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KebKQrG9or72jTYF6Ijj1qIfD8c8q6wopLsBAhWpriw66jJrVdZ3DKaVgbDsVtdzp
	 j1aCuy+HzqX6GxSo2RfDYI4fTyZh+dvd3QOiSO1PSH4+vh4U9uSk4IUrb0+3jRvPow
	 TjbfwSX8j3q8O2QQz5bzLfbZQVl7ldKVq/KacQ26kp5nZD4szfPWyqK+ECVZwt20N/
	 EEMei4Nn5TIWjB0/LREsgCn4QHO2T33sTu75bGg5/2AIKG0A2bJTQfhrWsAIrenoxb
	 cz51e0W10hO/PsvMGlnAzflevPO+WMeiw+88TbZ0ojBxghCK7o2gAdwfWTPaSHITXY
	 vbdcxAGQUiJFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B70F3405F2;
	Mon, 21 Dec 2026 09:17:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D19E105
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0DA5B80C9F
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rMfEHx2hu8c6 for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 31DAC80CA4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=B+zT0prB
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 31DAC80CA4
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:18 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4ed8035ab61so1833381f8f.1
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844637; x=1798449437; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qLAlanGgorHjZRpLZVMk2A6+0WQZqvnjNE+H3yvtRAM=;
 b=B+zT0prBFf2wopoVorolX58e2+DZcpVDLDJtFss5a1OD9nWmYvzFkuPN/Qo/nsrnI+
 HsWb2/pcOrLEFCfwBEc8UPwdn3R5qh9NKk+Tja3ul+aUp4jztAwIaxWIRN/7T/n2I38+
 +/ROE3fXxKw8mPQTJAnUZ1GBEOr8SEyutP8JKiyVCGC7X72/Itd/DYStVQJCceS/JwG7
 ZtLo+i3iLBvK2uawZ7EGO63dMk0A5yUzFIv82+GF7uRCQ/O467inqICg9XD1cOdcF1B6
 VTzXALD7Ca5gmOH0SAcGeVOV5VwymHvFi7bU6AIJX2pnnL30Erc+1/PMIenp+fxqWIfa
 18Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844637; x=1798449437;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qLAlanGgorHjZRpLZVMk2A6+0WQZqvnjNE+H3yvtRAM=;
 b=U7/vBFFJQa1cfcGqfrFCXhguVXjMl0IJnTUh8ase04+trcouUIWlRwSL8KGGG3e9e+
 xTXeYiEH16ITYUi6jtuUCdtPnLvust5b09BwD0LqExWMEnTjf+R8LHkjo3MJW6U164a9
 O6NOqSyerfC1QjalkeUx0AIWi7OetRJ3P0ANrmNQCt1zZiUv3k8l7bWTxwhlAXMcpw9U
 drbEKNC7Wv8UI5y3lRwQ40MhY/4PX2ho8iM0O4I9fU4P2xD+Wwb4c5jb9QKG+NeBXdW/
 ZnNn2UDYjvVbWchu9zrD2BUzziH2wwDnhoFfSxtNeHPPFtFLIl00t6c1CHx4gzv91CgC
 aSZQ==
X-Gm-Message-State: AB4q+uFcPo+30LqT7vbU7CXrV9TLPuricSivOiBX8Vfc+JIuFU7LCsFG
 h83VA9S9dc1ONwE6BMSgsr8mK4HXoJqLb9hTGMV/add0JOyC3jRZ9rCag828IA==
X-Gm-Gg: AZFdTZdV+T2aeE9kIJZrUVo0KgD5xvU1FGc3Q+ufBCLSn2372ltdRDwaHj7a0u2rdWW
 5uspmy3mT9EdGZW9QT+GEiqstYkQz/MnkNJ1GPP2L0pkghrRtFsxYYfu0ZJjcIgK7MKzEJbR7bb
 nVYXW7LYrH9KRgtuxoWzHbR4k+O5dOV/wdcy6Q3qbdUUaS/bAdSrC74wRBEG0tTtD5W+sUsS1/O
 EjkL1yXr7W5hJA80piIhqDKPYMf3zuv/1t7RLCoA8tiPgkNTbd/eC2AGZltbqJFdYigXGvgu6GC
 viIGk5D8JkbYy9zAvhstB7I5mzuvx1/Lm6O5A72tSAMr949eLmAB7ws6YZufKGYkPvpnbuDvtqm
 CWPmltsVQH3dn6YQ7ZmX0mO/DodNOMyYdInRSF6Q/As7w59cuOKoJku4V6IV8JCtp9/Lkiu4ADS
 6ytprqa5T8luSQcm4ACzfw3GF8FR4Jp+kFKkofDjUVzV2cx4keI/y5rwm2j3HGZuVBO2VNPLBO6
 VGNvgtp8m+0t4BMcDVAMomgDMFTYXXwuiK3tZyPlwMT6hvKp3SiPrzoUzT1U257R5GM7+rK7bsQ
 ToRd+7UW9xU/8gKtXHLd8U0uLVQm/uSJwS59j/PBXGQSS+51SazW3e3KyxHdCv150oYeEmK1t3l
 eFUWtjNWY9WrpxxcrjxYfZtqFOoQScw==
X-Received: by 2002:a05:6000:26c7:b0:4ef:920c:a6e3 with SMTP id
 ffacd0b85a97d-4ef920ca786mr7299533f8f.10.1797844636841; 
 Mon, 21 Dec 2026 01:17:16 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eeeeffdcfcsm16229972f8f.52.2026.12.21.01.17.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:16 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:17:14 +0100
Message-ID: <20261221091714.179629-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/lua-lsdbus: bump to version 1.0.0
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

now depends on luaexpat instead of mxml

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/lua-lsdbus/Config.in       | 2 +-
 package/lua-lsdbus/lua-lsdbus.hash | 2 +-
 package/lua-lsdbus/lua-lsdbus.mk   | 6 ++++--
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/package/lua-lsdbus/Config.in b/package/lua-lsdbus/Config.in
index f4eda20d6..d6be23bae 100644
--- a/package/lua-lsdbus/Config.in
+++ b/package/lua-lsdbus/Config.in
@@ -1,7 +1,7 @@
 config BR2_PACKAGE_LUA_LSDBUS
 	bool "lua-lsdbus"
 	depends on BR2_PACKAGE_SYSTEMD
-	select BR2_PACKAGE_MXML
+	select BR2_PACKAGE_LUAEXPAT # runtime
 	select BR2_PACKAGE_LUA_COMPAT53 if BR2_PACKAGE_LUAINTERPRETER_ABI_VERSION_5_1
 	help
 	  Lua D-Bus bindings based on sd-bus and sd-event
diff --git a/package/lua-lsdbus/lua-lsdbus.hash b/package/lua-lsdbus/lua-lsdbus.hash
index 430d2c0d5..c649f485f 100644
--- a/package/lua-lsdbus/lua-lsdbus.hash
+++ b/package/lua-lsdbus/lua-lsdbus.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  8315e02c6bdf92bf02c3ed600d12b0eb24cca20c56207a67698e18ee3c51e3f5  lua-lsdbus-0.9.0.tar.gz
+sha256  d8b1ff873f00b62670388f3a17c232de5c0bd2b5d74786142d0406a7943f4d3f  lua-lsdbus-1.0.0.tar.gz
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  COPYING
diff --git a/package/lua-lsdbus/lua-lsdbus.mk b/package/lua-lsdbus/lua-lsdbus.mk
index 9c58ee930..bf5213195 100644
--- a/package/lua-lsdbus/lua-lsdbus.mk
+++ b/package/lua-lsdbus/lua-lsdbus.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-LUA_LSDBUS_VERSION = 0.9.0
+LUA_LSDBUS_VERSION = 1.0.0
 LUA_LSDBUS_SITE = $(call github,kmarkus,lsdbus,$(LUA_LSDBUS_VERSION))
-LUA_LSDBUS_DEPENDENCIES = luainterpreter mxml systemd
+LUA_LSDBUS_DEPENDENCIES = luainterpreter systemd
 LUA_LSDBUS_LICENSE = LGPL-2.1
 LUA_LSDBUS_LICENSE_FILES = COPYING
 
@@ -14,4 +14,6 @@ ifeq ($(BR2_PACKAGE_LUA_COMPAT53),y)
 LUA_LSDBUS_DEPENDENCIES += lua-compat53
 endif
 
+LUA_LSDBUS_CONF_OPTS = -DUSE_MXML=OFF -DUSE_EXPAT=ON -DLSDBUS_VERSION=$(LUA_LSDBUS_VERSION)
+
 $(eval $(cmake-package))
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
