Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53692606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rNItUu6d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BaKgHYwx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23BE940D50;
	Thu, 24 Dec 2026 07:42:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BkQIdjOkTehs; Thu, 24 Dec 2026 07:42:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 39BDD40D4D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098172;
	b=ONPYF0q76er5d1RCNipD2GtWlt5KsIhEvzxhYqyquH1hs7VqKaTVgJxc3JMhpHKgpo3o
	 ArAEOND7GTC8INMC8N+UwfEnPoHlTjTadfWt4s1nAgS1gIf/PLXffgHWIPFDMm00CmDxD
	 85e9VecW2lEuHFXq/nbS2HLUPZpS33rq6SIHQmEvYFhgXs/1566+dwo6sEVd7wlL/KzfB
	 fyjUDNwmVcfJcVr7Ix3wbx9Q3yhmMy0h9a5vDx3bCHaZAjpUigIOM3ZxaXYUw6S8kJpq1
	 C43v13WWpApGijynzRE/jqTIHH4lUYOuVn7zG3rkF7lGs53j6w3SkfVJpXm2inHnNxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098172;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=lvfDmGVhLqQFPMaJQ2EeOWaEqSHbz2xH3JBY2EgStmg=;
	b=Yp1Im77tq43+pw9xtBn79pxGrjKNsajX8t9gSHR+avy8IieV51piwRNoPf7A4hyYSLU6
	 ZrJZsPMOg+WyuK2uGQdM3rTS/gnCoIGTQLdirsiZFkiE/RpbIrFYgqq8kNX2dh9aCzx7X
	 OuuibRBqfNDWV+d87IrktWvOhnBGejV8EzB38lvBnkEmxDxfe76vcXbgwG7GovEvekwpb
	 NM8oXDwakFsYzqQKcxg69o9lJYbYOq5y0oOc++hJZl32AEJwLiGuoMozaWDwursEq3nz1
	 LF2TecycY+5bGIfGxFt3UITk7Pfl77ZcQyqu0l1cxIovtiYikIEx/QoCUo9WD4BMEAg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098172;
	bh=lvfDmGVhLqQFPMaJQ2EeOWaEqSHbz2xH3JBY2EgStmg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rNItUu6dCinVQH4sdq/xLxkZia6769R+DVEEFxkAfYmQnmjoklrSujvYagN1wNa75
	 ZgfPTmc2mGRsPkvEu2oSTt0YiBbkUHnL/QHB7rB6PDns2/ObpVizOF1zqj08p7YW3Y
	 4Pq1AQ4prqYkVZnER6s59Ph1GMjAnit2Lb4V7UKQw1V8roDjwqol05vsg2KbIDM9Hr
	 9deR8JrfRiYoMhfP5hSj3HEVaApK2a88+2Wslmq5+C3wFXDceekbEVsFlTRF9UiDjd
	 TORViFVO3L2PXYaVtoo6k/AcV4u16PTERO+tHCftnTAzZJIgA3F0Zpd8ZDdr/Q1cPe
	 gtKy3YldtEv5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 39BDD40D4D;
	Thu, 24 Dec 2026 07:42:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 85D5E6C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 77A7E401F3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dp7FydaxYvO1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 805F54008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=BaKgHYwx
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 805F54008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdTJxJ2R3iOfWgdTLx6jjF; Thu, 24 Dec 2026 08:42:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098167; bh=Y6DBSe18zH8tH+LKyYoEhjSt3+yE2KtH/btlRORBd1I=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=BaKgHYwxdRGBH9PiQ1igHapWLZ8l8XWRB+WY8xlPr3wPQnPQ1uoMGOTQ96tWLgFVC
 k/i2qWyeqKtGjMnscDOY6oI4dBmlTGt9MZ0anU77h5wg0uhiGveaILveZMD1aP7up5
 vIZ2dINMBGXQsDSSGrOdOMkCESR1OIHjOCg9iynu9qvWbMkJIh/tawHyEuuY23X8Cm
 mvH+96RmI8DGTNJBgcyo+ajBkCuZv6eDwUVpZYQpiFMrOeNCzFahknoUnASGFJNPa6
 lGpIn0OXVXSoIPizSe3tpFzbyaJ0hdt2fle05kHpfF8CCfkkKEJJIgeWSf+8Gp0ChQ
 nx6Oiu2MpYXGA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: TIAN Yuanhao <tianyuanhao3@163.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240816141255.4630-1-tianyuanhao3@163.com>
References: <20240816141255.4630-1-tianyuanhao3@163.com>
Message-ID: <179809816713.598798.903180061059622245@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEh+z2LL4PNjKot/N/9ywV1veCbIBQ6CZtsMvlj33uWyENDOwyvSkQDIycMoz1/sClSeZFCtdhvieSxk4c7n6oRQyFw+MU1HDYMrMLFeehEUmwKD/ilz
 kUVUraDKFfJwp7qoQeQH0XhCJ/5LBaEK89jabyzq55tM8IZopYxEtHyDEfoRhrDHXMEINZwRdv50wIuOL1cgs5khDKAFvDQgQaoV2/ivAkoPMjJG3EHqDUpw
 9sLBwI/BefPnnApkfzhWzjewGsD6dkOO/dxqbB8xAyY=
Subject: Re: [Buildroot] [PATCH 1/1] Revert "linux: install dtc (device tree
 compiler) as host tool if selected"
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

Hi Yuanhao,

> -define LINUX_INSTALL_HOST_TOOLS
> -	# Installing dtc (device tree compiler) as host tool, if selected
> -	if grep -q "CONFIG_DTC=y" $(@D)/.config; then \
> -		$(INSTALL) -D -m 0755 $(@D)/scripts/dtc/dtc $(HOST_DIR)/bin/linux-dtc ; \
> -		$(if $(BR2_PACKAGE_HOST_DTC),,ln -sf linux-dtc $(HOST_DIR)/bin/dtc;) \

I built host-dtc 1.7.2 and used the installed dtc to compile and
decompile a small device tree. That covers users who request host-dtc.
What happens to configurations with kernel CONFIG_DTC=y and
BR2_PACKAGE_HOST_DTC unset? They currently get both linux-dtc and a dtc
symlink. Please cover the migration in the commit message and check
users of that fallback before removing it. I did not build a kernel.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
