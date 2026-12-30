Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F41606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Oapz+mhU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A624C80C77;
	Wed, 30 Dec 2026 21:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yq3aRb0_QKH0; Wed, 30 Dec 2026 21:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B0AD880BA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667906;
	b=LJ/Kv8EHq6EnLWgCFXcnvHgR7tOLH+DoHwzvkaOymrogosAgx2hG99KEWdaJ6fb3zlyO
	 UbPiGIncCsjEWuT/3wl4hjYEWPIITAeHBC5dFiy3YM1kwjkOBWDFyxCvFj/A4jhUwxZtx
	 zCoT8YI2D7qqn49NIgEafzpu3u8TisHKH1TgQ8pA+h8iGo8JcL+wEy7yRZ1+qkX736zjc
	 XFyL1Z4boEtWtIDUI9MYYYC6juVJX2sTC0B50jp+t83PVAXJNbZpfmI3kw3m3py5/+v4c
	 l7LH6cB+ys+UOv93+jatDqnHLIkM8zND3fZPS3rmOSF7sI1QFAa95BhuPhLd/G+SO7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667906;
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
	bh=+QmNgphUImWEZtFLoXMqENZn8DcBzEp+UzSTsUh28Hc=;
	b=dfAUfoQC5JvZs4BDy67YpizrO3ID1xmK0FXsUckjfBOgrHwJMrGZeEGf5DJVNagui3A4
	 U3o1nT1ltDv9Uzw/lzU3C3QdrV24VJMIp7k6//7goOzPedJSjsEAX/zcm0NHBh0ZHpXLi
	 9g2qH26ZQRF9+0c0/1IYj2/IGIjfP1OaD8rajhDGsOO9RY1SNOnWeELvWgSY0wIpCH6uq
	 a6JhmAd+xDVvvNQ+e1EP1ONQmO2xb85ZmWBvSTOv6QaRVwYxpobHUmabNH30Q3P+ejBY1
	 GRWjkcBepwpitKOxalWiFQxDFUjG2XOevcZjP3UXRukVs95Gv6Kd379pR0jXTYVafiw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667906;
	bh=+QmNgphUImWEZtFLoXMqENZn8DcBzEp+UzSTsUh28Hc=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=Oapz+mhUxCmp0MmcycHcxJUI/xmnkuibRCgklbBQysjYouMq3uyobwf7Rekciw7r9
	 dPmBHy69xR0zXH/WeiY6soPz8ZAnoDUzm89GUqfxIaZNwkhB7M7vTPkZARmH9iaqVf
	 3ylIp6ve3d026GibZxkPLxCMtO+GT8DXO9PLSjDMIcC+6tULsVqUZZnTONPORru8iR
	 cK8FfCZiY3x2tGX5t0UOwKhzuZJ/tGnYgzoGENeMIy9F1tWh4mhwWes7VMvA+oI8EV
	 6ZUL63elqH0rwUxTK7V0fHUrdofVKGhtIGm0H8KxzEQ3TbuZFgOwxYvcRBfDZCf9+U
	 Q0cMPR4+UoVbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0AD880BA8;
	Wed, 30 Dec 2026 21:58:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 17A021A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 08B91402A4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D-btb2JKbzzs for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9DA6E4005B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1061; helo=mail-pj1-x1061.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pj1-x1061.google.com (mail-pj1-x1061.google.com
 [IPv6:2607:f8b0:4864:20::1061])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9DA6E4005B
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:23 +0000 (UTC)
Received: by mail-pj1-x1061.google.com with SMTP id
 98e67ed59e1d1-3bca4bb8f23so1392998a91.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667903; x=1799272703;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yolupo62ut7rVe+rhZZXS9otnRG+R+lc2vxwkjNupPs=;
 b=lJT5I5dakx1s8CIQUtm4NBSck0joZHYgXNJKI895G+NH5gblrG/+WjUb6ZX8+bI3yz
 BnHuJxRtjqNfTDyBbjmwnK08xgDMvz+Fp9VeW6FYrfgQdKZpbkfAax4RiK9WCtJauudy
 CO0zWL39oufM0uMI6VI/tK7ggf5wFWRGwlMtPa+ezbIs7aO38adnx3773qPXIj1cXFw2
 lBa1WyUIbG3RWBVr6P97f5qYW6lRP8J3tAra3B/VbWrAnnvZ6MICk2MSjr6J9JiHG5L7
 ntwFF2E7oDDjJl1A0+1GDfmnTzORO1mcBBuhQJ3bEffBsBTDEjLSoXKEfgsYGcxurJYi
 HS8g==
X-Gm-Message-State: AB4q+uFRmbOkZP+n12T5nCmYj6c7X5sWg1JnsLYyAz1zPOFUZG/KZR44
 Xk7QK1bjCf9N3cwF2LhPFLllYaNGGsE3kuELOAdERa39giVR13+YBALx6Qsdnngi5DPjNlsm9e7
 nTRUJ5OA/M0++g0h1tBs2OfmTTdeO2b/PXi6NszQ8Iq7XaB4uTgVC51J32+CJGiBnTS4XbadeLG
 l1DuBIp3Iz5krX1v1fjobG5+Y5o9DvfpPEoTIQfamQSZISgadCjHi7CAZHdep/wg5stJ0vWtVvl
 y7MJgrHijCN9EWzhw==
X-Gm-Gg: AZFdTZcEYaK29mMrU1HObgYgRkxHeAj5rZNbrzfYYwnTfx0IyXms8oPeVMXUmx8gWw6
 4l6D7ylKXJ/5BWvtM49mEFDPsqV5VHvKvUCPbp9LeWTh1NG32uo2LyCYkQbjTAYa1kpIEaeZSyg
 cIzhFXLDBdzRL803yDRo2TDSLLTY0z5umhubq9hUwkM52FgdZ40oNC+6UG2clqEJ7844Pf3mzt3
 tmkjwlyxDQBg+IQpFEjiTw4Ut1yWbJul48pLLa+i0LGmdFId6lg4ZxDi7kGBs3E+tSD+YJlXR3R
 hbyqRfxjuJ2Z5ObMm/5onXJcMJWMRUh22RN8CMOvG57jqZLIiroS54kWmN1kXqeeFtfczZjsMym
 WREvDAtGP6XZObFI0SfI0oIdcjDQ/ojJ/iHA8Gy68a6wawdgJbVwt2oBEN4m7W6HGCcnswrSNDT
 1PozaHp/gsMfNROvuxthro+jhJbdsTYiCr3c5049Sw2fQRjyC76/M=
X-Received: by 2002:a17:90b:2244:b0:3bb:6705:2651 with SMTP id
 98e67ed59e1d1-3bbbb482bdamr14800868a91.16.1798667902604; 
 Wed, 30 Dec 2026 13:58:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b9c6c8b43fsm12258344a91.0.2026.12.30.13.58.22
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3425098ae4bso10009184eec.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:21 -0800 (PST)
X-Received: by 2002:a05:701a:6999:20b0:159:f192:5290 with SMTP id
 a92af1059eb24-1c8b752562dmr28516990c88.13.1798667900790; 
 Wed, 30 Dec 2026 13:58:20 -0800 (PST)
X-Received: by 2002:a05:701a:6999:20b0:159:f192:5290 with SMTP id
 a92af1059eb24-1c8b752562dmr28516927c88.13.1798667899880; 
 Wed, 30 Dec 2026 13:58:19 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm100239775c88.13.2026.12.30.13.58.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:19 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:04 -0800
Message-ID: <20261230215713.2274237-17-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 16/25] package/libtool: use post-patch hooks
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

Run the autoreconf-avoidance tweaks from a post-patch hook, rather than
a pre-configure one, both for the target and host variants.

This will ease migrating to a shared host/target source tree.

The hook is also kept as a pre-configure hook, so that it still runs
when reconfiguring, e.g. after libtool.m4 got touched, which would
otherwise trigger an autoreconf during the build.

Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
[yann.morin.1998@free.fr: remove FIXME, actually do the migration]
Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>

---
The hooks are still not the same, because we do not yet apply the
libtool patch on the host variant. This will be handled in a followup
patch

(cherry picked from commit b49cb508257ff7f075b4409101d98a589eb8d446)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/libtool/libtool.mk | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/package/libtool/libtool.mk b/package/libtool/libtool.mk
index ecadc3e696f4..d80ecc2a1eff 100644
--- a/package/libtool/libtool.mk
+++ b/package/libtool/libtool.mk
@@ -45,6 +45,10 @@ define LIBTOOL_AVOID_AUTORECONF_HOOK
 	find $(@D) -name configure -exec touch '{}' \;
 	find $(@D) -name Makefile.in -exec touch '{}' \;
 endef
+LIBTOOL_POST_PATCH_HOOKS += LIBTOOL_AVOID_AUTORECONF_HOOK
+HOST_LIBTOOL_POST_PATCH_HOOKS += LIBTOOL_AVOID_AUTORECONF_HOOK
+# The timestamps must also be fixed when reconfiguring, as the sources may
+# have been modified (e.g. libtool.m4 touched) since the patch step.
 LIBTOOL_PRE_CONFIGURE_HOOKS += LIBTOOL_AVOID_AUTORECONF_HOOK
 HOST_LIBTOOL_PRE_CONFIGURE_HOOKS += LIBTOOL_AVOID_AUTORECONF_HOOK
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
