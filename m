Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921FD606A688
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AmvQqsHo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6E28980D50;
	Wed, 30 Dec 2026 21:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ik2mDsbOYF_p; Wed, 30 Dec 2026 21:59:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 02BF080D73
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667945;
	b=ijIzRQNKH63GC7JXLX53kT+vBL+6AIoLgbTN2p1oowGtducAcTtYDE+pde1yHHLgqJVp
	 L0UcOXHXbCMIKeGyryLlafxR8s4Auiv0CoQ1HUFwbuX7GeXfJ02Zu55Sjbm1njQ9kj/WU
	 GK58N3UACkRfH46l4udVesRsZ1SfcizYz6bn5U3ylWAoT0oZ0dwLS4N3DkfXXb1B5/fHL
	 IBq+3B0w1qPG1BdzwOEuYFHnOaAF+z1uq6v7F22NLavs5e9grmNkNwxJInjx3GAWlhrfv
	 YfCTYIV4L1piEME+vh8ioqwV4AClwdNqPvyBCNrprH7ZTXQNMMpQNaUoUbDoAaXko6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667945;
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
	bh=tY278l6aPpWVxKG0Jf4tZrfrlMCwb/wTEFmNakbrDdk=;
	b=pHp9MWj4ZNVbdYFNvalBHXAcdG/6lEU3V+H5Zmp3Jsy9WmHg8/qQJfP6InmeQPHq+qyL
	 zUAV2a1OkwBG3pQRsCIDuK4czUxHbpxNgEk+7OQYqyo7VMhOhdIWOEFptvz200l5niV+4
	 xEwlN8jWmpyWBtaJ3ZkdoBOAgZNHhXGeiWaxNHTjgNQIxLqoF1FkHH5bZxGnHgnq9hGxB
	 7W1QLBgd5Nt41vog3fyPfC1rR0JixRbkWrRY+bX0hoRegna/31svrnegkmSxKV45Mi3mG
	 wvX3y+lNavVh/Ock2UIpNTIHQUHb9ewaeXc5xH2xo6E/OeWgVVnARCrX+6Mh2XKSPxw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667945;
	bh=tY278l6aPpWVxKG0Jf4tZrfrlMCwb/wTEFmNakbrDdk=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=AmvQqsHoS+2ukpuwTBPU/t256Ha4PxlcE37IoWvOPxDFur6ANfhBu3Uu6lTrcZQGz
	 rW99bnGlzS5uUronyTgr1LgrBWBZT4MwS4/7Ph2Pr8djQH6PwLPlvAaew/6cyppXNm
	 Ji7vrCbKtUxtz6PYEw5Bmo86/nF910Oiz9md8yOntOT35H3XjT876XPNfPl/Eem6Bd
	 PlpjiH6O7qM7b6OnvE4S8+PKGBuojNARbYo0Z3wo7ACyCfY3hIDB1sks+sqhfZQ6nC
	 b44LPGrgaslMDqs/RBvNiKRnpsIQI14LVkFOEpYqJXZD+HCHRyo0nI4v9yrkMuxjEx
	 a2v/tUKgSxJOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02BF080D73;
	Wed, 30 Dec 2026 21:59:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C626B3D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AC2D640592
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M1b1BHImtwEo for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:59:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C17EE4051A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f63; helo=mail-qv1-xf63.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-qv1-xf63.google.com (mail-qv1-xf63.google.com
 [IPv6:2607:f8b0:4864:20::f63])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C17EE4051A
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:59:02 +0000 (UTC)
Received: by mail-qv1-xf63.google.com with SMTP id
 6a1803df08f44-926a5a609fbso5355056d6.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:59:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667941; x=1799272741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ImNcxJnqCzhA47rTv21gfXhoKUrdMs5en6cCKzGGxV8=;
 b=k+sZAn0ccHVJl4gjNHIML07moSwjAf0GVAgwiJUnPwz+rFP8CUNfh8pITHavQyF12s
 cwkhAAa+1f/io9i0sbf/VeGTt4RS2AAbDjLWfWIWj1JtUAne9arY0gjIS0xwK0PpXKVU
 ZDgXoU0v9clMEpe3J5HAlpvBr7MzYTXIcAvAvVzzMZlcQoXqNKiZthbp8OlxdAw2s1Bd
 mfIIx2YQfkBeMjbOEQ9BNvYgJANZ2Dr4sJ+c5IRlM3O+fsvFWwPvcCASu1sviIn/v1u+
 2rQfm4NtdgCqdoRXtcnTvOnMmdDQ5ybGJBNKFOownxPvY3bJnzcBm1EYdUmckMR9hwWI
 X2gA==
X-Gm-Message-State: AB4q+uEOy6mTY7ytfofC90jK2EuE/E2u2HHRnKLHnIWJXoKFZzA5kLo6
 kNhNCQlEI0QXo4a8JcMY/FF4wON/pK+6zZxLzZ75vaIHbMKvN8E8pK+J4oNmAr/yH54ailEVfvH
 3amzNurO5iiJgtFZTPVPwn28NucfSul3GqqoAxlWSkiLGzeKacXXCHFuNyQGnjS3Lhg+qArVsyk
 PHX8JGjG0WQH7WQeb62sVWiyNjURRo5l5pos+xLKYWd15MT7afYC7dqyIJEBtSkvXtiyUl07NLO
 6VwXyArdGjGtH61FQ==
X-Gm-Gg: AZFdTZcbi1mGmyg/YQ9XV2jj5eSd5Ewmj9dghQWXFlxB25J1KlV/YaDwjoaP7owfCTo
 MP3eLq7yXJbER0vuvQpUGd0KyefujlAiLD66QyOOk76wvBUibnGCH9ipIumfLu5s48Zqe9TavLI
 EabVKhN20qdu2daCgtStLuKcmtsosHBzjMQJCYJPIKvR/T1CjDDIufdr62chfuVHVXzBEAvedxJ
 CSW+en1AI4cq2274qvzfwW18PFPXRbgkGg2eOiNWfPDUZZLMSyxYu7G4IBAg16JLWvtEPLFDu5t
 GAMXnTmIVwJg00Yvkiq767/aWoRqu3rv+xZ4DdILWvDiPsormtqVbcw0kDNts1exyLV4yhY9Ou/
 8UQLVRieVXNt2boB8oIG8aCxHXNZxQfe/yZX10KcrDfRo6v76KZ/gw+JL8X3Hm3X6immulAOYGc
 BreReskew+eGTbwrwUTw7fyrj/Zf2y1GE5HoXdPNayJuWkxVPR
X-Received: by 2002:a05:6214:cae:b0:921:21ee:1643 with SMTP id
 6a1803df08f44-9249fb1d5c8mr471019136d6.0.1798667941266; 
 Wed, 30 Dec 2026 13:59:01 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 6a1803df08f44-9249320875csm4517046d6.0.2026.12.30.13.59.00
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:59:01 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38aa9241cf0so5329335eec.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:59:00 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id
 5a478bee46e88-38b181e8bbbmr48654568eec.2.1798667939981; 
 Wed, 30 Dec 2026 13:58:59 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id
 5a478bee46e88-38b181e8bbbmr48654493eec.2.1798667938922; 
 Wed, 30 Dec 2026 13:58:58 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d297552bdsm74005322eec.11.2026.12.30.13.58.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:58 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:13 -0800
Message-ID: <20261230215713.2274237-26-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 25/25] docs/manual: document out-of-tree
 package builds and the new srcdir variables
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
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Gary Bisson <bisson.gary@gmail.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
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
 Romain Naour <romain.naour@gmail.com>,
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

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 docs/manual/adding-packages-generic.adoc     | 12 +++++
 docs/manual/using-buildroot-development.adoc | 46 ++++++++++++++++++++
 2 files changed, 58 insertions(+)

diff --git a/docs/manual/adding-packages-generic.adoc b/docs/manual/adding-packages-generic.adoc
index 01c759796f76..299399e6f97b 100644
--- a/docs/manual/adding-packages-generic.adoc
+++ b/docs/manual/adding-packages-generic.adoc
@@ -670,6 +670,18 @@ In the action definitions, you can use the following variables:
 * +$(@D)+, which contains the directory in which the package source
   code has been uncompressed.
 
+* +$(LIBFOO_SRCDIR)+ is the directory containing the package sources,
+  +$(LIBFOO_SRCSUBDIR)+ is the same directory with +LIBFOO_SUBDIR+
+  appended, and +$(LIBFOO_BUILDDIR)+ is the directory in which the package
+  is built. By default, these all point to +$(@D)+, but they can differ:
+  build systems that build out of source set +$(LIBFOO_BUILDDIR)+ to a
+  sub-directory, and a package that supports being built out of tree has
+  its sources in +output/source/+, or in the directory given by
+  +LIBFOO_OVERRIDE_SRCDIR+ when it is set. A
+  recipe that only reads the package sources (for example to copy a header)
+  should use +$(LIBFOO_SRCDIR)+ rather than +$(@D)+, which is the build
+  directory. See xref:outoftree-build[] for more details.
+
 * +$(LIBFOO_DL_DIR)+ contains the path to the directory where all the downloads
   made by Buildroot for +libfoo+ are stored in.
 
diff --git a/docs/manual/using-buildroot-development.adoc b/docs/manual/using-buildroot-development.adoc
index 72628e0a6f99..8109bdd89ba5 100644
--- a/docs/manual/using-buildroot-development.adoc
+++ b/docs/manual/using-buildroot-development.adoc
@@ -59,6 +59,12 @@ LINUX_OVERRIDE_SRCDIR = /home/bob/linux/
 BUSYBOX_OVERRIDE_SRCDIR = /home/bob/busybox/
 ----
 
+.Warning
+The overridden source directories must be outside of the Buildroot output
+directory. In particular, +make clean+ entirely removes +output/build/+
+and +output/source/+, including any overridden source directory that would
+be in there.
+
 When Buildroot finds that for a given package, an
 +<pkg>_OVERRIDE_SRCDIR+ has been defined, it will no longer attempt to
 download, extract and patch the package. Instead, it will directly use
@@ -119,3 +125,43 @@ cost of a slower speed, add these directories back:
 ----
 LINUX_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS = --include .git
 ----
+
+[[outoftree-build]]
+===== Building out of tree
+
+A package can opt in to being built out of tree by setting
++LIBFOO_SUPPORTS_OUT_OF_TREE = YES+. Such a package is always built out of
+tree: its sources are extracted and patched in
++output/source/<package>-<version>+, and only the generated files, including
+the stamp files of the configure, build and install steps, are stored in
++output/build/<package>-<version>+. Other packages are not affected: their
+sources and generated files are both in +output/build/<package>-<version>+.
+
+When +LIBFOO_OVERRIDE_SRCDIR+ is set for such a package, Buildroot does not
+_rsync_ the sources to +output/build/<package>-custom/+. Instead, the
+package is built from the overridden directory, with all the generated
+files, including the stamp files, stored in
++output/build/<package>-custom/+. The overridden directory is therefore not
+modified by the build. The +<pkg>_PRE_RSYNC_HOOKS+ and
++<pkg>_POST_RSYNC_HOOKS+ hooks are still run, but +$(@D)+ then does not
+contain the sources: hooks should use +$(LIBFOO_SRCDIR)+ to access them.
+
+Currently the +linux+ package supports this. When the sources are overridden,
+the kernel source tree must be clean (no +.config+, +include/config+ or
++arch/*/include/generated+, as required by the kernel when using +O=+); run
++make mrproper+ in it if needed. The kernel is configured and built with
++O=+ pointing to +output/build/linux-<version>/+ (or
++output/build/linux-custom/+ when the sources are overridden).
+
+When a custom logo (+BR2_LINUX_KERNEL_CUSTOM_LOGO_PATH+) or custom device
+tree files (+BR2_LINUX_KERNEL_CUSTOM_DTS_PATH+ or
++BR2_LINUX_KERNEL_CUSTOM_DTS_DIR+) are used, or when
++linux-tools+ are enabled, Buildroot has to add files to, or build inside,
+the kernel sources. To avoid modifying the overridden directory, it then
+builds from a _shadow_ copy: a tree of real directories containing
+symbolic links to the files of the original tree, created by
++support/scripts/symlink-tree+ in +output/build/linux-custom-src/+, which
++$(LINUX_SRCDIR)+ then points to.
+
+Packages that read files from the kernel sources, such as headers, must use
++$(LINUX_SRCDIR)+ and not +$(LINUX_DIR)+.
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
