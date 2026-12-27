Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1249606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UaSXgsw8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Sg8ZzBvC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1B8440555;
	Sun, 27 Dec 2026 14:09:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xA6q17xEqWm4; Sun, 27 Dec 2026 14:09:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 312C14056E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380514;
	b=iqM5NpWiusgv+l4axNErg5XTfdM1V7Y6Nz0vR7KJW8MY9KdFxlDUJpP4kbv12sM3HBk1
	 0zWvmLQ3ixfq8g8FSACS6EbwwtT7YPLcWAlKxzKtTsZ4bewF4/MYo7Ld3GFfRfjMPBT5l
	 Ytbj+mCQIMhm/yiI23aP0gPoUyX2ryWYG+JW+DoRJa6GSQlKFFOpJXB2TnnLX/lyOEC99
	 rr0fy/5oKy7lI+TxccoZoFWSIbNPK0xo5EloxRTMQHLQhSPRvj48bSnfA2Zzm2U0hS6l1
	 Spq8zHqxrSrFZ/JA3ZWXN7mZiFwk78fQjDOPJOR+VRJph3XCJk9gx7NFbV2NXQBXp3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=lfx6Tm+6dO7swWgwP2B8IJ0l8rnmeHYAzU49mTUrcdc=;
	b=KKN+6D91e6UkCoJ1owkDZC/dPr6jvesMds8KTizT7xYtBdRQJwY8X+F9/7NRLsPtskl1
	 e8Rr0tNXwkGonRVXmL17WhRfVEiPM00/J4GsvlzCAOURNiWCKmCst2/PDBEp8VWZVHR9o
	 ocFtvWdacg/+sJf5pLZJ6eQZuuIGLVpxQCzxJkRks95d84euzSUwQeea5pVYLHXh8cDt6
	 JPAv119/JrZLG5mLdeNNYK9RVK95P0o8QytC292u/bIToODtYEzd9l66NxHJ5XwMySFNC
	 x2HZHi8Bk59RChkaPozibO2EQGC930fEKrboQQbTaQ6cgr+XrM2Kh3akvyiEQ6Gei7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380514;
	bh=lfx6Tm+6dO7swWgwP2B8IJ0l8rnmeHYAzU49mTUrcdc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UaSXgsw8IDukXreRLH4iN2EoDR3GTHc9l7HgSoRONudshmBjEeS9y8gtmTEgvwYeG
	 raSTcz5BMbScTs634SgMkZgsb8WJIgJT9oVIQu5q9uxyPd+R7eYEoF627R3pRffuKA
	 JUUZahoMfZUxXqflGgfaHQJWO68wuWpq1kOC+kOwWI3PPPA4nwtKoobKczMM1obg3D
	 xUZRiVAGRoWqoW6keJktBLbFMSnt6tnblLoW6gpTBGzjHvg6491WbogfC3iVnRKDkK
	 SFpDJ3+LBF6j+ubhwDeF5fzpTIvwCj58ucrNE/Xh3R639PZoWSo5fLjtDUR5t1WNYI
	 DLQNPcxk41OmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 312C14056E;
	Sun, 27 Dec 2026 14:08:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 76F43A66
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5D03D4009D
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kWbVqyH4cRLA for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 29FAF4007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Sg8ZzBvC
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 29FAF4007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:28 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so31178685e9.0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380507; x=1798985307;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mmlBhzZYPrNRjIJTmAwFU7XaN4SqGZfA4b0UdrvR5A4=;
 b=Sg8ZzBvC2/jphu2jiQm+e4ySTzOjdwJNO6P+t0IXkAXXRZvtbFtUgNNPPvwLf00j5Y
 ZWfM86eyvVHSvBk5tFw7jomNEPdIgtTVEYYdnziuoK7yIuvM4dFo832VQNVCzeizpjsH
 JsT7MyxQ9uNXOluuAfqy+hktfs6LqxmC0+mEs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380507; x=1798985307;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mmlBhzZYPrNRjIJTmAwFU7XaN4SqGZfA4b0UdrvR5A4=;
 b=zAn78w30AOChYSiMK2Nnuy6qnPaMZuxaWPlp17UAaSKPXRHnlvwNOrWCeg3dKsnYlt
 ftCIPmSZqScPipLFiFWWhdks6UHWwcoMUaJlEfslj2PO5+gjXgko/Xs+loOhNqIDcbh7
 YURSUme4c2ScaxUzPco4AZzXlY7mk7Y9Ct1rrxwtUSaHg/xpAQH8L5P/b1UoEolitAFO
 ajZBb/p5efm4CZL86f9f6CeM5n46UxhiE6OVM9c10tk6BNZByI3S0qPGwaxqpeI7uP0l
 0GfxDutVU41Zaxusz5QyaZFxUO8Akn+7f5PWqCiM9y7xnS3pcqROvRV3eT3nsUyEjQxg
 MMRA==
X-Gm-Message-State: AB4q+uGe73Ws1OgguX2HgdSEUNxM7/BdROvCU3IMZenDRx5dqjpSDs+o
 iJs4/RkGmVNTxDfVrtaEygd8nxit2f5BH1eQHohNuMJ704Dmk3R4yXbmk7ykBJqaBTnuWg/2DXQ
 tiiZYBB0=
X-Gm-Gg: AZFdTZelKvnMq45sx0/lzrc4uKmjjnZoaYMFW7z1An71oO8g5ogw89ciMZsauIQBcl0
 hmUxLXtrme3arvn5MOl+iaMaH3IYUpn9CkJfoig+w58rxf0U3VaFPdAfGm77FlK3INZe+tHZpgk
 38jxo+IWrLZIWgDHq8T8nTtifkqa4iS4ghtPclxhFiak6S0cNvvNO32AsWjwfZdDrNTZ9JRhOW8
 k6nxzhoIGph+TNzqYMukfvWGTqm9T+E7p4Qao5DwL6GYaLQtds9fmeILiN+98Z07Jd81eGzJZmI
 aUMblVZdPWzpZmyVH8lHP/6yxMHnEW+aRWu64v8eO/DM+pmzV2X1YHVzAtfpbeXHhVWyylT98tM
 CI0Qn2uMMWSz8wZ1KDs13OhSb4PEw5kI3Ybwbz7pp9/RTpyAwsZE5OSaMjpviJ8UU9QQ2+On9MI
 dG2Me1JAnvau/1b9fXcHq4GC5AE2i8lgFNyOZF4vudUhpjg44XlFujKk3nRkOYAxAJNzN++BW6l
 cHnSlsYz/4FGM2q6X8Nu9YKsMTLcJiZs1ki/wUBaSgNN56SfkFruO3QL6ua/zOJtGMvCeV236vP
 aPySQnNq6EGHjBKY/znrYROd9ZiB6wNTy0dRQRAfyjJtI16mJvZiMdBFLIwHIZlPcbPvP3tQRJ7
 aB+4Zw6S9riDFBQZe/HVvy6VuCRbnes2UrpSYR0NrEPvKwhF8LSVAxbapUJQU4T6S0oSy+jA+0e
 E8BfYcGOxJNKkn7wtWeqCE
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id
 5b1f17b1804b1-4bdd20f7c6cmr262616745e9.7.1798380507057; 
 Sun, 27 Dec 2026 06:08:27 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:26 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>,
 "Yann E. Morin" <yann.morin.1998@free.fr>
Date: Sun, 27 Dec 2026 15:07:40 +0100
Message-ID: <20261227140751.651369-15-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 14/24] sstate-cache: support external
 projects, local packages and overrides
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

Wire the new signature inputs into package builds and implement an
override exclusion policy inspired by Yann E. Morin's yem/br-cache
branch:

- Pass external tree roots, external.mk files, the package override
  file, local SITE trees and both _EXTRA_SOURCES and
  _SSTATE_EXTRA_FILES to compute-hash.
- Treat real OVERRIDE_SRCDIR packages as excluded from sstate, and
  propagate exclusion markers through recursive dependencies so
  dependents build normally without using or publishing cache entries,
  matching Yann's conservative approach to overrides.
- Wire sstate-checked lookup and restore into the rsync branch so
  local-site packages are cached while overrides only record exclusion.
- Skip artifact capture and manifest publication for excluded packages.
- Make explicit -rebuild, -reconfigure and -reinstall targets bypass
  cache lookup, recompute the signature before republishing artifacts and
  remove the sstate-checked stamp without forcing configure to rerun on
  rebuilds.
- Preserve local-site legal-info and external-deps handling via a shared
  RSYNC_SRCDIR variable.

Assisted-By: LLM
Suggested-by: Yann E. Morin <yann.morin.1998@free.fr>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 package/pkg-generic.mk | 123 +++++++++++++++++++++++++++++------------
 1 file changed, 88 insertions(+), 35 deletions(-)

diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index e9c7dc0338..1eb6bfcdee 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -296,18 +296,42 @@ define sstate-compute-hash
 		--state-dir "$(SSTATE_STATE_DIR)" \
 		--log-dir "$(SSTATE_HASH_DIR)" \
 		--output "$(@D)/.sstate-hash" \
-		$(if $($(PKG)_SOURCE),--source "$($(PKG)_DL_DIR)/$($(PKG)_SOURCE)",) \
-		$(if $($(PKG)_OVERRIDE_SRCDIR),--override-src "$(call qstrip,$($(PKG)_OVERRIDE_SRCDIR))",) \
-		$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/*.patch)),--patch '$(p)') \
-		$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)') \
-		$(foreach d,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)), \
-			$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/*.patch)),--patch '$(p)') \
-			$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)')) \
-		$(foreach f,$(call qstrip,$($(PKG)_KCONFIG_FILE)) $(call qstrip,$($(PKG)_KCONFIG_FRAGMENT_FILES)) $($(PKG)_SSTATE_EXTRA_FILES),--extra-file '$(f)') \
-		$(foreach e,$($(PKG)_EXTRA_DOWNLOADS),--extra-source "$($(PKG)_DL_DIR)/$(notdir $(e))") \
+		$(foreach name,$(BR2_EXTERNAL_NAMES),--external-root '$(name)=$(BR2_EXTERNAL_$(name)_PATH)') \
+		$(if $(filter local,$($(PKG)_SITE_METHOD)), \
+			--local-src '$(call qstrip,$($(PKG)_SITE))', \
+			$(if $($(PKG)_SOURCE),--source "$($(PKG)_DL_DIR)/$($(PKG)_SOURCE)",) \
+			$(if $($(PKG)_OVERRIDE_SRCDIR),--override-src "$(call qstrip,$($(PKG)_OVERRIDE_SRCDIR))",) \
+			$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/*.patch)),--patch '$(p)') \
+			$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)') \
+			$(foreach d,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)), \
+				$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/*.patch)),--patch '$(p)') \
+				$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)')) \
+			$(foreach e,$($(PKG)_EXTRA_DOWNLOADS),--extra-source "$($(PKG)_DL_DIR)/$(notdir $(e))")) \
+		$(foreach f,$(call qstrip,$($(PKG)_KCONFIG_FILE)) $(call qstrip,$($(PKG)_KCONFIG_FRAGMENT_FILES)) $($(PKG)_SSTATE_EXTRA_FILES) $($(PKG)_EXTRA_SOURCES),--extra-file '$(f)') \
+		$(if $(wildcard $(PACKAGE_OVERRIDE_FILE)),--extra-file '$(PACKAGE_OVERRIDE_FILE)') \
+		$(foreach name,$(BR2_EXTERNAL_NAMES),$(if $(wildcard $(BR2_EXTERNAL_$(name)_PATH)/external.mk),--extra-file '$(BR2_EXTERNAL_$(name)_PATH)/external.mk')) \
 		$(foreach dep,$($(PKG)_FINAL_RECURSIVE_DEPENDENCIES),--dep $(dep))
 endef
 
+# sstate-package-excluded
+# Determine whether this package must bypass the cache because it is a user
+# override or one of its recursive dependencies is excluded. Sets shell
+# variable SSTATE_PACKAGE_EXCLUDED to "yes" or "no".
+define sstate-package-excluded
+		SSTATE_PACKAGE_EXCLUDED="no"; \
+		if [ -n "$(call qstrip,$($(PKG)_OVERRIDE_SRCDIR))" ]; then \
+			SSTATE_PACKAGE_EXCLUDED="yes"; \
+		fi; \
+		if [ "$${SSTATE_PACKAGE_EXCLUDED}" = "no" ]; then \
+			for SSTATE_DEP in $($(PKG)_FINAL_RECURSIVE_DEPENDENCIES); do \
+				if [ -f "$(SSTATE_STATE_DIR)/$${SSTATE_DEP}.excluded" ]; then \
+					SSTATE_PACKAGE_EXCLUDED="yes"; \
+					break; \
+				fi; \
+			done; \
+		fi
+endef
+
 # sstate-check-cache
 # Check whether a complete, manifest-validated cache entry exists for this
 # package. Sets shell var SSTATE_CACHE_HIT to "yes" or "no".
@@ -502,28 +526,44 @@ $(BUILD_DIR)/%/.stamp_downloaded:
 # hash steps so that dependency signatures are deterministic.
 $(BUILD_DIR)/%/.stamp_sstate_checked:
 	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
-		rm -f "$(@D)/.sstate-hit" "$(@D)/.sstate-overlay"; \
-		$(call sstate-compute-hash) || exit 1; \
-		echo "$($(PKG)_NAME)" > "$(@D)/.sstate-pkgname"; \
-		mkdir -p "$(SSTATE_DIR)"; \
-		SSTATE_HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
-		exec 9>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${SSTATE_HASH}"; \
-		flock -x 9; \
-		$(call sstate-check-cache); \
-		if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
-			$(call MESSAGE,"sstate cache hit - restoring artifacts"); \
-			$(call sstate-restore-all); \
-			if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
-				if ! $(call sstate-relocate); then \
-					echo "WARNING: sstate relocation failed for $($(PKG)_NAME) - rebuilding" >&2; \
-					SSTATE_CACHE_HIT="no"; \
-				fi; \
+		rm -f "$(@D)/.sstate-hit" "$(@D)/.sstate-overlay" "$(@D)/.sstate-excluded"; \
+		mkdir -p "$(SSTATE_STATE_DIR)" "$(SSTATE_DIR)"; \
+		$(call sstate-package-excluded); \
+		if [ "$${SSTATE_PACKAGE_EXCLUDED}" = "yes" ]; then \
+			rm -f "$(@D)/.sstate-hash" "$(@D)/.sstate-force-miss" \
+				"$(SSTATE_STATE_DIR)/$($(PKG)_NAME).hash"; \
+			: > "$(SSTATE_STATE_DIR)/$($(PKG)_NAME).excluded"; \
+			touch "$(@D)/.sstate-excluded"; \
+		else \
+			rm -f "$(SSTATE_STATE_DIR)/$($(PKG)_NAME).excluded"; \
+			$(call sstate-compute-hash) || exit 1; \
+			echo "$($(PKG)_NAME)" > "$(@D)/.sstate-pkgname"; \
+			SSTATE_FORCE_MISS="no"; \
+			if [ -f "$(@D)/.sstate-force-miss" ]; then \
+				SSTATE_FORCE_MISS="yes"; \
+				rm -f "$(@D)/.sstate-force-miss"; \
 			fi; \
-			if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
-				touch "$(@D)/.sstate-hit"; \
+			if [ "$${SSTATE_FORCE_MISS}" = "no" ]; then \
+				SSTATE_HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+				exec 9>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${SSTATE_HASH}"; \
+				flock -x 9; \
+				$(call sstate-check-cache); \
+				if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
+					$(call MESSAGE,"sstate cache hit - restoring artifacts"); \
+					$(call sstate-restore-all); \
+					if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
+						if ! $(call sstate-relocate); then \
+							echo "WARNING: sstate relocation failed for $($(PKG)_NAME) - rebuilding" >&2; \
+							SSTATE_CACHE_HIT="no"; \
+						fi; \
+					fi; \
+					if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
+						touch "$(@D)/.sstate-hit"; \
+					fi; \
+				fi; \
+				flock -u 9 || true; \
 			fi; \
 		fi; \
-		flock -u 9 || true; \
 	fi
 	$(Q)touch $@
 
@@ -700,7 +740,7 @@ $(BUILD_DIR)/%/.stamp_installed:
 		$(call pkg_size_after,$(BINARIES_DIR),-images) || exit 1; \
 		$(call pkg_size_after,$(HOST_DIR),-host) || exit 1; \
 		$(call check_bin_arch) || exit 1; \
-		if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
+		if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ ! -f "$(@D)/.sstate-excluded" ]; then \
 			HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
 			mkdir -p "$(SSTATE_DIR)"; \
 			exec 8>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${HASH}"; \
@@ -1186,6 +1226,7 @@ $(2)_TARGET_SOURCE =		$$($(2)_DIR)/.stamp_downloaded
 $(2)_TARGET_ACTUAL_SOURCE =	$$($(2)_DIR)/.stamp_actual_downloaded
 $(2)_TARGET_DIRCLEAN =		$$($(2)_DIR)/.stamp_dircleaned
 $(2)_TARGET_SSTATE_CHECKED =	$$($(2)_DIR)/.stamp_sstate_checked
+$(2)_RSYNC_SRCDIR =		$$(or $$($(2)_OVERRIDE_SRCDIR),$$(call qstrip,$$($(2)_SITE)))
 
 # sstate-cache: per-package state files (virtual packages have no build output)
 ifeq ($$(BR2_SSTATE_CACHE),y)
@@ -1310,8 +1351,8 @@ ifeq ($$(BR2_SSTATE_CACHE),y)
 $(1)-sstate-checked:		$$($(2)_TARGET_SSTATE_CHECKED)
 $$($(2)_TARGET_SSTATE_CHECKED): | $$(patsubst %,%-sstate-checked,$$($(2)_FINAL_RECURSIVE_DEPENDENCIES))
 $$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_SOURCE)
-$$($(2)_TARGET_EXTRACT):	$$($(2)_TARGET_SSTATE_CHECKED)
-$$($(2)_TARGET_CONFIGURE):	$$($(2)_TARGET_SSTATE_CHECKED)
+$$($(2)_TARGET_EXTRACT):	| $$($(2)_TARGET_SSTATE_CHECKED)
+$$($(2)_TARGET_CONFIGURE):	| $$($(2)_TARGET_SSTATE_CHECKED)
 endif
 
 $(1)-depends:		$$($(2)_FINAL_ALL_DEPENDENCIES)
@@ -1344,6 +1385,13 @@ else
 # can remove the stamp file without triggering the configure step.
 $$($(2)_TARGET_CONFIGURE): | $$($(2)_TARGET_RSYNC)
 
+ifeq ($$(BR2_SSTATE_CACHE),y)
+$(1)-sstate-checked:		$$($(2)_TARGET_SSTATE_CHECKED)
+$$($(2)_TARGET_SSTATE_CHECKED): | $$(patsubst %,%-sstate-checked,$$($(2)_FINAL_RECURSIVE_DEPENDENCIES))
+$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_RSYNC)
+$$($(2)_TARGET_CONFIGURE): | $$($(2)_TARGET_SSTATE_CHECKED)
+endif
+
 $(1)-depends:		$$($(2)_FINAL_DEPENDENCIES)
 
 $(1)-patch:		$(1)-rsync
@@ -1358,7 +1406,7 @@ $(1)-legal-info: | $(BR2_GZIP_HOST_DEPENDENCY) $(BR2_TAR_HOST_DEPENDENCY)
 
 
 $(1)-external-deps:
-	@echo "file://$$($(2)_OVERRIDE_SRCDIR)"
+	@echo "file://$$($(2)_RSYNC_SRCDIR)"
 endif
 
 $(1)-show-version:
@@ -1414,6 +1462,11 @@ endif
 			rm -f $$($(2)_TARGET_INSTALL_IMAGES)
 			rm -f $$($(2)_TARGET_INSTALL_HOST)
 			rm -f $$($(2)_DIR)/.sstate-hit $$($(2)_DIR)/.sstate-overlay
+ifeq ($$(BR2_SSTATE_CACHE),y)
+			mkdir -p $$($(2)_DIR)
+			rm -f $$($(2)_TARGET_SSTATE_CHECKED) $$($(2)_DIR)/.sstate-hash
+			touch $$($(2)_DIR)/.sstate-force-miss
+endif
 
 $(1)-reinstall:		$(1)-clean-for-reinstall .WAIT $(1)
 
@@ -1437,7 +1490,7 @@ $$($(2)_TARGET_INSTALL_HOST):		PKG=$(2)
 $$($(2)_TARGET_BUILD):			PKG=$(2)
 $$($(2)_TARGET_CONFIGURE):		PKG=$(2)
 $$($(2)_TARGET_CONFIGURE):		NAME=$(1)
-$$($(2)_TARGET_RSYNC):			SRCDIR=$$(or $$($(2)_OVERRIDE_SRCDIR),$$(call qstrip,$$($(2)_SITE)))
+$$($(2)_TARGET_RSYNC):			SRCDIR=$$($(2)_RSYNC_SRCDIR)
 $$($(2)_TARGET_RSYNC):			RSYNC_EXCLUSIONS=$$(if $$($(2)_OVERRIDE_SRCDIR),$$($(2)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS))
 $$($(2)_TARGET_RSYNC):			PKG=$(2)
 $$($(2)_TARGET_PATCH):			PKG=$(2)
@@ -1502,13 +1555,13 @@ else
 endif # license files
 
 ifeq ($$($(2)_REDISTRIBUTE),YES)
-ifneq ($$($(2)_OVERRIDE_SRCDIR),)
+ifneq ($$(or $$($(2)_OVERRIDE_SRCDIR),$$(filter local,$$($(2)_SITE_METHOD))),)
 # local/override packages: copy it and archive the copy
 	@echo "Package is of type local or override, archive sources"
 	$$(Q)rm -rf  $$($(2)_BUILDDIR)/.legal-info-rsync
 	$$(Q)mkdir -p  $$($(2)_BUILDDIR)/.legal-info-rsync
 	$$(Q)rsync -au --chmod=u=rwX,go=rX $$(RSYNC_VCS_EXCLUSIONS) \
-		$$(call qstrip,$$($(2)_OVERRIDE_SRCDIR))/ \
+		$$($(2)_RSYNC_SRCDIR)/ \
 		 $$($(2)_BUILDDIR)/.legal-info-rsync/
 	$$(call prepare-per-package-directory,$$(BR2_GZIP_HOST_DEPENDENCY) $$(BR2_TAR_HOST_DEPENDENCY))
 	$$(Q)mkdir -p $$($(2)_REDIST_SOURCES_DIR)
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
