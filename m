Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EFA606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UR0YR8mr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IgndhBaH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BCD3740B85;
	Wed, 23 Dec 2026 21:50:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fAX8ruc5wl2k; Wed, 23 Dec 2026 21:50:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C5CE640BDE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062624;
	b=RtqWu2o9OM7vEMCY4hHwuk41LZOfm0D973vK/bZTejJEF2tC8TSOmEVN2jAdpcC6z8rq
	 71/cPmXKk59TpTA6eNOhyHipqKfUDW0ATyTsNjf/C4vZYPfzuG10VATSSY3MdeBWA+pCm
	 n3u2WLoG9tDbCOYz9iDYSgJs5aN0JdsX0sIrs2wc8DyEUp4k5DyNAVeNN18WbVJKn5xw/
	 nlF7mpJS4YkJOt940v4dcBSgDaKw/ZZX6qVwOhefw+zRtJeIMGum8XsDUP3kTyvM9PW8a
	 1TJZJs3E5046Ha08GjSzaTdYkItQqd3ssyJtxJQy93iZODwWCQD0iIdH0Nxeoh+x0Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062624;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=O5RdkXJ7ws7DqAQkHcXoJodXjTHw0NlHdDuvjpHern4=;
	b=S5uQabyJP3kIUVwQGnvnObEawcQV8DStHTgTRylmMmnPPJcDRBliwvC+bt5QAcsJ+VHV
	 lCrlPRHllDksWk3Rp54vzhrT0QFZEyFqpVENtdgIA1xB6ThsEbh0h6ucuxCuo6UR6i+9f
	 su4yDXZDEog6+JH7vTwnUUACecOj3oUbod3pWLgRjNRlofpyzY0VFhLM/GkYkdHBe9vpR
	 BsJKW3Tz8wSBTa0Lq86rqvmTl9FpCXOkzU7yEZAWS5tlmrwu4khPu24ulaqS23T+Yl5L+
	 09g4on8O/v0qa7x93Peb2rggop/gBCKKR0aJu/XR3v/kVhQqUmBZUhuPhpSIkoMUXig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062624;
	bh=O5RdkXJ7ws7DqAQkHcXoJodXjTHw0NlHdDuvjpHern4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UR0YR8mr4CKFjbdTB5pNbGMGT+weReTSeh//IqOXJQ6ZpFD8sgVIjMt7QXoGC2zBp
	 FIGDwQC0WQZeUKlQsmpIQF3K9NebrvoNFKg6W+6lSlHVzu13daHqP6QLZi3WaT9ZhG
	 I6nebtAVrU3ajThM3uefUmBuM9NxxGr9VUKcexZiJBZp5Gp+k/E1bF9/GZaLwaGhQ5
	 ffoh5Fwkqgg+SqJ0xuwMjKphaUR043tA/YzEDUibKWHT2JlCmTvqHPCTkpOWxcS6Dx
	 KtxVs75JJHZpAi8QAYgRXUPN/eGf8aZa1R5aozNdHMjjdqRs12q832lWZc8ZEB2a68
	 N74toeu6x+4Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5CE640BDE;
	Wed, 23 Dec 2026 21:50:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 706962F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6E6C860AB3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id apPDwNU_1Q_4 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 65AC6608B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IgndhBaH
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 65AC6608B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:18 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDuxpeWNkTaPgUDxxQkSk; Wed, 23 Dec 2026 22:50:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062617; bh=P6qGPaoFKJE+jqDvcvRUqK3Eu39teQI0Bc8xhR0duQc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=IgndhBaH5xIe4x0VBz1C4BtvHvzoDUnLw3JtIfks4CR8WQvQJVOrRlrqdvq4IyvWH
 /7YZ5GsxZpJOXP/6p/4rUXy4Jrj6aROhlnDpagiRXIIzrv4ORJMZm9RiYPOytwjpKs
 rkO4YoYAUu3uSP8WZEGUQasahogbr+YwDzjMVGe2gdwiPIxABGmelfi95BF/OCrsMq
 xq2S6RCACuIAp4RSMcyv/1YtuaC5LQgl+IExQ9VKpzyfRm2AwUikS1GncmvAAXIoDG
 wUNZQcm/7Z8WVgcoVGQ1ak25dDts4zfQZl09eDkHbqXonOCJ4Psvs8CXNN5WtFTdd0
 yISSW4jfLiK8w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Sergey Kuzminov <kuzminov.sergey81@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250226204854.5821-1-kuzminov.sergey81@gmail.com>
References: <20250226204854.5821-1-kuzminov.sergey81@gmail.com>
Message-ID: <179806261719.1821916.11793357225499726906@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfExi2g2KAkkMqG9ShRlBZ4Y9dU5bwKGVrKzfkTvJY4FulHhH/VHwPoZf2LuS864cpwyzJWz7B3GeA8NfpW4OhW5WHw/psiQoNil2lXukYOYK9KPr/2th
 /4uGQE/KRi6gc9+wJhKhNtGslBnvAhcvmX+OGvqdDYKyA+F1PcFyBBQmlI/9vhliOQrx2hBq7J5Vp+yG3PLRpYeRmVWzflpUhfzA/x70wQNWALRgi7R0o+4i
 +Rk4rUEdDjKdssspx/oC7o7Hq0Q/2R3pVwLk5/kwchwIctNr6h2lXxAZIUur3lYM
Subject: Re: [Buildroot] [PATCH] board/friendlyarm/nanopi-r3s: add led
 control script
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey,

> +	stop)
> +		# Turn off power LED
> +		echo none> "$POWER_LED/trigger"

I ran linux-configure for friendlyarm_nanopi_r3s_defconfig and verified
that both heartbeat and netdev triggers are enabled in Linux 6.18.8. I
then ran start and stop with the sysfs paths redirected to temporary
files. After stop the power trigger was none, but LAN and WAN were both
still set to netdev. Could you reset those triggers too and restore the
intended idle state for the power LED?

Please also handle restart, which currently falls through to the usage
error. I have not tested the physical port mapping on the board.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
