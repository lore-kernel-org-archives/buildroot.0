Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EA6606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jA6nTt/Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D339980A86;
	Tue, 29 Dec 2026 13:42:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n-x2ADyCH6Qw; Tue, 29 Dec 2026 13:42:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F095880881
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798551776;
	b=r0y6jGsLG6ChsTuowVoFpGgvuXaIj0pZ39not6MGdWCQqKPYgr6rC6GdVUg20uNuAG1N
	 5+7AITIl5xe/7koqHimovL/4aBR7A++Ekm7sWEgCBaX+twfhgCPL9K0wyNyCyYqI9zf5N
	 55Z06nuoYRgnveu9/2Nx90XmxDrEmnLZgahONIAUcjYh/VXRnjXDYTB0VTDTdzBR8G0yP
	 PYhmW1n04UosWHuuReOsomm3JSDVotniIySk/0YBoojEqL10T7+mnnglLNSrxOg70GKDm
	 PMie+av7goeRy2mcEMFKe4HyVj9Ar2PSpBd7QdISrjmALHdS+w+Yq1LvizCYfGBGTjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798551776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:CC:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 X-EsetResult:X-EsetId:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=6fRRQT4aPqH/ijb9fUVZ3DHDBTGeJ32ejn6s8161p/k=;
	b=XJHgHTfrldWt83hr22MjgYv/4xr0M9bCyH09aTiskh6+EeYu1B+8ZHOrZuLtDaroC34J
	 w8Pi2qQZSiUtIW8C9s8aATw8vqazuI/G5l6Wzqm2Oi022hTCqDLHiGz6jjfoakA3Kn/TP
	 gGoKBsSDcLhxirKbFjJHzwgZvQ0HSPCknSuWOV1XY7QNEwzlMk2ezbl4p4oGMYJJN1VQs
	 OiuFe6DiDQuODS3sGl8zawBV6gmgB9sjIjcDn81JAoair8ylYrzjnIOnH0AGKKrcUFLNa
	 kPMt3UgL/Jakaf5jO8oOxVcN1Pb3v7wsWtrj0H8ajIeCdnegcgtqyumA84pJ1QHKfQA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798551776;
	bh=6fRRQT4aPqH/ijb9fUVZ3DHDBTGeJ32ejn6s8161p/k=;
	h=Date:To:References:CC:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jA6nTt/Ql0gyf19V28mSi2xFgmit+8amuYKinmEHN1fxxnLNeoXhFa2T7ihBjjodv
	 YTNdQPbXdb/Wy2KurEmYbk1RP4RpxrTXcjDWF1u1LDLyLe6ZMyaxsZrLai8XYZODlK
	 kOQg8sNGyv/lIVQl0adjisAi7RnEykpR4z7k+k0OFbT/Q5KmyyFphueEmi7Ocj+hCV
	 whZXamWvdT7TbZu2cHoR1AKZh5s+TnWubpc3Fzv17y/fdWoH2G3h6SohmqXFjePXJj
	 0ur7RSSgre3DwyBSaNhUcHQG5WkpANLUTrMIX0WzUUtB0jI5D8HCjRO3ogNAicEF42
	 h3vy+MRvRTlwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F095880881;
	Tue, 29 Dec 2026 13:42:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 913081A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:42:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 76D49400CC
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:42:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xTNP2sUPOYS7 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:42:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7166A4008F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.181.117.226;
 helo=mail.actia.se; envelope-from=john.ernberg@actia.se; receiver=<UNKNOWN> 
Received: from mail.actia.se (mail.actia.se [212.181.117.226])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7166A4008F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:42:52 +0000 (UTC)
Received: from [10.12.12.95] (10.12.12.95) by S185ANL.actianordic.se
 (10.12.31.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 14:42:51 +0100
Message-ID: <1ae39c3c-5da8-42ff-84b9-f5594e6e1c0b@actia.se>
Date: Tue, 29 Dec 2026 14:42:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>, Brandon Maier
 <brandon.maier@collins.com>
References: <20240827-package-dirclean-rdep-v1-1-d5e4f79a4241@collins.com>
 <179812103049.3799525.2122370592050356913@benettiengineering.com>
 <179815464567.3095649.17916690328332483005@benettiengineering.com>
 <93511aed-386a-4794-b779-a998e2796da3@actia.se>
Content-Language: en-US
CC: <buildroot@buildroot.org>
In-Reply-To: <93511aed-386a-4794-b779-a998e2796da3@actia.se>
X-ClientProxiedBy: S185ANL.actianordic.se (10.12.31.116) To
 S185ANL.actianordic.se (10.12.31.116)
X-EsetResult: clean, is OK
X-EsetId: 37303A29379CA95B6D7265
Subject: Re: [Buildroot] [PATCH 1/2] package/pkg-generic.mk: add
 '<pkg>-dirclean-rdepends' command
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

Accidentally replied list rather than all.

On 29/12/2026 14:31, John Ernberg via buildroot wrote:
> Hi Giulio,
> 
> On 25/12/2026 00:24, Giulio Benetti wrote:
>> Hi Brandon, all,
>>
>> I only looked at how this is implemented. The first question is whether
>> we want the command at all, and I should have asked that before giving
>> my Reviewed-by on 2/2. Please ignore that tag for now.
>>
>> Brandon, how often do you need this, and is <pkg>-dirclean on a few
>> packages not enough?
>>
>> For the maintainers: is this something you would take?
> 
> I'm slowly (more slowly than I'd like) working my way towards removing
> the need for populating the per-package targetdir with all the depending
> packages.
> 
> That should remove most of the need for <pkg>-dirclean-rdepends.
> 
> Cases it will not cover 100% are config changes and nonlocal code
> changes to the package.
> 
> Best regards // John Ernberg>
>> Best regards
>> Giulio
>> _______________________________________________
>> buildroot mailing list
>> buildroot@buildroot.org
>> https://lists.buildroot.org/mailman/listinfo/buildroot
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
