Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F01606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 22:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Eqn11ccB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4BFB380C79;
	Wed, 30 Dec 2026 22:05:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qVYTmtDICLMM; Wed, 30 Dec 2026 22:05:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6A2BC80C7A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798668341;
	b=BpKnFE/PO/6SiAdEVeWLOL0nG2uOzkbMEuOZZGiu+K/P3NCz9obahOpw03S4L3Ho4gUe
	 dTtuJx5M1C9CRvv0y+aOtCMYpSW1e2p8NJr/2f9J0zLQPYoZp1Cy2lwuaSkAgRZlOA/Wh
	 GLocKFWp5gDbvsl6q8cbA4d8qU4vIdqngVmEN94eQHd9HKUH5kQSCd6kPDL4KChfNQ5P9
	 b4/3uzWC99AiJpVJUO36rmr/4rPwQaGLIFLWXTYZOt7YlkxCPcl3Gu3/kZP/b0nuwm8/l
	 0QDatSdX5xa+BfN/I5mFIeStSo0eaiKXef8TnX2mFJX4wHMuO4GSWnH/hUGCdjRoYHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798668341;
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
	bh=vsUHzbcry59uAz9aWuGbefZVc+kRKU/EeGaFtf104jk=;
	b=bqjkwf8Y3GIWnHVxA2gy5vPrktoqsP7JKK1IeZ1V+Ny1NnxaS5Q0uk6F/XNFfuybuSt6
	 UC130IESo1Njtfo2q0zsY7Yt6KTNHDlbP0nS40/lL6w+hBd5lh41z2gsni/Hrg9PHujlf
	 nEL2LcqVrtoQBk6yca1yowgz9V8pdJjE3TnQF7GV4oUQjtSily5KzVKyfvwZqf17qB4Md
	 z5UydofzgolypCz9liRVDlVL5bnQhk7Cb4yOpLbCbAsSybYRr3fnrNzprx3ZMNFK3y++7
	 Kv5MR9WGlyr9Z6RHNoFGkv1GUwf0rePXiInByFiiQrzRi41hvNU6ANgxcA/lljPtGAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798668341;
	bh=vsUHzbcry59uAz9aWuGbefZVc+kRKU/EeGaFtf104jk=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=Eqn11ccBpFydh372olwAnxfyP8hBkrYG2iAy8BjprnqLvQmAGux1oH/pQokEGmFIL
	 cGyRXV3Z6yRDB+wGrdVI/xbnWpT6myEygyxz/gFAxVIUeD7LE0w+qp7L7IXrG8L26B
	 eXyuku/F2obd07QjGuVYFSb8HwMIDKOqH68eSrdMs9OpuWRC28xVlAkBDQbJGYBXGX
	 v0mpaGBHHOy42PVNJ70QtSgt3YvihXI9sgjzZDZIhSoDiARXNrZQiJt9KKC1+zfEg6
	 8VK8Kgpbe7b2241EkifuRSxhng/DpUbdXHGttcoL7/O/mRlea4D5hfKxwm8ZOhJeW6
	 UIzqOwRfsZrfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A2BC80C7A;
	Wed, 30 Dec 2026 22:05:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 60B1D3D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 22:05:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 46C0F80C7A
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 22:05:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E4ckr5PAqiUA for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 22:05:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ACC9380C79
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::663; helo=mail-pl1-x663.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pl1-x663.google.com (mail-pl1-x663.google.com
 [IPv6:2607:f8b0:4864:20::663])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ACC9380C79
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 22:05:39 +0000 (UTC)
Received: by mail-pl1-x663.google.com with SMTP id
 d9443c01a7336-2f47a86637fso38417915ad.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 14:05:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798668339; x=1799273139;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6DnuAYOdBVY4gV4yEXw22a9w3La7rHX1PfJkqIvryX0=;
 b=FcUSjBhF1m1YjO+NHb4qUqexrjEPmlerAzcwLtSaTbDpqh2GnupufwXXlYlVAO6hMf
 sI1cMN8cehL4ZBroZKziJaxLFGrkF4WYnt9s3c968kgZccoiAw95MPqe3U4SAbIyIC35
 C1G2ldSpR4iPanD+9LWQ09nIxDrp21p9JD3921lRYEWl+O4uWlZrkKHKLHLCmECThxmc
 OkwUlNWzVrSweSo1yWYOBKNMMJQ84ffP3kJVLmPpy10OaYI+xxiw1m9RCu+cH+pYhYWM
 zGHUobMnZXzs0jWITj94rAeC9Y84eYftP0t1F7sKc04TCCJpHQzJm8RrM/wbL+cW8ZB6
 zLrw==
X-Gm-Message-State: AB4q+uFezkJBsrCwWcy2frOc+B2OO/J3qUYUHr9IXSVdHKP1NI3+Uxl3
 1IvyAmXbiUwhAr54f83JBS4WXd/3QDd8RnxXMpqS44Ds+SjkHmMZdL3iGMVeYeGNBXJIxyAfT5B
 Cdg5jzCkysNbtYdhHi1HG8D3wfl34BXaMrL0uUY1WCtcy9KFRgmmIw0d0ZbMLscTHXbF6uQy4sR
 YSzcqETZKzpcc82F7hZbE2QnISUoRP1q60YPfwSlrLsxrYDwNkVxn2CRjodqyrzWUwHynjGQ3vi
 6J6l1izDsrQxM39Fg==
X-Gm-Gg: AZFdTZfyJBEuVY5BhWTlh06sDnFzKpmn7DzQxMsP58bVj8SUZ4jI6AGMUj4Cs/JEnPf
 5RYTY9PAL42Gkrqe5LyZca9Tz0iDqAx2NQLEYSNz66dYTP7hGdfAeH98UJIW/tfGzp5hAzpDUyK
 IB5L6kPhgnONzHtIzkZciAyHN/gnEQMBrVCFO64zcVY09Q9J9USrAhinVmAXNSh1sPAMSfpi1MW
 qmloz1Fhcl5gEsa+f/Mvd6x4rQbJLSvYpldwUf5Z6JlpwE4rjQRnKeqvDba62VRg+MkNhTKeiM/
 4MRpDZUy/vTV5GMH36IC9TKlj/2sqPFYEMSKNwGtzOqwZlsOHJ6zeIny4wJCHEExc2RURstpZeJ
 AKblsKPR6h19ConVkV6BggOrSReXPLHOuAUyzce8mcQRMFfGVcw20sgKyh18sqy4E4nfifWGdj/
 0LZYuJkfXA71w5nRuymA1bJjm7RtmMXux/zvL1WSVnA4S1qiD1Urw=
X-Received: by 2002:a17:903:230f:b0:2f5:5920:f69a with SMTP id
 d9443c01a7336-2f772326206mr224072945ad.34.1798668338861; 
 Wed, 30 Dec 2026 14:05:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 d9443c01a7336-2f59cc5bb10sm12522835ad.29.2026.12.30.14.05.38
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 14:05:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-560292e4c75so22184821cf.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 14:05:37 -0800 (PST)
X-Received: by 2002:a05:701a:cc9b:20b0:1b7:7922:68b6 with SMTP id
 a92af1059eb24-1c9b373880bmr24042879c88.2.1798667882025; 
 Wed, 30 Dec 2026 13:58:02 -0800 (PST)
X-Received: by 2002:a05:701a:cc9b:20b0:1b7:7922:68b6 with SMTP id
 a92af1059eb24-1c9b373880bmr24042833c88.2.1798667881170; 
 Wed, 30 Dec 2026 13:58:01 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm98864370c88.12.2026.12.30.13.57.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:00 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:00 -0800
Message-ID: <20261230215713.2274237-13-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 12/25] packages: sync host and target patch
 hooks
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

In preparation for the introduction of out-of-tree package build, it
is important that we don't do different things in the patch hooks for
the target and host variant of a given package, because the source
tree will be shared between the target and host builds.

For the gawk, icu, python and python3 packages touched by this patch,
there is no problem in running the target-only post-patch hook that
already exists to the host variant, so we simply do that.

For icu, this means that the custom data selected with
BR2_PACKAGE_ICU_CUSTOM_DATA_PATH is now also copied into the host source
tree, source/data/in. This is not meant to give the native tools reduced
data on purpose: it follows from the host and target variants sharing the
same sources, and it only affects the host build, never the target one.

Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Signed-off-by: "Yann E. MORIN" <yann.morin.1998@free.fr>
(cherry picked from commit 7d6a8f1ace39bbc96a1deab5c5c41d6c16ebf36a)
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/icu/icu.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/icu/icu.mk b/package/icu/icu.mk
index 9b97011f5587..d17b610aeea4 100644
--- a/package/icu/icu.mk
+++ b/package/icu/icu.mk
@@ -67,6 +67,7 @@ define ICU_COPY_CUSTOM_DATA
 	cp $(ICU_CUSTOM_DATA_PATH) $(@D)/source/data/in/
 endef
 ICU_POST_PATCH_HOOKS += ICU_COPY_CUSTOM_DATA
+HOST_ICU_POST_PATCH_HOOKS += ICU_COPY_CUSTOM_DATA
 endif
 
 define ICU_REMOVE_DEV_FILES
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
