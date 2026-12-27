Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD5C606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OBFS3DgC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rblLBuNL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F283405E8;
	Sun, 27 Dec 2026 14:08:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4J1RlXZbzF85; Sun, 27 Dec 2026 14:08:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 228D540581
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380507;
	b=cOoCaYhc8nvMxcJrHLQpZQ2jRYdTURKiQYP2ws0fv6TnapcotNhdXD79edfbSf/ubdYT
	 U+N5dOjTRt+zlrSPh3u/PEFK9sVE/byFl0HL8pHLPdEpiKJ62f0i8zehlxgu6yNHH3u32
	 Kmapq/iiUNF0VnxzUFBw3tYEfVyL8QBH2Sk3I0yzm/yzIO3pBjvrBjH3HTibA/fcOylCQ
	 fITHos9ZTP5qWv2khPOT+Cbp5epv7bD+qGYxHE5roFdX90aVxaWxjG5Mmi/5TZQtjUGKv
	 gtlPGWH06jsbcuh/gZZYRObhMgxYVobl1XuItXWczEM0sB8ymyTlFENYBnuTMHsSm5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380507;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZNiW1Rk3BJBIuGJ3LIAEauRuAgWMW3KkcEZLGOGCmtg=;
	b=aBsKuNOQVj9gwxvJo8Oe22keLjP89PIl0xSIII+dcs5XLLOQp5xjGtyjslitVgA+955x
	 fCsuSn6/yyCxyaL+5LkjeRQI1nW4RqDDGknRUYE0wlNki8YdZJNibZKbylNr1gvxLRJ0z
	 Le6x9dgzrgLrhUw9MZAj42nJCDrG+dlxY9IS9wR2WnZ60rqxsG+GuCoJXHvq1zRYKerNY
	 aiRyvyGWpIvo6UgAatPYisQVaV1Kko59AdqmLfYQ4OHdOuzWHMfEq0g4HdCEFUuy4RmyM
	 mad4eG0XHAB2RWQHWrSp4n6412Iz1ZCWBCM0EBkqRfcuutlmMlRL5z47Lqtt9yZV9cw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380507;
	bh=ZNiW1Rk3BJBIuGJ3LIAEauRuAgWMW3KkcEZLGOGCmtg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OBFS3DgCKN3JFSevJHMd8ERI9lGTIhyiNeepg/3Y9143sVwgDE+Dt6oy8kp6c3r5x
	 Gnab4sNfozWkUO7ERCgHQKoLcSHk3+KCSU+WmG9RO4EVXeVD0HrLrIKsWBOHzN5bFv
	 4ilzzuJjRogxcU0Y+JPZ882WXKxNTG1BSHYIoFbFDDi735YnKtGD3Pkl0OgvKiAJAB
	 JtesHMirBDOMRiJP0J3Nw/EUUVSTX8egZW2Aa9vJKt1kGnbHqdGloyQ9QeJ6M8+6Xn
	 k8gw/RQDnhZJN+/HJV8IaaCydD0KivD1N5VboKAFA0enWXOtIOWmggG+uQrkw1Zii3
	 mBMRDbcD/TkEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 228D540581;
	Sun, 27 Dec 2026 14:08:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C2DD3A66
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A96C380849
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vz0T_S3dLq4Z for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C11A980848
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=rblLBuNL
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C11A980848
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:22 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so2929983f8f.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380501; x=1798985301;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J0XzJlbFSFzqCsJ4uUjpa1nGwa5DG2ToBlCnB250DpI=;
 b=rblLBuNLXHdWn+nHDDpc1tsaJ32H0ZsTT5qUcx5FGEZ1Td7MXR1y+5Vl7Q2VOOT9nb
 FyzZ1qEYa5VquFQGwY0BbFnXhQY/1lS0WWHY0z8eN8d/rtvlJtbsSgw12955rrXKVKW2
 puy8xYubCcTURdzck0qU5WLldi8R6mC2ZrLvw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380501; x=1798985301;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J0XzJlbFSFzqCsJ4uUjpa1nGwa5DG2ToBlCnB250DpI=;
 b=MTN2EWokqW0A4bUN7KVcTVjFJTYzQy2XMJSd2sM4rOio9KXGGUdgyf0Y7KMQm64IoH
 258GVQw+vQapVjtwdGAu3zRIe+eSoTfUEaadOCWF4fFSTBaus4iUw1buO84YPuR7Sfcl
 efQmVw3N+s9DR+76orHeaSfGkgEk7GQIhiP0ZxB51zovpSajqadbzUAjCXl9eVUN7jZS
 j6V6yJieE7ANQl18l18jzLnjxudjEFSbz9gsiNssWCVlD03wOYP20Dt/cbC8y9Hawy0n
 K2aoCgHgLf5uYgjd554bCo/76FUS5N3Kgp4uJyKP4zTSJWSUnZk2ZfFnhNOOp6MpgsTn
 4Ihg==
X-Gm-Message-State: AB4q+uENpZDf56bKha82eUmYxe8/cuVz4GzkMVk19g8HSE+BJdHjxXDM
 cPsSO0oDHCmuYNbHlu/wAMWbaQfJYuMSw27vbrGw78Adf8l8Up4L4GUVLrQVa0dLOOW+AxDBMB3
 O6IRcy/E=
X-Gm-Gg: AZFdTZfcQyOcmj8CwXE3fdgJqXde497LOdHX9kM/FV1/b7HLMtJpMxR0dMYXzxIWcGP
 WSZHkc1Nqv5k8ft+AvkN4HMYR8pogDLQc3YKhUTupbf1P5p1uV+7VXixR2r7P0SAxkOBFa0SGqE
 ZC5n5jHu4JrwCvpnsfH+NcW0xTRglHITRkCS0DUgVkdFEMJqCbscoTJYMSYbpIi0/UU1sAImZaL
 MM/roi+VvqI1P9X75yLz9qMnuho6sof0ngGfn/itCzaYa+Uf+s4lFQv1sgUFX4NEPFvykORIYFB
 MSIuxNg4jOAbzX2p62OxAyqd1UPGK32DY/5xu+63qWaoCA//qKsJCmJ/Qeswc+8deh46ehHIA/f
 RHPA7sC+f6wACl0zKG9sYDmZ5R13lZ3skWqcOU9pvjSeUoy1pCNpeNpxYj2cmKLRh+MAjdtpk3k
 qZ/+nnad0Q/0JqGTilGvR3s/LJqqDFsr53RJNb7QQ3LcMIldhEy0A9nn+tIFSnhbp27hWuQEs9/
 5EN74abaxsxLc30Zumo1h1p0zRwXi+3zBKj0/qBLzHSHoJoX5pJtW3PysNS/T/EIL5BwuCC1PFu
 qKWdlzo7K993+T09DRcfSlElCsGVdoEHnVvecWCZH8W5n1PNIAv01c+aIt9Q02f1e7pHBwSArI0
 fKII6X1gktt1Z7TXmYaEj2FYswULnQZwea4tVHXQhWh1s6Qez6TkPRj2jY6YuX452WJka5Cyenh
 8=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id
 5b1f17b1804b1-4bdcf8ab6c0mr296117735e9.13.1798380500883; 
 Sun, 27 Dec 2026 06:08:20 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:20 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>,
 "Yann E. Morin" <yann.morin.1998@free.fr>
Date: Sun, 27 Dec 2026 15:07:37 +0100
Message-ID: <20261227140751.651369-12-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 11/24] package/pkg-generic.mk: separate local
 packages from overrides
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borrow the idea from Yann E. Morin's yem/br-cache branch: stop
implementing SITE_METHOD=local packages by assigning their source to
OVERRIDE_SRCDIR. Local packages use _SITE as their rsync source, while
OVERRIDE_SRCDIR remains reserved for actual user overrides. This lets
sstate-cache distinguish cacheable local packages from uncacheable
overrides.

Update rsync source and exclusion handling and the rebuild stamp cleanup
to cover both local and overridden packages.

Assisted-By: LLM
Suggested-by: Yann E. Morin <yann.morin.1998@free.fr>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 package/pkg-generic.mk | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index 1c6a7bd022..e9c7dc0338 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -556,7 +556,7 @@ $(BUILD_DIR)/%/.stamp_rsynced:
 	@mkdir -p $(@D)
 	$(foreach hook,$($(PKG)_PRE_RSYNC_HOOKS),$(call $(hook))$(sep))
 	@test -d $(SRCDIR) || (echo "ERROR: $(SRCDIR) does not exist" ; exit 1)
-	rsync -au --chmod=u=rwX,go=rX $($(PKG)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS) $(RSYNC_VCS_EXCLUSIONS) $(call qstrip,$(SRCDIR))/ $(@D)
+	rsync -au --chmod=u=rwX,go=rX $(RSYNC_EXCLUSIONS) $(RSYNC_VCS_EXCLUSIONS) $(call qstrip,$(SRCDIR))/ $(@D)
 	$(foreach hook,$($(PKG)_POST_RSYNC_HOOKS),$(call $(hook))$(sep))
 	@$(call step_end,rsync)
 	$(Q)touch $@
@@ -972,10 +972,7 @@ ifneq ($$($(2)_GIT_SUBMODULES),)
 endif
 
 ifeq ($$($(2)_SITE_METHOD),local)
-ifeq ($$($(2)_OVERRIDE_SRCDIR),)
-$(2)_OVERRIDE_SRCDIR = $$($(2)_SITE)
-endif
-ifeq ($$($(2)_OVERRIDE_SRCDIR),)
+ifeq ($$($(2)_SITE),)
 $$(error $(1) has local site method, but `$(2)_SITE` is not defined)
 endif
 endif
@@ -1290,8 +1287,9 @@ $$($(2)_TARGET_CONFIGURE):	| $$($(2)_FINAL_DEPENDENCIES)
 $$($(2)_TARGET_SOURCE) $$($(2)_TARGET_RSYNC): | prepare
 $$($(2)_TARGET_SOURCE) $$($(2)_TARGET_RSYNC): | dependencies
 
-ifeq ($$($(2)_OVERRIDE_SRCDIR),)
-# In the normal case (no package override), the sequence of steps is
+ifeq ($$(filter local,$$($(2)_SITE_METHOD))$$($(2)_OVERRIDE_SRCDIR),)
+# In the normal case (non-local package, non-overridden package),
+# the sequence of steps is:
 #  source, by downloading
 #  depends
 #  extract
@@ -1311,11 +1309,7 @@ $$($(2)_TARGET_EXTRACT): | $$($(2)_FINAL_EXTRACT_DEPENDENCIES)
 ifeq ($$(BR2_SSTATE_CACHE),y)
 $(1)-sstate-checked:		$$($(2)_TARGET_SSTATE_CHECKED)
 $$($(2)_TARGET_SSTATE_CHECKED): | $$(patsubst %,%-sstate-checked,$$($(2)_FINAL_RECURSIVE_DEPENDENCIES))
-ifeq ($$($(2)_OVERRIDE_SRCDIR),)
 $$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_SOURCE)
-else
-$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_RSYNC)
-endif
 $$($(2)_TARGET_EXTRACT):	$$($(2)_TARGET_SSTATE_CHECKED)
 $$($(2)_TARGET_CONFIGURE):	$$($(2)_TARGET_SSTATE_CHECKED)
 endif
@@ -1341,7 +1335,7 @@ $(1)-external-deps:
 		echo `basename $$$$p` ; \
 	done
 else
-# In the package override case, the sequence of steps
+# In the local or overridden package case, the sequence of steps is:
 #  source, by rsyncing
 #  depends
 #  configure
@@ -1411,7 +1405,7 @@ $(1)-all-legal-info:	$$(foreach p,$$($(2)_FINAL_ALL_DEPENDENCIES),$$(p)-all-lega
 $(1)-dirclean:		$$($(2)_TARGET_DIRCLEAN)
 
 $(1)-clean-for-reinstall:
-ifneq ($$($(2)_OVERRIDE_SRCDIR),)
+ifneq ($$(filter local,$$($(2)_SITE_METHOD))$$($(2)_OVERRIDE_SRCDIR),)
 			rm -f $$($(2)_TARGET_RSYNC)
 endif
 			rm -f $$($(2)_TARGET_INSTALL)
@@ -1443,7 +1437,8 @@ $$($(2)_TARGET_INSTALL_HOST):		PKG=$(2)
 $$($(2)_TARGET_BUILD):			PKG=$(2)
 $$($(2)_TARGET_CONFIGURE):		PKG=$(2)
 $$($(2)_TARGET_CONFIGURE):		NAME=$(1)
-$$($(2)_TARGET_RSYNC):			SRCDIR=$$($(2)_OVERRIDE_SRCDIR)
+$$($(2)_TARGET_RSYNC):			SRCDIR=$$(or $$($(2)_OVERRIDE_SRCDIR),$$(call qstrip,$$($(2)_SITE)))
+$$($(2)_TARGET_RSYNC):			RSYNC_EXCLUSIONS=$$(if $$($(2)_OVERRIDE_SRCDIR),$$($(2)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS))
 $$($(2)_TARGET_RSYNC):			PKG=$(2)
 $$($(2)_TARGET_PATCH):			PKG=$(2)
 $$($(2)_TARGET_EXTRACT):		PKG=$(2)
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
