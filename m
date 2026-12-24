Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33004606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XcrNkwR4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A24281151;
	Thu, 24 Dec 2026 10:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FnW6KHGr0QNE; Thu, 24 Dec 2026 10:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1ACE68114F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109906;
	b=e6PlrhRuDJU4LtTKT5ddyVb6Hpfujsf1GMWVwCdD63ld8KPUs7Ql3P3Qq9/gz43LO80R
	 oFshDlLtAgzc++PsRyj5IHVHhx62+V0OomTE9A1TP5G+SdeLizL9xiD4r6UsZiZhuFHFS
	 HfTiCZj0Qwe5bvbdH326mqqcYfm1c8RTGYiwqYspz7MGVboRr9OLZzn6+Wt7dR7ceb2r4
	 agUTjUBhaWoLcZ11zHuTzjrfzlDWCdFPv7piau6MTlmEUlSRbV2jJCURXu5TUBNAz2CHm
	 TRniP1wOYGYiOx6Qksf2g2dR+wc3itvghD+jKi524cQuOXuOtxSKnAjC7/TzA4cYI9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109906;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=oS+dYaIeysYS5JYa67YiRRNW010z6DD1zLCwI8jJ1W8=;
	b=DtR2IkQ54v2D6q53vTlJuBInoFWyVPUbndKCtPHP98uNF0XSHOP/zocwUbcCEfAjjP6p
	 Q+/oJiVuoOzAd2v7Da9ImPVvyluKaOPbi+W0wOi65Tvfqn2K513ruymqHkUp6Ab/Ihc8v
	 Kq0bdaCSCUwR76OIZ8ccJt1yq7r3n3ilQyrqFYKADWcJov/+H3fuumair4cLxveEKm/Hu
	 nhPXdvjPJG/5fQz/hn8dRMVkENzyhkVLxdQknNUGL5iac1uhYDkhq1dL/cju5RUL7x/xp
	 07vImEsig3jFUIG5UH+O2bB7oQWCsdK2BwcbLdkILrys12GKL/dU+TQPDCXSpYqr/2Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109906;
	bh=oS+dYaIeysYS5JYa67YiRRNW010z6DD1zLCwI8jJ1W8=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XcrNkwR4T+GqZKhRj9RpJGz6UQlR9cdUUklkzEkGWxwYe8xAmQ/VCYipairjxnBmd
	 l2vlLOTE8kVyfcZwGjKHWPmzHHjWZCseVDbfpDtY90DCs0OMyS5v1s0ckRxAlceQyM
	 RcTLvOJKxQPzbvkpsxCms9ZN0hQh3HiaAdPUg5UdgpuXsN7jE6djSEuFxnbG7MLD/x
	 eYPxIs7MLNgfO+3/2JJ+puoX+1z1XZxpaWx7fah03qhjUyUJvVn8JdBetmuWL12dtF
	 BmjnDDgD3mojTLJh/R/jqAA5T3s138qzCdwTJLFxyEjgVZRidCo/vz853cR/60ArGv
	 42AsVfG+43hzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1ACE68114F;
	Thu, 24 Dec 2026 10:58:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B519D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 05212405C5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ce0KyNrJux5B for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 70B06405CC
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 70B06405CC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:19 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so14430035e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109898; x=1798714698;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WzY/ViUDQs7CoPYFOCGfYGRv+utDyF8Dajnbi4iivqY=;
 b=JlozrH9D04fgBOztUCfCs5vpn0tUw0TSRpu6PmvHtCxXgZXSxC31c0uLc16Mj4FlRt
 EiteEuN9tgc1lMVt4RMabVnoUaLP6SrPC1DQCAVuMenARvEwjZOssXWTfHtBiyw06OjE
 JUxA9ewkpb9VNIvbvrSeRaDS2fsSSDbfvACeg5NpOrHmbbCKKHRRt4WZ1VFGawEqZjWw
 B1/ffan+51d032loweila+D836rg0QaQ2g6VQwCGVJRcgsVHPSgt6GbX0oh02uUOmbg0
 74dAEx8Wf6tuC4kmjusXGqfpy4W8qO8U/Q0+sc+jmu21rFdd7q3yHCk7+iwT8BfgJbBN
 ieJg==
X-Gm-Message-State: AB4q+uHvFHCCZVZQ62HAPQVyZEHYbCydNi1xlb5WULHf65kxyH+ufinF
 LcYRuGz/qEOgolVhwo0lqfrKf6235WDg71cbQGsQjXliy1uC4vT2SqnjKopjNCILXyrlJ7qIyqP
 d1HknlyE=
X-Gm-Gg: AZFdTZcBRw7O81vMXPb5YwY8Dp0+LKfBbkdYDyn1W5sElxpF3Bd7Gn7sT9thF92MUtt
 aZIQQSvkiIfYKda3yU7RNCEdN0KE5GSZganRPSAAMFBmNAh+FoNbDwtvgF4JyOvMZ94FVnCfTrv
 Yi6hQwthNKXV4YJabvUB27jjhxplTGYXKva4T/gNtrZrFs/wyY9xFKfogNU+sZpzpww8b6Lyr/m
 cDEhK9BchDhegnTcUZvebISOTz/qDX/KFK/uVgD2yw1l0wfRkPyStup8iBdoEmu5p0vJ5IUK/1z
 59Rvez3NfB4cbIVMhojzkWJpYcKIBHU3pJSXAdmmuM/SGSX8Agyv9OHrwN6LY0+XznzLV17lIuV
 pYYnapBy13KpXzOHFH5xrkdPNKsM2B6rzNXkXsy/uRmQzpQhX2eXbzAQn1TOcp6ZROxraANTJoS
 nW/QIYY69A8O3SpIzDC6enh/ZCq4d1TifXczBC3PYIwXQAssPcopzh5DsHlEQFZEm2ZLHMZT+pn
 G5tDVI40cYylzQTCm0pLfRii+JZwzBFzqWajkb9vE58XD6PgZDHwNDpb/N1sK0J8NeVtqHQUkm0
 sUDIiieuQ0QRmpp4ehf6PghOHypKCWK+weDNT+ufJgEDbOD5nSrE
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id
 5b1f17b1804b1-4bdcf8b197emr137460595e9.20.1798109898191; 
 Thu, 24 Dec 2026 02:58:18 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm37252124f8f.40.2026.12.24.02.58.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:17 -0800 (PST)
To: buildroot@buildroot.org,
	Peter Korsgaard <peter@korsgaard.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:15 +0100
Message-ID: <20261224105817.688027-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214075148.358160-1-peter@korsgaard.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/luksmeta: security bump to version
 11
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
> CVE-2026-107565: Incomplete gap-boundary and overlap checks in LUKS1
> metadata allocator allow data corruption
> 
> CVE-2026-111555: Missing slot-range validation permits out-of-gap device I/O
> 
> For details, see the release notes:
> https://github.com/latchset/luksmeta/releases/tag/v11
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  package/luksmeta/luksmeta.hash | 2 +-
>  package/luksmeta/luksmeta.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/luksmeta/luksmeta.hash b/package/luksmeta/luksmeta.hash
> index 5936fb56f3..eba3b2c783 100644
> --- a/package/luksmeta/luksmeta.hash
> +++ b/package/luksmeta/luksmeta.hash
> @@ -1,3 +1,3 @@
>  # Locally calculated
> -sha256  a842538ba39680c8319c41dac0bcc082fe40fb43342561761925c0daa1a48f28  luksmeta-10.tar.bz2
> +sha256  0a9649fec5643cdd33329bda01e1826754e653818b9532464c7dff49af47a3cb  luksmeta-11.tar.bz2
>  sha256  4b72eb6b5a336cd3ec837cc2d6347c23bf7574168db6b4802267700b93021abf  COPYING
> diff --git a/package/luksmeta/luksmeta.mk b/package/luksmeta/luksmeta.mk
> index bfbda9fb36..23ff1cb9cb 100644
> --- a/package/luksmeta/luksmeta.mk
> +++ b/package/luksmeta/luksmeta.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -LUKSMETA_VERSION = 10
> +LUKSMETA_VERSION = 11
>  LUKSMETA_SOURCE = luksmeta-$(LUKSMETA_VERSION).tar.bz2
>  LUKSMETA_SITE = https://github.com/latchset/luksmeta/releases/download/v$(LUKSMETA_VERSION)
>  LUKSMETA_LICENSE = LGPL-2.1+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
