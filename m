Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446D0606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e1z1Q5pl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C6F6807AD;
	Wed, 30 Dec 2026 21:58:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8rPCh6CYo-1B; Wed, 30 Dec 2026 21:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1B6AF80BB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667894;
	b=g0IEQa2918IG1DXTYCyFg7VMH1mwQTqWex/D51l5n3QEWerwwuCuBchvJKv2abqUTnik
	 QR+c/i2FUwbq/UdR7czZPXLpnCGAcqtxx6TxuhTiNooEXjKYi+nfzmXMzEMAh36TebNsm
	 IVAusdx454om9q6i3Gdnx9ziFIZNJu43tHCtqQ/IL8n+cgfAB1h0qV07ciVLMqhGDmHdr
	 oc6ovs0CSCWN4cSmkazj8L+QM3qVQGqRj7W00mAzgq619w+JN3sk++OBINcFn/0/s6fPY
	 1nX+/ei5EgWa1lrEhxECAIGBvGn2c8D6ME2safy6O7Tw2jQbsIOS2zmtWud4DoUxEiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667894;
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
	bh=r3jkGTUbDW7YpZaI1yrVNXscWjuyhAPHH+J1REk+Tt4=;
	b=ZsilcsAQlj5u1m9CXRmj/GSd7VAUTdmqpJ0oUBOqwZ60KoAqo0/HbmK3y4xgj9qbQBD5
	 L+iQekfr4Z6VKGcAavzTsvDU/3csrSh2L9/BG1wxzOtjvgjFQRGEWwyMXZ8mwkQ5khkJm
	 eEqrwN+XJQaTCY0TT54XJq0TnBdkEpxr7ZJ1+lCP2qhUsvKjmjnb6AoxRRb2az7hqZ0/F
	 nDeqR57njt3Cx/7S8AiidomYv2WNuXvDq9Rm8/WgMDBT2Wgti2cpj7ytzPwTuBbeydIIn
	 Pie2whTBgSYay/DvkyBCWgLVWqJ7NmSCy8+V9T1aVr1jE3kEdfQu0xrJ079zClrNc+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667894;
	bh=r3jkGTUbDW7YpZaI1yrVNXscWjuyhAPHH+J1REk+Tt4=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=e1z1Q5pljsWMMjjpb8Jaz489Vr1jhuErpi55AHBL1hpBCacsHs/z93WYZ+Y0ZmIZ4
	 n8UTMOIyDt4CIkKpj5aEas5Qq4KrLRuMD67/ORUKotAUz2YggHjrWcpcoCZq/OvL56
	 cA2rOIkxEIMW0Ir1rTtGXollj1g+XvlwMDr/iDc6cpYhuCsE36eanbKg8uk0vKPL6e
	 +6baI5YiX+Sz0PGLe/Y2obdcy29sV8Y5rKl82pNCQ/bvd1FEna52/v+vn0ANBVTJTC
	 oni9fqf3UGaO5wwHFmcs1kMRE3x7LgnA+ZThD0znxm4nMb7pd9rKQiEirQE5GXfAP8
	 Uevbv/kqt4/aQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B6AF80BB0;
	Wed, 30 Dec 2026 21:58:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C2F0B1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B52E640340
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zOZXyhWYu8Ma for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A0F0E402F4
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::561; helo=mail-pg1-x561.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pg1-x561.google.com (mail-pg1-x561.google.com
 [IPv6:2607:f8b0:4864:20::561])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A0F0E402F4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:10 +0000 (UTC)
Received: by mail-pg1-x561.google.com with SMTP id
 41be03b00d2f7-ce1a6b24b52so4028954a12.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667890; x=1799272690;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/sGbAmA5CPJJ2aRe6n+XoLuiSB3nemH/f1AsMh8IrKs=;
 b=rwjcg4zwNdYwIaLW3VbTOJHE0YI9rDi6bwNuyfn53scf8MvjqmGiVhRdvUxFHotG7T
 jJYpSp/5bImybQZ1PJVcJjzeWscG0dqSOE3gjmAl5hWi/NoSp9hLu3u8Xo6fqE8B3NyY
 3KskSK20mgb4I6rXF1Ae3kkI1WVIBFvf8GN4yWX8ol5KuprDDx4BJGv0MhBS4xD3ufGe
 ypXsNmrg36RgG3yOvNDXcCh5QvJbqZMdSZmb/Z3rV4k89vmT5xLYEZhH/jKsgZHUH+ez
 6T9I8myjxSeyXZRmP0BZjOMR7awVeQLBKwFPAZR4ofu7sub/6hklsmFN4X9EmCpHIzLi
 ZhTA==
X-Gm-Message-State: AB4q+uGxysYnZSppxmUMRAR9sbHy43c6E5zI1lQj0/rIG+dj6vD+LeAv
 SL2kDozW7G7XeMB8UJW8ZM1bG/m/Kw75bZQVIl5RZHckvxyzX7SxBiEcuZQ1RczkjFaRhixS74T
 WfxRDyHb0O0R3HhxDqlavJraS3ZttrfIaa0yv7WWPA6+LeFO5+whO1rEP3r5w69fInWpbd0TPJt
 CbcD4FFNfb0wfXpt1za6Lz1B+VO5M/i2L+vLp0mHsvZ6+BxRhIjWrZRyrGg7b+y7MrDxEpa6kyL
 owM+jl9bwTe0++FrQ==
X-Gm-Gg: AZFdTZftUuEVA9JhKChlxwZQL4tboP9ce0DKlcBEy92ugkhhfJvJ/L9hqGuCSVYSgnc
 aIJg568bqpa+g78vBIhmTgMSaK+2Jq40/kBdFdLa/x38H7WtdTh2zfCfrCaq7XXZS11R6Cpc617
 NdcPbHWZAT9QA98rBEDD7etufVL73iJdVnAlb91DxTP1lvD3ECwRf2vGv0uUdi6fRWdDPndyA6P
 5fU+QagUX5ZA4iY6zXkHgRaYnd4I4orVNYwnDJCxgo/7zuTUO/92r1iOJPfc5wRwB3ZBbplYsqD
 ny0ZkSr6s2fucN0wUlH5HrX/dtRaFrB3M0cyzWwXWIAEu5lDpYWZtBQHMfmM2gT+kckHOVHkGZt
 AujAoBpl4EcEC4WJVnFXb7By2DWkuDJyG0NOwGjjhLKUjPocWdQhgdnepTUXsbMs+F1vUH2lBJ/
 KJQvCJVmdgIHklPeZS9ykZyPC92nw0TDCdO6VFEsGHWUWyNV3NcQY=
X-Received: by 2002:a17:90a:dfcb:b0:3bc:5623:db77 with SMTP id
 98e67ed59e1d1-3bc5623dc84mr10550492a91.33.1798667889993; 
 Wed, 30 Dec 2026 13:58:09 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bbe7c506b3sm16569543a91.7.2026.12.30.13.58.08
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:09 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38abcd4209eso11750997eec.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:07 -0800 (PST)
X-Received: by 2002:a05:693c:8942:20b0:38d:176f:7bae with SMTP id
 5a478bee46e88-38d176f7bcemr22206528eec.7.1798667886779; 
 Wed, 30 Dec 2026 13:58:06 -0800 (PST)
X-Received: by 2002:a05:693c:8942:20b0:38d:176f:7bae with SMTP id
 5a478bee46e88-38d176f7bcemr22206470eec.7.1798667886035; 
 Wed, 30 Dec 2026 13:58:06 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm98864370c88.12.2026.12.30.13.58.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:04 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:02 -0800
Message-ID: <20261230215713.2274237-15-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 14/25] lua: rework post-patch hook usage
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
 Francois Perrad <fperrad@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Arnout Vandecappelle <arnout@rnout.be>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>,
 "Yann E. MORIN" <yann.morin.1998@free.fr>,
 Romain Naour <romain.naour@gmail.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Bernd Kuhls <bernd@kuhls.net>, Refik Tuzakli <tuzakli.refik@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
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

For lua, the post patch hook was modifying luaconf.h before the build
to get a 32 bits Lua build. However, passing just -DLUA_32BITS like we
do for other Lua compile time options is not sufficient since
LUA_32BITS should also be defined in the installed luaconf.h so that
other packages linking against lua get this defined as well. So, this
patch changes the post-patch hook to passing -DLUA_32BITS in
LUA_CFLAGS *and* changing the installed luaconf.h in a
post-install-staging hook.

The host variant also modified luaconf.h, to set LUA_ROOT to the host
directory. Since the host and target variants share the same sources,
this can not be done in a hook for the host variant only. Instead, the
Buildroot patch that sets LUA_ROOT now allows it to be overridden on the
compiler command line, which the host variant does with its CFLAGS, and
the installed host luaconf.h is adjusted in a post-install hook.

Cc: Francois Perrad <fperrad@gmail.com>
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
(cherry picked from commit 827ed461ba2b00acfebcbd01e53d93a148594833)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/lua/5.1.5/0001-root-path.patch | 24 +++++++++---------------
 package/lua/5.4.9/0001-root-path.patch | 11 +++++++++--
 package/lua/5.5.1/0001-root-path.patch | 11 +++++++++--
 package/lua/lua.mk                     | 18 ++++++++++++++----
 4 files changed, 41 insertions(+), 23 deletions(-)

diff --git a/package/lua/5.1.5/0001-root-path.patch b/package/lua/5.1.5/0001-root-path.patch
index 41de4ba2b938..81c5eefa3d90 100644
--- a/package/lua/5.1.5/0001-root-path.patch
+++ b/package/lua/5.1.5/0001-root-path.patch
@@ -1,31 +1,25 @@
-Adjust installation location to /usr.
+Adjust installation location to /usr, and allow LUA_ROOT to be overridden
+from the compiler command line.
+
+The host variant needs a different LUA_ROOT than the target variant. As
+both variants share the same sources, it can not be set by modifying
+luaconf.h, so it is passed in the CFLAGS instead.
 
 Upstream: N/A specific for Buildroot build
 Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
 
-Index: b/etc/lua.pc
-===================================================================
---- a/etc/lua.pc
-+++ b/etc/lua.pc
-@@ -8,7 +8,7 @@
- R= 5.1.5
- 
- # grep '^INSTALL_.*=' ../Makefile | sed 's/INSTALL_TOP/prefix/'
--prefix= /usr/local
-+prefix= /usr
- INSTALL_BIN= ${prefix}/bin
- INSTALL_INC= ${prefix}/include
- INSTALL_LIB= ${prefix}/lib
 Index: b/src/luaconf.h
 ===================================================================
 --- a/src/luaconf.h
 +++ b/src/luaconf.h
-@@ -94,7 +94,7 @@
+@@ -94,7 +94,9 @@
  	".\\?.dll;"  LUA_CDIR"?.dll;" LUA_CDIR"loadall.dll"
  
  #else
 -#define LUA_ROOT	"/usr/local/"
++#if !defined(LUA_ROOT)
 +#define LUA_ROOT	"/usr/"
++#endif
  #define LUA_LDIR	LUA_ROOT "share/lua/5.1/"
  #define LUA_CDIR	LUA_ROOT "lib/lua/5.1/"
  #define LUA_PATH_DEFAULT  \
diff --git a/package/lua/5.4.9/0001-root-path.patch b/package/lua/5.4.9/0001-root-path.patch
index cec9066eee98..69d142a8f242 100644
--- a/package/lua/5.4.9/0001-root-path.patch
+++ b/package/lua/5.4.9/0001-root-path.patch
@@ -1,4 +1,9 @@
-Adjust installation location to /usr.
+Adjust installation location to /usr, and allow LUA_ROOT to be overridden
+from the compiler command line.
+
+The host variant needs a different LUA_ROOT than the target variant. As
+both variants share the same sources, it can not be set by modifying
+luaconf.h, so it is passed in the CFLAGS instead.
 
 Upstream: N/A specific for Buildroot build
 Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
@@ -7,12 +12,14 @@ Index: b/src/luaconf.h
 ===================================================================
 --- a/src/luaconf.h
 +++ b/src/luaconf.h
-@@ -223,7 +223,7 @@
+@@ -223,7 +223,9 @@
  
  #else			/* }{ */
  
 -#define LUA_ROOT	"/usr/local/"
++#if !defined(LUA_ROOT)
 +#define LUA_ROOT	"/usr/"
++#endif
  #define LUA_LDIR	LUA_ROOT "share/lua/" LUA_VDIR "/"
  #define LUA_CDIR	LUA_ROOT "lib/lua/" LUA_VDIR "/"
  
diff --git a/package/lua/5.5.1/0001-root-path.patch b/package/lua/5.5.1/0001-root-path.patch
index 1983ab08fa8f..fd577f662da4 100644
--- a/package/lua/5.5.1/0001-root-path.patch
+++ b/package/lua/5.5.1/0001-root-path.patch
@@ -1,4 +1,9 @@
-Adjust installation location to /usr.
+Adjust installation location to /usr, and allow LUA_ROOT to be overridden
+from the compiler command line.
+
+The host variant needs a different LUA_ROOT than the target variant. As
+both variants share the same sources, it can not be set by modifying
+luaconf.h, so it is passed in the CFLAGS instead.
 
 Upstream: N/A specific for Buildroot build
 Signed-off-by: Francois Perrad <francois.perrad@gadz.org>
@@ -7,12 +12,14 @@ Index: b/src/luaconf.h
 ===================================================================
 --- a/src/luaconf.h
 +++ b/src/luaconf.h
-@@ -241,7 +241,7 @@
+@@ -241,7 +241,9 @@
  
  #else			/* }{ */
  
 -#define LUA_ROOT	"/usr/local/"
++#if !defined(LUA_ROOT)
 +#define LUA_ROOT	"/usr/"
++#endif
  #define LUA_LDIR	LUA_ROOT "share/lua/" LUA_VDIR "/"
  #define LUA_CDIR	LUA_ROOT "lib/lua/" LUA_VDIR "/"
  
diff --git a/package/lua/lua.mk b/package/lua/lua.mk
index 89d371ae7799..60c83075e436 100644
--- a/package/lua/lua.mk
+++ b/package/lua/lua.mk
@@ -66,19 +66,29 @@ endif
 endif
 
 ifeq ($(BR2_PACKAGE_LUA_32BITS),y)
+# We adjust the CFLAGS for the build of Lua itself, and then the
+# installed luaconf.h so that package using Lua also see LUA_32BITS
+# defined.
+LUA_CFLAGS += -DLUA_32BITS
 define LUA_32BITS_LUACONF
-	$(SED) 's/\/\* #define LUA_32BITS \*\//#define LUA_32BITS/' $(@D)/src/luaconf.h
+	$(SED) 's/\/\* #define LUA_32BITS \*\//#define LUA_32BITS/' \
+		$(STAGING_DIR)/usr/include/luaconf.h
 endef
 
-LUA_POST_PATCH_HOOKS += LUA_32BITS_LUACONF
+LUA_POST_INSTALL_STAGING_HOOKS += LUA_32BITS_LUACONF
 endif
 
+# The host and target variants share the same sources, so the sources can
+# not be modified for the host variant only. LUA_ROOT is overridden in the
+# CFLAGS when building host-lua, and in the installed luaconf.h.
 define HOST_LUA_LUACONF
-	$(SED) 's|#define LUA_ROOT.*|#define LUA_ROOT "$(HOST_DIR)/"|' $(@D)/src/luaconf.h
+	$(SED) 's|#define LUA_ROOT.*|#define LUA_ROOT "$(HOST_DIR)/"|' \
+		$(HOST_DIR)/include/luaconf.h
 endef
-HOST_LUA_POST_PATCH_HOOKS += HOST_LUA_LUACONF
+HOST_LUA_POST_INSTALL_HOOKS += HOST_LUA_LUACONF
 
 HOST_LUA_CFLAGS = -Wall -fPIC -DLUA_USE_DLOPEN -DLUA_USE_POSIX
+HOST_LUA_CFLAGS += -DLUA_ROOT='\"$(HOST_DIR)/\"'
 HOST_LUA_MYLIBS = -ldl
 
 define LUA_BUILD_CMDS
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
