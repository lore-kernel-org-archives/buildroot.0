Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00471606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mPuN7r6p
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0A2A80BE6;
	Wed, 30 Dec 2026 21:58:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id liAtpnLScOMp; Wed, 30 Dec 2026 21:58:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BAE1D80C9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667890;
	b=j/WKaMmY2xxGGGeKfUSR0gQhCKj3+2QbHOlIzsXQ3BOV2IUChZ2Si1Q1J1b3kqC/ZmDg
	 A8YNfJAnblWI8aOCleqrB6fdKuytpQsCdbE9yHps1i/WHg10bsOwmbgt3fyBP9TEyYpk1
	 DllZfH/dV+QqiWglfS28AEtYwjsMmvV+2o4gFyfYSldiZ910tA9LGCoLaMxnMrE65DgXe
	 wJoc01CU9iQuKKuNydzQRuTx4gUREtdRZPB2RL2VG7cz2tbMcB9xaBxu0dsymnZqV+zZj
	 LJUUFWS8e9aSRK1LJltjIx82Za6CQVkeyYfaTwQ9cZxU+LTi/Hz2lZ4H8WNQXAgl5WQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667890;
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
	bh=YWjGDjn+HcYknPlt0bRNVy2qv/Hi//DyCrk1sutEaDA=;
	b=EYhcxpoSwpjoFVz+S42z2RJoranhlusfT3O6AFl9f420049QfJRTHnU3iT7BPOg9qsu0
	 KeZV8pQYHHuJtwOb/DzqfSaOXPaZwJd0NNBvMaGVDjdSRkfuB4WIAuOr0sqCrQ0zCJMBB
	 XzSqH3ONXN5Zlo3vjvEZnXCZfupq6X/6zB7qsgvqNmb4J98B5qCxvYHiPb5I/kohq3Cx5
	 tTEqbEl4PMrJE6Pzx/5KQOqh9TN0UVRVu96e0LkVXDRWs1m4ioESNbtnGQxCWXfrQjMsr
	 ajMWaO5h6Bi8tMIRToUxXrcQm91h71XtHh1jl20+iXWB9qwkJ1oYIQw3C/cU0OHrYOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667890;
	bh=YWjGDjn+HcYknPlt0bRNVy2qv/Hi//DyCrk1sutEaDA=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=mPuN7r6pPqMqn3KbVd6FGUUKKNBWHaO6aJ1WlRqBFnQIhSsV1c345V430+nddyByo
	 SGa0p5i01xfyDZbKMBa6zI+QEESrGtkwBGsX/b8F3kw5LzlY0I0zFsd76mDiRsQEAm
	 jN6SHDCrEaeHlb6FP26YAITXBaHI3Qz98zGAg7f9EvgSTPEtz76WNo4quhC8fs4h2A
	 ZuIQkLuFlG2rotPU5seQghJZbun2pYf1hO3MGxmjz5d6GTan+aNFe5Z8NUpvQbKBzV
	 2oRKADg2is0jLC3QWAeDgt65vBb26vrXFTFRyueSYaPrjM3PWMG6o6nxayraWiF3lM
	 sarwqrZScKMPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BAE1D80C9C;
	Wed, 30 Dec 2026 21:58:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 019C73D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E645380C86
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C8A8tkTOBpFV for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7CB6480C79
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::661; helo=mail-pl1-x661.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pl1-x661.google.com (mail-pl1-x661.google.com
 [IPv6:2607:f8b0:4864:20::661])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7CB6480C79
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:07 +0000 (UTC)
Received: by mail-pl1-x661.google.com with SMTP id
 d9443c01a7336-2f7656669f6so44372005ad.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667886; x=1799272686;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AQpg4ZN0FhoPRKaeYaLEia56spyFonxE4rDGf/2Khx4=;
 b=PxvA3oEBkxOpcJhF5YWa+KXhDtRx0Jgg6eDBpXptxFPXP86CMTk267O54v0TEqBIuH
 NHEoe+4X7McKN3gdIH8GemINvKEMT/vGUfJWmKBThuzlYarGjd5qFi9RUMBGBUn/40lG
 Q3PRLpCp7sk+v5C9qk8RR1PCTQJ1NmMt3AqDCIacoraMAPNApizjogAMwrjPJNOOgfNe
 i2STatsLRkVBoDyEmIAg8p9fy8yiyOLs0cB6Qa7mj/s0Mz+h5zFPjb6q+kYw0QvUZRlr
 CAISqWe8CaNWZGIo/YBreoIZ/SOUrI7fE6TejhDeRHSAyyZh+Nu9etga6+IJxysuFIIX
 3fDQ==
X-Gm-Message-State: AB4q+uFSwrD24ug0JNcUgj9R487HmEPyZllitO599UJxCqJxTHOVXbub
 xURMoWKNy2ErhdxGagilQD70X1jYL/dbhmcZ2ez80TKVgvhWvuE2YpnW70epYmW5r45SFueK1Dv
 K95RwGfhPqf7hkt1qCXHUCNDGZ2ovm/XaAPfZLiMCv71q728hCEoli1mfZ3KkDMA618DW9RqI54
 crZfhiVWnuZc2VcUYrSFQ8slGqO11FmaLOJFUmTm0CeqA5pfZ/Ue50/MYO9VkUmV/u2Zz6vkWz1
 0pDAJ635NkCjSH0dw==
X-Gm-Gg: AZFdTZdCfR5vK6seeaWV9IfX6sJNHde7J2wKEm7hiNPg6BkpUX54M5aDb3o2hRZ/FOz
 d9vHH/AcLEJ2E5KORT66c0PGlG6k9ZX/zPav+dOwOvTT671vnvHAVryjF0Wbeha02xbXnpdMWR9
 Np5Ba4oZh+uZxI2Z5Bxy1atfVUd1SvnCcQEN3OjLh3b8TgEbrwYfcMNuya2smvDEUkdPBG5llIH
 ESin05Ic6t5TqbDHqLUMiXSVbkqQ24g5lfjUkxhdz6B44BF21i8vnr3TMFBXUqdC7h6p3T2dyWE
 kdC85n1D5ed/xPoyZJ9x3/+ZW+p6B5qI1/DGZqPmqgiolBeApWIlo3S9nmXXFZGOegNv7y6xEJr
 gsmpmQfycfTdwdmRYgxKGEArygURHmZ2RpJ1/3c/6nmMo31ZOcIKRftJU8pqrnlSCGUh14umQCw
 sZyNPOYr8xWr4GSgFWQjjaKMj8h6HLYJFRHYRTLG5uLZXSwbzvE6I=
X-Received: by 2002:a17:90a:e705:b0:3a5:c08:4c41 with SMTP id
 98e67ed59e1d1-3bbbb6be02dmr18487439a91.50.1798667886546; 
 Wed, 30 Dec 2026 13:58:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bc60b81e4esm11143627a91.3.2026.12.30.13.58.06
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1c04a487203so16686640c88.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:05 -0800 (PST)
X-Received: by 2002:a05:701a:cc50:10b0:1b7:8467:f7ee with SMTP id
 a92af1059eb24-1c9b893e84amr26842680c88.31.1798667884593; 
 Wed, 30 Dec 2026 13:58:04 -0800 (PST)
X-Received: by 2002:a05:701a:cc50:10b0:1b7:8467:f7ee with SMTP id
 a92af1059eb24-1c9b893e84amr26842633c88.31.1798667883731; 
 Wed, 30 Dec 2026 13:58:03 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm98864370c88.12.2026.12.30.13.58.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:02 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:01 -0800
Message-ID: <20261230215713.2274237-14-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 13/25] omniorb: avoid target-only patch hook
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
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Arnout Vandecappelle <arnout@rnout.be>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>,
 "Yann E. MORIN" <yann.morin.1998@free.fr>,
 Matt Weber <mlweber1@rockwellcollins.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Bernd Kuhls <bernd@kuhls.net>, Refik Tuzakli <tuzakli.refik@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>

In preparation for the introduction of out-of-tree package build, it
is important that we don't do different things in the patch hooks for
the target and host variant of a given package, because the source
tree will be shared between the target and host builds.

The omniorb package was doing exactly this: when
BR2_PACKAGE_OMNIORB_WITH_APPS was enabled, it was patching the source
code, but only for the target package.

We replace this solution by adding a patch to OmniORB, which allows to
conditionally enable or disabled the compilation of the apps and
services, which is then used by BR2_PACKAGE_OMNIORB_WITH_APPS in a
post configure hook.

Cc: Matt Weber <mlweber1@rockwellcollins.com>
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
[yann.morin.1998@free.fr: renumber patch]
Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
(cherry picked from commit c5fe01e3c525babdc6ad1939fb3f98eae91f7c9f)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 .../omniorb/0002-optional-appl-services.patch | 29 +++++++++++++++++++
 package/omniorb/omniorb.mk                    | 26 ++++++++---------
 2 files changed, 42 insertions(+), 13 deletions(-)
 create mode 100644 package/omniorb/0002-optional-appl-services.patch

diff --git a/package/omniorb/0002-optional-appl-services.patch b/package/omniorb/0002-optional-appl-services.patch
new file mode 100644
index 000000000000..9e3177465e27
--- /dev/null
+++ b/package/omniorb/0002-optional-appl-services.patch
@@ -0,0 +1,29 @@
+Add support for EmbeddedSystemWithApps
+
+The EmbeddedSystem option allows to disable building a lot of things
+from omniorb: tools, apps, services, python bindings, and more.
+
+However, there are situations where we want to disable all of these
+things, except apps and services. Therefore, as a quick workaround,
+this patch adds support for a EmbeddedSystemWithApps, which when
+defined, will build apps and services even if EmbeddedSystem is
+defined.
+
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
+Upstream: N/A (Buildroot specific)
+
+Index: b/src/dir.mk
+===================================================================
+--- a/src/dir.mk
++++ b/src/dir.mk
+@@ -16,6 +16,10 @@
+ SUBDIRS += appl services
+ endif
+ 
++ifdef EmbeddedSystemWithApps
++SUBDIRS += appl services
++endif
++
+ all::
+ 	@echo
+ 	@echo 'No "all" rule here.  If you want to build and export everything'
diff --git a/package/omniorb/omniorb.mk b/package/omniorb/omniorb.mk
index b61c7c3537bc..866d8d76b085 100644
--- a/package/omniorb/omniorb.mk
+++ b/package/omniorb/omniorb.mk
@@ -34,19 +34,6 @@ ifeq ($(BR2_PACKAGE_ZLIB),y)
 OMNIORB_DEPENDENCIES += zlib
 endif
 
-# The EmbeddedSystem define (set below in OMNIORB_ADJUST_TOOLDIR)
-# enables building of just the lib and disables building of
-# tools/apps/services.  In some cases the apps/services are still
-# required.  The tools however are host related and should never
-# be required on target.
-define OMNIORB_ENABLE_EXTRA_APPS
-	$(SED) 's:SUBDIRS += lib:SUBDIRS += lib appl services:g' $(@D)/src/dir.mk
-endef
-
-ifeq ($(BR2_PACKAGE_OMNIORB_WITH_APPS),y)
-OMNIORB_POST_PATCH_HOOKS += OMNIORB_ENABLE_EXTRA_APPS
-endif
-
 ifeq ($(BR2_STATIC_LIBS),y)
 define OMNIORB_DISABLE_SHARED
 	echo "BuildSharedLibrary =" >> $(@D)/mk/beforeauto.mk
@@ -67,5 +54,18 @@ define OMNIORB_ADJUST_TOOLDIR
 endef
 OMNIORB_POST_CONFIGURE_HOOKS += OMNIORB_ADJUST_TOOLDIR
 
+ifeq ($(BR2_PACKAGE_OMNIORB_WITH_APPS),y)
+# The EmbeddedSystem define (set above in OMNIORB_ADJUST_TOOLDIR)
+# enables building of just the lib and disables building of
+# tools/apps/services.  In some cases the apps/services are still
+# required.  The tools however are host related and should never
+# be required on target.
+define OMNIORB_ENABLE_EXTRA_APPS
+	echo "EmbeddedSystemWithApps=1" >> $(@D)/mk/beforeauto.mk
+endef
+
+OMNIORB_POST_CONFIGURE_HOOKS += OMNIORB_ENABLE_EXTRA_APPS
+endif
+
 $(eval $(autotools-package))
 $(eval $(host-autotools-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
