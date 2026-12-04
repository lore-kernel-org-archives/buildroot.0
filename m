Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1EF606A32C
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VeinDxQa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C92540E95;
	Fri,  4 Dec 2026 13:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WKzq6Wk-UiYB; Fri,  4 Dec 2026 13:02:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A8DC40E7E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389373;
	b=mZlzP7TPm/MQDe2dSUPhz5kCQwHzUI5aDTYPnDFZ7lTwZ0JoYZPXGlKfBuk6itw6e2kz
	 aoseWYDnfehcL6doDkQv+rUgng7S2vvthU2fXTSu2FIQ+Fg8Y8oz5lOpRJ+GeQrAdGqpX
	 vT2cY98gyVyDGGJkNaX1xIEOP+4mRk3GAx75eHe7GfebpHTg83dfgw8e1jdGs0KkL6wpA
	 wAkqp5mYHiVf7s8iwpk1cnudhyZoANvO8rH2jSHO/5RQQaj3pQqq1gNSUYJCKVPIVKbr3
	 39Hf2idGl4xzdfYNP4iUHJQA1LjQj8KBmTlhU84Hfcc3Omv0SI/927Lz5NE4hnINrQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=FSlw8EqAPMysRn6czZ+GWdtVCGhzkg7f6DJirWGNeTk=;
	b=IcJKbq/4T0VsRJfapNQOTV6H0aRdNe87AfcXSA6iwr7T/mJiNdmVxlsMAs+jcYvxrZwR
	 dc0akVhj2mIT5KJYAVyJGy/kq+/P41kMYSMlDu6p11O95ASgOkcNnywYLBG15azUJeoSv
	 O1haaTWA1SkY2Gq2ZSJzJCSujfRvX13lYEmYS/5lLQN+WXqQa5Q5mqFBF7SxzZOOR6VXF
	 IVxqwgS2px8F0XeZFyknYRVbuPBJxicUQzQ9DDxmhCla32/WX7Wer08zqNyHXGJjgUEqy
	 B1AIGBhmgsz1wrsMynVu2f4lij9VJoGSvYkXd2odIDcXMK4PLJmzlYaTpYLvc/vQQBA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389373;
	bh=FSlw8EqAPMysRn6czZ+GWdtVCGhzkg7f6DJirWGNeTk=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VeinDxQaeiA/MzH2saoWsdkfga8fJ9Ky6jiqScHc3OKatSnCc3eM7uJd2FeoWIEZs
	 o3ipQdqkEXl3XmVQplgHz2VuvVkGrixQWdSgRuTMdzl0Y0wfKIc/Y8zBzb1bpFCsx2
	 ZXjMH0hTIZ2h6P4QhuuYcClzH7IjyLCzqfm1SiTF2osBIF0iuNjX07E3M+NMB2KaI5
	 OPPe5a8W1exa4MRc6dr3vfZqhprdPFPjo3BQpDJiE2/37TH3Unlp68ylppfCguByzw
	 N+606SqCC5wGdbBs8JI7b9FiD4YXJgQ7HcH7WKnm+CJErbEB7VuYaBFdyDeRaFU2o1
	 Srgg9rk+TUvpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A8DC40E7E;
	Fri,  4 Dec 2026 13:02:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 713599D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5758D40E7E
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Iue7aUFRxcNO for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D594E40E3C
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D594E40E3C
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:50 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c51d158acc6so191232766b.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389369; x=1796994169;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nOxOlsRCkk+e3VG3bb8nvWYYFTk8FBdY0aPds1nEVt8=;
 b=Sp6ZMLwqy+6auJ61KSOi9mx6DE/NhUo9FVPPwkL9eqWTGfgdhRA3k1yEs2JGqHkrLQ
 FrveGJsxzmdl9pWhWejDjsyBhDjB/vZ21xHL+W5wYaxeRC88jfKMNjZh7Xq+7wtNTsxa
 qJcZ5VRZ/svuvd9fLqrREQVEo2C9LP2EN7vYQE0DIjWVcyOlTxm2onX3171MZjAwd1DH
 oHUHVDm6PKd/QT+feSwCzr2dlUpG5km4xaTsuK3PWM0MzViAAn02KouJL4UbBbI+xgBZ
 AQpeqWOtKprzIFO/igaoFb64YdEWqbSVzTeIqq7zy0kR5ql64l5kIgFQ7z67b3UBIgJW
 7Wwg==
X-Gm-Message-State: APuU4Z/ZFRocceYayQ2DvOImRHHQ4tjXUYFNYp29K0Z139kI/32Sfpq/
 H732ZvHsQ9J13lXF7Fff4rsPLEBpmiEpKOORCssspWr9mOwevZrLNou2rZzreKdqERqdNrqd/ka
 jcHhXLdc=
X-Gm-Gg: AZFdTZc7aetb2V8/JtmeEqqiLgkzqfZWrG5Xv5vus91LJAeDWMFliHSkESOQ/hIRTH/
 2PWx6QkD4xkph62Z/oLmgPNoWrMWV5ixYEuXrUaVC8vXQcUQXbzljI+Jd3KkycyBwBdJI59tNoo
 gISIqDVpcod1K9S8XXy/OD/we8suew2fi3JXAwC8r/AD06TOMK1td6XOyVYpyuYraQKH783LKf2
 8SZWQ0TRjdp5psh4/xE+Dj5B1SZeyWYBsxe3pzZmHmbhnBOIkebEByyAJSx6YZf9C+MWXic9O5N
 vEZGGJ+N08eCKmrL9I799bgI1XdJ5yaTyUay4LGXFfFmJsJLv5g/CwY8GNJuW95QF7cQ7/k/rWh
 Jvbiqghl0NzvYA0ZwYDrxgfqOOK2q71dM75/PAzZpXLlNxViOomJIJTDYU9mmPbrUD9MflrP1nJ
 RsQIGCAQasaU3p6H38/vCO2VfXW2uPQYOnhxGANbTnAWCeoTSb5oYE1xLjNLsfaSfhACP2x5gmG
 2M4MmYh+CX8ZXQV9rlSBRZGb1VxDuZieHe9ONUSSTgriZw1jP11xSDMnpvEhNvWfUNA6skIoENd
 N+304bNCXXJsC/lGEp/4vmQfocMsGy0=
X-Received: by 2002:a17:906:c141:b0:c4c:b4fe:c9f1 with SMTP id
 a640c23a62f3a-c52624a4b62mr138976666b.35.1796389368601; 
 Fri, 04 Dec 2026 05:02:48 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ab8sm5243162f8f.20.2026.12.04.05.02.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:48 -0800 (PST)
To: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:45 +0100
Message-ID: <20261204130247.1525997-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124090911.2368475-1-angelo.compagnucci@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libkcapi: security bump to version
 1.5.1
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Fixes the following security issues:
> 
> - CVE-2026-71225: add safety measure to prevent IV reuse
> - CVE-2026-71226: fix memory corruption
> - CVE-2026-71227: fix potential for an infinite loop
> 
> License changes:
> 
> - COPYING: hash changed due to copyright year update.
> 
> Release notes:
> https://github.com/smuellerDD/libkcapi/releases/tag/v1.5.1
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/libkcapi/libkcapi.hash | 4 ++--
>  package/libkcapi/libkcapi.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/libkcapi/libkcapi.hash b/package/libkcapi/libkcapi.hash
> index 172b6cbcc7..3242350c00 100644
> --- a/package/libkcapi/libkcapi.hash
> +++ b/package/libkcapi/libkcapi.hash
> @@ -1,5 +1,5 @@
>  # Locally calculated
> -sha256  15b550c14165a266fa233b485d029d54508da593dfa6d1731ec5d5a285c716e9  libkcapi-1.5.0.tar.xz
> -sha256  00e0a844d67b190580a9dc5943e555a3d0b2158e21d01a25526762c619979326  COPYING
> +sha256  bd2e4c5731380922a8a6a45cc6dce0477bab000c917086f802d983d65441599a  libkcapi-1.5.1.tar.xz
> +sha256  3f38f1c8bd93ca29e14ad64d46e070405d29b3e95b93f969e7edbf52e2d6f21b  COPYING
>  sha256  e6d6a009505e345fe949e1310334fcb0747f28dae2856759de102ab66b722cb4  COPYING.gplv2
>  sha256  13aa749a5b0a454917a944ed8fffc530b784f5ead522b1aacaf4ec8aa55a6239  COPYING.bsd
> diff --git a/package/libkcapi/libkcapi.mk b/package/libkcapi/libkcapi.mk
> index 7a79dd55ae..a113eb7b01 100644
> --- a/package/libkcapi/libkcapi.mk
> +++ b/package/libkcapi/libkcapi.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -LIBKCAPI_VERSION = 1.5.0
> +LIBKCAPI_VERSION = 1.5.1
>  LIBKCAPI_SOURCE = libkcapi-$(LIBKCAPI_VERSION).tar.xz
>  LIBKCAPI_SITE = http://www.chronox.de/libkcapi/releases/$(LIBKCAPI_VERSION)
>  LIBKCAPI_AUTORECONF = YES
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
