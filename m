Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9E2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WX9dxvVO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMFCIorD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D68EE40CBB;
	Thu, 24 Dec 2026 06:51:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HS86cWP_32dJ; Thu, 24 Dec 2026 06:51:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E403A40CB6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095064;
	b=isJeuuKygZA+j6s3Ggs/GkS4FmOhdkN7VEPJbeEw9+B4KF6taw+QNmCIdkrqGN3A1660
	 2I0W+qcznw/kWrILM6/YTYLfH2QupyuLR3uocu32RucYV9YnYUogdKdQrFFQavhnrD2lo
	 TqgLzLTqKirP+OQqLFUELUQleq26SKwCLJhJygHiyfG14ibcrEbpab1Jft+yX/FsCDLTt
	 CazaNY4BkdvpjCwT0gYJDZ/OWoi9FVBO2dMlwXAu5+VvL1Y9vdEcSqJjkHwGcrmldQtKY
	 mw5WLr+rM0MA/7VI4LIVqvARTJQmA4WyQ2EHLd+KBgqRG/zz3SEXcTtPdMrzmr9ZFkQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:References:
	 MIME-Version:Content-Disposition:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Iv+WGge0YS7FueeuaanXn822WEIACl7hCWEySO2Z+1Y=;
	b=QeymovKcP1KUL3BF4Rub1HYjEtwHRjG9kD3cMZp/8yMx44dUKezkMeAtcXUT1Rm0cXK3
	 CL60nTsKIFc9sd/kMIv6yBEHBD9q0TSBZ1VgMZ7ovm7X5bldqzI1EjNUwLYTSn6UJMIdn
	 C7PC8IZn7Z2CczNXVzkxLvJCPW13+WvFRCBj+8WtQm7EyQ6Y/h0kema/iXOXQJJyUE7Nq
	 h1Ee5ouU5ojCQV7zH5mVV1O0zuDatjIXrJtNdeazZ1WRjYGZYeo7JIBfB0cjVWOd0YFnz
	 evMU5lMdDbTMrAdWoSYDMQUXHzjQllXFYLOzYhx4tf3MvTg5a0chd2BFnKlTWxfddzQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095064;
	bh=Iv+WGge0YS7FueeuaanXn822WEIACl7hCWEySO2Z+1Y=;
	h=Date:From:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WX9dxvVOo5EuZ5dYlKypAVNuP6+SP0EaMLd3hfD+z831PvZbNcwRCPU0o2ro0SgVQ
	 xOpBPFqhLSNCG5VzkxVJfNR2nW9BRyOdASrGpzA+S/3yEaqeW7c4xTtoLXU8hQ0zkq
	 u2z1dcP1Gzn5kxOZvGe5ykk8n0enkouVJz5j53cbkfqKxUBtykmuf1zNuAre/IQOd+
	 iKEy54X0reM5jAIAOMnKyT3+hZHv75gtlrqamYgJrRPikD8GDAJ6HCJE2JOqjYSaeL
	 sdZKSD1SOFL+1xUn8aVmfFib6xwgpJfadM6v22HW2iBuACv83Xr40BI1TjldZrvb17
	 tzqqqsgdPry9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E403A40CB6;
	Thu, 24 Dec 2026 06:51:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BF23C2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:51:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A3B8681025
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:51:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hgqr9FRXfshm for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:51:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 245A080F86
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22b; helo=mail-lj1-x22b.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=oMFCIorD
Received: from mail-lj1-x22b.google.com (mail-lj1-x22b.google.com
 [IPv6:2a00:1450:4864:20::22b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 245A080F86
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:51:00 +0000 (UTC)
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-3c33e7716b3so14486621fa.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798095058; x=1798699858; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oiuEy5oWxxPLIzGEgorM6cJFdIWPDeh+ZpeAvHR0GEk=;
 b=oMFCIorDkS0rP/qWFI9ydy/aLlpx1bw81zBaED/CYJvnbgV4Ym3NIl9kf9LzYVLHsx
 fNxiDurPfOeYADUrBj4bVNoeY6nF4d0Xm88py5rwNw58zoqk4U1u0KA5fa+yRzz8eCn9
 Ic3LRfTXaJRav5h7WF2xTRmsUJtmozzFWSV2YZIyETdwWmcvUtOj9zR8gN1GmxYWzilW
 d6eusHCvoW2+UDpb5VrRecQi9m5k1RYx92XPISOpFzASoJZUdBpYs1Ni6ns77DPMfJVo
 HzJ2KgJOrC9QG7b0H8o8GWfFnSpjz+rfFRppDaU4wcuMW/rHYrt5VwHoTs5abyDSdp2p
 nYlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798095058; x=1798699858;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oiuEy5oWxxPLIzGEgorM6cJFdIWPDeh+ZpeAvHR0GEk=;
 b=UbiPg98N/BH3MqLxBI0jHr5isV32gfFdHkh/AFU5nyP7BC/fjig5tTzraqHks3OewH
 JFNMrqC+BaY5snzPes4fgF7+xS7uzUdKj0zNeGvUVx7cWtFRFWtBGhyJq1YD35xu4K3p
 xubX9bC1i03GlB4Nrs6xzAc9j+lFJwel70ulDtOm5ll6DP3dJa9Td4UrGrah24JtVUx/
 bcCe/EiBmKExK20u+FA1AXd/GLKRxjromVX/OP+cjNOpQiI8Nm9/ccYQGGwIGGHZN7oJ
 /btodOZOZAMX6o40AK44eVUvOJw//k5xOeB5H/icCT4iYKAVfChx15bxPFrFobTv4LGW
 tMwA==
X-Gm-Message-State: AB4q+uE7fKMt1toS+RHfQlbRk9q7eESdQoQWx/G6ND1LfvGUAfGWWRoc
 19Yd9LDn4JYn2gaf9rp52b0NY+NtTXg4SPzZXz4TKBzXUJ2MOkjLAj07
X-Gm-Gg: AZFdTZdAL+ksJ82UKUkmErjMlWwqa4cgWwWTljX/Zpk2DLnhPlq/jCtCAouUllsdSSd
 gDJ4maUQc52ltmgsYSDM0cW6DTrRHDJqjUc8hQ4WnWvNPo+yhvD2Qyg8Nm37Qfp5+zZP8WyCExq
 R0XOzfyRg7T2GKHfJmzN6qTrX/2JHSoHmttHH6M74h3Ab/l4E46g946swSLT7pdTaCVpRJXX1WH
 jtVsWFyQsWDp9jaNqxNObWsPNb7/oBXi+RL3PSgoYxbtLjbS/q6Q8uZbOTQ6BIHpqPh5V/wKbbu
 JSrAzqpsTCQQ5ilVEmoiqp1FjPrjy6mA6+k3FI5E9D6eyAYFnV/BWNO5uChBhFOpnbybSlHKX20
 Q6OCKsLLAQolquEpqMPnh1GnJ0dGVyHszQ5WrWj0653dC6lsaEArlPpCit+CLE3ppFf5TQd1G6K
 u4voFMZ4znTrfmZdFISQ0qUdwE0B24VTb0cZUFBKWs9ns1F1hvu4eg+G9OBKEIXf2qDO1bjkrM2
 sxGip4OMdOmyQtaWycaIxuleW0bC/JCF0vv10/OUAFEb5jTIrR5TtWVJzoFkCk8ICn20eteakNh
 oNhP1NnLWfsDzdTGveTQX/fWBWvCmeTzhHXOL15x+c5u
X-Received: by 2002:a05:6512:110d:b0:5c1:5b06:27c0 with SMTP id
 2adb3069b0e04-5c5a3aec0c7mr1562610e87.3.1798095058164; 
 Wed, 23 Dec 2026 22:50:58 -0800 (PST)
Received: from curiosity ([5.188.167.245]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5d76a19f3sm37137e87.72.2026.12.23.22.50.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 22:50:57 -0800 (PST)
Date: Thu, 24 Dec 2026 09:50:54 +0300
From: Sergey Matyukevich <geomatsi@gmail.com>
To: Julien Olivain <ju.o@free.fr>
Cc: buildroot@buildroot.org, Jagan Teki <jagan@amarulasolutions.com>
Message-ID: <ayzAzmvrY_bTLGKd@curiosity>
References: <20261223181949.3763170-1-geomatsi@gmail.com>
 <ebcc2e14bcb8576137419d2089a32738@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ebcc2e14bcb8576137419d2089a32738@free.fr>
Subject: Re: [Buildroot] [PATCH 0/2] orangepi: bsp updates, part 1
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On Wed, Dec 23, 2026 at 09:20:03PM +0100, Julien Olivain wrote:
> Hi Sergey,
> 
> Thanks for the patch.
> 
> On 23/12/2026 19:19, Sergey Matyukevich wrote:
> > Hi Peter and All,
> > 
> > This is the first part of semi-irregular Christmas updates for several
> > OrangePi boards. This time update suggests the following changes:
> > - Linux kernel updated to the latest v7.4 (latest, not LTS this time)
> 
> Any specific reason to take the 7.4 non-LTS series?
> 
> The 7.3 series has just been announced to be LTS:
> https://git.kernel.org/pub/scm/docs/kernel/website.git/commit/?id=5e27fae6ccecb8d85221c87e600e028eec755dcb
> 
> If there is no specific reason, maybe it would be better to
> take this 7.3 LTS. It will be easier to maintain in Buildroot
> and its LTS branches too.

Right, LTS is 7.3. But for H616 board I would prefer to keep 7.4. Latest
kernel includes EMAC1 support for H616, see [1]. Initial Buildroot patches
have been already posted to support this feature, see [2]. Using Linux 7.4
for H616 will simplify adding support for EMAC1 in Buildroot.

As for the other planned boards (as per my list in DEVELOPERS), I will
use v7.3 LTS kernel.


[1] https://kernelnewbies.org/Linux_7.4
[2] https://lists.buildroot.org/pipermail/buildroot/2026-December/818884.html
 

Regards,
Sergey
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
