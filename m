Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59640606A32C
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n6u+30oY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 315248628C;
	Fri,  4 Dec 2026 13:04:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wh3auV9aX3Q5; Fri,  4 Dec 2026 13:04:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5985986179
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389463;
	b=DEXsRNdevfvqx4+RigCpKwYhTQRhODqHMWGoFMcMtxgwrRKok9Ggoz0hX3b59G10hL1A
	 ZCZGnYI7sk9kX0M687+OMzi7ryQAruLMmmGslteRfIgCc/TsIEPaQhfvW6Sggs2bA/MFy
	 yTcYl60y2ETPrzd+i52wK5FUVM6tAZfqhb9gJWOYGnXQIBnpZxR2kDLCyvDcJX4amB1RO
	 MaXlAfeO+zdnpvF/bGCU5wrQMFh2ABKnSM1ezmE6t2FniTH1BGSVzgXaIEvbbmxwICbW1
	 znWotcXuP847W5q68OOZxBHqkEZe+wMqt0lG3syMrPuzmR9uy4ZGqO+aQZXRkQGNzdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389463;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dytfbv1cz7VuF2zAGLOMz1PrkCHnPm58i1MS8806BME=;
	b=KXr2J77Qt7NgScWVyjA5Sdi17Z18Srykvb24kZQ/pd4Rdz37BZiUhiVBEn/LC3uag13W
	 DzPDIzDKhRf38apaMDomGFuihutVBeUPaHeWG/CBTGBplhnEJT9RHjnz66c3Yvko2M3KL
	 fxWsgz1r+48Mj+9Uq2FE6dL9w3eybgExHlH0BgLeVIrhqgdsTbUEJB9WWZaQHeu8g2cX6
	 84k2EYPg5yZll329glCNcKZkhLrsogYKjsNC9YqNc+OEKh+XYA+0N0eNu1u9h2oiq0+5w
	 yg+O+rAt8NgLUK/ELf+YtrDWKwkQSwYqSDvNUHYOzqrTunm8B4DTu6A6+65d68yYx8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389463;
	bh=dytfbv1cz7VuF2zAGLOMz1PrkCHnPm58i1MS8806BME=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n6u+30oYSvt1QcFt7KGkE7fwrdPjFBIHP6VSRbztfLEBTyV/N0SL7MgBVUu9Rc80H
	 LCbIEr5KWDuwBTABL3SuxDGEe7uEh66CKdlftXX8FMOZN98x/lEX94kHMnczmqmhyw
	 Ogkmcd7hAKZoXRjPpKULYK1Dm4gi7hUTf1uQILhyBVEV/LvXg2VQYE8ZdWeK8Dp98M
	 MR5QxpLBpf//BSekCc+HWYXKKDVB3jkVDtcYj8tnUyge2d41jAj7XaLEyhFKQeB3q3
	 2qzWenGE48o4RENbh7vsaZehyGfMa3tGfsiLc+K4VtPjpMUTRVeM0gOZAcZX65m2H5
	 iFOC7PeCODyaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5985986179;
	Fri,  4 Dec 2026 13:04:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AC0E3120
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9DE6386179
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id abRDf_EMsFqu for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:04:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ADF8A86170
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ADF8A86170
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:21 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso710988f8f.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:04:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389459; x=1796994259;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uh+AfutqLuJmlhwuemFmzuzMHCrD1cdDvb/8uoju5lQ=;
 b=o/OurNxu6TmQfH0tcg/PuX5sGeCANIrZz5lsiLJq46wJxNUONvnirds3XsyBdxAXBQ
 PjKNAOgj2EmsiHL7NGOIH2IwO+p8icf/Uj2Xx1lWlk03EVLAf8Gueg9/raw382GYD45B
 +1lo1h9V0kpTRD+EMqvHRMyt554TEhA8sXjIESgUJc7ZCLpjbFRcUWbB+7DkxLPcuCQI
 A/t8NrE/k6vFpw7JwipNCWBKfN4Y6SrB954ILQ6QormBDvsjmVoWURIwzMgme2idJikP
 z3/41+NWUZiPJgsBL8aqKGb7KMP2apyw9NSPOQZaMkNd50LvCsI8A+4lcR0uQcOOmh7s
 Ev7Q==
X-Gm-Message-State: AB4q+uEry0E9lD0GyP7854KI3JbMpsVq0kkzF45WvXayPfVoVtze2FcH
 P3mOAHR3a3LPk1fdQBr1s5SEQEbIVaIiHpEHsrYD0KGn7MUPXhVEkXKQwDAS0cfgbxnnyHZq3kw
 t3aFF2xM=
X-Gm-Gg: AZFdTZfR16TRfjjSfxnKtDEI0wkpZb1GdHgpKNEkhNr3mwxZQ2dhmL3dqamaE8IHroU
 sC0KgnmcUEKrGZz4Uit1ngCU8HzKu5uaVU38EXtpOfBqPDxUBJj01U9J2krlnyf1D7y9JTXdxro
 tCJ6eTh1WjxmyWl1aORSgee/Zow64RTOX9pUnPVC2S19NEuw1b6mzKMkdzGCsAZPdxQ6DS6I0VC
 xYHoQKtJQvJIFUNyBi7z7RmDOaJLSuqQFu6mgqmf8uo2/cwGNsAPuk9He1jXZY32loJxOU2oim8
 nvh5KWJkgnZ6/7vSINHgpPai7TG84Fmz2K3p+IrWvgorFP2R4Ronpl/6tQcEzPmMJ9ZlQJO+SP8
 pV6R/qPitZ8WY9z++rLItBth4wMoTfoNzCN1lUcNnUE+faSW+Kc1tyMJcJDhGKI36yDKMnjExR3
 tjTOV+1yPvnfWsWj5696NMP/MB8q+HhoSVvq+QnDxnC1/XqbigidTVm0Slso39fLsNYdSqEwMmn
 y2bwWY5HIS6F74YC92Hgpv1b8NXVgd43FDIMCPHP6IF+cklNksYKVS/OujYiNa7YbA/DbcPA5GK
 KF8Wvzyl/K7YOEk1AIz+Cvxh7Fgq3pnmULPV2g==
X-Received: by 2002:a5d:5888:0:b0:48e:60ed:b012 with SMTP id
 ffacd0b85a97d-4d1ed1b5b03mr3717201f8f.57.1796389459493; 
 Fri, 04 Dec 2026 05:04:19 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad349sm4936706f8f.16.2026.12.04.05.04.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:04:19 -0800 (PST)
To: buildroot@buildroot.org,
	yann.morin@orange.com
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:04:16 +0100
Message-ID: <20261204130418.1526996-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <b3246a3664bd584cb79929f6871af37caf657117.1795426541.git.yann.morin@orange.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/4] package/skopeo: security bump to
 version 1.25.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Fixes CVE-2026-114236, CVE-2026-111361
> 
> Signed-off-by: Yann E. MORIN <yann.morin@orange.com>

Applied to 2026.08.x. Thanks

> ---
>  package/skopeo/skopeo.hash | 2 +-
>  package/skopeo/skopeo.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/skopeo/skopeo.hash b/package/skopeo/skopeo.hash
> index e496eb4410..50f8f93407 100644
> --- a/package/skopeo/skopeo.hash
> +++ b/package/skopeo/skopeo.hash
> @@ -1,3 +1,3 @@
>  # Locally calculated
> -sha256  6a3f342a327ec7684198eb0e15114940b6101506db48d9a96590f5942cb3b335  skopeo-1.24.1-go2.tar.gz
> +sha256  d2ebe154195934908e2dd8d992bfda5dc554e1f5d8586c49b6a931fd69563d24  skopeo-1.25.2-go2.tar.gz
>  sha256  716a8b80635c394681e652823e1e42e411ad2d254e1f202403422d74f4b0b106  LICENSE
> diff --git a/package/skopeo/skopeo.mk b/package/skopeo/skopeo.mk
> index 5d23cbf451..eacb24ec3a 100644
> --- a/package/skopeo/skopeo.mk
> +++ b/package/skopeo/skopeo.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -SKOPEO_VERSION = 1.24.1
> +SKOPEO_VERSION = 1.25.2
>  SKOPEO_SITE = $(call github,podman-container-tools,skopeo,v$(SKOPEO_VERSION))
>  
>  SKOPEO_LICENSE = Apache-2.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
