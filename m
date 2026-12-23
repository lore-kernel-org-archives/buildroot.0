Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96FB606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X+iAX61e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kh7ITk+l
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FDCA60B97;
	Wed, 23 Dec 2026 21:26:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eSqDU2sa8Cgl; Wed, 23 Dec 2026 21:26:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D0F5D60B54
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061212;
	b=Jprkp/Wq2reJNdb1WWsW5UHiNetqnOTGRpMlIem6PSAVRB/v4RUhWrGVjqpgrNH48e1p
	 F/t8SEyMXCvfV57pS4PBF+S6VQLkXhcbjv9ConzsHvDEhePiHhZSMN7y9dgWd0sq+PIMf
	 yxpICdRdZx0sWeC6OVqfM5/wW4S0xbwJ/Rbh+N2PvyZ2JS811LjK0t9ZIB2PJUy/Z3x1h
	 vARAxB9QpXE/YxKbOYtLaTgELfw/PGO6M80dZDn+0me1k/Ffg+/sLZxy7ComdU5U2rLss
	 14s5b91jhpE4XRCgyLasQUhOQSU2wCBLW5eYvZ1jYe4yI+Ch7tIegdKbpeGWmV8nxNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061212;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7WEJPiolCJAw/dgEqIc6eGtq8/yS9ldCwqcf8TC+CUA=;
	b=M271OdE49MVL5fT57eWsDxbKXH2XBGaTJ3j6+WAQxbmdxaLnHQMySAXAthDh2GdwDvMT
	 6+Li3mpW3ISTKeq1TvD3F3Iyxik73kNImxzx9JKxSnBTvNd4rKVqyrthtMG+bH+KW4Ao+
	 WMN5iW1D/LAa7xCkGNPJQr8Pm2KAZL2quU3jMwmMw1ce2wmviycGUrS3dii5Ug+mEvV8s
	 XKI8J6Yi+Hjdc0xF7frbwrgUqkROpWOxaqfOjzF0KmFNYLElLbjOpOMlh+xpcQyGuFPIU
	 0IhMTjHhK4ShCtzOCORiJy5kbhyOIOiWWz6RSHfJNfOHbXedJCjoDAThqQhejinO6wg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061212;
	bh=7WEJPiolCJAw/dgEqIc6eGtq8/yS9ldCwqcf8TC+CUA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X+iAX61ecE6Xfe7w8sUbP9IZmkpJ5GT8/4/rZp1wTtYz4lI9H6tZWd2PqMdeVZkt9
	 +VfzFnxcqRyC5lRHsHfFgEE+0CPfeV0ZKIyViWFlGKVFGXuSZ0ru1OAiJNFVFlQ2S1
	 d8LCp7UlqOvHwP/r2yW0grADSF6+3fqauYekK1+Ckq6U2GXcKgYqYNCTG7GCCVYeI0
	 jYbFi8iOi1VMFicFzViTKoUkq0IBgx1OShjMiTmRoM2VwJ2XgbgJF9a2TmRlSjkkZJ
	 Q5EH+yz+B6RvtF+zsvs4lA1zT9etI+vLXwSETQ09YUDH8x9D1N/5sO0JE6KXBOo/0y
	 lfdboq0J3VzNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0F5D60B54;
	Wed, 23 Dec 2026 21:26:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C97D3C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2E0FA809DD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T6yGioCbiR6B for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 56EFA80994
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kh7ITk+l
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 56EFA80994
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTrAxSAksFSE1gTrBxPhtF; Wed, 23 Dec 2026 22:26:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061206; bh=0XEEhbr94bNEfFc5fVS7hGIQ+XqmAnR28adt4E24veg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kh7ITk+lVJx92l9nkB/QMvgCSs4aGmr1/sZnzONdGfMyML2OdfL0OysePce377FXY
 q6OFKwr7o4yZW96NUSx+WOEro3KOTJuKHpkAYr3kcj+fM0EfCWEd1OD14WqcQ186lW
 MZAbVTu3c9V5iCieRTBCkdoifkr0gjFv8HX4K9HJf0I9gxvvFdm8Jd4cRQBs8ZwGPi
 9JQtedywnlvdbLXfkySiRbfTgZWIf/2mi59EtA3KTA2UirQmtuSr4mjzBuTcZBUBHB
 g11hwtS5UGy3kIQ8xNcR3B0CIL94sX5resn/RT2XSjvc0lBhz9t4GWP/EdDvOdwB5J
 6ilqVM/2I7Eww==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261023182805.474759-1-bernd@kuhls.net>
References: <20261023182805.474759-1-bernd@kuhls.net>
Message-ID: <179806120596.1039469.12022381278147105550@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLCiuNzFtpznR1AYwtx2wDu9cI5F05wqMUQabPwQ5J5uERPovoLUH/tHPC5D9DRxqYAAheQB+hCrxBUiUQzonF9wU+aBxLNT0cZQFNk9VekjRiumwQus
 GJYkAcC2FZpoDkG8IsZYGbipMR+byRkNKtiqf5iT/jTiF2WWscbEhjVEg7RaR5tcEvQesajW2QY5UIMGCgoV2WsmDIF9sQk6waGYX/maLfhzrEcADqa1Djdn
 Fy0+1dSJ/Pnjsdonw699PziJgKR5bzAfh6anvIxZxzM=
Subject: Re: [Buildroot] [PATCH 1/2] package/exiv2: fix uClibc-ng build
 without fenv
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

> +Subject: [PATCH] Fix build of parseInt64() with toolchains lacking fenv
> + functions

I used the Xtensa LX60 uClibc configuration from your commit message on
master 2c25aaddc4. The patch applied and the exiv2 target built and
installed successfully in the Buildroot CI container. I did not run it
on hardware.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
