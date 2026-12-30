Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E05606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GmbiliZF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1AA2080BE2;
	Wed, 30 Dec 2026 21:57:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BoIGM8zWGKwd; Wed, 30 Dec 2026 21:57:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9078C80AC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667853;
	b=IEBCBUH3r66DwdTdP63Nj7tTt3/nlq8oYdawtgzUs8c8EC/BMWrUervtLIcWqWFIewYy
	 UT+Yu3hTHjHFWbMOO9Q3OIwLOxSfA77KD81tO3fGeQs8dR0zuQw55YDf4GyVF/z08vKye
	 3DuEbW8rlts1IZgFnWapzc2PnvCy+PcNA21hu4tzWljrloScV5NovZKM2cEnCXOe2v+fr
	 864cwy1rm6SN8dt9OjMi8cNzFtUMKhUDMbHYNtHp1CpmWI6ngjQNFTGnZc0iBPY3SkXw9
	 ti3kqW92hvFjynYYbccuawUkjJTvnYQ/OAfKEsVanC145foPzi0wAEf9iVfCHBcMX2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667853;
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
	bh=HXFC/z1qmyofOPkdolnNlF7zlv9I2O9scokTaDbIEW4=;
	b=l3K8B82xLr1JF4MfZ/RXYt765bTPKp493GG/G4BHAOwe1pRZQVNsFao406VYhDZkpnTS
	 WWoqyBBrzuHdaxukapezd31OHupQLPYbbDwQIaW++1sbsmT2z98oz/pjm9koZyfXw3GK1
	 TdWvtgyTKuIDJMfXOSSOC3NYrr7IVSWKqpeheSRCajavIyDiYWadBboHnx1ankq+EGlOU
	 mP+ZCLgEtQS9J0K7YRsygqFjDbxp09BBR53HrbqsHErWO6qVUoou6iQ/Imhje0/yQ0tBB
	 ebARpd7CI9kSd/WPDdmIKH6iuzM4VZJgrDIGcsjw21tom9x24G8O04tAFwUSqvUZeMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667853;
	bh=HXFC/z1qmyofOPkdolnNlF7zlv9I2O9scokTaDbIEW4=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=GmbiliZFGg1YnJSWY0XuoZIt603MME6wgkJnL6l+gHXnwG9y6WW8Tu7K3vaqzNWNJ
	 BpLkw+k05pzqn0RVozVnJ3YdcKfiyQRYYdA2OVaj76B0ufqD2s8ZEFlqsuIQPFmiVq
	 wGXzBvhY1OpUsxgqA93yiKnKSrKSUQ1+HM8evEeL4YExkDzGI53B1+jGl/3E3URbuf
	 VY/WMvOz1fJHzt8tmbzJaCLwZt5VDYOyUqfKLTbJWb+9P07X9p3FgXIhcB+rVI2rhh
	 JNed4DMKxV+LxBmB0+8BlFzlnyDH85r+QyIA94nr6eZZ7pRN2n+ljSXBNZbxE6ZAAK
	 ppxnevkko1cww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9078C80AC2;
	Wed, 30 Dec 2026 21:57:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 571811A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3CC9D60702
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q8aGn9duG5_G for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:57:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9715C606BD
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::661; helo=mail-pl1-x661.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pl1-x661.google.com (mail-pl1-x661.google.com
 [IPv6:2607:f8b0:4864:20::661])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9715C606BD
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:28 +0000 (UTC)
Received: by mail-pl1-x661.google.com with SMTP id
 d9443c01a7336-2f5a03b2257so45957095ad.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667847; x=1799272647;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Av/jaTYyJ1rVhK5lNIBKkeo2SjbTMv18eoRatrTTAD4=;
 b=0NYj5D3gnfOgSZVSLu2pFPKGEa1OAfdPazXt8qS91UnNSJq+vDeJk7uc1OfgKILBJC
 hQHxtJ7+aY49oxcSEXFeIlom1zbKRGTVmzh5VvHoZBhCv1KDeNm1HIIXKqsjzgOL4dGI
 vQsZEefvskycKNyUGNreIwLJ9wPRCInhDo9pyA7CdEcKsIP+trhtToqx2M5MdHZbDFAp
 JVB9KLVlItnKfZtv68W6ogbkHYKFS/JzmuAXzZQJGUm+dSziVR5CR1mU8dJg8Yp86BCG
 9aBpav/e4Kqs8969dwizLnxhRBciIaAHtFWET3LcTUBxz+fBMeWAp/b3sbrr0gqBYN6V
 clLQ==
X-Gm-Message-State: AB4q+uH7w2XqLXuoMDkBtO5rmpwbmU1bpsUyCtvu5eUYh1TGD4wK/oqz
 exnPuf3aYUE8iQr9LrjsPytMZC0b2xAAYo1kPi2/HfOdQTrjOQ/Axp3cWpnyIJyqnebKz2dzDKb
 zdsHtPo+S/E0CP3EIs4YZsEjsrEXPJZVVjv9d2QTwcqF7xI9+oyoSiTMkgx6VZZA0inK6txHXN8
 aoDbD12ZYLgIGDtPPpNoOK3zbqGmrL369uu23WGajCyFVZumrt4FXMkMVUIpHbOKVTWHvWiDVDH
 sld9HPx1OUyMywdow==
X-Gm-Gg: AZFdTZfxb1Kgc3nX80r7+8+0TXo0DJmas5Yj/3E5eJIRvanLhBavER3MpLhjS0fUYHi
 M6cQZu/Mm27hO8Y3V6iJKPrsO1mCwsMajQDH2kcdak3CLARjJrxfOVYl4VlwHlLW8E9RyUBtxDt
 2G5hHh5kcSmVsxpFHmBTtCZuCmAQf9+awfz50exwHa17INTa0nHro1ThdfrXJex0EEcohUht5ZD
 AkZ7vSV2LzN1Ui7Y44FAxDW/CWHON+Wa9Ms8rzGBJBBMFEZh1pBCpecO9sHbqmIrQhbg3FMfUk4
 iSKeV4rqRh5AwOT2e86n9vtVwx2ni6mgdM/OtaiFP6aHXGSyXjMyVF2/8Q0OxlFNIu/jn4gx96J
 ShSWeF2xvNJpPEDB1ILeOGZ9gC3Y+3RURfo/e9tE9V7zi9tQoziHKYWvsKJLrwZ1Y05esemS3vW
 LHC/yVLLJY9Mbp0ctCB8H+Q7BWTlcA1Ej6LFikwcBAi4USGO0fAzY=
X-Received: by 2002:a17:903:1a4e:b0:2f7:5ef3:ea5b with SMTP id
 d9443c01a7336-2f7722ff9d7mr220483905ad.16.1798667847473; 
 Wed, 30 Dec 2026 13:57:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 d9443c01a7336-2f5e2ca42f1sm11503045ad.14.2026.12.30.13.57.26
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:57:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38aad61c18cso25788339eec.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:25 -0800 (PST)
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id
 5a478bee46e88-38b2790c569mr41913441eec.14.1798667844359; 
 Wed, 30 Dec 2026 13:57:24 -0800 (PST)
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id
 5a478bee46e88-38b2790c569mr41913377eec.14.1798667843533; 
 Wed, 30 Dec 2026 13:57:23 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c153320c87sm106719195c88.0.2026.12.30.13.57.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:22 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:51 -0800
Message-ID: <20261230215713.2274237-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 03/25] infra: introduce a global SRC_DIR
 variable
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

From: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>

This commit introduces the global SRC_DIR variable, to point to a
directory where we will want to extract the packages sources into.
For now, it points to the same directory as BUILD_DIR, since we
don't yet support out-of-tree build of packages.

Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
[yann.morin.1998@free.fr:
  - rebase on master
  - slightly expand commit log
]
Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
(cherry picked from commit 3471f1620f8d78c5533d16d1c6d73b58e3e69962)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Makefile b/Makefile
index 88e0f7c60214..7e6d8a2264ef 100644
--- a/Makefile
+++ b/Makefile
@@ -211,6 +211,7 @@ endif
 # Avoids doing the $(or...) everytime
 BR_GRAPH_OUT := $(or $(BR2_GRAPH_OUT),pdf)
 
+SRC_DIR := $(BASE_DIR)/build
 BUILD_DIR := $(BASE_DIR)/build
 BINARIES_DIR := $(BASE_DIR)/images
 BASE_TARGET_DIR := $(BASE_DIR)/target
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
