Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC9C606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CowFJItQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8YTUlx6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20128808A8;
	Sun, 27 Dec 2026 22:49:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UmKqJO3QgzVl; Sun, 27 Dec 2026 22:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 32E5580897
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798411750;
	b=APGLK4WXjfCBp8Y8KbsPb7o8dPXA/VGTk6efl8fp/UWUzUb5/hq9izTUYP/jKyYKgiyg
	 4FwHjW03GCPdVQYsrinTLn2wNXoTXgtapPAnekqJdidcVqsk9uYGDiYJipSKSeu58lvN1
	 mHZF3pP8fQ6TVrwX9ToD5adsRrt/Y6cFaAm4VDkHbUlBFf3LUS9NTQWYwQsZDzXNBrfcu
	 TB9TATtwL2rbevPM8zKP51c8MUV2PgqHue6EVxzIxwbYvOa2ZIHNB80Ik7Qw+5wl4N+Rh
	 bHBg+9vKULE9rPDJJf4H90VSGc9mKaDCkCW+4u2QeJdSVMb3vlZp81krui+t7YCMNGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798411750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NjqP8rc6MyzdN/5oMnF7cUKTJdIzpUeJOcArj7rsZrM=;
	b=rf/1p8hSEGQ9YmrParFK0aQoCy1PnkY8f8GbH922RT49moyQLfzoqo5PsUXAKNj6gIr9
	 zNMbeq7R9ShQM+FH2WPHB7Cza4F8QCqhMQM142au5LFbMNWQ4t0jzHNIvIMZaUYD1HOlX
	 CN1yBJG8gCC4uZvaq4RDFKFnDu8G/Xuc/12D3UxtQea1KXbGgnD7KCKusb0aKESJs8Wzm
	 36kXweF/TCUKHh9QktMbyTTQ0tTfup4rhtw61SUPfk9m6kjLepjXN8t6qOHhqo+J9s2lb
	 XXHfDq+PTjwKDT1J55x2Yh4IBLU2f16BE0sGWP1l2/5PlaSsLqRzLvy3A5uBPMMkNPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798411750;
	bh=NjqP8rc6MyzdN/5oMnF7cUKTJdIzpUeJOcArj7rsZrM=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CowFJItQhigLGnHwpOXb3RWpGqzpNhjmuaAaKDU5FoZxPP2fQW+xd+ywabIeTRMoR
	 yS7v7sAKBQoU2ibIfIuAJinijH7Tsi0XtOokjo8aV3dm28s2pRrdUmvJZEiCFYYbLp
	 Cq3ObzMJMpNXWYT/F+rE4EzAJmEzDBC/BKTrlYYFo/HZ5BxyUIZu3fT3qBYpbTwC+r
	 op40E9XJFO/diVf12/Nyjo4rLybK/WPPGykEnc/x7rNoR/QwM8wZAHd09mNqraIujN
	 3jpcxJL1cSqcM0zPomYO+faKqXSdskHzQ/WtQvyeVLqOtDTMoi04Bc2wX+OssqE1Yd
	 JllBHz4pVvxlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32E5580897;
	Sun, 27 Dec 2026 22:49:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9535943
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:49:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7B1EB605F1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 95v8rw8zYaLm for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:49:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A834C605ED
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=z8YTUlx6
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A834C605ED
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:49:06 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-72fdbc0d8d6so1595218eaf.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798411746; x=1799016546; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5kJEXw2kyvXLTFnXEzEB5aLiSoPfOzM4EaUNnD9PzUw=;
 b=z8YTUlx6zid1pZfCVzlKeLFR/efpJyBlQGeZS5oFP14lRPS7bC8u+tLdmZUmklXcps
 I7mgOGp5Hum/blsOjmkAvCkerFRAzZXSF1yKdOVwbL1BKOJtM6GK4m6P8U9qurGPvM1o
 yA8Juh7XbNTFqIgbBoltlu1+SZoV3czKH8rDNY4XgORb4Ofd1b/pL3Et2SsbLSPQOyxj
 mrmnYwAid+wqMw5+dRYrey19ThfM5dev5ss8yMJGfu7YzjezEUX7et0vlj5UcJPq781F
 CVV8SFaHxOFmWfGCig81S1AkkSmhG/dB0jVOQvXknXGC9sL749LpOZW8+PYNvNCnpP+N
 yfng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798411746; x=1799016546;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5kJEXw2kyvXLTFnXEzEB5aLiSoPfOzM4EaUNnD9PzUw=;
 b=iwCvULtKdPC3gYBLmhIpcOkXTRvwEzmmUdNhZ7akKH0gJt2r1Bs5HhLJU/qq9cgctM
 oina/tlJRWaCmYe6teDYS1tXkYNowL0zxA4K6polkuVBipYQ80sv+QT6JZGYqRg8lQHe
 NZOwFH7ETTvrI8VrRaBtN84P9rCiizC0S5VCcsF+dqiqbkis+7DplueYrKwb6FGrnPFC
 utK5eJ9QXV8/ymrpx2JN5ZoEGOO94j6CLOidkliPqGcmFJhxR+XewFujjuGX7jxk1Rer
 m6ePwMGJLB4z/HOWOIdroGDPrmTXdRcuD49GVjsil2+PbyP+z6cSpkfrqat096oxbUOa
 1NYw==
X-Gm-Message-State: AB4q+uHifSCjd0XAkie7Z7PcnpxA1hPJqLXPXNvzFIaVtREql1jNd+L+
 FDp1Q6b5grF0AwhVPd40mAyIlKF7/sQtgpyWsqaHu7xGHeZs4yw5xyanTsdkdA==
X-Gm-Gg: AZFdTZfrMcfZhhrbl/RfrR1iFbFI7GVG+17aGVyNxXJCNVmpMaghIo6edCxkM6M1fig
 +aw7cstV5xKCXyLS7szIhAevFU+L/tHKtb0/ESlJbHm0DjonE4b7ZaYTqLK39L+Fyi9kR7Wm66P
 rz2RTcwkXLvI7D50/gxKBWD8Ov1WrCWjwm//xdBdr7yRYP2zcZZ0fTQZ21GW6rG+OI5JF4FBUrF
 6vyqZ5l472enGLphqe7Q1pxyX8JnYZYJRl4FarPs+/xjZvfdfem0BVOCybsJFTYa5L8awpSaL85
 1QR95k9BUt4pvlQ6u/nvKv9ds4Hq0VeQa9qsfybaZpPNroeChPlGMYo2ZxtJiFiwjU6jbm2DWAV
 oKG32w0ZfWdmEkXA5V1ECU/Hkba6dp3XI1P4hee10OB0utrwYv5zDwLcdWw9WA9GUFJRcAWCgrr
 j6NZfwJQQ6pdpi+s6gYKYVPbxfRMIxWJ55uVnBUw7wtIYcFk3rOof4ZXLHXtfcM3kz46BXr8ng9
 W7dcUEOsAaLj6y/SwfUDNZNYVqAv1FzOiv7RKW+ojPmn3ZHR4jr/7S0ByZYiod/k+eveHHBvHen
 zDn1ZYLbgPzIKGeYcs9lDvC7NAX/NSyYWQ+/Si41rCWF6xranEZbKVYGOfEpjF1DpBuwR4oeO4j
 CvJSnXLHh8vELLi5ntg6hvmR9EaHEpeQ/ir+D/yLL2xT5anzlLJ6iuG7Itd4S5OlYBU2Kb9CqU5
 Ddqd9QC7cAiumYWT7jrX7JuzOkdzpYHHIQpprXohRaiSyOEXEnViBWBhh43nktAnKUP9/UzM9Bt
 50YlzOotw7HnVi0c4WeR3Dzsg==
X-Received: by 2002:a05:6820:a659:20b0:71b:e3e7:82c8 with SMTP id
 006d021491bc7-73ac5fbd1f3mr9514223eaf.46.1798411746006; 
 Sun, 27 Dec 2026 14:49:06 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5120b71c487sm21957114fac.15.2026.12.27.14.49.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 14:49:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Cc: Francois Perrad <francois.perrad.86@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 27 Dec 2026 15:48:13 -0700
Message-ID: <20261227224813.232717-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 1/1] package/lua: link liblua.so against libm
 and libdl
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The shared library uses math functions and dlopen(), but its link
rule only passes the object files to the compiler. Lua's Makefile
includes -lm and $(MYLIBS) in $(LIBS), but only uses $(LIBS) to link
lua and luac. Adding -lm to LUA_MYLIBS would not affect liblua.so.

Commit ce823a0f5b4c ("package/libinput: bump version to 1.30.1")
exposed this problem by enabling Lua plugins. On x86_64 with glibc
and Lua 5.4.9, "libinput list-devices --help" segfaults because glibc
tries to resolve the IFUNC symbol ceil before relocating libm.

This also affects 2025.02 LTS, even though its libinput does not
use Lua. In a program not linked against libm, calling
dlopen("liblua.so.5.4.8", RTLD_NOW) fails with "undefined symbol: sinh".

Link liblua.so directly with -lm and -ldl. The latter is needed on
systems where dlopen() is provided by a separate library. Avoid using
$(LIBS) as it can also contain line-editing libraries used only by
the Lua interpreter.

Fixes: 46913a2d4f5a ("lua: Migrate to gentargets and improve it")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes v2 -> v3:
  - Rebase on master, replacing Lua 5.3.6 with 5.5.1.
  - Explain why changing LUA_MYLIBS is insufficient, correct the
    libinput command, add a Fixes tag and document the failure on
    2025.02 LTS (Thomas Petazzoni).

Changes v1 -> v2:
  - Rebase the Lua 5.4 change onto 5.4.9.
  - Link only libm and libdl to avoid pulling line-editing libraries
    into liblua.so (Giulio Benetti).
---
 package/lua/5.1.5/0002-shared-libs-for-lua.patch | 2 +-
 package/lua/5.4.9/0002-shared-libs-for-lua.patch | 2 +-
 package/lua/5.5.1/0002-shared-libs-for-lua.patch | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/lua/5.1.5/0002-shared-libs-for-lua.patch b/package/lua/5.1.5/0002-shared-libs-for-lua.patch
index 5ae0756c4c..3bbc6df5c8 100644
--- a/package/lua/5.1.5/0002-shared-libs-for-lua.patch
+++ b/package/lua/5.1.5/0002-shared-libs-for-lua.patch
@@ -64,7 +64,7 @@ Index: b/src/Makefile
  	$(RANLIB) $@
  
 +$(LUA_SO): $(CORE_O) $(LIB_O)
-+	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $?
++	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $? -lm -ldl
 +	ln -fs $@.$(PKG_VERSION) $@
 +
 +ifneq (dynamic,$(BUILDMODE))
diff --git a/package/lua/5.4.9/0002-shared-libs-for-lua.patch b/package/lua/5.4.9/0002-shared-libs-for-lua.patch
index 6115960956..9913677c3a 100644
--- a/package/lua/5.4.9/0002-shared-libs-for-lua.patch
+++ b/package/lua/5.4.9/0002-shared-libs-for-lua.patch
@@ -64,7 +64,7 @@ Index: b/src/Makefile
  	$(RANLIB) $@
  
 +$(LUA_SO): $(CORE_O) $(LIB_O)
-+	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $?
++	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $? -lm -ldl
 +	ln -fs $@.$(PKG_VERSION) $@
 +
 +ifneq (dynamic,$(BUILDMODE))
diff --git a/package/lua/5.5.1/0002-shared-libs-for-lua.patch b/package/lua/5.5.1/0002-shared-libs-for-lua.patch
index 6115960956..9913677c3a 100644
--- a/package/lua/5.5.1/0002-shared-libs-for-lua.patch
+++ b/package/lua/5.5.1/0002-shared-libs-for-lua.patch
@@ -64,7 +64,7 @@ Index: b/src/Makefile
  	$(RANLIB) $@
  
 +$(LUA_SO): $(CORE_O) $(LIB_O)
-+	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $?
++	$(CC) -o $@.$(PKG_VERSION) -shared -Wl,-soname="$@.$(PKG_VERSION)" $? -lm -ldl
 +	ln -fs $@.$(PKG_VERSION) $@
 +
 +ifneq (dynamic,$(BUILDMODE))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
