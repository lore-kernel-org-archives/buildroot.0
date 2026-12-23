Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F3E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=femyS/12;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vw4gvEYY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF45340B55;
	Wed, 23 Dec 2026 22:10:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OT2uZ2D3BJ3B; Wed, 23 Dec 2026 22:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EE1E340B87
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798063807;
	b=kwKPC8ao5YMR9SiOB3TaWT62obsn7myLJljlUMBxTxM0RlIfI5jgTxWPSUryBm9omIBP
	 iBIFPE3D3bN3nuTlRTWM/5vxGCDBFS1xE6VOCkE3Fn5UGz6UdK63arr33VWWzYnHqBw03
	 JSjdmp4THnZEEX2mrUpTFn25FNscr+QsUxWtG+5GSUZ4eErHsb7FUvsmW9lWYIBnewcfk
	 ileU+c+3E8O5288WPha7pRp/cfeeeR6wLT4ab8JrWIMBiEvG09C+W+kGkHAieqoxGR6ea
	 j14nQjEXLQCtXDWmnyv+42quaS45Js4KoCdje0jPB3rPkpLjeLb4lN3Y+V7MN/UOzvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=UB4WyzbE6CRIxKos607/0cXbM+YQeYgrIp/OfuvGuUo=;
	b=QmnoSwZXuFNbrvKd3ICmkjCZWPXO2nNOGW1s572acXQ9fR3HriTJ7eCi1iC5Ev5PXmm5
	 vczwdNxUZ8eew4KmOJ9jMrTH4GGnrkomCRi03MvIgPYW4fwYl3wm+sOB08XmZm4ksfZBx
	 OTYVqY8Ftok9S6qo0wE7vLsd1w8ToFDNgyoZs6a8YHLmVNuAaX79j6I9ZNNP+414ETxq3
	 yLioQ7ZEv9MDcnm0pUfkSFXocCwX8N948mCkHLi8yrakjGKh41ybZO/xBMOIJzc79uavd
	 57kzHvcwEj61XWDEPX7jZe5GrwZAXYTxpZB2rS5d/XFg5t32DzvXRO9p1dZMosNceXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vw4gvEYY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798063807;
	bh=UB4WyzbE6CRIxKos607/0cXbM+YQeYgrIp/OfuvGuUo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=femyS/12Ukh/Ibao/XIGlcVTaooGmWm4gQdzb8P+i3F0tLGQTF7AzNW9ZjaV+Lzj0
	 gELX0wt6PBzDNXHlwa0P7ndBSDLDiIRyDJ49QjezLQWbFiPvX52fogsl6EAX68lWsl
	 bQEjmpUOX9whcjscSUfzGdrteFLbX+RxwK2GLUsxSqH9KbMXGgN420ySnklUKZUR+8
	 vvrqnlgInF6MFjfUgeRE45LAbuF6wupuS5EGmClsWepsR+B4fVk4bFOSDOoROcp6LX
	 Rh9xRbWg2keSJAqw9qQ7paTS2zXwqrgpHAsX8MbnWGJWuLvIHE9vESiWihRe/PhQP4
	 EtebRr1FIcdCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE1E340B87;
	Wed, 23 Dec 2026 22:10:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D8D272F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BD1FA40B87
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2faZsS4_COwY for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:10:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E322C40B55
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Vw4gvEYY
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E322C40B55
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:04 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-483c607ccb4so1418609fac.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798063803; x=1798668603; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ox9R1M5bKhKbtHZ+w+7ZF7KXkv5692P4F6bfINbQH3E=;
 b=Vw4gvEYYI4Tfp/zCVMqWT8mTOxXKyh4hKpk0liD73ne+/gs5TYk55EiArsDvGo6J3L
 oUo8yLb5PxvyQSA8SbsMA0HlNwyU+Xdo48wubpLPBdsIY+UnSLBCgSUy5imgVBhHEvna
 WvQBSTO0QyIB8uYdd1a2Jhz8esUX2tdc9i9W557wQIlo0790icb7vviEhmqdsW1UP+1I
 E5Kbw/ZORVFBRMb8sHYbNJhGE6zP49NYRdF6hGg2r/CIt9kymVzU6aWk45rMlKQywNTO
 JsfPFFGDPC0ortqsSwyVMpCzMBmfeH6vfqRqa0klwm+ViuNzDatnzjAb76MZ8PU7ijW9
 2TNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798063803; x=1798668603;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ox9R1M5bKhKbtHZ+w+7ZF7KXkv5692P4F6bfINbQH3E=;
 b=CVcXnUT9yVq1WKpoZEfZbwRtsoTqB+mCZ86RZjfAPNbICj4gFEVpFXX100OPlCeXAA
 BDKPurPo1Ya3Mr5sSgt4pzDJx17gbtSDxDbeDCAfdlVlhSGqetNT+mPNFZ6zVvxErB4S
 BqTLswKyAUTyFnrSuuJqfpAa70Z3ZYeIMw3440FuapQgD2zc4YOTCM+83siJ/hfvCXcF
 guDT7EEhjTzUER90H7RErmgp/PyRuN2vYS3E6VZ2vGTVtzfszwRFNvd79McgRxjbuwWR
 S0PtTy3++8q/n94w2uBcN7GZPaDGdARlZKPFWU1XT/7WLxqTmDKpFfVq9TWJIVS8txYt
 gT0Q==
X-Gm-Message-State: AB4q+uEMfOIsApZs0NcxHxITLo5lcQnmEuNXbySQQlN7gaiG8g65uyPu
 Bpha3hZKtSEesBIG4OlHUbQoWtrGvH1OE9hgSRggx2bFqrYF/R6H6jDApp7m6G9k
X-Gm-Gg: AZFdTZelkb0fm7B2Vm7wHY+uwNF6l0q2veX7xiPha6rOcRO6s0dzVhycb8Ki7HidAH+
 WILLu3Hj/n7eWhc90/kKw3rkgZKzjOwqWQWeIYws2CRyFGcyKLSnaWmpddsveNnVhh7UPYzK6zO
 EThIfwUWDzetciVHu75dKab5/RH/jgTon6XKRUJk1RzVqAmy5M7qd9Z3vM8IPo17N2anhJWwY/V
 9Up+w5AX0DLn9gQD/poQltpa4W1JiSmoX+PiUjxssWRKr2rMh4hqmX5WR6Ss1FGYKMCTnTsLE97
 M9QU+sixAhdeFbsPI+3wWhzw66SDt2PEwNPZEx+HYbsCTZxfIvz0EGQrB+AEqr1NIqwHzH5KQrd
 uDY5HjF387H40v9EZWQDYSxyEF5rYb8r1t+ZnThS+xHRoCYMRWqzETzjOzdkrzglVPBUEBI0hxV
 8gJrlG7UwOli3fqeYMjSjx3rqd/fpY6xczxOIpaOS9dgK4TJwEQQKfrQXWj6ix6KhC7piF6q04I
 8mjuIkLkWhVw3W2UKWQRwGK1L/aM5E5YvAAJs+mXW1YcU7YqRbk6aQzNGNZPhiNXyDZRfAAVRRR
 5z/Hs04rpPYexwaRrl/cf0oFGQjpbkHxz1RjYjJ9Ta58M70qcfVoz7H1CQVuFne/OT9HXkLLI3/
 WN2GwXWt+0tAwur5Yu9ql+lBboS2AAH99Ck9ZNXy+eTdluxVoI1QlXCJLWZMdDB7q3LZE7UXn6r
 XaJBx8NHTQlHcyF0p/btCimup09HFJ68PMbXaUfB3he6xOJVhjX9tnwY+wSL78DVDTa+gbfsqDi
 9E6DPm/K/v/fTD+Xr6Ta5sTmCw9cS4rrx4QxSyiQDghLg==
X-Received: by 2002:a05:6871:5305:b0:494:abea:ad80 with SMTP id
 586e51a60fabf-51a7682acabmr6127029fac.28.1798063803411; 
 Wed, 23 Dec 2026 14:10:03 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5227b135d87sm1611579fac.10.2026.12.23.14.10.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 14:10:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 15:09:56 -0700
Message-ID: <20261223220959.552929-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223220959.552929-1-james.hilliard1@gmail.com>
References: <20261223220959.552929-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/5] package/pkg-meson: share cross-file
 generation
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Xukai Wang <kingxukai@zohomail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Olivain <ju.o@free.fr>,
 Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>,
 Guillaume William Brs <guillaume.bressaix@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Woodrow Douglass <wdouglass@carnegierobotics.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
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

Extract the cross-file generation and compiler flag defaults for use
by the meson-python backend. Keep package-specific binaries,
properties and flags in the common implementation.

Default Fortran flags to TARGET_FCFLAGS, as for the C and C++ flags.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
  - Correct the cross-compilation.conf filename in the manual
    (Giulio Benetti).
---
 docs/manual/adding-packages-meson.adoc | 12 ++++++++----
 package/pkg-meson.mk                   | 25 +++++++++++++++++--------
 2 files changed, 25 insertions(+), 12 deletions(-)

diff --git a/docs/manual/adding-packages-meson.adoc b/docs/manual/adding-packages-meson.adoc
index 01891e03cc..163299ce2a 100644
--- a/docs/manual/adding-packages-meson.adoc
+++ b/docs/manual/adding-packages-meson.adoc
@@ -97,16 +97,20 @@ will therefore only use a few of them.
   configuration step. By default, empty.
 
 * +FOO_CFLAGS+, to specify compiler arguments added to the package specific
-  +cross-compile.conf+ file +c_args+ property. By default, the value of
+  +cross-compilation.conf+ file +c_args+ property. By default, the value of
   +TARGET_CFLAGS+.
 
 * +FOO_CXXFLAGS+, to specify compiler arguments added to the package specific
-  +cross-compile.conf+ file +cpp_args+ property. By default, the value of
+  +cross-compilation.conf+ file +cpp_args+ property. By default, the value of
   +TARGET_CXXFLAGS+.
 
 * +FOO_LDFLAGS+, to specify compiler arguments added to the package specific
-  +cross-compile.conf+ file +c_link_args+ and +cpp_link_args+ properties. By
-  default, the value of +TARGET_LDFLAGS+.
+  +cross-compilation.conf+ file +c_link_args+ and +cpp_link_args+ properties.
+  By default, the value of +TARGET_LDFLAGS+.
+
+* +FOO_FCFLAGS+, to specify compiler arguments added to the package specific
+  +cross-compilation.conf+ file +fortran_args+ property. By default, the
+  value of +TARGET_FCFLAGS+.
 
 * +FOO_MESON_EXTRA_BINARIES+, to specify a space-separated list of programs
   to add to the `[binaries]` section of the meson `cross-compilation.conf`
diff --git a/package/pkg-meson.mk b/package/pkg-meson.mk
index 5f7eed9edf..f1fb69c240 100644
--- a/package/pkg-meson.mk
+++ b/package/pkg-meson.mk
@@ -113,6 +113,13 @@ PKG_MESON_HOST_OPTS = \
 	--wrap-mode=nodownload \
 	-Dstrip=true
 
+define PKG_MESON_SET_TARGET_FLAGS
+$(1)_CFLAGS ?= $$(TARGET_CFLAGS)
+$(1)_LDFLAGS ?= $$(TARGET_LDFLAGS)
+$(1)_CXXFLAGS ?= $$(TARGET_CXXFLAGS)
+$(1)_FCFLAGS ?= $$(TARGET_FCFLAGS)
+endef
+
 # Generates sed patterns for patching the cross-compilation.conf template,
 # since Flags might contain commas the arguments are passed indirectly by
 # variable name (stripped to deal with whitespaces).
@@ -138,6 +145,14 @@ define PKG_MESON_CROSSCONFIG_SED
         $(TOPDIR)/support/misc/cross-compilation.conf.in
 endef
 
+define PKG_MESON_GENERATE_CROSS_FILE
+	mkdir -p $($(PKG)_SRCDIR)/buildroot-build
+	sed -e "/^\[binaries\]$$/s:$$:$(foreach x,$($(PKG)_MESON_EXTRA_BINARIES),\n$(x)):" \
+	    -e "/^\[properties\]$$/s:$$:$(foreach x,$($(PKG)_MESON_EXTRA_PROPERTIES),\n$(x)):" \
+	    $(call PKG_MESON_CROSSCONFIG_SED,$(PKG)_CFLAGS,$(PKG)_CXXFLAGS,$(PKG)_LDFLAGS,$(PKG)_FCFLAGS) \
+	    > $($(PKG)_SRCDIR)/buildroot-build/cross-compilation.conf
+endef
+
 ################################################################################
 # inner-meson-package -- defines how the configuration, compilation and
 # installation of a Meson package should be done, implements a few hooks to
@@ -162,20 +177,14 @@ define inner-meson-package
 ifndef $(2)_CONFIGURE_CMDS
 ifeq ($(4),target)
 
-$(2)_CFLAGS ?= $$(TARGET_CFLAGS)
-$(2)_LDFLAGS ?= $$(TARGET_LDFLAGS)
-$(2)_CXXFLAGS ?= $$(TARGET_CXXFLAGS)
+$(call PKG_MESON_SET_TARGET_FLAGS,$(2))
 
 # Configure package for target
 #
 #
 define $(2)_CONFIGURE_CMDS
 	rm -rf $$($$(PKG)_SRCDIR)/buildroot-build
-	mkdir -p $$($$(PKG)_SRCDIR)/buildroot-build
-	sed -e "/^\[binaries\]$$$$/s:$$$$:$$(foreach x,$$($(2)_MESON_EXTRA_BINARIES),\n$$(x)):" \
-	    -e "/^\[properties\]$$$$/s:$$$$:$$(foreach x,$$($(2)_MESON_EXTRA_PROPERTIES),\n$$(x)):" \
-	    $$(call PKG_MESON_CROSSCONFIG_SED,$(2)_CFLAGS,$(2)_CXXFLAGS,$(2)_LDFLAGS,$(2)_FCFLAGS) \
-	    > $$($$(PKG)_SRCDIR)/buildroot-build/cross-compilation.conf
+	$$(PKG_MESON_GENERATE_CROSS_FILE)
 	PATH=$$(BR_PATH) \
 	CC_FOR_BUILD="$$(HOSTCC)" \
 	CXX_FOR_BUILD="$$(HOSTCXX)" \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
