Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4614606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rbzFMHUY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=l8i/eWGS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC1ED60B8C;
	Wed, 23 Dec 2026 21:51:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hb-j2D7wmhh4; Wed, 23 Dec 2026 21:51:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E066060B1A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062668;
	b=dLh9SkRRTyDjpxOP8Rp2/mNO12w/L9AbWouXaJqHPVwGdjOfDyOHsJ2G4tkgavcTWQCb
	 vmBQk0EtRMLUOK6OIKyJQiYdGHmvUh5IPiM9WEQicyH+uk6mU84RecEPwTPadhtY70VLy
	 zRTAidMo8TImvSJISIjIX/mav73aJ9NeoVnEUSOk4zUeE5E85hZMX6CFBqq1YlJ2G7OqA
	 qRuvVrMPvrUWtKIp7tebibPb9/uEHUe6ER1vYwYW4VxoNqNwRldqctnRZtIbY4Np51fwZ
	 zN9wSzwSGuFACuZAYqoKADJXChmRRadd5Qr2k0Y935BjN9AkZvVeAvWbE1Y8yz9eJhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062668;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=p824B58Int0w0YIveaYr5dYLdKm07ppM59YVIArNYVY=;
	b=LsthuAff3je+eBmFLLHuiwWSwi2VK6JJ+eNrCxMgDpAZfvS/I42EdCiI8dkXkOvUFcuW
	 4ELggSsU8DGREc8xEmaxUcwpq7evdAeaDNoEKoXIk428cx3X1OjByK3z5IzcLdERZpS4d
	 iXjWhV5ZcA2dZ74mEZO0tNvmW6GpZQS8IpZQePoKr/7YofEVWggO29JbqKW/IbZhfcZu6
	 w88NCYh2ro8I/XN2HJX2JuxI8/ZtauJQxxlA1DlTNMFAXfec/9Copoj49ei70rqxWnN9J
	 +3JEklmnS11Zx3lhYXLq4k+/cxTbNHHk4sPIIUXomszn+mYoUpb7/Hw3Mn6+f75rCZQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062668;
	bh=p824B58Int0w0YIveaYr5dYLdKm07ppM59YVIArNYVY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rbzFMHUYm13dp/Mx7CIORvKTOWpUbhBYc9injK6y3iHG1x6jFljW6hdQMIDybEdD+
	 MvLpqBIXYScZQBJIiJXYpuuQUc6J7wXNoxxotogOxP8zITlKhzpOlQMd7906pmWJCD
	 8FAPqc7KaIxzWxBM+WqYHjILCEsRK/ADeFeLpnbWOZ+Fybw9wzylMFmK9Y0zslegVG
	 0f1mkst7bH3Mjoo/P1pcMpV3eLsnDejA4L6419ZBwpJw+iPp1rmUoKaO2fi86IFhfS
	 oMzcHgtCoR268RpCTvSy6OW7+mtv3OqbqVjFfBAFfvMaMAl2V5Sl+x1U1+R6euSch8
	 ApW7cvh0o+T7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E066060B1A;
	Wed, 23 Dec 2026 21:51:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C7792F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9565340B7C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MoxUWQU-bXV6 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6457C40B41
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=l8i/eWGS
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6457C40B41
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:01 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEdxpeiEkTaPgUEfxQkXS; Wed, 23 Dec 2026 22:51:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062661; bh=5XBkAm9exgJJLQL5p/4G3MxDlGty0GwMClmXwn6RGus=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=l8i/eWGSzT6I7Fe4lwxnC1I+zcS4Qj8O7c02w31GBUnNrID0z9cP8RaI2K5V3vBic
 1Qgb/+1BwEvEgLUQDrfdr6rT8wQqpnQZodIFjeHeCCRmwB2gcNpHI0Z+2SiXsiCUAK
 mK40QPun1QEGfFl1Vcn12clxSq3bPrloGUDraXzpkXadp8YtZG+SMwuIFlhtGyvFGS
 gq4lCLjLWwfQokLJ5CmfSlBOUyzyuUkfCWm62lXJSVWIs5B1vebq0KsCAQ3chpY48B
 aUDKnuTD63f6YLu4QI7CiJM1QGYBiV7dmg8WqYOxBLzpvSmwxtSM3/CtRDAq7yhWWg
 ZiejToB9kLDtQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <79aa20e8eb97a3cc0bae35d44a1419a2378d0f8d.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <79aa20e8eb97a3cc0bae35d44a1419a2378d0f8d.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806266099.1821916.3806334451857770397@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:51:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMoXMsPeQMw0VgkDcgQCk24vuBofDSZhDg4OpFeMICyoqYZUf3cjUYFtnisX6EHJURkko0JhG1lAdD6EFn5T24MbYEx/v3l0zO+nuKDGjFmkO/47PhaE
 vBX1H6FpA6A6GPQRFztglARFakmj4gfre8deuD8XdzZr9TG4NBZUUqmVGWa4tmeHHb9l8RffTz1wLLlujicfHXrzjkbFpwB03lf0tE6GEpTBB3+Z8oL6iXTS
 fi+nPZqGciJhhwmTwRIPyBKaT1X/aGydU+a/WVUsxLI=
Subject: Re: [Buildroot] [PATCH 10/29 v2] package/boost: prepare for a
 configurable host variant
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +HOST_BOOST_WITHOUT_FLAGS_COMMASEPARATED = $(subst $(space),$(comma),$(strip $(HOST_BOOST_WITHOUT_FLAGS)))
> +HOST_BOOST_FLAGS += $(if $(HOST_BOOST_WITHOUT_FLAGS_COMMASEPARATED), --without-libraries=$(HOST_BOOST_WITHOUT_FLAGS_COMMASEPARATED))

I compared HOST_BOOST_FLAGS with printvars before and after this change.
The library names are the same and the leading and trailing commas
around the list disappear. With HOST_BOOST_WITHOUT_FLAGS empty, the
--without-libraries option is omitted and the ICU and toolset flags
remain.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
