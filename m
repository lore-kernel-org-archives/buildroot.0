Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECF9606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lVkve/aL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7EDBD8085A;
	Wed, 30 Dec 2026 21:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iE2UKGDNdCCs; Wed, 30 Dec 2026 21:58:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 63FD480B79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667903;
	b=AGc+7WScDK4Q8Iti2Y9EhbBJAkkNBNyeIiymd1rlBZhgr/iIBie3/K3+Nij7Fu35TES4
	 WnmoeCkGEvRIBqiXpM8AWOC+4eHYjZSUw3+zMvJRaIlUt3ye1CvKJJxJKQeukuEBR+vGJ
	 npJjQwZM4UawgexcJINtVyx5A30U4q1bHDAw/BL26JT8T3pZ3PyWMSwkKv9F5Zam3Y4+s
	 5deS0HJzgpaNfHZgfHV97jJw2tL3PdB4EFEuwRqZJEyhLgCkVEK1j75vkdowAHkOMEcFS
	 2QoToINFNCR00LPTbl8hDZqfyMgBZI6n3eSWGLXskJ/yq66Kc7mUOqJmNBEi8iVfP7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667903;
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
	bh=EPA9YCWKu5yf4Piz3cjjgR42SGx6CQobx6V89ysDjw8=;
	b=UagaoLMYm00vUFLGN5MH1vDl0DvSrrPEMYfziS3WutAWg5Xwn79UZE9LQttsWI7a5yGA
	 bdz0xPjDtYzDOxaudQnjuWZW6k8oy0D+lUwQYrlxwO5SBS6MteJ7MT86Y2IXE9wTWHEk1
	 rWsLi6V0E0sSQZqtaBFbG1uSpQZbHXQcNeuQmHgzyKKfvJLZdXTCpNl7lgJj8ckVn/grE
	 Iwdm7lZ8mvq9Oeq/4d11RF4OB/930fgmsrLMEkSiYqOgUJHa7rXvpNMumEKhyqii4VAY5
	 0NyCqbABJqezIAWr76xfsX5jY/NeX+j/BiEMsSrWImYn5FLji5lIjQj3BbIiRkQszvA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667903;
	bh=EPA9YCWKu5yf4Piz3cjjgR42SGx6CQobx6V89ysDjw8=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=lVkve/aLj6Icw3ctmM6E662yVnGU3sWpZZmPAnJoB6UMGnuakCVsLhaPdDqDAFTlM
	 T1xCM7FOzWjpiIOvrsOFArKroDVX62CLMxTIDNrnUm/XN941xJlLceJNUoJpRZyaEQ
	 uIm2BUFKCzalm2lmh9XS7CgeQWiMM58dC1LFAUlrxxHIx2QsbsxIHKprn2p9dU4c8J
	 m/teoDEKfkpDzDtPEX1Grrm2W0Wr8HG6VuUHDLTSLuBfySkufl9x0qVSN7Td5ZKVzA
	 8NSaRMBpRO00zPZel5RwvU4aYWLqoXJ1UVZIGlullQc9zvR4B1Oi2GcCpil7V0WkXk
	 SlmVla0cMBqDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 63FD480B79;
	Wed, 30 Dec 2026 21:58:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E8E0C3D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DAB36402F4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uLa25k8cNnmf for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F2E7840340
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1061; helo=mail-pj1-x1061.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pj1-x1061.google.com (mail-pj1-x1061.google.com
 [IPv6:2607:f8b0:4864:20::1061])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F2E7840340
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:21 +0000 (UTC)
Received: by mail-pj1-x1061.google.com with SMTP id
 98e67ed59e1d1-3bb81a06d39so3581319a91.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667901; x=1799272701;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pYd8VIX166fIA6uyrI7fF7IWPLj8DMkFw9bvrNgt5Ks=;
 b=PJzhqMJ30Nt4oDOsD9k6wLeZEHkzgYY+SQQ2k0Mrey8gbOSv/3gB2cv++2eMLDZeFX
 E8cztz6+1A/ykNpszlqxErLd8SKrrC2l4r6Xab5QmR9z2xL7me2ZxvCe5WhEBOCXmQz0
 jXEC/hqUs0lUsJZRcGoEWhYd0fo+mq4Ky84FmVgbwBZOmZ7MfrKuGDXb2xIjdSO4btNP
 bY2nEKtUimpCzFHrJXkRabuA55ewR7ZWOz8qlOIYqCxpq4EHEmkRgQoP7OW9oJQRpvYX
 tWcXmF9yZBt1amzcxXpBvlI/oXIZqIZnteF1pu252NnInLcGNcGPNgIDHVDEk2lAjnZv
 Z62Q==
X-Gm-Message-State: AB4q+uFO2ZE6SRNW46V+x23z6Hp2BHSdX7XXsvKKK/ZvK5XRonlEOQ+N
 7rRVwd16H41ZBSEAJ4Ep68gAr/sZ55qNvLcVWGxjTGbSQk6awxBmCOKkL507srPlFokkHfpaG60
 jhZZn72pQVWEQKPiSCYs4YtKO5uhPRe26+eCcQh4efrivwFqom5k/A7/xTHR7DQxZrWQc5rDfrd
 xht1oG9+PyuX5BqhxQ+qEvnQnflMhsRXAk+IX6zZdyDWDDJOOsELy3qd4lQ+pdiXJgz1rBGmSLI
 spkg8rObbS3anMSCw==
X-Gm-Gg: AZFdTZdjaHyUSOmOOl/HkSlwV5nBGZ5kWB1/ILNdrsgSq7LBdCk/HEBK2I9lh9YEyWp
 MLBR3fz1aWA81SvcIkRm8ysspO6yhixwe8Xkmuzq0XuNyU9jnk9XpqYYb+E5DesBFJfmv9Hx4T7
 YONLHN25cVvqdc453NfGKOSipidG7BSIV+Kq4KVygGcMAyfgI8qSupBKxdW1ukQjz2ow6nJ8kP5
 7lQ7cEkdL/qu80R6Vu79RzUaav6L1WhxhibVqSfou2tIndtuA5A5+TmYAwjH2osNxidxFXymoSO
 VkmotgTtF3b0Jwsq99Y8jMrj/8+9dCLqFcIcuYt1htu1KIztde6RrhwGxOnTGv8fdptpUa8k80f
 /3ci7veYQ16pdf+UmnG1DpKyFdmiKYZudd36cHLfXae5su3x5zg2yJ2VebdnXphDbWsIMhN2o5m
 O7spVY6idIfggg1pUU/xP4xpxlTm603mLhbsq2CRQtXCO/00oM
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id
 98e67ed59e1d1-3bbbbbd0e86mr22415779a91.67.1798667900729; 
 Wed, 30 Dec 2026 13:58:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9c9340f6bsm23767887a91.3.2026.12.30.13.58.20
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5fdc87a66so12646633c88.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:19 -0800 (PST)
X-Received: by 2002:a05:7022:b14a:10b0:1c2:a14d:7ebc with SMTP id
 a92af1059eb24-1c9b893ff26mr25341626c88.21.1798667899090; 
 Wed, 30 Dec 2026 13:58:19 -0800 (PST)
X-Received: by 2002:a05:7022:b14a:10b0:1c2:a14d:7ebc with SMTP id
 a92af1059eb24-1c9b893ff26mr25341585c88.21.1798667898262; 
 Wed, 30 Dec 2026 13:58:18 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm100239775c88.13.2026.12.30.13.58.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:17 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:03 -0800
Message-ID: <20261230215713.2274237-16-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 15/25] infra: host packages inherit the
 target extra downloads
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Yann E. MORIN" <yann.morin.1998@free.fr>

Some packages need extra downloads, which are then extracted in their
source trees. Up until now, this was only used by target packages.

For example, perl will need perl-cross.

But with the upcoming merge of the host and target soruce trees, we
will also need those extra downloads for the host variants.

Update the three packages that already duplicated the host extra
downloads from the target ones.

There are three packages left that define host extra downloads, but
those packages  do not have a target variant, so we can leave them
as-is.

Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
(cherry picked from commit 01540f0ee0cf07f77ef0dbf99d3d74f95b17f121)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 docs/manual/adding-packages-generic.adoc | 4 ++++
 package/android-tools/android-tools.mk   | 1 -
 package/binutils/binutils.mk             | 1 -
 package/gdb/gdb.mk                       | 1 -
 package/pkg-generic.mk                   | 9 +++++++++
 5 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/docs/manual/adding-packages-generic.adoc b/docs/manual/adding-packages-generic.adoc
index e7547460fd50..01c759796f76 100644
--- a/docs/manual/adding-packages-generic.adoc
+++ b/docs/manual/adding-packages-generic.adoc
@@ -281,6 +281,10 @@ not and can not work as people would expect it should:
   to be downloaded is located at +LIBFOO_SITE+. Buildroot will not do
   anything with those additional files, except download them: it will
   be up to the package recipe to use them from +$(LIBFOO_DL_DIR)+.
+  When +HOST_LIBFOO_EXTRA_DOWNLOADS+ is not defined, it defaults to
+  the value of +LIBFOO_EXTRA_DOWNLOADS+. To prevent the host variant
+  from downloading those files, explicitly define
+  +HOST_LIBFOO_EXTRA_DOWNLOADS+ as empty.
 
 * +LIBFOO_SITE_METHOD+ determines the method used to fetch or copy the
   package source code. In many cases, Buildroot guesses the method
diff --git a/package/android-tools/android-tools.mk b/package/android-tools/android-tools.mk
index 20e26839f977..e30fce8ab7e3 100644
--- a/package/android-tools/android-tools.mk
+++ b/package/android-tools/android-tools.mk
@@ -8,7 +8,6 @@ ANDROID_TOOLS_SITE = https://launchpad.net/ubuntu/+archive/primary/+files
 ANDROID_TOOLS_VERSION = 4.2.2+git20130218
 ANDROID_TOOLS_SOURCE = android-tools_$(ANDROID_TOOLS_VERSION).orig.tar.xz
 ANDROID_TOOLS_EXTRA_DOWNLOADS = android-tools_$(ANDROID_TOOLS_VERSION)-3ubuntu41.debian.tar.gz
-HOST_ANDROID_TOOLS_EXTRA_DOWNLOADS = $(ANDROID_TOOLS_EXTRA_DOWNLOADS)
 ANDROID_TOOLS_LICENSE = Apache-2.0
 ANDROID_TOOLS_LICENSE_FILES = debian/copyright
 ANDROID_TOOLS_DEPENDENCIES = host-pkgconf
diff --git a/package/binutils/binutils.mk b/package/binutils/binutils.mk
index 41f81699ee0e..58d296d8e69f 100644
--- a/package/binutils/binutils.mk
+++ b/package/binutils/binutils.mk
@@ -139,7 +139,6 @@ endef
 BINUTILS_POST_EXTRACT_HOOKS += BINUTILS_XTENSA_OVERLAY_EXTRACT
 BINUTILS_EXTRA_DOWNLOADS += $(ARCH_XTENSA_OVERLAY_URL)
 HOST_BINUTILS_POST_EXTRACT_HOOKS += BINUTILS_XTENSA_OVERLAY_EXTRACT
-HOST_BINUTILS_EXTRA_DOWNLOADS += $(ARCH_XTENSA_OVERLAY_URL)
 endif
 
 # Hardlinks between binaries in different directories cause a problem
diff --git a/package/gdb/gdb.mk b/package/gdb/gdb.mk
index 3fad2e2ae38b..725bffe554d0 100644
--- a/package/gdb/gdb.mk
+++ b/package/gdb/gdb.mk
@@ -39,7 +39,6 @@ endef
 GDB_POST_EXTRACT_HOOKS += GDB_XTENSA_OVERLAY_EXTRACT
 GDB_EXTRA_DOWNLOADS += $(ARCH_XTENSA_OVERLAY_URL)
 HOST_GDB_POST_EXTRACT_HOOKS += GDB_XTENSA_OVERLAY_EXTRACT
-HOST_GDB_EXTRA_DOWNLOADS += $(ARCH_XTENSA_OVERLAY_URL)
 endif
 
 ifeq ($(GDB_FROM_GIT),y)
diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index c0c003410ab7..7c1c7b90e77d 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -595,6 +595,15 @@ ifndef $(2)_PATCH
  endif
 endif
 
+# The host variant inherits the extra downloads of the target variant, unless
+# it defines its own. Test the origin rather than using ifndef, so that a host
+# package can opt out by explicitly setting an empty HOST_FOO_EXTRA_DOWNLOADS.
+ifeq ($$(origin $(2)_EXTRA_DOWNLOADS),undefined)
+ ifneq ($$(origin $(3)_EXTRA_DOWNLOADS),undefined)
+  $(2)_EXTRA_DOWNLOADS = $$($(3)_EXTRA_DOWNLOADS)
+ endif
+endif
+
 $(2)_MAIN_DOWNLOAD = \
 	$$(if $$($(2)_SOURCE),$$($(2)_SITE_METHOD)+$$($(2)_SITE)/$$($(2)_SOURCE))
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
