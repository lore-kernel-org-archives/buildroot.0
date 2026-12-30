Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD7C606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Or9NR8tn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 657C880BB8;
	Wed, 30 Dec 2026 21:58:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zc3w46Qoga2l; Wed, 30 Dec 2026 21:58:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 989D280BBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667924;
	b=pjMpw0l8A4qnlYQjwqKSuzWj5OruLR/bxR4usLMrEYYIATgzrzn5NvvdrzKSWRvOzw8P
	 RKYLkC5tRuBiuAP3he69gAgCCwZjzVaSIrzMMJAl144MHUXNrDzX2GVWD/UoCVTcaT4QY
	 3L32FxhPCBCjgqu+i0SuUSJbHa2Qt3phWEBsfoCKHu+y8N/KABYQk44XaBpLty5u75R1p
	 MurNzchzA7cNZRxbUimgnq5XnGPaDo1tutWA9r8l/7Rk0GQvD4fLx2M25J4/bIBzDMxIZ
	 zPkfF3sDxbQr7OujYNzzSCk8+6PVe4r30RZCFWHgtbjzoStPsUCLckbkaqDzoMXy0UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667924;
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
	bh=YLIv3hlYjwVyxosR7rJUZO2KbKTR6DPE35Ny1h42yS0=;
	b=hY2IcAHAPXfgT0/KaNzcwjqcdZM3lI2CPFmO1YkMnT7xb/wBLG4RhP2I2niX+o60UBfu
	 RIgmpQWNj/xkZmR1BVzt4qcxqX8bIhTuOO2vF48Yk0XJbFmrb0yaQk7EYQ4/CcPPgKbyg
	 8MD9xZWfnPQ6SFDMaSlLGz59MwJG0GWK1DCVBg5PK/9eBrO+iILHumiz1b6Yxm4j7aQAk
	 atfhQBKq4MAr2tml+6EurcA+4IaoeDogRsD3Wh+A1FvHkcW1moSsGUa3b08I80X89CKrg
	 rXWShAasqGvhWxNWLMAqQtV5ER0L88AFQqk6Sve1u19Z82UARSfop+jt33tS7/+XJMQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667924;
	bh=YLIv3hlYjwVyxosR7rJUZO2KbKTR6DPE35Ny1h42yS0=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=Or9NR8tnhA4cChPNLl7/TBo6CzZxFX7K3hoZLq8+HMIlXHeVPpT86DKDWyKyPftC7
	 8v4uHMVeTZYpbBaALhrY3IWKkBcOqjR7+mtnTBn6MDpXy33j6JmufIN5BZC59YR6zH
	 AHDHYgND1hMBcouJVGz907te3ZmQFxpIgvIPLqW8KRGYgqDNqCY3JiMXXX6HR+q4+Y
	 uYEg4BtHeAVLhMGCVTFP1YMZeByediUJUA8D7s0k4XJTR+5T8kvnu85J5u7cRcM1EH
	 sfiPBfi6qqCXCHQda9lMnKj18gAwNLthD01jMOM5I3cNasWo01z6pzr1AhPLQCwWjc
	 QMa0IZ5dkEYbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 989D280BBC;
	Wed, 30 Dec 2026 21:58:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9812D3D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7E77A40592
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id seL1dspBsvYG for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DC2AF4051A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1062; helo=mail-pj1-x1062.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pj1-x1062.google.com (mail-pj1-x1062.google.com
 [IPv6:2607:f8b0:4864:20::1062])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DC2AF4051A
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:41 +0000 (UTC)
Received: by mail-pj1-x1062.google.com with SMTP id
 98e67ed59e1d1-3b9c0600071so4952106a91.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667921; x=1799272721;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PunfKdA/qeHuTMTLQHTJPhCCSy2f8VP1HkedXY3njw0=;
 b=HnAJHaxlu9LbCDE4f9ZzCZWrlI0D72FH00HNEbvZnGspCjQpYgMs2NY54B67h4TLSa
 CDZIcuYjsIw/iQyLUofC17K2/gpfKWgfapGxMEfhh6wsR1QPHwIBEPYpueC6jZd2oM4A
 IGt+xOWFQ3TC7PA/mopkJRRzajCEP8XGobOvo3kt15mS9zMbJ5UnsLOmviMAo2MAyZSv
 DDBTDIV5z7IsD8yWEUQVpqum/8zEAWhJo07i1O9l8GWWi8yhMicEI9/HmoymlFSb1Tgk
 HkXhXcuE52fcwYwj1qXj65UaV9L/1nCpLBBx+IwM4hR94eWsNjGamMak/YHf17+OurFL
 44cw==
X-Gm-Message-State: AB4q+uFpC+ftnU29gPpohm4jT57L+209VOQAqKNwaYo/iLmlFH+s2gnY
 0DPS1Yu3IyOFK2R9QqtiotRwYOfcIGavSWPLzHPypaQYIDrL1t5oOO2u8iPr2tE0kpxUXvHfWmL
 sU8sfHoSaYrX0qnMGoqZWsNjKClefaM9PY/Rcg5P5LlIw+NzJZjcEqNmwGy/U1vPgyANEr9z2QF
 07+9IQszUPJv8WlEFh/5/7KBAKGQmRH1P1dS4bmJELIqO3/UI2zIl+jPD4y5LGExS6drRYqPemN
 WGxmHtU55ze/CY3Bg==
X-Gm-Gg: AZFdTZcW+bA7i/v1aEeVtDkWd49c2bxUhbcET+tqDkNVZQpNVaFTabwSluftDG+joVR
 RXc60lCQrQUlYNMFYbIdzKDxoRgwqqXt3DROu2UNcuGwsSEKMLv/u+c5e0UQVSS5vKCFfS9AYGt
 JjMtWsau5Ej/GkhclMtvAqpbU2HbT0j14/kOUpawGmD85PCILY8hbXkS2CmV6GRqMHDInwjG2/H
 tcS/glpeyVVmhKekhrruWMG6zUSmHQadJ4mP7mSBrkC5YAJ2Cm7XvUd+E2O1/NtomqNLZl79i0v
 8uotJP/fhH4j1hf1x+RWEvx0IR3sCz3ZRi7LLwD/m2/Kewe6YQncAlmXJDze0gR1JNC7RHw7sdB
 3+zkGaNh19wmQ56GoNeYVxSwtjcfj4nviqoD/+Xyin8w++YF/NnVA3AvdV9vcwBMu/mKP6pRpz6
 58T1jLKXu3knoGe8hIIXV56kmL9mYYWWJrtAWFdHTgswiV0Vrbu3U=
X-Received: by 2002:a17:90a:ec8d:b0:3bb:f479:e268 with SMTP id
 98e67ed59e1d1-3bbf479e58bmr16956617a91.25.1798667920597; 
 Wed, 30 Dec 2026 13:58:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bc91864d4asm4251770a91.4.2026.12.30.13.58.40
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38aad61c18cso25791020eec.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:39 -0800 (PST)
X-Received: by 2002:a05:701a:cbcd:10b0:1bb:8e57:ef0d with SMTP id
 a92af1059eb24-1c9b76f9cefmr28698188c88.8.1798667918778; 
 Wed, 30 Dec 2026 13:58:38 -0800 (PST)
X-Received: by 2002:a05:701a:cbcd:10b0:1bb:8e57:ef0d with SMTP id
 a92af1059eb24-1c9b76f9cefmr28698146c88.8.1798667918145; 
 Wed, 30 Dec 2026 13:58:38 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f6d75a8sm99575619c88.9.2026.12.30.13.58.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:37 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:08 -0800
Message-ID: <20261230215713.2274237-21-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 20/25] infra/autotools: error out for package
 that autoreconf without libtool patch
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

The libtool patch is now implicit because it gets installed for any
package that gets autoreconf-ed, so refusing the libtool patch in that
case is moot anyway.

Error out when this is the case. The check is done once the host
defaults (inherited from the target variant) are resolved, so that it
also catches the host variants.

Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
(cherry picked from commit 59aeba1caa1dba75962726904fe712aa6c3e9146)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/pkg-autotools.mk | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/package/pkg-autotools.mk b/package/pkg-autotools.mk
index 342489caa872..c91fd373a5e9 100644
--- a/package/pkg-autotools.mk
+++ b/package/pkg-autotools.mk
@@ -144,6 +144,10 @@ ifndef $(2)_AUTORECONF
  endif
 endif
 
+ifeq ($$($(2)_AUTORECONF)-$$($(2)_LIBTOOL_PATCH),YES-NO)
+$$(error $(1) must be autoreconf-ed, but refuses the libtool patch)
+endif
+
 ifndef $(2)_AUTOPOINT
  ifdef $(3)_AUTOPOINT
   $(2)_AUTOPOINT = $$($(3)_AUTOPOINT)
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
