Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236A2606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oUnfLCYV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 026DD80795;
	Wed, 30 Dec 2026 21:58:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XJuxyAvITlIs; Wed, 30 Dec 2026 21:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1483880986
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667910;
	b=hwus73LlbelBpk2eS54OXGr/O+4Ogkgh4RqpbaUS/mZsRBI/y4DzUk5OyUwlh0iNZh02
	 9Cqi/gJYPvDY9VtAS100LQ7MF2DWy8T1Iwu5D2Mc2/+opgxed+l9FeMHT1bBXbdSAzRov
	 SIO1uWfU+LvcG5GMFj8UJiDJSuj9JTUgbYZl31lakhK/4lu79n5aqq96SgExloqN+LjwE
	 8kzqeYXSYOU4EMkxI9CD8iY4wDjyD/TFbZa3nOw208gW2UTG3bRggcqsMRc3Wf1AeYt17
	 EDvsm9isRw+JV4NNpCERkJthG/ARkePdgyHOWQqOzcdJNGUe1mAb5SX0393ZLCDFBrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667910;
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
	bh=8DnEwFmymAScejUOOSEf+W5fOIW4iniSfUp187vlGTc=;
	b=cTr7yMdjHIr+Mks44ctskWKGB9f5WuK3qvtYAdQxe5FA2XA3O3WXlxdo6vdndSmzoFzO
	 +9Gdt+KtqN0bMomtZQf/a18TzhrXcznYkaVjGBrOmA2LkDCu+dNSLXjjcHr7miS5/8tQy
	 wf6KT9bfEaZ/Q+G9a6yBGyRoupOI/FkHCXYfeysXAGshNTn8v1gxDbz/wPK7D8DDA9Trh
	 x46YgsCF86M8L1+uT4QihVkW3KTtvw7vDa/2ARY5JCRmBxt4NOWjlkp3QlC+q0FPRT+ly
	 LsgzyQaJ1kU2k9oTqWXX8cv8F2jTVqRXsdZuq5+ikDurKDx/YjI24J4Gh0fOHf4v/cg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667910;
	bh=8DnEwFmymAScejUOOSEf+W5fOIW4iniSfUp187vlGTc=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=oUnfLCYV65Ik0OC2SR9zhZPBDFgxcSfehfJpFTPExeHwANyIAR5A5j9j2m4rjAoRR
	 jYJq8QCxl60CSoxfwyftjyppK69tyIAQbToKQbFI0sHCOIsjx3dPf0M9qn+Pfbvn1r
	 /Erl3tFmT22gC6HqEFe0v+fKEkFGE1tODHSybwQQ04mG8Y2QTE1Uf/h6WhP7afyp/4
	 5/l6z+dc5Aj7szBPp01QCy1gquetPeyeb0INjt1hJu8r0bTLVXDf7pjqOPJ0XbI7WV
	 jbwhbLKRkXvobNyks3zm9k7LhyifLXdwlEoteBXfJSJ2V1xKzNIWw78imwOuHbPhot
	 YAakIkW9Pq9Cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1483880986;
	Wed, 30 Dec 2026 21:58:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 407723D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 265C440340
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gCgYPOnPWkyb for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 63F50402F4
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::661; helo=mail-pl1-x661.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pl1-x661.google.com (mail-pl1-x661.google.com
 [IPv6:2607:f8b0:4864:20::661])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 63F50402F4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:25 +0000 (UTC)
Received: by mail-pl1-x661.google.com with SMTP id
 d9443c01a7336-2f723cd65f8so32618305ad.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667904; x=1799272704;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T++yIYWu1CdIuC4UnKh6FJraXEMVAhWJD3ZPayGE0eI=;
 b=OGkRUmNxfQ5FDD9SA4+GZSmslgF2ASB/EfgZr00VOfxLXbk4MX8LwR5s2Qh4SCLz5D
 FZX1QQHDgdoRnP4Lgt2IiFj+AHWke64hUGItEXgBo3U1JIHHp0+RZchspy9D+zgPSFOt
 CtQ9MlMxoss5BZ7gvZsMSVfSHqaFfY+kpCV5ZZqIzVXcMcNoti2Z+qi2YESjJGzaFi3J
 cZcjF6+1dTd35ZKma1JciA23RijNYbHXoHGrLbKtABVGBo8F/QCmfikWa2c9u3MNY3V1
 b8Xq3Z70mjcKEs3dgq58yR6QGR8D3iTHf+f+PAYfDyd4UImpIVP2gJUFKo/xer2DXanS
 LDog==
X-Gm-Message-State: AB4q+uHNCc+Hrkp9w1z6X0E/1RzFXfmLV1CKH4XfQJw/TuG2PkgbTHmz
 jAbmCfThBXbt6Ep3VVBdo5f7WY6s1uHjsEZuGqccwYZTxZ3gR4zhH8aoirdqDLvqTzAfVr1NuJ/
 VBg7XKLCw0CBBvmqwpvcPulwC9hkw0U0/bYRQqwaqQgoj8TA0s3nyg4akjAudqdD2Mnxhld4ZF1
 esk+y3PLF4s6MSZEuGfL4m/0IC+TetXHRPBePSKqzhbbcWT71skxPKKw75RUi7szGswofE277KU
 MXD/bbh0Xmbg82LrQ==
X-Gm-Gg: AZFdTZe4vQhYHy4rOT/mbU65/lJ0ZgTSX9aiBlbgs32TTjUn3x8y5He8seKkNyyJBvn
 oe1ll067krBqqbbSSsLdlGqkieFqj/DKhzbz5+kuHbIb+sSFUCvK+FNzKEv8Tk8vsnBu97xUbWS
 yo8KOS4HxK7rCO6xgDyJAvwnwzp28ZqMoY9X3+uyfAVzPtPXI5+Yj8luvwO2CM8eGw8DtNph7dz
 p3YOKsiHuY4xXfxClRmLlbO12HYfyG6qxSVtaYYr2qyUwgj0ePTdCd0NvpWy4au8w+z63zV5yv2
 fp+0aM2KxxFZd0T2iXQEGXxc6fhCohj97y+kWnLNAYK6IdWZC7gyaRN6e9hFf3szzEMXemyVqPm
 +DmIRONlOwxLGgJ5CT1Vzvg8b+x62jteNO8X3hglirc61kXZEC6PncBPA3baWgThg8pZXjr8Hhe
 bpIqKir3R31MFAgBIBl94LNp3sDbrTZGVJzGMmlezK8fliA2d7
X-Received: by 2002:a17:90b:2244:b0:3bb:6705:2651 with SMTP id
 98e67ed59e1d1-3bbbb482bdamr14800899a91.16.1798667904421; 
 Wed, 30 Dec 2026 13:58:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bb8155996asm21697197a91.8.2026.12.30.13.58.24
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38a9cf1534eso7340671eec.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:23 -0800 (PST)
X-Received: by 2002:a05:701b:4e:10b0:1b2:459d:331f with SMTP id
 a92af1059eb24-1c8b81ace8amr31778326c88.16.1798667902883; 
 Wed, 30 Dec 2026 13:58:22 -0800 (PST)
X-Received: by 2002:a05:701b:4e:10b0:1b2:459d:331f with SMTP id
 a92af1059eb24-1c8b81ace8amr31778270c88.16.1798667902145; 
 Wed, 30 Dec 2026 13:58:22 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm100239775c88.13.2026.12.30.13.58.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:20 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:05 -0800
Message-ID: <20261230215713.2274237-18-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 17/25] package/libtool: also apply
 libtool-patch to host libtool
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

Currently, we avoid applying our libtool patch to the host variant of
libtool. This is mostly historical.

However, this means that the host and target sources are not the same,
and this is an hindrance to out-of-tree build.

It turns out that we in fact can apply our hook. We just need to do like
for the target variant to avoid building the documentation.

However, that has a direct impact on the autotools package infra. When a
package is using libtool, and gets autoreconf-ed, the libtool-installed
ltmain.sh is copied to the package source tree. This lt-main.sh is what
our LIBTOOL_PATCH_HOOK hook would patch. But that lt-main.sh file is the
one that was already patched in, and installed by, the host-libtool
package.

So, we no longer need to apply the libtool patch to packages that get
autoreconf-ed, as they will automatically get the correct, patched
version now.

Note that for packages that we do not autoreconf, we still need to
use the libtool patch, as is currently done, to patch the lt-main.sh in
the package source

For example, fbv is autoreconf-ed and used to run AUTORECONF_HOOK and
LIBTOOL_PATCH_HOOK as pre-configure hooks; it now only runs
AUTORECONF_HOOK. This is expected: the ltmain.sh that autoreconf copies
into the package comes from the host-libtool installation, which is now
patched.

Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
(cherry picked from commit 70fa1fb72eef8325263df640f7781710875f6ad3)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/libtool/libtool.mk | 1 -
 package/pkg-autotools.mk   | 4 ----
 2 files changed, 5 deletions(-)

diff --git a/package/libtool/libtool.mk b/package/libtool/libtool.mk
index d80ecc2a1eff..cd9133ea3db6 100644
--- a/package/libtool/libtool.mk
+++ b/package/libtool/libtool.mk
@@ -26,7 +26,6 @@ HOST_LIBTOOL_LICENSE = GPL-2.0+ (libtool), LGPL-2.1+ (libltdl)
 HOST_LIBTOOL_LICENSE_FILES = COPYING $(LIBTOOL_SUBDIR)/COPYING.LIB
 
 HOST_LIBTOOL_CONF_ENV = HELP2MAN=true MAKEINFO=true
-HOST_LIBTOOL_LIBTOOL_PATCH = NO
 
 # We have a patch that affects libtool.m4, which triggers an autoreconf
 # in the build step. Normally we would set AUTORECONF = YES, but this
diff --git a/package/pkg-autotools.mk b/package/pkg-autotools.mk
index a84871412d6b..342489caa872 100644
--- a/package/pkg-autotools.mk
+++ b/package/pkg-autotools.mk
@@ -243,10 +243,6 @@ else
 $(2)_AUTORECONF_ENV += AUTOPOINT=/bin/true
 endif
 $(2)_PRE_CONFIGURE_HOOKS += AUTORECONF_HOOK
-# default values are not evaluated yet, so don't rely on this defaulting to YES
-ifneq ($$($(2)_LIBTOOL_PATCH),NO)
-$(2)_PRE_CONFIGURE_HOOKS += LIBTOOL_PATCH_HOOK
-endif
 $(2)_DEPENDENCIES += host-automake host-autoconf host-libtool
 
 else # ! AUTORECONF = YES
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
