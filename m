Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CCA606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VdHW8cl1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7A6A80AF3;
	Tue, 29 Dec 2026 13:50:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KIpKnHaoweBv; Tue, 29 Dec 2026 13:50:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EF0D6809B1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798552248;
	b=PygeGZJXI8AaekEhPhdos6y+Xq8SIOpBLeA3FP17WCdznZaG9uCeIZbV9HAqqZXnXsWk
	 E2V3ATb4Lw32T7Sc5WYkDCRiXy7KySR/zhHKRSlKwx1zZ1upaWPwjqfIM45NLqstruYRu
	 aW3yR7yb0SkztkKsI5qo/ql27GSvF42avMQ6aakCwgI3JRPAMCF64Q6fOL2bNPHHGBadO
	 T9nJvXocHB+wiV6R+6rwTY2fFzQ9wDIR7xrorgEufuHaldMvZF4ETyQRamyPn+o3O1wbC
	 aVYk0C763lnIgtydkKPAY/d0HKUi6En3OzTnDvkMyS4QExBkH8WOImxmSqrQesXW4Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:CC:References:
	 Content-Language:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 X-EsetResult:X-EsetId:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=YmkNa4w+2iKxykJu8k0wLPfKKeUw3GaEoPEowfB80S4=;
	b=Kr4Xra4wT2lHbJTDxOGIMT7d8s6BCZYaE4zF8VVG8dTPoBowaONh9EuUZmeOXIfrWuwa
	 yjL81+tkzob6dLUT1rT6Oye3GS4LeeAdgapd1IHeOJK9BrsCShwGdaynW0rwxcNvYXdzx
	 V5PIr2sFmHO8LW5vEzrnH/uUGxUiSKLDdGw8mOIdE+gptEKJ+RgG6B1EBKYpC0D2Rg0Hl
	 8oFbsivGYcsZTraUmu/3iIJSKA4T/AxUeRbS2sHnuNL6yjeUpfX0y2NlXJM3WFj7Qfo6N
	 6beSCvp5VmFot5S/R0s4r8c2EJLXV5Jcz+S82G7f7AxdXH10NND7o5oYj8xP4tLSp+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798552248;
	bh=YmkNa4w+2iKxykJu8k0wLPfKKeUw3GaEoPEowfB80S4=;
	h=Date:To:CC:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VdHW8cl1ATkXMZFz1S6965XSua0Zf9YHXOgO+fS0LuZtb7AkXmHhnx+lfss0HSg/q
	 Rhru25SVvMpE9xl3ahIXprsxFTbB0jTWRRixezPVvHQedzBPCZv+0UlhTmjdwgb9Jq
	 ytAgEhZ0uGfkRSfiYpxdSIpoGJA7swXh/RxORv/tiOTfQEMJz9lGRAKdUofggFvTNP
	 jdfi9GxJXT+2FH0WsSzkKGIvzwdxJuS+v0Ghnf1twkG4iKgrY+OHcri7MYbrFTJE+t
	 x21H7hR8WgcamsVyPLotLs8IPfu4v2CR3dxLVnbc9eblejUHcBi9xZJngeA5cXZtp0
	 gjWuSpeQt3W/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF0D6809B1;
	Tue, 29 Dec 2026 13:50:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E829B2F5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:50:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CDE236068F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:50:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QrJcB8P4dvv2 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:50:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 740E36068B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.181.117.226;
 helo=mail.actia.se; envelope-from=john.ernberg@actia.se; receiver=<UNKNOWN> 
Received: from mail.actia.se (mail.actia.se [212.181.117.226])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 740E36068B
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:50:43 +0000 (UTC)
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 14:50:41 +0100
Message-ID: <7d5eb536-bf00-4c85-a1bc-8dd20f86df49@actia.se>
Date: Tue, 29 Dec 2026 14:50:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>, <j@j-ernberg.se>
CC: <buildroot@buildroot.org>
References: <20260614155328.304282-1-j@j-ernberg.se>
 <20260614155328.304282-4-j@j-ernberg.se>
 <179801602329.3730859.10010728612216134718@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <179801602329.3730859.10010728612216134718@benettiengineering.com>
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B6D7265
Subject: Re: [Buildroot] [PATCH v2 3/8] package/rtl8188eu: Conflict with the
 linux-firmware rt81xx sub-package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: John Ernberg via buildroot <buildroot@buildroot.org>
Reply-To: John Ernberg <john.ernberg@actia.se>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 23/12/2026 09:56, Giulio Benetti wrote:
> Hi John,
> 
>> +     depends on !BR2_PACKAGE_LINUX_FIRMWARE_RTL_81XX # conflicting firmware
> 
> I confirmed that both recipes install rtlwifi/rtl8188eufw.bin. With a
> kernel and the RTL_81XX firmware selected on x86-64, olddefconfig kept
> both packages on master. With this patch the separate driver is no
> longer selectable.
> 
>> +     depends on !BR_s390x
>> +     depends on BR2_PACKAGE_LINUX_FIRMWARE_RTL_81XX
> 
> There is a typo here. Please use !BR2_s390x, and consider adding depends
> on BR2_LINUX_KERNEL so the firmware conflict comment only appears when
> the driver would otherwise be available.

Thanks for catching that, will fix in the next version.

> 
>> +     $(call KCONFIG_DISABLE_OPT,CONFIG_RTL8XXXU)
> 
> Could you explain this separately? Disabling the in-tree driver can also
> affect other USB adapters. Is this needed to resolve the firmware file
> collision? I have not tested the hardware.

Neither driver is tested with the other drivers firmware, making the 
drivers mutually exclusive until testing on hardware can confirm. I 
don't have the hardware, so I was recommended in v1 / RFC to take the 
safe route.

If you as the package maintainer can verify if the linux-firmware 
firmware works on the out of tree driver it would generate a much
simpler patch.

Best regards // John Ernberg
> 
> Best regards
> Giulio
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot
> CAUTION: This email originated from outside of the organization. Do not click links or open attachments unless you recognize the sender and know the content is safe.

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
