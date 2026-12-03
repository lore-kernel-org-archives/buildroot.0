Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF72B606A32F
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 13:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZB9GM3j3;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=mtZUMSOQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B7DEF864FF;
	Thu,  3 Dec 2026 13:30:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mgNlHig48huj; Thu,  3 Dec 2026 13:30:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A962864DF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796304610;
	b=lla52Wq+QU9oNatIJcq30BXey3j07qmBV+5G7ByYvcq8b8lc6px2XAOlhA8x8h1txKcz
	 szLZdbayRArRnqS/p8nzpfGiN0dARfTloaZEsgm/pTfyjwvfUoKQR8uHcTfM36jGvz0W1
	 72gtLEH/oU9Z2DY3dlImMVDDw77hTEtuSzGHFqcaHr6nFjVMNpmnjYvlsHkAFAiW/Ide0
	 RaxO9FKbQakzGh+N7V9X2RRbsMM0s01/+vMYI/Kt6H3PZNIbbTjsUzN/ph2/tdJTkGIKA
	 2bXUmfScFYFhr7xqoSokmmbwCSOFk7ZwkA36Gkbk+L8wJw8skCpebkbp2Dw0AGwcc1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796304610;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5T2Hw4uAsKgm70YXL8h8LDoCvKpR/ZIdBkmku1N3c2k=;
	b=MMZTz/j3GJby1WWF0SWqgxndN+UD08CgZkvVo1AFQS7R9VLjqX9V9R5ezZcb5togUoqw
	 eSN7xMeg4KzJ3D0O2dkz7vdSL2seRx1LlBVZ1ZlB0XjN1yO3iW9UbMPkgPaQ9Yc0e2aAO
	 V+fYnwY+R98QNuwXYtHWBB8cpIoU2DkAl43AzWgouMup6XfIDNgVJ9SQtwbTMTvSmQQ2j
	 tmnNcgeW9mBVSH25VTl1OnYpYDEBPknULxnRtoz67AOBukTWG9H+7KCNxOGloZliPnJAY
	 2LolGfopc+0IabaR9uu7adajnS7v06t7QGUODp72Ld8Xf+UOuI/xlWFKVwTfuLWaZGw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796304610;
	bh=5T2Hw4uAsKgm70YXL8h8LDoCvKpR/ZIdBkmku1N3c2k=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZB9GM3j3jbuC36bm4cJCsw9abI84WoRVOiFy/N9FfiFggEtB/oyqiocFk557DoSwj
	 Dg0Z3j8c1uCQxd1Rc6cP5H4WmAHXqp2EvimG2TNmOVA1Bw1hLRBy39VGu+9p+P5U4R
	 UGnY12YvCu95w1cjQ+CLFlcsO0zg+CeV8ANTDl96wSwY8KcNpV5mlW1rbxdudee8O4
	 h7HHURJrR5Ex9IKELwLrN9iGPcejzVah/ptqSM1VwADe4FbOOTKl8wDCpeiscbNAoD
	 SXHqY5yaESrSUgaorjS7Ju9yDuq24+xXTFhamZ/UWeNmRwOmkuM/Gi6XpceP9NkMHN
	 rEfGat737fflw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A962864DF;
	Thu,  3 Dec 2026 13:30:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B41E83DB
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 13:30:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A60776106E
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 13:30:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9mLUuJQkPBKx for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 13:30:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B20E760F9B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=mtZUMSOQ
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B20E760F9B
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 13:30:04 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=mtZUMSOQ2E2UriqYeXL/wqB258MJIDF8jpRoFFc3vP5lvSd8Ox/o2htyOlXAEn68BU9zZ8KNbmpfJjyzYzmQCbTm1006lKHjUeGap6uVbCB97eiiRJ4tqldeVRvBbvNM54ueVg2qLSKfVynRq+zBTlQ7Sjh0t/hEKmRcNeV/KW7XVYxGuxxRgkIl17lIEB7HiFEcfxjJSUcKsZ9GxDlHuIdGj5XcAKft1TXnWRLAx+12VTvS3llLK3+Ci3XHbh5cZyptWoui2QKNGEufQKaFeHxhKDcupjcRXt0IlG5fF7/dYCzssXMQjGwiZwDpEA74pshByq3bIPFY5DBsy5sNjg==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=rIFRFtz/qKaJgT0pXoeN+a7ZnCPWf/IuNDqC48XKfR4=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -84631629; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 13:30:02 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZ6sq-00000006t9g-3fZO;
 Thu, 03 Dec 2026 14:30:00 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Fiona Klute via buildroot <buildroot@buildroot.org>
Cc: Fiona Klute <fiona.klute@gmx.de>
In-Reply-To: <20261202174837.257117-1-fiona.klute@gmx.de> (Fiona Klute via
 buildroot's message of "Wed, 2 Dec 2026 18:48:37 +0100")
References: <20261202174837.257117-1-fiona.klute@gmx.de>
Date: Thu, 03 Dec 2026 14:30:00 +0100
Message-ID: <87bj72pk4n.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/tpm2-tools: fix curve ID for
 NIST P-521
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Fiona" == Fiona Klute via buildroot <buildroot@buildroot.org> writes:

 > From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
 > The string values for NIST curves all follow the pattern "NIST pN",
 > except for P-521, where the "p" is missing. Example from "tpm2_import"
 > output with a P-521 key:

 >   curve-id:
 >     value: NIST 521
 >     raw: 0x5

 > This breaks other tools like package/tpm2-pkcs11 which expect the
 > "p". E.g. a "tpm2_ptool import" (which calls "tpm2_import" internally)
 > with a P-521 key fails with:

 >   RuntimeError: alg NIST 521 has no EC params mapping

 > Add a patch pending upstream that fixes the string.

 > Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
