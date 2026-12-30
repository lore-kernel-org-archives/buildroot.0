Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD894606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EugFJpyL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92C0980AC2;
	Wed, 30 Dec 2026 21:57:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q_AiWqDXD6kW; Wed, 30 Dec 2026 21:57:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1441880BBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667869;
	b=A3c1qu04VtLQYPOoQEGmTzPetP2ueCD3KJe2v49PHhAyHzlTmHDzYQownW9B/Fp1pwUG
	 +mno1TJhpFzTtoK60SyJIE+achWL9/WQOBxOBCYfg3hY4RK62aVLRL7sW8LKfX9/oo8p0
	 KxaLEeS2SGwsj9BQ60JKG2hkNaiTYlj4GjVWqmRbp2I08f43rL1PJdULWoMOWdu9Lnm0w
	 q3Uny/K7gJcXXqFPGIPhXaGT0Bj8XOyPocyfZNTUHNgjEA10vPnQTPqa9C9BDu6reU08P
	 yHGj3UKVk2927Wug8k/RNSuu+KMReUjDps7OVhZZqmyyAv991i/i4Nyc907vvr5N/+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667869;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-DetectorID-Processed:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=koC48GwAcxqNexum7SfG/FEx9Ehua6txd8EzHTFZyKI=;
	b=NFJZ9/O4b8r98kRAUDQii50o+any7Rv70GqvHfHK9KOsK26OPfxP3u3Zgm4Vy5LlMuMG
	 A54okGAAS7714oRUX0jCjyNbUhkUSQc+8LBl/W0INOZHwq+lXwSb2udfyF8ra45UHNVye
	 r1MpdW4Sl1yLZmv3dnwCb8fN6f+6fqtfJRngzX8G6Xn+VaIBbSuIC8t8SVoHAsek7VphC
	 ajOcNCpr2WCrBBAZmQ4X+CZY5sNN1yssRgNOUR5dNhjti60CA8Cb0oSVuz2FJue+RB6/I
	 qQzG0RmfhHxAoQPOv3G5BOA1w3U2zybk/Z8IO8b2UMF4rKa/uA5FRsgtiN5c68uxjEQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667869;
	bh=koC48GwAcxqNexum7SfG/FEx9Ehua6txd8EzHTFZyKI=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=EugFJpyLF0QxBbmd6jo750EBNszvNbR+LHE1RnzTaB3nsopdbZapKkP15GBtpqSNd
	 mLn/D/7xw6pyzcL3XPnA1i7I03ATiM+z0t0volV8MAWbyS733JEHDRn3TnmrVbice8
	 gn5WYULJOpXeJn25TAvKj7J9QNsqEPc6BuPlhUZ3mP7z1d6L9a8lDF+d48RaXouYLY
	 Ybb7hXOS1gwI2lwO/MLhOlHcz62939Yp+uc8mZbsJtiYppKjF8N/NdeWmuIXWMTVBe
	 ouh6za1VZRDC2Yd3LQZ/O70VsJFmKm2/dgyyHd17YUr0AeAVOe/ALP/rYMRO5Nt9ju
	 RlV9UNcnkyEWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1441880BBC;
	Wed, 30 Dec 2026 21:57:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F2A11A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D87A80BAA
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W2UKhNgJGDX5 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:57:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2513380B84
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e64; helo=mail-vs1-xe64.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-vs1-xe64.google.com (mail-vs1-xe64.google.com
 [IPv6:2607:f8b0:4864:20::e64])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2513380B84
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:40 +0000 (UTC)
Received: by mail-vs1-xe64.google.com with SMTP id
 ada2fe7eead31-7db17787a16so2062086137.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667859; x=1799272659;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PXgDuYgJjErZg6n7ePms4nI+yVnv+l2hblk9zsFmLV0=;
 b=d8iNjF8W7wsJOqDAVzAKgFbiWL7YRuI8yLLzRdh8LqLkIzHs/dAkTiXhfxhBrnf9CS
 g33rvvRh40vrRepORzG6qDWB/2Xz2WGDNHSZuB5Dzm0VD0LQbw1yW1fNgvPrrpiUMXJN
 eOJHeVwPszPZwApS1oAiRVBn0eqL6bSG4OwV5ha+nLOmoM8CA2t+yPrZc9dvIfw5KP3b
 ihp9Cot0Y5VYy0wLwYHtzSvLO8ljijJmUesMk/wkB3bM5BmSxiiDxzBBldA8HiMOOaIl
 cqrUPA79wSwivaFkfGWd1OaLDGwkksuHVxxdD760EQ4Je5+RbB2naqEgyxuUyW6bQ+Y4
 x22w==
X-Gm-Message-State: AB4q+uGNZ3YuduDkO6ePBJ5zuC1LDyR31V9BcQQp0rdUbi6BH9AUXI08
 ewwoK2civVnQo81CK/dn+XHQCyDYiLk1rPt/0j+fN72X7eY1ADMg1WQpgG92qhJvkXCkhjt/cfe
 oKmAr9RO3FYFAKzIm6TTy1ffSevwRduV9/qd0q8df5maJq1RBBMZctMcTftExXBw6pgdN5ftM1p
 OdSLmTVERGbUvpfxgwmwXY1ZBoMMJ4ymevpf7PDegA1Hqy4UkPgYBCp0eerokmKOApDzwWmuJdW
 iYl7IUdoWNTuk1AGw==
X-Gm-Gg: AZFdTZdXLdU97uqvtxk3fIZTikpLyvHmn+enKz45rNI0rU/FW9feqeffv74WOuCtJof
 rn1JEwN3wj2hf3cZWqxJFbSCtz8YtekNUrGq8MGG+bXPLoeuhiB4W4NKLeF2jnSQwVxuJh+CBSi
 KOik/kqVHXAMepkkYKzrxFoaT9J4b0KDiUNt2Lyyyf5X5u+NXi/rFc/6RiL8plsF30b/6ridHe6
 E9d63/Qev5m25O7AdTzZZ2vRDuVTIfd2UoEvD/WOGd+b57J9DBEO+eWKArykibQUyW/f/7r36N4
 X7BAsEd/T/xatjpg/OHNmorzw618F1hclZM9NGfGCKWwnvpQodKLfozcBVQqGhMRdKiMhIKLAc1
 tAZHGdzUK8h01IQldNuW+YIWjvOMoaJimEYjJbmwxv4gXsCRgU6sYQY7XLz7DRYoiCTegbhhT+N
 EcSiIv0roW36gcxVF7H9qQ9cUnZaL0l0U3iNIcxXZ+Qf9enPjU
X-Received: by 2002:a05:6102:3f41:b0:7c3:8150:83e7 with SMTP id
 ada2fe7eead31-7ddc00495f2mr6803259137.9.1798667859387; 
 Wed, 30 Dec 2026 13:57:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 a1e0cc1a2514c-9a35925bd4fsm1711013241.10.2026.12.30.13.57.39
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:57:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38aad61c18cso25788858eec.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:39 -0800 (PST)
X-Received: by 2002:a05:693c:88c2:20b0:38d:539e:c21b with SMTP id
 5a478bee46e88-38d539eca03mr12834823eec.7.1798667858188; 
 Wed, 30 Dec 2026 13:57:38 -0800 (PST)
X-Received: by 2002:a05:693c:88c2:20b0:38d:539e:c21b with SMTP id
 5a478bee46e88-38d539eca03mr12834766eec.7.1798667857508; 
 Wed, 30 Dec 2026 13:57:37 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm64404676eec.27.2026.12.30.13.57.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:36 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:53 -0800
Message-ID: <20261230215713.2274237-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 05/25] package: use <pkg>_SRCDIR for the
 source-related stamp files
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Gary Bisson <bisson.gary@gmail.com>, Romain Naour <romain.naour@gmail.com>,
 Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Arnout Vandecappelle <arnout@rnout.be>, Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 "Yann E. MORIN" <yann.morin.1998@free.fr>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>

As part of the out-of-tree mechanism introduction, <pkg>_DIR isn't
clear, because it doesn't tell whether it refers to the source or build
directory.

Therefore, we modify the package infrastructure to use <pkg>_SRCDIR for
everything that relates to the package sources: the download, extract,
rsync and patch stamp files, and the list of applied patches. We also
adjust the corresponding make rules.

The other stamp files (configure, build, install) remain in <pkg>_DIR,
the top directory of the package in $(BUILD_DIR). They can not be moved
to <pkg>_BUILDDIR, because this may be a sub-directory of the package
directory, e.g. for the cmake packages that are not built in their
source directory, or that have a <pkg>_SUBDIR. This would change the
value of $(@D) in the build and install commands and hooks of those
packages.

This is also true for the dirclean stamp. This stamp file is never
created; it only serves to have a correct $(@D) to be able to remove
the package directory, so it has to be at the top of it.

Note that at this point, $(BUILD_DIR) and $(SRC_DIR) still point to the
same directory, and <pkg>_SRCDIR and <pkg>_DIR are identical, so this
commit is really a no-op.

Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
[yann.morin.1998@free.fr:
  - rebase on master
  - change the location of the dirclean stamp
  - expand commit log accordingly
]
Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
(cherry picked from commit a1048c500d134df5ba3d92be463e190ce7768274)
[Florian:
  - move after the introduction of SRC_DIR and <pkg>_SRCSUBDIR
  - keep the dirclean and build-related stamps in <pkg>_DIR
  - reword the commit log accordingly
]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/pkg-generic.mk | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index 64450204c7ca..5e864e23d28a 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -171,7 +171,7 @@ endef
 ################################################################################
 
 # Retrieve the archive
-$(BUILD_DIR)/%/.stamp_downloaded:
+$(SRC_DIR)/%/.stamp_downloaded:
 	@$(call step_start,download)
 	$(call prepare-per-package-directory,$($(PKG)_FINAL_DOWNLOAD_DEPENDENCIES))
 	$(foreach hook,$($(PKG)_PRE_DOWNLOAD_HOOKS),$(call $(hook))$(sep))
@@ -196,7 +196,7 @@ $(BUILD_DIR)/%/.stamp_downloaded:
 	$(Q)touch $@
 
 # Retrieve actual source archive, e.g. for prebuilt external toolchains
-$(BUILD_DIR)/%/.stamp_actual_downloaded:
+$(SRC_DIR)/%/.stamp_actual_downloaded:
 	@$(call step_start,actual-download)
 	$(call DOWNLOAD,$($(PKG)_ACTUAL_SOURCE_SITE)/$($(PKG)_ACTUAL_SOURCE_TARBALL))
 	$(Q)mkdir -p $(@D)
@@ -204,7 +204,7 @@ $(BUILD_DIR)/%/.stamp_actual_downloaded:
 	$(Q)touch $@
 
 # Unpack the archive
-$(BUILD_DIR)/%/.stamp_extracted:
+$(SRC_DIR)/%/.stamp_extracted:
 	@$(call step_start,extract)
 	@$(call MESSAGE,"Extracting")
 	$(call prepare-per-package-directory,$($(PKG)_FINAL_EXTRACT_DEPENDENCIES))
@@ -219,7 +219,7 @@ $(BUILD_DIR)/%/.stamp_extracted:
 
 # Rsync the source directory if the <pkg>_OVERRIDE_SRCDIR feature is
 # used.
-$(BUILD_DIR)/%/.stamp_rsynced:
+$(SRC_DIR)/%/.stamp_rsynced:
 	@$(call step_start,rsync)
 	@$(call MESSAGE,"Syncing from source dir $(SRCDIR)")
 	@mkdir -p $(@D)
@@ -231,7 +231,7 @@ $(BUILD_DIR)/%/.stamp_rsynced:
 	$(Q)touch $@
 
 # Patch
-$(BUILD_DIR)/%/.stamp_patched:
+$(SRC_DIR)/%/.stamp_patched:
 	@$(call step_start,patch)
 	@$(call MESSAGE,"Patching")
 	$(foreach hook,$($(PKG)_PRE_PATCH_HOOKS),$(call $(hook))$(sep))
@@ -847,11 +847,11 @@ $(2)_TARGET_INSTALL_IMAGES =	$$($(2)_DIR)/.stamp_images_installed
 $(2)_TARGET_INSTALL_HOST =	$$($(2)_DIR)/.stamp_host_installed
 $(2)_TARGET_BUILD =		$$($(2)_DIR)/.stamp_built
 $(2)_TARGET_CONFIGURE =		$$($(2)_DIR)/.stamp_configured
-$(2)_TARGET_RSYNC =		$$($(2)_DIR)/.stamp_rsynced
-$(2)_TARGET_PATCH =		$$($(2)_DIR)/.stamp_patched
-$(2)_TARGET_EXTRACT =		$$($(2)_DIR)/.stamp_extracted
-$(2)_TARGET_SOURCE =		$$($(2)_DIR)/.stamp_downloaded
-$(2)_TARGET_ACTUAL_SOURCE =	$$($(2)_DIR)/.stamp_actual_downloaded
+$(2)_TARGET_RSYNC =		$$($(2)_SRCDIR)/.stamp_rsynced
+$(2)_TARGET_PATCH =		$$($(2)_SRCDIR)/.stamp_patched
+$(2)_TARGET_EXTRACT =		$$($(2)_SRCDIR)/.stamp_extracted
+$(2)_TARGET_SOURCE =		$$($(2)_SRCDIR)/.stamp_downloaded
+$(2)_TARGET_ACTUAL_SOURCE =	$$($(2)_SRCDIR)/.stamp_actual_downloaded
 $(2)_TARGET_DIRCLEAN =		$$($(2)_DIR)/.stamp_dircleaned
 
 # default extract command
@@ -1180,7 +1180,7 @@ else
 			$$$${f} \
 			$$($(2)_REDIST_SOURCES_DIR) || exit 1; \
 		printf "%s\n" "$$$${f##*/}" >>$$($(2)_REDIST_SOURCES_DIR)/series || exit 1; \
-	done <$$($(2)_DIR)/.applied_patches_list
+	done <$$($(2)_SRCDIR)/.applied_patches_list
 endif # other packages
 
 endif # redistribute
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
