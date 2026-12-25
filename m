Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8651606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=o6ihjuyI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EXxxcXHp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88A3560A79;
	Fri, 25 Dec 2026 17:34:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7L_N9qgfKuVW; Fri, 25 Dec 2026 17:34:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 04FE160A97
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220083;
	b=PpNaEuN52tV0PBlxne4D0/82ExaW/nuDS9yoBT648of34Lx7FijgNRKrmKkpPHD4ysEf
	 eDO4/xAkxCn5MJ69hpGWnz5uoxucmBbwCKRFfBFMZv71q3YUsfNWIFE4xxlpdPEvJnb8y
	 ZaDjC8E4NDqXXN5oT28Vgegz0stMMmRtfWmzqmNsv2FKt8NujHaQ8/HKr9M9rST7DdNZu
	 L5LoBS1CFbW0ZssKJ8N4tZ4kt9bvBjR3YP8n2J9ybqb0DGUy1MyZYPzxANYFPU7otRPB3
	 S0hhow6R6L7mzqeVff1eZYh0uHBOtiWQuIVtHd4YU9kD8rqnzbd9FE5m3c3164UKbzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220083;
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
	b=WNM3dmndZ4MO8wlWwcZxk78pJ+p/9x7mU9lJMQmbzaNQ9XeqvtSjO7TZl9u68XC/hgfC
	 b0PnTX9gaTH+/1LMJA6/xXstmM8R2aSEUY9DiJ3GGWqsNtgmZGdtE2kmckNtmieleC0SX
	 0JT/oeXK123k3U16YPGir9ZfH7zu9uBgw1x5cpxgGX8bt9R8TiPR4OWYBTw1jzDT5+OiL
	 f1FKwSTXenuEaRpZFj31qSyXWoQuiJ0+FKX7tbUYnbixchACnFGd2kpy/7t7ijP4sEnOk
	 qDKe9oPl60Mp7Ia/RYfNvu2xulUQcTy5gWkw1xvQ60+QaAJ8Zx+9ONKMz45RJHkcdiA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EXxxcXHp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220083;
	bh=ZNiW1Rk3BJBIuGJ3LIAEauRuAgWMW3KkcEZLGOGCmtg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o6ihjuyIqPA89Qh/91V/pXL4CjG/WKoglBjyUkCScPwfUWPvKmAPrhWWwlB1VcVc1
	 PMJZuQcwWKkQ3hByDTMHVPb+yvW9HBKHhioYJoXU51yA1CF3wq0gqhiBzaSLJ55AhV
	 +z8ZwN6AyRgS/ItO7HU0qATJl+vJrdx5p5skt56sMBdmDy2E5BvnWqsRKz2JBLOzo3
	 giVlbkoLg+m6FD9OAkmsb63GsVgKICeEjQ73KJYOonGfC35F8YOs+b9TdbIfbKknzY
	 9bho/xEtebiw/pS4hljvRDLANbW6Q+IEn1Z07zAcrhGFQJZdNei7N4DVMUhpkUQeeV
	 wTg/YR+Evn76g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04FE160A97;
	Fri, 25 Dec 2026 17:34:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BF8CD389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A116360A8B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sbnw-KBegBXQ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D9451606E9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=EXxxcXHp
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D9451606E9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:35 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bdb7bf1054so24526575e9.1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220073; x=1798824873;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J0XzJlbFSFzqCsJ4uUjpa1nGwa5DG2ToBlCnB250DpI=;
 b=EXxxcXHpJwh6nDm0GsrAmeUoncmGbLh0JgDkhPaox3vNBkPrQ7AKIHY31bFTDVHiq3
 rSZMcqSlDU9pMl9g/Yg4fFi1HPcsdX486f6kFULjkb5gLOViGvvr4OC0eDSlMSsdrcI6
 kTHrtCGZ/gFJw4wFR0W7XpmNe2l0C2t/M8g7A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220073; x=1798824873;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J0XzJlbFSFzqCsJ4uUjpa1nGwa5DG2ToBlCnB250DpI=;
 b=Mw9lLZIVUN+t5tcwYVS2QDOmPuiiP6X2U+ESRISYGLz+PGkneWypIVyYiGPqaRru+x
 +eV+CVdlzmHvafQtNBivvPbAv+8qaEPml6h4yLgMJMpK9Rdbmo3Lysc2DLEX5TgM5Vk5
 Sha14oDhd6ndafEPEOGvOyxsHdk/kqOiZjWVSoQqfoVl/wq7DRNJZo1WkE2exYN39uFL
 EusYbjGxIncDz0a2iH/uxTpChM0jp1sLt+xDPsnwDj9dyDmZrGIdiKmvhxE9oqKBIPHk
 cGLdOC6tnayf2FPxvwhrgK37OCpjjD26EfAwW4msqJViUHfJVbMPxVCSmM6K3dRtQ0j9
 sm5w==
X-Gm-Message-State: AB4q+uGDdBnhPp6ZSuWoHoDiqqGIon2mhgWno8Bsz+2wCPiPwXDcxrIP
 QBPMr61MpgoUpU+R6rlOubcw6xNrdOKH02T8eqwvNwg9CRODzjNeBneL7wKFztzgCHrfC2uP9Jt
 2Mjk4BO4=
X-Gm-Gg: AZFdTZdzEbGTKcpZ/PrMpvJVNWdnm0bVJFVUVPhTKCfcuRJgTPPdmhNRVItIbHP3T07
 F4VutzO8byEJ9+5kx5LYiQr2kz9VAy+LOUPyJcQY9FrSHT74yYSAzlNm2bksLdDA2aRY4ytru2M
 cwO/bNShXtvxLYTscv0sdk/5siOyzrz5qiE0i1r4g3rHElvS3UlqjBbCBt2974XYO13jR7C9yAy
 3RQ8k3/zTQodX0ZA+GVeJGpBiSt05dS8UAyboqt6sQAY1RCDwqPOhQa+6UtDMIoW8D18nR4Mak6
 ANpfXlfXqLJOVY8eAqfSUG7DM6ksXBbxut2nzVJ4hk8SQH59fnHJ2cHtRCxyAXm6k4M29L7fEhm
 OA7mK78b/LNqdeP/YPtsBSxYiwXoxoDhqxq3usAg9U0WdLLVFKjKbx29dzgjmr3r15qFisTErci
 U54ICh7vrjq03jFYrA/c4De29JaUBrphdSrJGzG/Ld/dQF4j9YWoh7k1E4gSxvZlErqw7PxB6Xf
 zeP2T6yRK15XOX17KaPIVG7vOW0TzxWYYh7nuQBC1ZjrJmFhlCXNpnWIQTOORaW0OImUX+iwQhR
 QcfwRvaDIJVPZtBpMNjy3t1CEGJYDx7lc/dZXhWZuUhpXv7MHC6RcjrxxkSciKEiogPsq6cqeGM
 mT2IOjmDhrXtNyOulKvOSJlPuuMRfzSYjIV5qK6NTQaJmNsBzwLRqUiYD8W7C2erQ9Slm8AJ/
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id
 5b1f17b1804b1-4bdcf891323mr184498405e9.9.1798220073624; 
 Fri, 25 Dec 2026 09:34:33 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:32 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>,
 "Yann E. Morin" <yann.morin.1998@free.fr>
Date: Fri, 25 Dec 2026 18:33:56 +0100
Message-ID: <20261225173408.3993363-12-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 11/22] package/pkg-generic.mk: separate local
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
