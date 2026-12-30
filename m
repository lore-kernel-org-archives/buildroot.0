Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6691606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EuMoFspU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=JtYYsFf2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFF1760821;
	Wed, 30 Dec 2026 12:49:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dc-Efz0XGcgg; Wed, 30 Dec 2026 12:49:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CD6EC60712
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634958;
	b=TCwo+kE4ZReAkKyywN/RXQtfycw5SPy7DBBQCKjmYF33nNaPO3WA2zpv1MH+JRMfbbK9
	 Vjr7PkUxTKWUzduIHge7SAESPzAXAv8A8048LV5UFW0T6XetfErZoKxcry5n44CnGLVP7
	 wPHUQOPSRAnJTcUCY/kU0p5yxdrAFDcZsrDGzM6z4Nep1mmJtWc+EIOvYyeJXsVqWzsBM
	 cUHd2AEl1oiJDnB1FyUYy6FUC8+jltqUMQQuV/77ml4/wIpPky2SHnNe99tTQNeGYrzKw
	 LMcJRsgFm71yQ6I1BBeQB31rqWWxrW4UOppltOgzmEpD/X+7uNqGEIdy7IQeYtEnhmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634958;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=0R1KSa17SgPDfuQluSxXSlrVRwnscWetaCGSooIypq8=;
	b=MhoOrz0l12z8s6vtiw1ud9DJ/ou2+AwRc4dIcvmYNc+sDAsM5ybxNXys1U3xHpedZlYB
	 js4ZMMxXkIW2/gkOuOt0RU6ARrwuGfYSxc/bX0FaDs3g8k8kUGyAeU5FqQt6mpQ8VoV0p
	 Jld0hoDCKqsn04K9pLadYfQrIeSRbtLpDf5bOixJOxfLz127oS8xhrDKxEVV1i78B0dR1
	 uCdVRc3vHxrIWDpgxnel8KIg3OXIulnvLDb06+LETEelrl1XWI3g0da2BQjNHVci2VhZm
	 d53oWAw/KLWgIGVkcRtr9Rg/x82QieNaElYlp0uSH9ZWSbfAll/BkjtRfQVMmzCWW+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634958;
	bh=0R1KSa17SgPDfuQluSxXSlrVRwnscWetaCGSooIypq8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EuMoFspUldsSZIJzgA5lukVKNufHv4AQLezFlkiVhd93OixludpY3J1vtPuGZ636D
	 dEQconBjeOGJUVYq6o50Qp1VP+5FcuwPAv9qLxdVdlkMkJbpYSbaTxcwxOI9M8O38x
	 Vfq4hxlsIBRkPP4I0KezQV4iCNBH52cbh15wM5Sy3adgN+nXx7lrOcNbLc6RoITjGg
	 e+G3SlkEhFCopLBdkYQjT9q4qn5jKj8QU98GXeBBWOJXp+SGVFRgdkQ31nAOZ3J/RN
	 oj4aNGWHOLt+z5OiwtZdIkD/foWMA9prVq33gTiXskEf//OwHOqDD3h5DCjyv13NS2
	 UZ1cJ2WhwdL7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD6EC60712;
	Wed, 30 Dec 2026 12:49:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 978A31A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7E1DF40536
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q7iQvN8hlO6g for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 279644052F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=JtYYsFf2
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 279644052F
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:09 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so66284165e9.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634948; x=1799239748;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OXfepKM1FwRlY5FXH5FuKd0eHEKVsV2cIL21K92gSJc=;
 b=JtYYsFf2JGWx3A6Qd27XcmRUtiQXtKnbkKowXh5WMyKLrQxlC9NSf4anjZLFsfu1Hs
 ppAMc8qBAxvd+InSV9ItMMs8y0hH/nmzWxyHIMK14InY/HKksTvwGLKgszQUWIzEqpYl
 /wBqNTrj9n3QqPSIr/uvSHhPhWXLKCeXtW4rw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634948; x=1799239748;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OXfepKM1FwRlY5FXH5FuKd0eHEKVsV2cIL21K92gSJc=;
 b=d5k8CwI+zNIWNS55H8+1BnFMI2FY5cgGJnRlQDs0RpK7uHMkx0hOTmJGC1VSBC3iBI
 XOErfYQPc0rGDwzwMIj8LL9tXtiNUGSo7YMxkDU4GSGqzgGibI7LK1qkbMMTsEKqf5/k
 0VG28necjLpvUtSYGNUpETB217/2MBmQu8N/dVrxPCKH1wEF5f28+W4bYB3H9e8gc99l
 BSgHfZW6TWAihYIaAzZpJcR4prw0t/j2udtRnLVXIJjP5Ogsvf9IJJJ9VP1AfJztlfVK
 xn7Xo0hJMg7ppG0q6hvVvSC8aQ/7r3boEb4KGwoQKTbeEz3sFuWAN72In01lulNDw3eH
 +rtg==
X-Gm-Message-State: AB4q+uHyykqeSmMf53425L/nJ9zRsxzvt31p9mW1oehc3RnLJRJGsb8z
 D6T9VcGfljW2zk2D9su3ecNhpgwDgVspwNGPWpVhe2bwE1B2QNMXwStJ7YqGe7O4usBZDw0DvnZ
 6zPS2tvA=
X-Gm-Gg: AZFdTZfYV2JivKL/STVIAjtMTWyl64VJ4uioeucrsA15h/3Aw4lHiHbeBiNwYA8BxsI
 goNy7nJats5UejrFMZpb0WB/SWWfrmXGE9/mOCTTY3rnsPKj6EHoWobBtCL56xJ+vW5YSpywNzf
 X4f+d4NT+uLCGo4Sk8r/PA5WISyTBW3gNrg07dI2A8y4+zqftSegESLKe9rErhx0HUpo308HrOP
 xi4I4whsJi7kFULtdaCjLtcMZJoU7E0sKw7nF5X6/s8U23Hwygq9B+RGFvzzjR4Jf/SjzZCN60y
 ZX7RtPU2cBRUlB9c3w24Dtg8iiosUc4OjXDKQ/fJxX5XcFQu0pLM9FrCaEKAdlYAjI9Dntd6bob
 dYPajOAhRdaJ6ZdUbzdGcaJuCsF83G016UM57ucSq/W00ZZaGBRzbK+LhD4rd7UFIx5Dq7Hd/dC
 /fKuNgV7BV0tFSLyjBL9bxd8R7OMUWsDckFNs/n1UaygOcWayVaemBBZg5vB2xq9twMgDPX4DNZ
 BZqmVbdpzZ1BfhWfLjUdsCJNP71zwYF/gXwIqwxchKcN4YlLOloKdYNjzFiRGjwnUz4OqqkaH2K
 N2dUHSukdXBJekbkvVh1T1VnHasFguhzSTtyyrHGoa+Abt4nDJKu71Xhql91gNma2ivcN+NU14j
 3zZaVxeClR4EkyEX8sh2o+pK/KzHZg9HSXjaMScVrVAfu5lqcauhufgPYLm1zNVFFulqPJCd9nP
 M=
X-Received: by 2002:a05:600c:1381:b0:4bf:3357:2eef with SMTP id
 5b1f17b1804b1-4bf335730e7mr171043525e9.33.1798634947750; 
 Wed, 30 Dec 2026 04:49:07 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:07 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>,
 "Yann E. Morin" <yann.morin.1998@free.fr>
Date: Wed, 30 Dec 2026 13:48:12 +0100
Message-ID: <20261230124832.885341-15-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 14/29] sstate-cache: support external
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
index 93085537cb..bf74607b32 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -241,18 +241,42 @@ define sstate-compute-hash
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
@@ -551,28 +575,44 @@ $(BUILD_DIR)/%/.stamp_downloaded:
 # hash steps so that dependency signatures are deterministic.
 $(BUILD_DIR)/%/.stamp_sstate_checked:
 	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
-		rm -f "$(@D)/.sstate-hit"; \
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
+		rm -f "$(@D)/.sstate-hit" "$(@D)/.sstate-excluded"; \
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
 
@@ -660,7 +700,7 @@ $(BUILD_DIR)/%/.stamp_installed:
 		$(call pkg_size_after,$(BINARIES_DIR),-images) || exit 1; \
 		$(call pkg_size_after,$(HOST_DIR),-host) || exit 1; \
 		$(call check_bin_arch) || exit 1; \
-		if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
+		if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ ! -f "$(@D)/.sstate-excluded" ]; then \
 			HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
 			mkdir -p "$(SSTATE_DIR)"; \
 			exec 8>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${HASH}"; \
@@ -1146,6 +1186,7 @@ $(2)_TARGET_SOURCE =		$$($(2)_DIR)/.stamp_downloaded
 $(2)_TARGET_ACTUAL_SOURCE =	$$($(2)_DIR)/.stamp_actual_downloaded
 $(2)_TARGET_DIRCLEAN =		$$($(2)_DIR)/.stamp_dircleaned
 $(2)_TARGET_SSTATE_CHECKED =	$$($(2)_DIR)/.stamp_sstate_checked
+$(2)_RSYNC_SRCDIR =		$$(or $$($(2)_OVERRIDE_SRCDIR),$$(call qstrip,$$($(2)_SITE)))
 
 # sstate-cache: per-package state files (virtual packages have no build output)
 ifeq ($$(BR2_SSTATE_CACHE),y)
@@ -1270,8 +1311,8 @@ ifeq ($$(BR2_SSTATE_CACHE),y)
 $(1)-sstate-checked:		$$($(2)_TARGET_SSTATE_CHECKED)
 $$($(2)_TARGET_SSTATE_CHECKED): | $$(patsubst %,%-sstate-checked,$$($(2)_FINAL_RECURSIVE_DEPENDENCIES))
 $$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_SOURCE)
-$$($(2)_TARGET_EXTRACT):	$$($(2)_TARGET_SSTATE_CHECKED)
-$$($(2)_TARGET_CONFIGURE):	$$($(2)_TARGET_SSTATE_CHECKED)
+$$($(2)_TARGET_EXTRACT):	| $$($(2)_TARGET_SSTATE_CHECKED)
+$$($(2)_TARGET_CONFIGURE):	| $$($(2)_TARGET_SSTATE_CHECKED)
 endif
 
 $(1)-depends:		$$($(2)_FINAL_ALL_DEPENDENCIES)
@@ -1304,6 +1345,13 @@ else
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
@@ -1318,7 +1366,7 @@ $(1)-legal-info: | $(BR2_GZIP_HOST_DEPENDENCY) $(BR2_TAR_HOST_DEPENDENCY)
 
 
 $(1)-external-deps:
-	@echo "file://$$($(2)_OVERRIDE_SRCDIR)"
+	@echo "file://$$($(2)_RSYNC_SRCDIR)"
 endif
 
 $(1)-show-version:
@@ -1377,6 +1425,11 @@ endif
 				rm -f $$($(2)_TARGET_CONFIGURE); \
 			fi
 			rm -f $$($(2)_DIR)/.sstate-hit
+ifeq ($$(BR2_SSTATE_CACHE),y)
+			mkdir -p $$($(2)_DIR)
+			rm -f $$($(2)_TARGET_SSTATE_CHECKED) $$($(2)_DIR)/.sstate-hash
+			touch $$($(2)_DIR)/.sstate-force-miss
+endif
 
 $(1)-reinstall:		$(1)-clean-for-reinstall .WAIT $(1)
 
@@ -1400,7 +1453,7 @@ $$($(2)_TARGET_INSTALL_HOST):		PKG=$(2)
 $$($(2)_TARGET_BUILD):			PKG=$(2)
 $$($(2)_TARGET_CONFIGURE):		PKG=$(2)
 $$($(2)_TARGET_CONFIGURE):		NAME=$(1)
-$$($(2)_TARGET_RSYNC):			SRCDIR=$$(or $$($(2)_OVERRIDE_SRCDIR),$$(call qstrip,$$($(2)_SITE)))
+$$($(2)_TARGET_RSYNC):			SRCDIR=$$($(2)_RSYNC_SRCDIR)
 $$($(2)_TARGET_RSYNC):			RSYNC_EXCLUSIONS=$$(if $$($(2)_OVERRIDE_SRCDIR),$$($(2)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS))
 $$($(2)_TARGET_RSYNC):			PKG=$(2)
 $$($(2)_TARGET_PATCH):			PKG=$(2)
@@ -1465,13 +1518,13 @@ else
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
