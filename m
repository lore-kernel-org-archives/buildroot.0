Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD4E606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 00:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=giO+CZSF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUnttIii
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C822340743;
	Fri, 25 Dec 2026 00:57:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UGNvjqv_fpEE; Fri, 25 Dec 2026 00:57:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 011C840A61
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798160226;
	b=kxeQHzuwyJDtyWfJUiasG8gXLI1/1A9SOhV/NNqT5xoDQHFb+TfX2IvnPaX33wraMOpe
	 BmCvmDryjH1oc+Jo+d+mKg26uivPW5piB9qAN6CtbXAOqTi6uffRPbarOYLDL9UqkYrTm
	 srrM0boHH32MyuEVWmX4qhqkVpnMQn/50YwgUFrW+RzvQ7XXKfzyiNjm+7m5Fet9YYNKu
	 +FNIIh4w9htnlPH9b6+V4d9gJR1JlOY9BAcZImdnuVmp6CN2Qb4S7WgIQIiI3MfhtIZPF
	 jjr1WbphgljNVPxIkv3xJXg4LPvliHSvlwNk5+wNKaYps8t3fsgddz9F+eF+Xv+Wmtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798160226;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VGXgP3k3w1/68nvFBvlDmqi/2i2O2Chwg1DihRCu1gs=;
	b=UsPZAnReYhLPp3EW6o+DuPuCPR+pQok1qjMUAXvsq8o+WWs+tt1pMEWf7p2ym24NRlI7
	 MsbJ65NSGEpca9yEryqo7p6UB6QDmQEHFcV9PNTiYubFi9kX2YiIcXA4DitAT9ylx+8uo
	 eYNIq+M7csxDWg21+n0DHdaj3ksJFzXJv8dsM4COBkfY/FONPrD0VOF3A4WTgNWW4iemz
	 hpcsS7fUbHpzylYnXMoRgpvxlDrhYh1JzAdzHo6vx6ZCaM+oejujk7Bd4RKIgYMVmDWC+
	 IJuAaYbvxhX+uB2S23DbELexyMoXjLc6DhUtSQArUoME6jIyIFFd6spOv7p165xLEwQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798160226;
	bh=VGXgP3k3w1/68nvFBvlDmqi/2i2O2Chwg1DihRCu1gs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=giO+CZSF2Jt54gI+GQbgJ/Z8WbvO2AfKvovq/uXz1Sxcm2BadBN6HI5hm3eqwa7Wl
	 r1jvOo/RScFNqh9Wad0GZDQjrwVViHlhzvlw0qjUwURNdLRwm9lS1+OAoSR/Nio8/C
	 dTl/c/OlKEgzDIqD/rM3+gWLhy65VB0vZSgoonOoWDcyZdTSvTSTYNBHMBULlyMeVW
	 ZVaSgI/vJxoaiCbaLVA/fpx0Wsade31js6jIUn7UAffHhrXGJP6R7oJWNjLmdZBk4X
	 qfkRDj5LusHtOrwTMebKSgOtZ5i1QlFy/3aM3EdMfDxGqVI+91kIh2XAl2gbRAgf/G
	 Z2e52hSqyQkbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 011C840A61;
	Fri, 25 Dec 2026 00:57:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BF49B330
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:57:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A50A7400AE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:57:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3gJikm0yeHyt for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 00:57:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7F1F4400A8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=NUnttIii
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7F1F4400A8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:57:03 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so1811576f8f.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798160221; x=1798765021; darn=buildroot.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=niV6fRbYFKdCgaXkqMYZWpq8xEt7Ug2skJtdd4xDgYE=;
 b=NUnttIiiQcEbiYAomxpHfxNnI/HKh988LCZmX7T6i8cLc4KGbrYFdZFq3M9Vloya05
 s+nVeN4HE1D/6SzAeFoAakDOAo2u1oZRiGWBoSnYIgqq1UwALq/uRe/66pp2uBspQgLN
 q3g+HzHwQ9SNo8wxGcvaWAeNq4hoiYVBiB733hbWUh3oJP6YIn9beorgerAKujf0ISWJ
 cThDXLC/JyMIyKHMNeKyupjx/3mw7upd3KtXqh+QkKGIf09INJ91VEz6WruS/pLWBTfv
 /Hhc5LliO20ThoNOCkMl5ysSWv2GVDpZfdxU7aXNeE7mHIhUFZSNnrw30sDs3YeYps9w
 fzAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798160221; x=1798765021;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=niV6fRbYFKdCgaXkqMYZWpq8xEt7Ug2skJtdd4xDgYE=;
 b=uqtNhZ6p3MiUoNmoO+2rLEE3/lTmPgc2QKm1DmjselhGtfAdGKo3Eo1I4MwE23iRwU
 O7MBfQjAkBGTPfjQND2XXE7OVIDJHVAgOsLyPu/I0hiFbBC6uZy3H/HUC6RNtDorvKZJ
 Rj2Jhnq5pw7JdHnkl+1B01201yYxwocwiysJhhJI59EE9fWn4YySv2EmY6ZmPKkbqBMG
 AhH0YQkSFw57qWHgcL6wicxycHFT5ej4TXLyaWuDlci8cHGlNx4yfF+JPV/MLL26tPb5
 t5YE+KUckHviB68ydXBkkHuUxK3gSE2hqKqZie5BaJCTYz+a6HJxtuFEKiB/JShygAZd
 phlA==
X-Gm-Message-State: AB4q+uH3pNw2ZrGiVhVlurH16NqI4oZhkKRy/bhfFXQtCzxsFYZgfQI4
 biSDAKGJtf4t2YOEFgN3bwldgYmalyA6/78YNR8JO2uOIGa6mhsQkQH4
X-Gm-Gg: AZFdTZdPYX8SCZCZZmgVNDqAXP+SD24phF3ivmimNwzDQ+juKCM5brlETzDQkZPoznf
 PpdJ9x0QgzTRkNlWJTkf9KnwIf4T8k01jkwBMQLZPUcGysy1r4Pikg1rsliNLtqzy6K0WWsGh08
 01vp8TKnQ+/rhs9FOESurxiO8zQjCOx3V6fHhzEhZ2RkZ0HHu1FEHk6HvrCehtKFDV5JAjL0ply
 Bxjchw6sRo8gOURf2ynRuEc8V+7uX2VN3bukikIQern85w1wJMpw5s5A1yX+MGQSNSJ+6eOz6JS
 cVPS5Lt4XSsYy9rGW/PtfZTLvaDMwRbFNZByWwaGsRe61HbCvOqy9hOyB0CJ0Za3ou8l8uBzEm4
 9V80dqUjs7j+4+j8Gc0HvCFEqEKVleOSnF2wU7dxm/iFLrtoMReY1CYF9jNFrAnC3J6qPsHaZkT
 jiAy8VJnGSmlS8DLqBfghAThH6u+448y5TceHlH+SIurON0aC6umbPuCtF7PT5GOsMo7ZhXsX/n
 H6qzv6/1J2hf3kS4To0i3VBU4TxK079BO6LH322OUBTyIhOCqIhIQPuUCFuAa+3bz4ndSoolECj
 T7ypfj5/mlu6DzGyiCyj/QkXCRwEqXzR94A0KqSq5K8p00SyYf9pqJL86rVRbvWvzHGnEQGrxqn
 0s8dEFKS5Z+AlHwJmkgAM6tZXd9nmOHMYpAQE8KHgCyTISf3dcta0O4M3Hrbobzb26Y9HG6A40Y
 ZgB5DpXKlNMZ9vn10G9r2MJvcUYZN6U2rkwRzc1sWhWnHz759SQL5SPToKMojG0ZtSb5NCtrO9R
 rU=
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id
 ffacd0b85a97d-4f14976445amr9232080f8f.11.1798160221354; 
 Thu, 24 Dec 2026 16:57:01 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz.
 [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea99db3sm15526687f8f.45.2026.12.24.16.57.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 16:57:01 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org,
	Chris Packham <judge.packham@gmail.com>
Date: Fri, 25 Dec 2026 01:57:00 +0100
Message-ID: <20261225005700.58549-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261205140310.2400263-8-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-8-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 08/11] package/syslog-ng: bump to version
 4.13.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 5 Dec 2026 15:03:06 +0100, Thomas Devoogdt wrote:
> Release:
> https://github.com/syslog-ng/syslog-ng/releases/tag/syslog-ng-4.13.0

Hi Thomas,

sorry, I saw your patch only after I had sent a bump to 4.13.1 [1]. That
release mainly fixes bugs in 4.13.0, so I think it is better to go
straight to it.

[1] https://lists.buildroot.org/pipermail/buildroot/2026-December/819667.html

Josef
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
