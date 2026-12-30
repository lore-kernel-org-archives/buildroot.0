Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A184606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pmSSLgST
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D230680D0F;
	Wed, 30 Dec 2026 21:58:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tbGp3VqjyUCf; Wed, 30 Dec 2026 21:58:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A627380C8F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667915;
	b=fwVWb8GsEElj8GBvyv+gkqfs7WJhjRVfXqq+6vTu95Cf+GGFFBBJ48GDhfxcOAca+9cU
	 EMrg34PndfknUn4aYGLEYtA1lcpA9W7R4lYIDUH//AYsAbc5ByTuOjpocGLwRf+OtVXEO
	 NalzcRIMq3rS8EGLB/TFEG1EAM2b+qA7SNT44GVMGExncmM/XJWw0CF6NMVo1LBXdv3Qt
	 9vnxZG160jrKJX96RXBpknRb7NYpRW+TnI915oxFz4M9H0MfKbl+K1WVRkzUBnt5Irh1g
	 GKOyT1SwPSOVPNpBApXEZ6axcs76DAyM1gwPQyVMSGrPr8H7BS3OYcIchPYdTrQVskQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667915;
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
	bh=X3l6MAF5RaQPmBV3YQqDxmJzYwoaeo48IIT18hKBB9w=;
	b=r0uWfyhaCBXmT7HV6hFDd9+X++KFCnqd3IxxRUA9bHrrwb/MU0J/dRjpo4H2UyN4V632
	 aOI6qDiIjUb+iKBZfxRewGZefIoL8mrnF+bVKJU+AIFeUYfZVQo/W7I86xdjNQUfQos6d
	 r8p1L/aNOygLF5Pm6nO6cT7f2elQZ68cB0Hcm+6s8oPSGfrwwdkIKamzcQaLS+ezdrBQw
	 VC+1h0D33T87m6IsfYs+ArlHZPJLOGugmacVugmRnzdlX7argG3qF5V1GEv9uyuaSuBxc
	 2Hv4krc/zwWGs4KKtzDI1WvzNmiuxN48tdpveswI+YRbNbYFNnjyM3F5z/hZGiV3OaQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667915;
	bh=X3l6MAF5RaQPmBV3YQqDxmJzYwoaeo48IIT18hKBB9w=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=pmSSLgSTrGz8rrHDn+MYMrM6VzW0miRtayVSF5XREs3XttjVH3DMft0BvoghlZAxw
	 O639GbXf8LEvyzThfgPBoT6IjaFnYp8g+iZotgubfrCk2QP1BhPPL4TpHPb9At5QBs
	 S1f+h2j+6gOAGNBOgd157i2fBlPXWVg/Jm/VgKoW6/lICJRmJMMMbw9C4dA/qQ/4s1
	 WcI6PXmYwFQ9iynAO3pTj6QeLAE1iz3fVS5nw+UTSAPqz9jE8Mf2df/aOaDxoZJgL9
	 xH4yudVrjpXSUWLF7IlbPLOf3LQRvOz5kRJ2qKln0Wr4FP3ebBtNMk4Tm7i+ARjySd
	 0zJWXcK3XFRqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A627380C8F;
	Wed, 30 Dec 2026 21:58:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 20C303D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 12910402A4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NnB66OHQ9y6a for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 649024005B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1064; helo=mail-pj1-x1064.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pj1-x1064.google.com (mail-pj1-x1064.google.com
 [IPv6:2607:f8b0:4864:20::1064])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 649024005B
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:28 +0000 (UTC)
Received: by mail-pj1-x1064.google.com with SMTP id
 98e67ed59e1d1-3bbce259cf9so3769939a91.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667908; x=1799272708;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QQj8NZJDd31pLNfn90m7/Rl3FE+DIdBKRYTod1g6gZk=;
 b=iAtblMtVvdZ1rpejQCXw6Wwv1QeY1xXOzFVYCjN1wW6PLn2UzcUF7jK0BLpUqDrSwZ
 5EyC6wlQB4yK8IAhojF59ckvLiPfKYDmwEDhjOaBODWFnX/hD2QbD+wXV5+fWbW5Kbux
 85wIqY3a46+ZCEH+/83Yy+GCieF9hUPJXVqPpQOl3S7puyhjiLotmerXnTZAe8ya/hJ7
 nii8P+FnEfB3skyspAVELeHCgM+z64k/FrHXoL2klP3mWQoh5z41xglsTCuXYS84A1ns
 jh3WCEkya6G3GXZCJNKGhkUTCk1tEYR9XfFoCWSIGR3QsiNXOV10zLtZjsd2g6QOQaKN
 FuNg==
X-Gm-Message-State: AB4q+uHsVtclKG9KNNloyVK4vYqtM1nnop12+w0njpd+yJ2ddqiuiZHK
 LbSvdMoT27oFUfHxWN/GfRk3ZT9ucM15NvCpnIdHFmpol9nzB+MfSvJAZc3N171b6/iE4zadAMD
 4m/KqiQXOW+U+iCab5/YK/PX3XCx0L/j7Pb7UaZI701f07HtOohUWvlaLf2FUxH/wuZEwTiXfxy
 9P7GFkUzdd4s2bv+fikbEdOmjsS9BkcFNEDGLBKY2pSbxvcAzTHz0D714ffZ9AtMqpAGnAixWE3
 /uCDqbGYB2cqzDXCQ==
X-Gm-Gg: AZFdTZddnstl12FguGTh9pOMlkEuX63yu0JNY+sjcigGnUr3JwdGAEOTgEkNLiPqXjm
 dtNcwBigIGfQDduunBfRjEau4uN4Kj60erv4AUSoE5cTDpW35hDRVwmC0PyzTD70rTVzNTp+R4V
 DGxN7S0Q186sOgfO9vLBAx8Gc9vXqdZ8wgdTlGvQYnJh9d/o5e4WK+IiXX/ZF2jeeGO83A7x7nw
 54wNMsa5xygh9UFRVzm/+IhjS0A49EPxadG99IqAeOZDWB+qEMXE0Tveg0cad2FdL6E+NKYRpc2
 5OTnTUZ48bZEee2kVRm5ZZqRJrxUgZwkkbf3gzCWsOH5e335PAzEngpNfWohNvoQZoNJLCZftJz
 zVW02PhmQWV/hA4xv5fugNXTrmY1xZ542qy1t/d4+TPveVsYqb6gqrzLx6ERQ9/FWlADhGep6Fb
 Ar+KzfKZOR8jErRJBHu+be4KYgo9jLxwD1uRezOnrW8HT01pwl74U=
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id
 98e67ed59e1d1-3bbbb7cc8f8mr15333061a91.34.1798667908080; 
 Wed, 30 Dec 2026 13:58:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9b0d4f4aasm25355601a91.4.2026.12.30.13.58.27
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-375bac6bd21so8807142eec.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:27 -0800 (PST)
X-Received: by 2002:a05:7023:e4b:10b0:1c5:8625:9f81 with SMTP id
 a92af1059eb24-1c9b590a470mr27673452c88.1.1798667906479; 
 Wed, 30 Dec 2026 13:58:26 -0800 (PST)
X-Received: by 2002:a05:7023:e4b:10b0:1c5:8625:9f81 with SMTP id
 a92af1059eb24-1c9b590a470mr27673409c88.1.1798667905722; 
 Wed, 30 Dec 2026 13:58:25 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm100239775c88.13.2026.12.30.13.58.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:25 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:07 -0800
Message-ID: <20261230215713.2274237-20-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 19/25] package/perl: apply the perl-cross
 even for the host variant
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
 Francois Perrad <francois.perrad@gadz.org>,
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Yann E. MORIN" <yann.morin.1998@free.fr>

Currently, ther host and target variants have diffeerent source tree,
because the target variant extracts perl-cross, while the host variant
does not.

This goes against having a single source tree for both, to ease
out-of-tree builds.

The host variant therefore also needs the perl-cross archive in its list of
extra downloads (inherited from the target variant), as the package patch
touches cnf/configure_args.sh, which only exists in perl-cross: without it,
the patch step of host-perl would fail.

However, extracting the perl-cross archive has no impact of the standard
build; it only ever adds new files that are not used by the original,
native-only buildsystem.

So, we can extrat perl-cross for the host variant as well, by re-using
the same hook. We also need to apply the config.{sub,guess} hook.

Now that both variants extract perl-cross, the patch for perl-cross does
not need to be applied by a target-only hook anymore: move it back to
the package patch directory, so that it is applied for both variants, and
drop the PERL_POST_PATCH_HOOKS hook introduced for it. This reverts
8dea6e7c089c ("package/perl: apply perl-cross patch only on target perl").

Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: Francois Perrad <francois.perrad@gadz.org>
cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
(cherry picked from commit d2ad97e0eeff39fc89a58b589f19094824402756)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 ...01-configure-keep-_GNU_SOURCE-in-build-flags.patch |  0
 package/perl/perl.mk                                  | 11 ++---------
 2 files changed, 2 insertions(+), 9 deletions(-)
 rename package/perl/{perl-cross => }/0001-configure-keep-_GNU_SOURCE-in-build-flags.patch (100%)

diff --git a/package/perl/perl-cross/0001-configure-keep-_GNU_SOURCE-in-build-flags.patch b/package/perl/0001-configure-keep-_GNU_SOURCE-in-build-flags.patch
similarity index 100%
rename from package/perl/perl-cross/0001-configure-keep-_GNU_SOURCE-in-build-flags.patch
rename to package/perl/0001-configure-keep-_GNU_SOURCE-in-build-flags.patch
diff --git a/package/perl/perl.mk b/package/perl/perl.mk
index 74379f9557e9..bdc91944eed8 100644
--- a/package/perl/perl.mk
+++ b/package/perl/perl.mk
@@ -30,21 +30,14 @@ define PERL_CROSS_EXTRACT
 	$(TAR) --strip-components=1 -C $(@D) $(TAR_OPTIONS) -
 endef
 PERL_POST_EXTRACT_HOOKS += PERL_CROSS_EXTRACT
-
-# We need to patch perl-cross, but perl-cross is extracted over the
-# target perl sources only (and not the host variant). So we apply the
-# patch only for the target case using a post patch hook.
-define PERL_CROSS_PATCH
-	$(APPLY_PATCHES) $(@D) $(PERL_PKGDIR)/perl-cross \
-		0001-configure-keep-_GNU_SOURCE-in-build-flags.patch
-endef
-PERL_POST_PATCH_HOOKS += PERL_CROSS_PATCH
+HOST_PERL_POST_EXTRACT_HOOKS += PERL_CROSS_EXTRACT
 
 # Even though perl is not an autotools-package, it uses config.sub and
 # config.guess. Up-to-date versions of these files may be needed to build perl
 # on newer host architectures, so we borrow the hook which updates them from the
 # autotools infrastructure.
 PERL_POST_PATCH_HOOKS += UPDATE_CONFIG_HOOK
+HOST_PERL_POST_PATCH_HOOKS += UPDATE_CONFIG_HOOK
 
 ifeq ($(BR2_PACKAGE_BERKELEYDB),y)
 PERL_DEPENDENCIES += berkeleydb
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
