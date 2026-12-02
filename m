Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D0F606A31A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 09:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sj+k+M5A;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=openpixelsystems.org header.i=@openpixelsystems.org header.a=rsa-sha256 header.s=google header.b=FoBxOPMj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4319B606F5;
	Wed,  2 Dec 2026 09:12:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P2Yjn5Zbk6vC; Wed,  2 Dec 2026 09:12:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9A0E8606B6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796202762;
	b=W3Zcbd/xnbgAO38u1uvYYG0RgEbGJnr3yMqF56uFJjFZbb6oti4u2D+AanwNT4kJ8TdY
	 Gc+x7YyHrxFYMbjABZhQltS1nbHeFAIiR3HxvIOY2tjjyA8vG2H7HvdCsLeZyey1K+T5O
	 IvkSeWLeANVH75+pCT3P9ZAWGx2ed4pPmY5yR1uCyEHG93EXciT3pTF1anPWHO8qNEX29
	 VY4fhrhFF+jtwkg9lzpIKtLmPSPqNuR6FKpkiXna9G3H7st9SvofhIZOCSS8ovgAOWAPb
	 WI5DAi8175qXnWWVql51Bi3MgFoVkA1BehuGHEIlrQtkQ6jNTEQpn/uYUciK4dx3dcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796202762;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=zoN69+q/42We+uxkyWkPsDhCZy2tHcjMxR2/LG6eqz8=;
	b=SoLLpS3BbrlrWXm1nXHI9KuxtLuroJor69i60PrYKpMs87aNI6VFul4S7kdwJNkb2Pty
	 UeSjHEzSgR+SGJVedM4gkLTJd1plHeGgREhkyIdst71CEqZfVJkDs1O+wqC7HyNu+NLFg
	 UC8izNO/GZ8rT5ufAMwuoZJMp67Lx7PCTHB5eT3yC8ZTmZyEE3RxyHpkNvDUCbdKZjUkZ
	 +SCOGkYLnFRiCDgZcYMJBhD+tMonLGLR5FjZ47+2uQMP9XijLBjDLkl/PVcsnzU13Tu+R
	 z6Nafb1DO9zNJABRc8fnlXeGQ9wW28e7wlFJNKMmiumgb1Sk/WBWLy0RuEgtUGM0iuA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796202762;
	bh=zoN69+q/42We+uxkyWkPsDhCZy2tHcjMxR2/LG6eqz8=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sj+k+M5AkcH5gmIgj3LVy456duqTGZGDZZv/NDf2d20TWyG3P+4p1X+SEzgaofG5k
	 s2ncXJusJJw9rmKYdHgJrJkxLTx5yQa0v8H+jFFlnh9zV8bhnEEj8iBxbmXTfRDoDl
	 nh3YbK3oPDa55YpPKNK4h8FlQf+qaDvyYsR5IX2/4izkLQvfnWqdug6i/cL9BKZ29d
	 PioBSSykHSM25jWLIyDdOuuiE4Lp6x7go41JAT9aQbNxwVY2x+DvgK7qBH+8m7dNbe
	 3FPahLGV2Qdgk8xwxFJapuBT04bl9lRBGp0hjVTxiw2QpCc8DxAL/4BuE0IJTmpfml
	 TP3TgLB2ukBDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A0E8606B6;
	Wed,  2 Dec 2026 09:12:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D2FCF427
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 09:12:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B933A406BB
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 09:12:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cx0Ve09knrej for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 09:12:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 585B04061A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=bram.vlerick@openpixelsystems.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=openpixelsystems.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=openpixelsystems.org header.i=@openpixelsystems.org
 header.a=rsa-sha256 header.s=google header.b=FoBxOPMj
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 585B04061A
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 09:12:34 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so11705753f8f.0
 for <buildroot@buildroot.org>; Wed, 02 Dec 2026 01:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openpixelsystems.org; s=google; t=1796202753; x=1796807553;
 darn=buildroot.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eLXqFxjPXAra2NrsPnZJwXdSIytWEFlGmthB5b50QFI=;
 b=FoBxOPMjodPK7keyFLv+JVeKNa4BLXEzU0FKfWRkXOL6oLHoNV4ubntG8RrKmtCQwj
 OAF918p7nE0evFkO96kmTYsdIytfQ2GVhKbcwcxqKuluo5uzGVHlAMFO2ooTVD3pQjVA
 DqKMj4dXTZPaWUT7s0Z+FTAle51ZLy1b41GF/KqDFiz3AXnFTSZ9oY/1kLVIqqKrnPXz
 +TJDnplB1XzE05MXJeUj7sZ6jnZK1Zdz0YHuFcu9TpHZHZLh2P4Q3Bv54CHWru7pNmM/
 CdLIMHfHyoDRJ0ZP9ddg0+En7ynApEkse2oCSBoEjqgni4GTrWX2Z+P9WWRboXfSM3df
 XhQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796202753; x=1796807553;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eLXqFxjPXAra2NrsPnZJwXdSIytWEFlGmthB5b50QFI=;
 b=LLIqrsKDMQPdKY6OgHOfEtSRkEIE7YRvEOkN23pi2rPfmkkXDUG+4z86sqoehlbpaU
 YQ3YZdo0dy4RQ74GdXn6p1UzMQCDIP3yo3psQoBpOmFVUls8c0Sv0KXHIoK5/XV4YeWw
 uxUVboHfYRVX9OR4kCVvCNs1SbrI1iKBZXlSfFyHv3RUzI3VFUauirJOjqHA2uVVlID5
 aBTYgGKtbPC+0FVzV1Ao+qJXvJWFnvyBLAQsvkzV0/YhjX9JTkwxTv//d/M+ewhO3zt8
 ITokx5u5+04WocZS0RPNirTFoZJgtf1L0nTQPegLCuTRs/zj3zOucWZCG9Su3FWjTyuT
 Pe+w==
X-Gm-Message-State: APuU4Z+e8PMu33Fh++oj+wYG8xgn2z4qGH1BDup22xqvkGUKmkNy9OYI
 fvQQAOKprCKRk8cYDFartUg1V4ufbx7qKFFanYBQCHXEYEuWQk5cPhOE62tpe5liBDc=
X-Gm-Gg: AZFdTZeeXImykwz7Z9JwsE/9MwjYlK2jOnol3ttfvQRPDbucuX6BJtLXu0oa8EV625I
 flZPEgVcpePbJdJ08qKncRoUBut8IhC5mVTv6dFtP9PjHtMyiGzmKo7uo6PAsGDhx8T/w2HjLqI
 ZGoJfIp7FpRDlKlip5u16hQWxCUsHus57XiKjq6DaO2xhOkmhFGG2QZ8hMH53b5PjD/i5b5M7z2
 gWPVbm8BeU9af6PXhBPO14gLu1Bh/SqPmJBH53SyQ8jWx85RTPFGPVaHWTnIqRQ+FnqmRq3h/vs
 20Uw4H7VOELblJSCJYN4DuOcMYPYwaubraeungP46XSOT1995MHINJq+rmqAYcwlavIda5qPPBT
 XDLzLiIJNSLWeqrlj2+9qFtoioVOAcCzdnmQTdDJvlAQnmLJ0WQA3VdCLjgI0QAT+8hXfKjZ85K
 76oOaXgUniLmoOHh1wh4Re3ZqMak9Q2cIywje9JiZ3vZWdRNaOndBUJhDnHTwhGOg0RzCMbQTOM
 PgU0D72aqLa6kASevnpfYxGUCeFD88JlgsX9snutT5232MScBK7OZ5Ot66HU97MX7BQoO02lSxI
 oJz1eWhdSpyLpfxYk/5UYLYfmiMS9BxaLX2Bq8SqKjXInYT2j4CzZLj5sE4i6BjbZfUxnZFFFpt
 +G8DiwK/2URe2ob3jvSz64bUSdXo4sXqZ8xhLCHRNijcPKYPP/k17ZH0oiHnuhV8vW2HW7AGko9
 vx+EClzR8VYFV4hbrmssNJsZhrD0DN37nausu2FxxjhTxVnVjILilh24ofMyJVjBBfhT6NdHDeL
 SZuARE14MyiFw+Y6dbj+luLLLUXm6G1Zo7jcy7K2UDvzGU6a/gGo0iQdlREOPIkvIdYtY4U5TSp
 +Zvyq5+LIgX5J71cqXfKQc/CD/055gVfHJiMQ/3zSBy8q9NWY7v+97Y4PSi5
X-Received: by 2002:a5d:6f0c:0:b0:48d:db77:d124 with SMTP id
 ffacd0b85a97d-4abad5ac893mr73802316f8f.6.1796202752939; 
 Wed, 02 Dec 2026 01:12:32 -0800 (PST)
Received: from argon.opsys.be (253.124-78-194.adsl-static.isp.belgacom.be.
 [194.78.124.253]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cd29a369c1sm1888655f8f.57.2026.12.02.01.12.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:12:32 -0800 (PST)
From: Bram Vlerick <bram.vlerick@openpixelsystems.org>
Date: Wed, 02 Dec 2026 10:12:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-firewalld-drop-conflicting-patch-v1-1-e357ef5e1005@openpixelsystems.org>
X-B4-Tracking: v=1; b=H4sIAPngD2sC/yXNywrCMBCF4Vcps3agKcXbq4iLcTJpR0ISkqiF0
 ndv1M2Bb/OfFYpklQLXboUsby0aQ4M5dMAzhUlQbTMM/XA0bdBplg95b9HmmJBjcF65apgwUeU
 Z6WxGoZOM/YWgZVIWp8vv4nb/u7weT+H67cK27aMrNjmEAAAA
X-Change-ID: 20261202-firewalld-drop-conflicting-patch-a814ea7e409a
To: buildroot@buildroot.org
Cc: Joachim Wiberg <troglobit@gmail.com>, 
 Bram Vlerick <bram.vlerick@openpixelsystems.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3307;
 i=bram.vlerick@openpixelsystems.org; h=from:subject:message-id;
 bh=KGa2V7QngkrTA5laTKWde3sb/bNB7vfmZOGsnWNqbYI=;
 b=owEBiQJ2/ZANAwAIAd6tmkew/Z03AcsmYgBrD+D+5xhC9cF1nSnTBGVLJlwUslLxNR0SrSB1R
 iQkP+4qrFaJAk8EAAEIADkWIQTzNzLrMhPFwtdXzrPerZpHsP2dNwUCaw/g/hsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQ3q2aR7D9nTcwOg//ShZ44NMTbfhMXLmmt13qCAfa8UY/BXy
 /+U8uklXtHyZklH2pHLxqzhCnKRayUdI4YQ9xiUBbMIZD3uAk3PwZtwHbrqkXLri0WEKm+fc5uz
 RxpcFngKvmtvHbt1kXJRO234VAJ7OxsOqbM/1tNIC8yGy0gQw2KI1d1aI2BhnpEUgPDSZR90iY0
 9qMe1RgA4TbtecJb8003Xy5sh1lBDbx0O7Lgz9tpFkLRcHyUpEms6iRPvy073PtLcpe4K6Bz0rk
 2dvHR0k2KAWQTKAceGpKVe1gbrZ9V3JZdex5HqCkS8kvXn6NjMyNrBCD2BteOvPG4MvDBluSUjq
 Qr80fALuPceaB9kpcYSOU4oPbguDbWInjSwL6+WDruKbUInPY25CA8VMTzk74VIykMMHGhF1j1M
 vYQtTk5U4u/NUISJ47MjWCTJSDCHGNe2os8FHfUZiN/LRM0h8mVp5Ni5qRbIgzUsemPJ30QQjI5
 bbu8H2br+NZTXYnYV6+iSFoyuvMMpiqP6DX7+UalCEu0GVm62sk7N+aVp4fTf6tyaaf6d54pMdw
 QqupYm6WfU/CYZazK1cz99jrkHLkTxFNpyBO4CbhALe8oZUFoVjIg0K+kWJvTAAyIhdc8FwSgUL
 JNlBHiEbxfSVcdh0Omh/C+2aHBLSBL7MHuKZssv++iwSwkDou+y4=
X-Developer-Key: i=bram.vlerick@openpixelsystems.org; a=openpgp;
 fpr=F33732EB3213C5C2D757CEB3DEAD9A47B0FD9D37
Subject: [Buildroot] [PATCH 2026.08.x] package/firewalld: drop fix policy
 patch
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,T_SPF_PERMERROR,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 2026.08.x branch includes v2.4.3 of firewalld, applying
0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch
to this version results in the following error:

  >>> firewalld 2.4.3 Patching
  Applying 0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch using patch:
  patching file src/firewall/server/firewalld.py
  Hunk #1 FAILED at 946.
  Hunk #2 FAILED at 970.
  2 out of 2 hunks FAILED -- saving rejects to file src/firewall/server/firewalld.py.rej

Release v2.4.3 of firewalld already includes commit
8cb2dedc0ec7 ("fix(policy): use PK_ACTION_CONFIG for set{ZoneSettings2,PolicySettings}")
which fixes CVE2026-4948.

Therefor, this patch can be safely dropped.

Signed-off-by: Bram Vlerick <bram.vlerick@openpixelsystems.org>
---
 ...use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch | 41 ----------------------
 1 file changed, 41 deletions(-)

diff --git a/package/firewalld/0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch b/package/firewalld/0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch
deleted file mode 100644
index b875e69903..0000000000
--- a/package/firewalld/0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 511a305c504e4c0928eda670598528309da3436d Mon Sep 17 00:00:00 2001
-From: Sizhe Zhao <prc.zhao@outlook.com>
-Date: Tue, 31 Mar 2026 20:46:50 +0800
-Subject: [PATCH] fix(policy): use PK_ACTION_CONFIG for
- set{ZoneSettings2,PolicySettings}
-
-Reference: https://access.redhat.com/security/cve/cve-2026-4948
-
-Upstream: https://github.com/firewalld/firewalld/commit/5fb3914ad830feff6cb2b0670457c60a323c6c6c
-CVE: CVE-2026-4948
-[Joachim: backport to 2.0.2]
-Signed-off-by: Joachim Wiberg <troglobit@gmail.com>
----
- src/firewall/server/firewalld.py | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/firewall/server/firewalld.py b/src/firewall/server/firewalld.py
-index be53fbab..ceaa4322 100644
---- a/src/firewall/server/firewalld.py
-+++ b/src/firewall/server/firewalld.py
-@@ -946,7 +946,7 @@ class FirewallD(DbusServiceObject):
-         log.debug1("getZoneSettings2(%s)", zone)
-         return self.fw.zone.get_config_with_settings_dict(zone)
- 
--    @dbus_polkit_require_auth(config.dbus.PK_ACTION_CONFIG_INFO)
-+    @dbus_polkit_require_auth(config.dbus.PK_ACTION_CONFIG)
-     @dbus_service_method(config.dbus.DBUS_INTERFACE_ZONE, in_signature='sa{sv}')
-     @dbus_handle_exceptions
-     def setZoneSettings2(self, zone, settings, sender=None):
-@@ -970,7 +970,7 @@ class FirewallD(DbusServiceObject):
-         log.debug1("policy.getPolicySettings(%s)", policy)
-         return self.fw.policy.get_config_with_settings_dict(policy)
- 
--    @dbus_polkit_require_auth(config.dbus.PK_ACTION_CONFIG_INFO)
-+    @dbus_polkit_require_auth(config.dbus.PK_ACTION_CONFIG)
-     @dbus_service_method(config.dbus.DBUS_INTERFACE_POLICY, in_signature='sa{sv}')
-     @dbus_handle_exceptions
-     def setPolicySettings(self, policy, settings, sender=None):
--- 
-2.43.0
-

---
base-commit: 565415bba5810f1cd73743574de521a7e2e9cf49
change-id: 20261202-firewalld-drop-conflicting-patch-a814ea7e409a

Best regards,
--  
Bram Vlerick <bram.vlerick@openpixelsystems.org>

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
