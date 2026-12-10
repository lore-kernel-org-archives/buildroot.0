Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DD7606A32E
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Gd7bb8eN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/Qjl+oN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 90005811F0;
	Thu, 10 Dec 2026 09:35:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dwiEQN8htCXz; Thu, 10 Dec 2026 09:35:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8D4DD81F67
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796895300;
	b=ECCf/6BA+xGogwUIAy+3R4DOfvGYmZOUQ/RR78hwa/W9ivTzackWIMq+LyIeqd+Y5ZCr
	 tTlqFD+9NfFN3/4uITT82KQGG0jNw5TrzVb8sMeqNkSXfMseArwoDyvG90l482kHP67oW
	 1he5SN/kjnh98KAay7BpepEu3yGlDHZE6gBnJgd5h8CDQZkbR0HkAh6DH2SBA8worTCue
	 MAtyQYfgd9UN0e6LKhVnzNZcEZZgi6ZTIu+0voU8Rz2MvDJBLPPZMw2mp0nM2AVm2oFrT
	 KKblnqAFYmOTK/b+yW8rieu8hqyyP/ugNrF9QB3mR+geprnCYZuaH3N2t1UlA4CZEvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Qrd6NDC7hYlCQe+GyGUaQ3NO0Cxat8jFnFjBI7q+mr0=;
	b=eaCfOGMQzmv3uCuJ1rFcLcZmc8FS1KQXDM8a91849BCn3Fpsfp1bGhOC2Zi0vK9siwlg
	 Y/6Lw3lNsRlXJCoPyvN7MvnHnFu0vtbytkR/A4NQhunr45fRpYWBbWTqC4iHYUoPCtqu8
	 sysQk/FsGvFFXB/JYG2PN6y/Wm73c5GTeVl2ln4KxUrO241GGhT183uRxG8+y0KqvvaZC
	 Wmz4QeRVpgBRyDWCe6nIX5QoyNug9SKu1AbtTvNuuidJe++nHJaMlXvNl4c1tBpE+1IjB
	 8Sek8SBQxrXkwcB5zY4IyHjpJkZv3mV7az8Dc57+t3hRNFC9XUc+uxZoHCVRKBaRe7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/Qjl+oN";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796895300;
	bh=Qrd6NDC7hYlCQe+GyGUaQ3NO0Cxat8jFnFjBI7q+mr0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gd7bb8eNKUdvD1FjkbUE3FKH/gazYYhaDHalubJYfYjHXk4NVhAH9fXV+2rnDtXJ9
	 9zj86VOOY1i2wnayvy6yZCKdzHU/Hia5pW1ut8V0sx4XpacfnBJE4kVeLGUI2w2WsD
	 pyD0DfQjjNa7Ix2lybaA1NM2K1AneWjX3X/ydmaMxRQpMubu2VrPPf+9bEeMjm4yca
	 JKsn1yh1ecvY9a2AoKSm4nlnNx2I8OoYZvXLPP3IpT037F/bqmMrmSUjDdvn+/PI+t
	 5SWtqc6l14dpqbsEDtxPlObgF/Px20FQlyrcBHCvNkG97EQmY+/7zKTi58AOLHV9Yy
	 dZIFWlbtX+W0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D4DD81F67;
	Thu, 10 Dec 2026 09:35:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8535436A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7736781F5B
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qozCyKBLMCdS for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 09:34:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0C1281F5C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=x/Qjl+oN
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A0C1281F5C
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 09:34:55 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so15535875e9.2
 for <buildroot@busybox.net>; Thu, 10 Dec 2026 01:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796895293; x=1797500093; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4cY3qdG0k+aceQcJa7xnBeibEwd1HC3h8j4TE2M70lI=;
 b=x/Qjl+oN8uCQosPIo3unAb7YiL3/rHODG8Nm/2YXyflTl/MPu3RbOdoVZun2jIeJhj
 xTottw8ozaIs0j8dHIJBL/+nWajmplQ3gm/aLy5Uh40qimUchXDSvzf35Vks3wiXut5T
 cFWrAW9thxPJadDpw+6os8arP3JgW+bXmQ3QHsVq+ZXITZh8/Amz2qfrREqrILQtLFoY
 utDmOJI8u1AVqR1UWmKFi/uWlXRU3XHXtSdXV8mzqq53cEMIjaL5mIYeQfeMDoAds9e+
 yGgu39VX40rW8RZYl9QWmQ1B1cB5jaJtAv5lz2cmLptup6H8YLkCOKDVEn0AYI5L0+15
 KjMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796895293; x=1797500093;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4cY3qdG0k+aceQcJa7xnBeibEwd1HC3h8j4TE2M70lI=;
 b=CYEfwtMuVfJrfyuyXnba6LnaWRFctkunSFWdImiMAM+dfSGxjzXkgF302GrK0Bb/a5
 eVDeEVaE2nVS3k3xCPGTCoIfwJAOn+iNsOUro6pAtw9mua2Hb5BH+GNxsAvY9Nig7OPq
 zQG4arhfBrcmPKuJ4EjC+/HvwkcH5do+wYJwC1jZJXFvQZqZCmGdiM1OWzQJ4udqMxbC
 NumdLY6kAxeDHMECk6E/WtrjKrVq0He/mDhZQFHUoPOOZlvhzFS7kxN3zkLKh+LP2WfZ
 UBVHojSvij6uJhpXdAX1abvFlFzFezX0PnBDSV8xXL/hUxVWAUINX8UpJR4YNvDP9e2F
 YcCQ==
X-Gm-Message-State: APuU4Z/VqzNeAFGxIRVIAsNIxa0J9LBrU0AiYlKGZRg/BDEuty6BnHkA
 eo9atNbZ41OW7kaS+aYaOF26FYz4kAeEBVFc/tfuLF6H/old36RvfnjQlTnsJQ==
X-Gm-Gg: AZFdTZdyjKbMuKCOdwoNFmhjk0DpyB4YVqSFG/+36q5U53VIFWVaTFuvBeVty6RSGG5
 vsGmd9N7+W3OWKXuS8oI7g7TtUcN00h6+I24+IM2HpDFwB1N5RgvIqdC5e1EWHD3tcdaG3hN6fC
 7TfyJblVcjJL7H/iFYZ4pV9LXVHexywmHMbjL6b7gwFzUVfl0wzvygc5Z8rCKDyU/ODzozXU7m1
 7YK5s95BCbz6Jbf+ZbtgP9gMWdGyHevUh/YkzXzsb08ydx+UYMu55rewlY62QwZE7j/H8emlTp2
 Q72r5IiL8O5TRHlQE7YV5qjRvt3zmp7Mb6S6A9BL9YKwGO8zckbnB/YNXypKgCRecuTNEbBVpb9
 YO8x+c1k/pjNoO4gBI39U/LOLqhEjr7zXnGUGC+6KbagvoDAHdb+NgbUMqf1kaTsGyq5+R+nqs9
 4g6MjRIOGiJYV1bSzeYKl9UYDdsCDjzHJshafTTbPrhCBR5cPQOTXHLseZK8Nhqq6cuMyyWW3Ly
 cDaN42AEvcf+B5WKP7Z6g8OetkFLMdqS+vOixUe5JL2fSU7FGdG9SMZFiqoOTushc1PAMbZag2c
 4D9kUtEago3SaObYw1oCAYw9zJ7EragNONCw8xkvepn0aq2iubMz6ueEcCde38v+Sk2hmnMs2rc
 C/QBZEbw6
X-Received: by 2002:a05:600c:8b85:b0:4bb:679a:86ee with SMTP id
 5b1f17b1804b1-4bc0ed3100bmr90428975e9.29.1796895293220; 
 Thu, 10 Dec 2026 01:34:53 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d4c7fsm47315005e9.12.2026.12.10.01.34.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:34:52 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 10 Dec 2026 10:34:37 +0100
Message-ID: <20261210093442.2993-3-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210093442.2993-1-francois.perrad.86@gmail.com>
References: <20261210093442.2993-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/6] package/lua-bit32: add support for Lua 5.5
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

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 .../0001-allows-compat53-with-Lua-5.5.patch   | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch

diff --git a/package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch b/package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch
new file mode 100644
index 000000000..db8ec9834
--- /dev/null
+++ b/package/lua-bit32/0001-allows-compat53-with-Lua-5.5.patch
@@ -0,0 +1,31 @@
+From: Francois Perrad <francois.perrad.86@gmail.com>
+Date: Tue, 8 Sep 2026 11:31:42 +0200
+Subject: [PATCH] allows compat53 with Lua 5.5
+
+Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
+---
+ c-api/compat-5.3.h | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/lua-compat-5.3-0.10/c-api/compat-5.3.h b/lua-compat-5.3-0.10/c-api/compat-5.3.h
+index 4f8e58e..64b3a8a 100644
+--- a/lua-compat-5.3-0.10/c-api/compat-5.3.h
++++ b/lua-compat-5.3-0.10/c-api/compat-5.3.h
+@@ -399,11 +399,11 @@ COMPAT53_API void luaL_requiref (lua_State *L, const char *modname,
+ 
+ 
+ /* other Lua versions */
+-#if !defined(LUA_VERSION_NUM) || LUA_VERSION_NUM < 501 || LUA_VERSION_NUM > 504
++#if !defined(LUA_VERSION_NUM) || LUA_VERSION_NUM < 501 || LUA_VERSION_NUM > 505
+ 
+-#  error "unsupported Lua version (i.e. not Lua 5.1, 5.2, 5.3, or 5.4)"
++#  error "unsupported Lua version (i.e. not Lua 5.1, 5.2, 5.3, 5.4, or 5.5)"
+ 
+-#endif /* other Lua versions except 5.1, 5.2, 5.3, and 5.4 */
++#endif /* other Lua versions except 5.1, 5.2, 5.3, 5.4, and 5.5 */
+ 
+ 
+ 
+-- 
+2.43.0
+
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
