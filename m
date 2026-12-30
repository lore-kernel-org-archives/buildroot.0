Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5435C606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=or+9f3lY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=WTuDlQ/t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 304CB606F3;
	Wed, 30 Dec 2026 12:49:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MyFsLEKUSNl5; Wed, 30 Dec 2026 12:49:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 273F1606F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634953;
	b=cYPCQjOArcWxh9c6c9DYvyBd9+SDFV9BIcAxh8LplNfFcYF/F9XdevAc3eRurUQOP8WB
	 37hbC2pb1PstBtlMZfbJNSxH1f9sJgmTp74jd6xYoIj2iEP1fzffDt6x0O0kEdJKWKmky
	 kyyLWAZlCWXps9TnpoG1fN0MbLlkC3alsioxVg3cSX07ZW6VJvlXay672rFTCtGYHfjaO
	 KMywSjTYXutGxS/RPPgPkEdnUe6qShEhDVTPRzrKy+Vt64ZS5mw9K0UEDVlhbHn96YDNx
	 C+F4lAFpf5CG69hBsGHfIv1y5sZ4+TM0WDQ8778j4rpqG5jHrgBYHnz0/+1vlpcY9pw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634953;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Uhwu3d03n+9mkyW1m8UxeF6IQquHCNkA8FfZzPtHXbI=;
	b=mdqIAU9X6bG50QuytCAkOCKz9VgJWN7s1L+CE7wfJeS6wiwXbbsbeEtS/FbBk0KLlcW2
	 9IAadJpaHyR0yJ5wqmZ94DeJtiF2QjxZ+qyro99LEQheeN2t+SY8yWuQnaS1F0wXxBtED
	 oyL9QO7MlvS3in4vhrVUZhpS/YRcbpj9Nz4dDL4E6Ph2GvC4V/OQ8iUpjrzBAUsu0UFBV
	 qAMqg5In6pegDoxALv4rrOKPO40Wtr/CZNAtKsAHpkXXLhrF9OzEqZF9DSCXQ/0cPjV3w
	 XB8qd3tSlh19Y+LGq36ZgQsvvxhXZnXVWQtDJLzQlXcrL4a/3zC6UiPMRvTEFgcgOSA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="WTuDlQ/t";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634953;
	bh=Uhwu3d03n+9mkyW1m8UxeF6IQquHCNkA8FfZzPtHXbI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=or+9f3lY9v5J6yQyYgXo/43TMAfQB8idCIaWq0oxWRs+c9gw/0dFNnNxRWHNX4xnT
	 mNC7SRHRjtMKN+jGJr4VxsdLSZJIgqh5h/s0EUjqjWyWAbSJXaUnbxvfVlfqjvOOIK
	 aKV5Z4NUj7HCYm4EZcn5vDIQeUmDVkN8XXSjgSmBqhJfcZHQmMaAHENv+dcCOl98ok
	 KoGZaFY86QPHwXOAA7BdPzCyHHFHvhsh1rYxg640nDo4s3riunDRzmuZiL0Weq+JQK
	 b6Zqpcya8h7YcBhLah8Bueg+qZYz67nV8sHHu5Ve9rLjpN+sjZUltnBtOQ5UMR2SKn
	 ahz7P38cl+WAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 273F1606F4;
	Wed, 30 Dec 2026 12:49:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id ED9C091C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D1CE160747
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uGOM3amcfpGf for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0899A6071F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=WTuDlQ/t
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0899A6071F
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:03 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so47661395e9.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634941; x=1799239741;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ub2V8KOt1/DQ0y1XlBI6zgcIBCc1sKx3v6mx9tYlVOw=;
 b=WTuDlQ/tIyQXey3uLA/iDF9pRtKqrGThb4j/8onPZBqfMAQG+g8o2EOIavHG9ttLnQ
 Sj7omXvjzDopNCfRVTTef3DgrdqVW8zlRZtOIr22nxlyj9QnnDd+zcKSXNMMHWIXv0Mj
 sqJ16IWDd+cC09bjxPR6LW9WiDXthpsxvm7Jw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634941; x=1799239741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ub2V8KOt1/DQ0y1XlBI6zgcIBCc1sKx3v6mx9tYlVOw=;
 b=PA4ehD2ro5tvEg3Iph+5Q6ZYJFk/KOK3pWSr3sIcHsPuQMf1z+Frin13PfTV7T3O6H
 pYE5GLqEifNWvb6w7m7XfwXecF7rEoxqxikG8zyEUdm94QWQLOKkmNyNLy22pf/WxuhR
 5WHtRO7HTcuJ3AyGVRlrf+2pgcU+NqYUicWgA8uOBFcV7mCYdqQEG6+/wG2Obappqo0L
 l7c0y5HpjKm2+wPYhei1OFQ0xQyvJuzHfgjJMoitILmgeYV/u8wwb0MHnERDWtBHMCTf
 5O2x3Xr5htNTI7/FUEQnwvDyEMJPSMbUZVzsYcqdIKtM7eYbkKaUEKn1bO2EMiVLPTji
 ad2Q==
X-Gm-Message-State: AB4q+uHm5wzmekhzhRI2WlEpL4Y9kBUyGt1+SLvjEM+LfVGgZA1OL/zP
 AuhS88+81qNqq5WLYJUD1QCdPbYPPc0Wjl8i4FISpj85/tA23T+5n5nDvmpV5TLj5e4o7b5OKJX
 IETcOAuE=
X-Gm-Gg: AZFdTZcJAizROayBnGgGbUDU0IStcHGkJB6FtVyZb/S6sjgjRKMvyLOIAqGHC5XV4eR
 EZpNpgtja6x+TFy6LksA6q3mwIePU/iZd6Q6wkdiDnXpL/IkQYscikWrptRcJ/k5PtWtVpRLjhj
 k2j+970cMxpINWmPxOIwCWhQ0W1s1Iag8ZZk2jjBnWHCYepJVvSjS4w7gfcee20pvhGax/Cr3Kp
 a2ljozVr8Wbbd2CkPBVlC6L/bzIEEvtH4wnr2MSBhTkvSh5rxM+P6CrxxxfekwZWuhwXw18wVVm
 7fX+pD6LZm7DtbvMaHriQ44+aOQSREoPs/ZPmFWI91QdooTE/PrDZYXSQFlCLVF2qyluS/x63to
 YjcceG4xc+27ui2ThMngnep8G2PXp3ejeqNVt0w8c8U6XfCAbWe2ptooYAHq+FMp9ft/27hDa3y
 cESVKPJbF7JWh/YNOqW+DstL7/rGLex1hCHs0Ru6tJOpTNQA5HJEeyzMIQSmvnySw6GPSQlOzL7
 IOMJ4Ddf5upeK3MrY8Otgjp+PeW/lAof90rkr40xsWfqfIJ4D1nK4u33vKKfg/JpPbGzuMFumMg
 7d88K8MX9yQyB5CJIm07vbofjKckKfl6AHULGJV0POND0tewv1uHn15CLY8RMSsalI82y+87fL2
 5ov/AYjBgpDOmXj80JP0NYpEiueNmnITz397PzSxg0phhImUmIQ/9zrR3KaR2N8XJSl2uVZFTP3
 g=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id
 5b1f17b1804b1-4bdcf8bff47mr428471125e9.34.1798634941409; 
 Wed, 30 Dec 2026 04:49:01 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:00 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>,
 "Yann E. Morin" <yann.morin.1998@free.fr>
Date: Wed, 30 Dec 2026 13:48:09 +0100
Message-ID: <20261230124832.885341-12-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 11/29] package/pkg-generic.mk: separate local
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
index a6db4c0545..93085537cb 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -596,7 +596,7 @@ $(BUILD_DIR)/%/.stamp_rsynced:
 	@mkdir -p $(@D)
 	$(foreach hook,$($(PKG)_PRE_RSYNC_HOOKS),$(call $(hook))$(sep))
 	@test -d $(SRCDIR) || (echo "ERROR: $(SRCDIR) does not exist" ; exit 1)
-	rsync -au --chmod=u=rwX,go=rX $($(PKG)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS) $(RSYNC_VCS_EXCLUSIONS) $(call qstrip,$(SRCDIR))/ $(@D)
+	rsync -au --chmod=u=rwX,go=rX $(RSYNC_EXCLUSIONS) $(RSYNC_VCS_EXCLUSIONS) $(call qstrip,$(SRCDIR))/ $(@D)
 	$(foreach hook,$($(PKG)_POST_RSYNC_HOOKS),$(call $(hook))$(sep))
 	@$(call step_end,rsync)
 	$(Q)touch $@
@@ -932,10 +932,7 @@ ifneq ($$($(2)_GIT_SUBMODULES),)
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
@@ -1250,8 +1247,9 @@ $$($(2)_TARGET_CONFIGURE):	| $$($(2)_FINAL_DEPENDENCIES)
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
@@ -1271,11 +1269,7 @@ $$($(2)_TARGET_EXTRACT): | $$($(2)_FINAL_EXTRACT_DEPENDENCIES)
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
@@ -1301,7 +1295,7 @@ $(1)-external-deps:
 		echo `basename $$$$p` ; \
 	done
 else
-# In the package override case, the sequence of steps
+# In the local or overridden package case, the sequence of steps is:
 #  source, by rsyncing
 #  depends
 #  configure
@@ -1371,7 +1365,7 @@ $(1)-all-legal-info:	$$(foreach p,$$($(2)_FINAL_ALL_DEPENDENCIES),$$(p)-all-lega
 $(1)-dirclean:		$$($(2)_TARGET_DIRCLEAN)
 
 $(1)-clean-for-reinstall:
-ifneq ($$($(2)_OVERRIDE_SRCDIR),)
+ifneq ($$(filter local,$$($(2)_SITE_METHOD))$$($(2)_OVERRIDE_SRCDIR),)
 			rm -f $$($(2)_TARGET_RSYNC)
 endif
 			rm -f $$($(2)_TARGET_INSTALL)
@@ -1406,7 +1400,8 @@ $$($(2)_TARGET_INSTALL_HOST):		PKG=$(2)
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
