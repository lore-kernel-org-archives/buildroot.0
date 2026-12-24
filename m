Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF2D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NxQHHfJW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BBAA60B6D;
	Thu, 24 Dec 2026 10:58:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3DLaj_ZjQ2xi; Thu, 24 Dec 2026 10:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8914260B92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109938;
	b=aBgIhfDaAyROj2pccNI8mXc+rLkIBDI3bOhLK8TStXI2MbLgkE2U2M2r/8Vx9TrXC95U
	 /emuEZWJj0N89RYEc6F2LK+ec97pDV/NURrLUt62MmPoKgi4EDOMFWV7kE2uQ3JjsMP77
	 1yr1OdwMiUXrv5W9vMALXDluJFhYyKMx6/pgK80IJU9TdHWztZSe0H+Z2HGyexLc5twaL
	 pc4hg82hlfMQ5d8Ykk8htQx0F2kUh+KPUvirjVjLjg8FYzHJRdy5Uj0vKyxmhG/7PZVIw
	 uq6bI9ja8pIyLdugjpsQ/oGy9YxYx3XsYOqvB+vfB1aQD0o7wTEFLtJKDW0cePNN/Xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xeyyxt3DQ4GkBPUDRoT48lRtU66Y9rVWdRdvC9161Is=;
	b=PJAK7XQIAxPUxQjmFgcQvvqz0Lc4w9dV8d/O6mL81+cD3+J6KxuLNgWEbvcLWdTpASNj
	 AC2JVQAdQidQ332aBxbo+wWjrsa0P4Bp+N8LmevqOKhTYCT61q218AxNPd06RszlH3Ir0
	 XB96QQsQGu3wfW2LRp40Lo2A3b9IfA/6dzdFgoNs9sAa72EgpGGb/yK1UQmH0DM7eW7m8
	 DmMTV7tbyf5jrO0o3DCbfDqsszRF4Q6szMcScLayc9ZW4ZTxNmWEL4O5vdVNXKGxz8ACJ
	 ZcLO18J6wXNi0FTfeYO9Ww4r+UDQhuWuybu5hTSnfu2Mj1tfwGGNU/DThXI3oyksLHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109938;
	bh=xeyyxt3DQ4GkBPUDRoT48lRtU66Y9rVWdRdvC9161Is=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=NxQHHfJW1224RuvQol9QKT3SDApwdGYYyy5F26x2A/KwGjcjyfhKGKBUPHFHWegqg
	 V+VP0v0+hfk37KZo8+SIfGvNVKs18isVrLUv0lD2PCkPx4+QyinJLATdYqK9u7D9yu
	 BmwXFPsKt7GGPQxgXQ0witPm9saK3YhX+ZXz+c35VsCK9jEN5jlAj6pvZhA+s4OftR
	 ZqfTQ7CYKAPYJXqObtb1UuGsf8vgAN3tkkWa37hwzcWnWC2FsLNDDK27tiqrwo7FEQ
	 a/NnmUkB6jK0UIh9rOejROVYt2pMBliq2ROeGVpFOd7YsNBK52f71c9K92aj7gNdU0
	 YRZ/fbedNwb/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8914260B92;
	Thu, 24 Dec 2026 10:58:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C861D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E710960BBC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uPVTAwtteqT1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1B0E660B92
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1B0E660B92
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:53 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso1685939f8f.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109932; x=1798714732;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GzQUVnNaFVxkhGIO6mH/y7zJIefRill5Z5bfz7kCTbs=;
 b=FyjcTO/2dvFmqbfU1l5NmODWRQbodBfxBp2BO1JG3o41O+WdTxMaK+qUTq1jwJguU5
 2vUcOwewZS6lQ16KxLbR2GZXETenuPO45WL1qHBW5vO+Nw2fUFCjDU1WcUOqCCEwtgod
 mhbG3DyDWroOxMsw+bSwF3uz5MP7iOV8tWpj1YBodmCFyLtOvo/JJHJi0F9HHk+O4uhz
 qzSA+9f32ZL5nBsiyHCIhWq9Z463JmEax5zirKNGDrbVESCMmkW7y+SnqhnZq1mduDl2
 tpFqNcw0IDtOStoFhvBVlnFbZagJMfIGzUFaZgLvmoKH6ru/yY3iZzLdkEtShIcbDv8U
 yxHw==
X-Gm-Message-State: AB4q+uF2QbuXnhTTzY+6y3TiKi5dICPyK/RCiroFTLzOjl57UwaotP30
 NtRHAgp1fR9E9u9rgiW2TrGvUheC/m9ehyTIQ3DyGWfKiRLrFuTBvQGo5PpJ8qfEa+O9zdAR3vG
 QTGvjO3A=
X-Gm-Gg: AZFdTZfJCYXmvMvQRysi1wJRvDhLdCaD0SDKpBBGtOc7VRD9JNIACv8OpIGPo+3BBNG
 +jl/xFTAgAjmfHq9pMk7vwmavi0HFZtKqA2PC4TVecI4pecOSogfEI0OLd+Rhk9IlJo901pp9iE
 ze8S+ukdCYZLj4JWrQJUDuOJNywfj5Pzle1+DO5uJyg/BevIqkGQWoy9aJYMimciu0bVqf8IioX
 Tx3YxFsDUhYcx6SPdzVUKMxU5y3UQIM9cQ1LPkBBKZ+3ukF87ubIxGT2PcZka0hNpPgWdh6u5m0
 DgVCr76rXInvHbe7YrTHTaMlpNNtAiyT4XFxXuHCo+FMtEil3F9eyqQAhDjBB1yFbnsvldlUOpv
 i79XoBvfwT5nhT9TPGA+U9b3o+rGyLgnB/GbPGvgi3utJa0xCbLhj++BoutiychmOxE/LeV/rDQ
 rtoq5Uac8eprKgcGY4s49PSbDPg9DSYjuZFGkcMuOJGidclFpU1v2GtVg8kBeg2v95FHtDL4HsK
 x4rXH73/EOU+lNMhyZkzlvEh7kDyu+VMBCpy2IWKE0D4nVm6wKnDxAfa35kWkPJdV8BfETFlvZw
 /e3jsAkpLSR2ys0eBkH2VsoAPAm/PWqx8uKm671xbnJ8vLX/vxvB7vp8pLKgtMozX02pyea8yg=
 =
X-Received: by 2002:a05:6000:2dc7:b0:4a7:35af:c83c with SMTP id
 ffacd0b85a97d-4f00dc04f6fmr15545527f8f.43.1798109931848; 
 Thu, 24 Dec 2026 02:58:51 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a588sm5302879f8f.5.2026.12.24.02.58.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:51 -0800 (PST)
To: buildroot@buildroot.org, Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:49 +0100
Message-ID: <20261224105850.688836-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217103601.264098-1-mika.westerberg@linux.intel.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] DEVELOPERS: update my email address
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
> My @linux.intel.com address will bounce soon so update to use my
> kernel.org address instead for tbtools.
> 
> Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  DEVELOPERS | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 8455abc38a..fd9877ff78 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -2537,7 +2537,7 @@ N:	Michel Stempin <michel.stempin@wanadoo.fr>
>  F:	board/sipeed/licheepi_zero/
>  F:	configs/sipeed_licheepi_zero_defconfig
>  
> -N:	Mika Westerberg <mika.westerberg@linux.intel.com>
> +N:	Mika Westerberg <westeri@kernel.org>
>  F:	package/tbtools/
>  
>  N:	Mike Frampton <mikeframpo@gmail.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
